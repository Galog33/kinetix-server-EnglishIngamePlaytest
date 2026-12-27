// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The task board and the window of the soulpit, with the layouts read from
//! the 15.40 client.

use crate::wire::{Reader, WireError, Writer};

const BOARD: u8 = 0x5B;
const PIT: u8 = 0xBA;
const BALANCE: u8 = 0xEE;
const GAME_EVENT: u8 = 0x75;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum TaskRequest {
    OpenBounty,
    OpenWeekly,
    OpenShop,
    ChooseBounty { difficulty: u8, elite: bool },
    Reroll,
    ClaimReroll,
    Select(u8),
    Claim,
    Upgrade(u8),
    Deliver(u8),
    ChooseWeek(u8),
    Buy(u16),
    OpenPlace,
    Clear { place: u16, liked: bool },
    Fill { place: u16, race: u16, liked: bool },
}

impl TaskRequest {
    pub(crate) fn read(reader: &mut Reader<'_>) -> Result<Self, WireError> {
        let request = match reader.u8()? {
            0x00 => Self::OpenBounty,
            0x01 => Self::OpenWeekly,
            0x02 => Self::ChooseBounty {
                difficulty: reader.u8()?,
                elite: reader.u8()? != 0,
            },
            0x03 => Self::Reroll,
            0x04 => Self::ClaimReroll,
            0x05 => Self::Select(reader.u8()?),
            0x06 => Self::Claim,
            0x07 => Self::Upgrade(reader.u8()?),
            0x08 => Self::Deliver(reader.u8()?),
            0x09 => Self::ChooseWeek(reader.u8()?),
            0x0A => Self::OpenShop,
            0x0B => Self::Buy(reader.u16()?),
            0x0C => Self::OpenPlace,
            action @ (0x0D | 0x0E) => Self::Clear {
                place: reader.u16()?,
                liked: action == 0x0D,
            },
            action @ (0x0F | 0x10) => Self::Fill {
                place: reader.u16()?,
                race: reader.u16()?,
                liked: action == 0x0F,
            },
            _ => return Err(WireError::InvalidValue),
        };
        Ok(request)
    }
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct BountyView {
    pub race: u16,
    pub required: u16,
    pub current: u16,
    pub experience: u32,
    pub points: u16,
    /// 0 to choose, 1 chosen and 2 done.
    pub stage: u8,
    /// 0 common, 1 silver, 2 golden and 3 platinum.
    pub kind: u8,
    pub elite: bool,
    pub elite_points: u16,
    pub dust: u16,
    pub grown: bool,
    pub is_known: bool,
}

/// A place for creatures: whether it is open, which one comes more often and
/// which one does not come.
pub type PlaceView = (bool, u16, u16);

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct BountyWindow {
    pub tasks: Vec<BountyView>,
    pub rerolls: u8,
    pub reroll_limit: u8,
    /// 0 to take, 1 taken and 2 when no more fit.
    pub reroll_state: u8,
    pub difficulty: u8,
    pub elite: bool,
    /// The level of each upgrade, whether it can be raised and the price.
    pub upgrades: [(u16, bool, u16); 4],
    pub places: Vec<PlaceView>,
}

fn few<T>(items: &[T]) -> (u8, &[T]) {
    let count = u8::try_from(items.len()).unwrap_or(u8::MAX);
    (count, items.get(..count.into()).unwrap_or_default())
}

pub fn bounty_window(writer: &mut Writer, window: &BountyWindow) {
    let (count, tasks) = few(&window.tasks);
    writer.u8(BOARD).u8(0).u8(count);
    for (index, task) in (0..).zip(tasks) {
        writer.u8(index).u16(task.race).u16(task.required);
        writer.u32(task.experience);
        writer.u32(if task.elite { task.experience } else { 0 });
        writer.u16(task.points).u16(task.current);
        writer.u8(task.stage).u8(task.kind).bool(task.elite);
        writer.u16(task.dust).bool(task.grown).bool(task.is_known);
        writer.u16(task.elite_points);
    }
    writer.u8(window.rerolls).u8(window.reroll_state);
    writer.u8(window.difficulty).bool(window.elite);
    for (level, may_rise, price) in window.upgrades {
        writer.u16(level).bool(may_rise).u16(price);
    }
    let (count, places) = few(&window.places);
    writer.u8(count);
    for &(is_open, liked, unwanted) in places {
        writer.bool(is_open).u16(liked).u16(unwanted);
    }
    writer.u8(window.reroll_limit);
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct KillView {
    pub race: u16,
    pub required: u16,
    pub current: u16,
    pub is_known: bool,
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct DeliveryView {
    pub item: u16,
    pub required: u32,
    pub current: u32,
    pub is_done: bool,
}

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct WeeklyWindow {
    /// Creatures of any race: how many are asked for and how many fell.
    pub any: (u16, u16),
    pub kills: Vec<KillView>,
    pub deliveries: Vec<DeliveryView>,
    pub difficulty: u8,
    pub hardest: u8,
    pub kill_experience: u32,
    pub delivery_experience: u32,
    pub kills_done: u8,
    pub deliveries_done: u8,
    /// Whether the difficulty is yet to be chosen.
    pub chooses: bool,
    /// In Unix time.
    pub ends_at: u32,
    pub expansion: bool,
    pub points: u32,
    pub soulseals: u32,
}

pub fn weekly_window(writer: &mut Writer, window: &WeeklyWindow) {
    writer.u8(BOARD).u8(1).u16(window.any.0).u16(window.any.1);
    let (count, kills) = few(&window.kills);
    writer.u8(count);
    for task in kills {
        writer.u16(task.race).u16(task.required).u16(task.current);
        writer.bool(task.is_known);
    }
    let (count, deliveries) = few(&window.deliveries);
    writer.u8(count);
    for (index, task) in (0..).zip(deliveries) {
        writer.u8(index).u32(task.item.into()).u32(task.required);
        writer.u32(task.current).bool(task.is_done);
    }
    writer.u8(window.difficulty);
    writer.u32(window.kill_experience);
    writer.u32(window.delivery_experience);
    writer.u8(window.kills_done).u8(window.deliveries_done);
    writer.bool(window.chooses).u8(window.hardest);
    writer.u32(window.ends_at).bool(window.expansion);
    writer.u32(window.points).u32(window.soulseals);
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum TaskGoods {
    Item(u16),
    /// By its look.
    Mount(u16),
    Outfit {
        look: u16,
        addon: u8,
    },
    /// One or two things for the house; zero for no second one.
    Kit(u16, u16),
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct TaskOfferView<'a> {
    pub name: &'a str,
    pub description: &'a str,
    pub goods: TaskGoods,
    pub price: u32,
    /// 0 to buy, 1 not sold now, 2 too expensive, 3 without the outfit it is
    /// for and 4 bought.
    pub state: u8,
}

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct TaskShopWindow<'a> {
    pub offers: Vec<TaskOfferView<'a>>,
    /// The number of the point for sale, its price and its state.
    pub promotion: (u16, u32, u8),
    pub elite_promotion: (u16, u32, u8),
    pub talisman: (u32, u8),
    pub rerolls: (u32, u8),
}

pub fn task_shop(writer: &mut Writer, window: &TaskShopWindow<'_>) {
    /// Those that are always there.
    const FIXED: u8 = 4;
    let count = u8::try_from(window.offers.len()).unwrap_or(u8::MAX);
    let count = count.min(u8::MAX - FIXED);
    writer.u8(BOARD).u8(2).u8(count + FIXED);
    for offer in window.offers.iter().take(count.into()) {
        let (kind, id) = match offer.goods {
            TaskGoods::Item(id) => (0, id),
            TaskGoods::Mount(look) => (1, look),
            TaskGoods::Outfit { look, .. } => (2, look),
            TaskGoods::Kit(first, _) => (3, first),
        };
        writer.u8(kind).text(offer.name).text(offer.description);
        writer.u32(id.into());
        match offer.goods {
            TaskGoods::Outfit { addon, .. } => writer.u8(addon),
            TaskGoods::Kit(_, second) => writer.u32(second.into()),
            _ => writer,
        };
        writer.u32(offer.price).u8(offer.state);
    }
    for (kind, (number, price, state)) in [(4, window.promotion), (5, window.elite_promotion)] {
        writer.u8(kind).u16(number).u32(price).u8(state);
    }
    for (kind, (price, state)) in [(6, window.talisman), (7, window.rerolls)] {
        writer.u8(kind).u32(price).u8(state);
    }
}

/// What the board is paid with.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct TaskFunds {
    pub task_points: u64,
    pub bounty_points: u32,
    pub elite_points: u32,
    pub soulseals: u32,
    pub rerolls: u8,
}

impl TaskFunds {
    /// What the client calls each of them when it asks.
    pub const NUMBERS: [u8; 5] = [0x32, 0x56, 0x57, 0x58, 0x5A];
}

pub fn task_funds(writer: &mut Writer, funds: &TaskFunds) {
    let [points, bounty, soulseals, rerolls, elite] = TaskFunds::NUMBERS;
    writer.u8(BALANCE).u8(points).u64(funds.task_points);
    for (number, amount) in [
        (bounty, funds.bounty_points),
        (soulseals, funds.soulseals),
        (rerolls, funds.rerolls.into()),
        (elite, funds.elite_points),
    ] {
        writer.u8(BALANCE).u8(number).u32(amount);
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum TaskPraise {
    Bounty(u16),
    Weekly(u16),
    AnyCreature,
}

pub fn task_done(writer: &mut Writer, done: TaskPraise) {
    writer.u8(GAME_EVENT);
    match done {
        TaskPraise::Bounty(race) => writer.u8(11).u16(race),
        TaskPraise::Weekly(race) => writer.u8(12).u16(race),
        TaskPraise::AnyCreature => writer.u8(1).u8(15),
    };
}

/// Asks who to fight in the soulpit, with the races already mastered.
pub fn pit_window(writer: &mut Writer, mastered: &[u16]) {
    let count = u16::try_from(mastered.len()).unwrap_or(u16::MAX);
    writer.u8(PIT).u16(count);
    for &race in mastered.iter().take(count.into()) {
        writer.u16(race);
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ClientMessage;

    fn bytes(write: impl FnOnce(&mut Writer)) -> Vec<u8> {
        let mut writer = Writer::default();
        write(&mut writer);
        writer.into_bytes()
    }

    #[test]
    fn requests_are_read_whole() {
        let read = |bytes: &[u8]| match ClientMessage::parse(bytes) {
            Ok(ClientMessage::Tasks(request)) => Some(request),
            _ => None,
        };
        assert_eq!(read(&[0x5F, 0]), Some(TaskRequest::OpenBounty));
        let choose = TaskRequest::ChooseBounty {
            difficulty: 3,
            elite: true,
        };
        assert_eq!(read(&[0x5F, 2, 3, 1]), Some(choose));
        assert_eq!(read(&[0x5F, 11, 1, 2]), Some(TaskRequest::Buy(0x0201)));
        let clear = TaskRequest::Clear {
            place: 1,
            liked: false,
        };
        assert_eq!(read(&[0x5F, 14, 1, 0]), Some(clear));
        let fill = TaskRequest::Fill {
            place: 1,
            race: 21,
            liked: true,
        };
        assert_eq!(read(&[0x5F, 15, 1, 0, 21, 0]), Some(fill));
        for wrong in [&[0x5F][..], &[0x5F, 17], &[0x5F, 5], &[0x5F, 15, 1, 0]] {
            assert_eq!(read(wrong), None);
        }
        let pit = ClientMessage::parse(&[0xBA, 21, 0]);
        assert_eq!(pit.unwrap(), ClientMessage::FightSoul(21));
    }

    #[test]
    fn the_bounty_window_has_the_exact_bytes() {
        let window = BountyWindow {
            tasks: vec![BountyView {
                race: 21,
                required: 50,
                current: 9,
                experience: 1_500,
                points: 3,
                stage: 1,
                kind: 2,
                elite: true,
                elite_points: 4,
                dust: 4,
                grown: true,
                is_known: false,
            }],
            rerolls: 2,
            reroll_limit: 10,
            reroll_state: 1,
            difficulty: 0,
            elite: true,
            upgrades: [(1, true, 17); 4],
            places: vec![(true, 5, 6)],
        };
        let mut expected = vec![0x5B, 0, 1, 0, 21, 0, 50, 0];
        expected.extend([0xDC, 5, 0, 0, 0xDC, 5, 0, 0, 3, 0, 9, 0]);
        expected.extend([1, 2, 1, 4, 0, 1, 0, 4, 0, 2, 1, 0, 1]);
        for _ in 0..4 {
            expected.extend([1, 0, 1, 17, 0]);
        }
        expected.extend([1, 1, 5, 0, 6, 0, 10]);
        assert_eq!(bytes(|to| bounty_window(to, &window)), expected);
    }

    #[test]
    fn the_weekly_window_has_the_exact_bytes() {
        let window = WeeklyWindow {
            any: (1_000, 2),
            kills: vec![KillView {
                race: 21,
                required: 10,
                current: 3,
                is_known: true,
            }],
            deliveries: vec![DeliveryView {
                item: 3031,
                required: 50,
                current: 7,
                is_done: false,
            }],
            difficulty: 1,
            hardest: 2,
            kill_experience: 5,
            delivery_experience: 6,
            kills_done: 1,
            deliveries_done: 0,
            chooses: false,
            ends_at: 9,
            expansion: true,
            points: 25,
            soulseals: 1,
        };
        let mut expected = vec![0x5B, 1, 0xE8, 3, 2, 0, 1, 21, 0, 10, 0, 3, 0, 1];
        expected.extend([1, 0, 0xD7, 0x0B, 0, 0, 50, 0, 0, 0, 7, 0, 0, 0, 0]);
        expected.extend([1, 5, 0, 0, 0, 6, 0, 0, 0, 1, 0, 0, 2, 9, 0, 0, 0, 1]);
        expected.extend([25, 0, 0, 0, 1, 0, 0, 0]);
        assert_eq!(bytes(|to| weekly_window(to, &window)), expected);
    }

    #[test]
    fn the_shop_has_the_exact_bytes() {
        let offer = |goods| TaskOfferView {
            name: "a",
            description: "",
            goods,
            price: 9,
            state: 2,
        };
        let window = TaskShopWindow {
            offers: vec![
                offer(TaskGoods::Item(3)),
                offer(TaskGoods::Outfit { look: 4, addon: 1 }),
                offer(TaskGoods::Kit(5, 6)),
            ],
            promotion: (1, 100, 0),
            elite_promotion: (2, 200, 2),
            talisman: (7, 4),
            rerolls: (8, 0),
        };
        let mut expected = vec![0x5B, 2, 7];
        expected.extend([0, 1, 0, b'a', 0, 0, 3, 0, 0, 0, 9, 0, 0, 0, 2]);
        expected.extend([2, 1, 0, b'a', 0, 0, 4, 0, 0, 0, 1, 9, 0, 0, 0, 2]);
        expected.extend([3, 1, 0, b'a', 0, 0, 5, 0, 0, 0, 6, 0, 0, 0, 9, 0, 0, 0, 2]);
        expected.extend([4, 1, 0, 100, 0, 0, 0, 0, 5, 2, 0, 200, 0, 0, 0, 2]);
        expected.extend([6, 7, 0, 0, 0, 4, 7, 8, 0, 0, 0, 0]);
        assert_eq!(bytes(|to| task_shop(to, &window)), expected);
    }

    #[test]
    fn what_goes_apart_has_the_exact_bytes() {
        let funds = TaskFunds {
            task_points: 1,
            bounty_points: 2,
            elite_points: 3,
            soulseals: 4,
            rerolls: 5,
        };
        let mut expected = vec![0xEE, 0x32, 1, 0, 0, 0, 0, 0, 0, 0];
        for (number, amount) in [(0x56, 2), (0x57, 4), (0x58, 5), (0x5A, 3)] {
            expected.extend([0xEE, number, amount, 0, 0, 0]);
        }
        assert_eq!(bytes(|to| task_funds(to, &funds)), expected);
        let done = |done| bytes(|to| task_done(to, done));
        assert_eq!(done(TaskPraise::Bounty(21)), [0x75, 11, 21, 0]);
        assert_eq!(done(TaskPraise::Weekly(21)), [0x75, 12, 21, 0]);
        assert_eq!(done(TaskPraise::AnyCreature), [0x75, 1, 15]);
        assert_eq!(bytes(|to| pit_window(to, &[7])), [0xBA, 1, 0, 7, 0]);
    }
}
