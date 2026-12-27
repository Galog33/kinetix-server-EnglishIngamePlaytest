// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The task board and the soulpit, as their windows show them.

use kinetix_data::tasks::TaskPrize;
use kinetix_game::{Creature, CreatureId, TaskDone, TaskFund, TaskOrder, TaskWindow, World};
use kinetix_protocol::{
    self as protocol, BountyView, BountyWindow, DeliveryView, KillView, TaskFunds, TaskGoods,
    TaskOfferView, TaskPraise, TaskRequest, TaskShopWindow, WeeklyWindow,
};

use super::{Game, session::Session};

/// The stage of the bestiary where a creature is known.
const KNOWN: u8 = 4;

impl Game {
    pub(super) fn act_on_tasks(&mut self, id: CreatureId, request: TaskRequest) {
        let order = match request {
            TaskRequest::OpenBounty => TaskOrder::Show(TaskWindow::Bounty),
            TaskRequest::OpenWeekly => TaskOrder::Show(TaskWindow::Weekly),
            TaskRequest::OpenShop => TaskOrder::Show(TaskWindow::Shop),
            TaskRequest::ChooseBounty { difficulty, elite } => {
                TaskOrder::ChooseBounty { difficulty, elite }
            }
            TaskRequest::Reroll => TaskOrder::Reroll,
            TaskRequest::ClaimReroll => TaskOrder::ClaimReroll,
            TaskRequest::Select(index) => TaskOrder::Select(index),
            TaskRequest::Claim => TaskOrder::Claim,
            TaskRequest::Upgrade(which) => TaskOrder::Upgrade(which),
            TaskRequest::Deliver(index) => TaskOrder::Deliver(index),
            TaskRequest::ChooseWeek(difficulty) => TaskOrder::ChooseWeek(difficulty),
            TaskRequest::Buy(index) => TaskOrder::Buy(index),
            TaskRequest::OpenPlace => TaskOrder::OpenPlace,
            TaskRequest::Clear { place, liked } => TaskOrder::ClearPlace { place, liked },
            TaskRequest::Fill { place, race, liked } => TaskOrder::FillPlace { place, race, liked },
        };
        self.world.borrow_mut().order_task(id, order);
    }

    /// Starts a fight in the soulpit, which is paid only once it began.
    pub(super) fn fight_soul(&mut self, id: CreatureId, race: u16) {
        let price = self.world.borrow_mut().pit_price(id, race);
        let begun = match price {
            Ok(price) => self.scripts.start_pit(id, race, self.now()).map(|()| price),
            Err(refusal) => Err(refusal.to_owned()),
        };
        let mut world = self.world.borrow_mut();
        match begun {
            Ok(price) => {
                world.change_task_fund(id, TaskFund::Soulseals, -i64::from(price));
            }
            Err(refusal) => world.refuse_pit(id, &refusal),
        }
    }
}

pub fn write_window(session: &mut Session, world: &World, id: CreatureId, window: TaskWindow) {
    match window {
        TaskWindow::Bounty => write_bounty(session, world, id),
        TaskWindow::Weekly => write_week(session, world, id),
        TaskWindow::Shop => write_shop(session, world, id),
    }
    write_funds(session, world, id);
}

fn write_bounty(session: &mut Session, world: &World, id: CreatureId) {
    let Some(board) = world.task_board(id) else {
        return;
    };
    let has_premium = world.is_premium(id);
    let tasks = board.bounty.iter().map(|task| {
        let elite_points = if task.elite { task.elite_points } else { 0 };
        BountyView {
            race: task.race,
            required: task.required,
            current: task.current,
            experience: task.experience,
            points: task.points,
            stage: task.stage as u8,
            kind: task.kind,
            elite: task.elite,
            elite_points,
            dust: if has_premium { elite_points } else { 0 },
            grown: task.grown,
            is_known: world.beast_stage(id, task.race) == KNOWN,
        }
    });
    let most = world.task_rules.talisman.levels;
    let window = BountyWindow {
        tasks: tasks.collect(),
        rerolls: board.rerolls,
        reroll_limit: world.reroll_limit(id),
        reroll_state: world.reroll_of_the_day(id) as u8,
        difficulty: board.difficulty,
        elite: board.elite,
        upgrades: board.upgrades.map(|level| {
            let price = world.upgrade_price(level);
            let may_rise = level < most && board.bounty_points >= price.into();
            (level, may_rise, price)
        }),
        places: board
            .places
            .iter()
            .map(|it| (it.open, it.liked, it.unwanted))
            .collect(),
    };
    session.write(|writer| protocol::bounty_window(writer, &window));
}

fn write_week(session: &mut Session, world: &World, id: CreatureId) {
    let Some(board) = world.task_board(id) else {
        return;
    };
    let week = &board.week;
    let items: Vec<_> = week.deliveries.iter().map(|it| it.item).collect();
    let at_hand = world.at_hand(id, &items);
    let deliveries = week.deliveries.iter().zip(at_hand);
    let window = WeeklyWindow {
        any: (week.any.required, week.any.current),
        kills: week
            .kills
            .iter()
            .map(|task| KillView {
                race: task.race,
                required: task.required,
                current: task.current,
                is_known: world.beast_stage(id, task.race) == KNOWN,
            })
            .collect(),
        deliveries: deliveries
            .map(|(task, at_hand)| DeliveryView {
                item: task.item,
                required: task.required,
                current: if task.done {
                    task.required
                } else {
                    at_hand.min(task.required)
                },
                is_done: task.done,
            })
            .collect(),
        difficulty: week.difficulty,
        hardest: world.hardest_task(id),
        kill_experience: world.weekly_experience(id, true),
        delivery_experience: world.weekly_experience(id, false),
        kills_done: week.kills_done,
        deliveries_done: week.deliveries_done,
        chooses: !week.began,
        ends_at: u32::try_from(week.ends_at).unwrap_or(u32::MAX),
        expansion: board.expansion,
        points: world.weekly_points(week),
        soulseals: week.soulseals,
    };
    session.write(|writer| protocol::weekly_window(writer, &window));
}

fn write_shop(session: &mut Session, world: &World, id: CreatureId) {
    let Some(stall) = world.task_stall(id) else {
        return;
    };
    let player = world.creature(id).and_then(Creature::player);
    let is_male = player.is_some_and(|player| player.is_male);
    let mount = |number| {
        let mut mounts = world.wardrobe.mounts.iter();
        mounts
            .find(|it| it.number == number)
            .map_or(0, |it| it.look)
    };
    let offers = stall.offers.iter().map(|(offer, state)| TaskOfferView {
        name: &offer.name,
        description: &offer.description,
        goods: match offer.prize {
            TaskPrize::Item(item) => TaskGoods::Item(item),
            TaskPrize::Kit(first, second) => TaskGoods::Kit(first, second.unwrap_or(0)),
            TaskPrize::Mount(number) => TaskGoods::Mount(mount(number)),
            TaskPrize::Outfit {
                male,
                female,
                addon,
            } => TaskGoods::Outfit {
                look: if is_male { male } else { female },
                addon,
            },
        },
        price: offer.price,
        state: *state as u8,
    });
    let numbered = |(number, price, state)| (number, price, state as u8);
    let window = TaskShopWindow {
        offers: offers.collect(),
        promotion: numbered(stall.promotion),
        elite_promotion: numbered(stall.elite_promotion),
        talisman: (stall.talisman.0, stall.talisman.1 as u8),
        rerolls: (stall.rerolls.0, stall.rerolls.1 as u8),
    };
    session.write(|writer| protocol::task_shop(writer, &window));
}

pub fn write_funds(session: &mut Session, world: &World, id: CreatureId) {
    let Some(player) = world.creature(id).and_then(Creature::player) else {
        return;
    };
    let funds = TaskFunds {
        task_points: player.task_points(),
        bounty_points: player.tasks.bounty_points,
        elite_points: player.tasks.elite_points,
        soulseals: player.tasks.soulseals,
        rerolls: player.tasks.rerolls,
    };
    session.write(|writer| protocol::task_funds(writer, &funds));
}

pub fn write_done(session: &mut Session, done: TaskDone) {
    let praise = match done {
        TaskDone::Bounty(race) => TaskPraise::Bounty(race),
        TaskDone::Weekly(race) => TaskPraise::Weekly(race),
        TaskDone::AnyCreature => TaskPraise::AnyCreature,
    };
    session.write(|writer| protocol::task_done(writer, praise));
}

pub fn write_pit(session: &mut Session, world: &World, id: CreatureId) {
    let beasts = world.beasts().map(|(beast, _)| beast.race);
    let mastered: Vec<_> = beasts.filter(|&race| world.has_animus(id, race)).collect();
    session.write(|writer| protocol::pit_window(writer, &mastered));
}
