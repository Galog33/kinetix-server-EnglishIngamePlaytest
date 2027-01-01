// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The rules of the task board, as the files of its folder tell.

use serde::Deserialize;

const MAIN: &str = "task-board.toml";
const DELIVERIES: &str = "deliveries.toml";
const SHOP: &str = "shop.toml";

/// Least and most of something.
pub type Range = (u16, u16);

#[derive(Clone, Debug, Default, PartialEq)]
pub struct TaskRules {
    pub enabled: bool,
    pub bounty: BountyRules,
    pub elite: EliteRules,
    pub talisman: TalismanRules,
    pub weekly: WeeklyRules,
    /// From the easiest to the hardest, as the client numbers them.
    pub difficulties: [Difficulty; 4],
    pub deliveries: Vec<Delivery>,
    pub offers: Vec<TaskOffer>,
}

#[derive(Clone, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct BountyRules {
    /// Chances in a hundred of a silver and of a golden task, at first and at
    /// most. A platinum one has none at first.
    pub silver_chance: (u8, u8),
    pub gold_chance: (u8, u8),
    pub platinum_chance: u8,
    /// How many times a creature is passed over until its chances are the
    /// highest.
    pub steps: u8,
    /// Reroll tokens a player may have, and after buying the higher limit.
    pub reroll_tokens: (u8, u8),
    /// How much likelier a preferred creature is.
    pub preferred_weight: u16,
    pub clear_price: u32,
    /// What the second place for creatures costs; each one after it costs
    /// this much more.
    pub place_price: u32,
}

#[derive(Clone, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct EliteRules {
    /// In a hundred.
    pub hits_harder: u32,
    pub hurts_less: u32,
    pub experience_times: u32,
    /// Prices in elite bounty points.
    pub talisman_price: u32,
    pub reroll_limit_price: u32,
}

#[derive(Clone, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct TalismanRules {
    pub item: u16,
    /// In a hundred, for each attack.
    pub damage_chance: u32,
    pub life_leech_chance: u32,
    /// In bounty points: that of the first level and what each one adds.
    pub price: (u16, u16),
    pub levels: u16,
}

#[derive(Clone, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct WeeklyRules {
    /// Creatures of any kind to defeat: this many for the first difficulty,
    /// twice that for the second and so on.
    pub any_creature: u16,
    /// How many tasks there are, and with the expansion.
    pub kill_tasks: (u8, u8),
    pub delivery_tasks: (u8, u8),
    /// Hunting task points of each delivery.
    pub delivery_points: u32,
    pub soulseals: u32,
    /// From how many finished tasks on the points of the week are worth how
    /// many times more, in rising order.
    pub multipliers: Vec<(u8, u32)>,
}

#[derive(Clone, Debug, Default, PartialEq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct Difficulty {
    pub name: Box<str>,
    /// From which level on it may be chosen.
    pub level: u32,
    /// Creatures it asks for, by the stars they have in the bestiary.
    pub stars: (u8, u8),
    pub kills: Range,
    pub bounty_points: u16,
    pub elite_points: u16,
    /// Experience of each kill a bounty task asks for.
    pub experience: f64,
    pub weekly_kills: Range,
    /// Hunting task points of each weekly kill task.
    pub weekly_points: u32,
    /// The most experience a weekly kill task gives; zero for no limit.
    pub weekly_experience: u32,
}

/// Something the weekly deliveries may ask for.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Delivery {
    pub item: u16,
    pub amount: Range,
}

/// What hunting task points buy.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct TaskOffer {
    pub name: Box<str>,
    pub description: Box<str>,
    pub price: u32,
    pub prize: TaskPrize,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum TaskPrize {
    Item(u16),
    /// One or two things for the house, each in a kit.
    Kit(u16, Option<u16>),
    /// By the number of the mount.
    Mount(u16),
    /// The look of each sex, and which addon: none for the outfit itself.
    Outfit {
        male: u16,
        female: u16,
        addon: u8,
    },
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawMain {
    enabled: bool,
    bounty: BountyRules,
    elite: EliteRules,
    talisman: TalismanRules,
    weekly: WeeklyRules,
    difficulty: Vec<Difficulty>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawDeliveries {
    #[serde(default, rename = "group")]
    groups: Vec<RawGroup>,
}

/// Items asked for in the same amount.
#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawGroup {
    amount: Range,
    items: Vec<u16>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawShop {
    #[serde(default, rename = "offer")]
    offers: Vec<RawOffer>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawOffer {
    name: Box<str>,
    #[serde(default)]
    description: Box<str>,
    price: u32,
    item: Option<u16>,
    kit: Option<Vec<u16>>,
    mount: Option<u16>,
    outfit: Option<(u16, u16)>,
    #[serde(default)]
    addon: u8,
}

impl RawOffer {
    fn prize(&self) -> Result<TaskPrize, &'static str> {
        const ONE: &str = "it needs one of 'item', 'kit', 'mount' or 'outfit'";
        if self.addon > 2 || (self.addon > 0 && self.outfit.is_none()) {
            return Err("'addon' is 1 or 2, for an 'outfit'");
        }
        Ok(match (self.item, &self.kit, self.mount, self.outfit) {
            (Some(item), None, None, None) => TaskPrize::Item(item),
            (None, Some(kit), None, None) => match kit[..] {
                [one] => TaskPrize::Kit(one, None),
                [one, other] => TaskPrize::Kit(one, Some(other)),
                _ => return Err("'kit' has one or two items"),
            },
            (None, None, Some(mount), None) => TaskPrize::Mount(mount),
            (None, None, None, Some((male, female))) => TaskPrize::Outfit {
                male,
                female,
                addon: self.addon,
            },
            _ => return Err(ONE),
        })
    }
}

fn parse<T: for<'a> Deserialize<'a>>(name: &str, text: &str) -> Result<T, String> {
    toml::from_str(text).map_err(|error| format!("{name}: {error}"))
}

impl TaskRules {
    /// Reads the files of the task board, which `file` gives by their names.
    ///
    /// # Errors
    /// Tells the file and what is wrong with it.
    pub fn read(mut file: impl FnMut(&str) -> Result<String, String>) -> Result<Self, String> {
        // The client counts the offers in one byte, and four are always there.
        const MOST_OFFERS: usize = 250;
        const MOST_TASKS: u8 = 20;
        let main: RawMain = parse(MAIN, &file(MAIN)?)?;
        let deliveries: RawDeliveries = parse(DELIVERIES, &file(DELIVERIES)?)?;
        let shop: RawShop = parse(SHOP, &file(SHOP)?)?;
        let wrong = |reason: String| Err(format!("{MAIN}: {reason}"));
        let Ok(difficulties) = <[Difficulty; 4]>::try_from(main.difficulty) else {
            return wrong("there must be four of [[difficulty]], as in the client".into());
        };
        for it in &difficulties {
            let ranges = [it.kills, it.weekly_kills];
            if ranges
                .iter()
                .any(|&(least, most)| least == 0 || least > most)
            {
                return wrong(format!(
                    "{:?}: amounts are written as [least, most], from 1 on",
                    it.name
                ));
            }
            if it.stars.0 > it.stars.1 {
                return wrong(format!("{:?}: 'stars' is [least, most]", it.name));
            }
            if !(it.experience.is_finite() && it.experience >= 0.0) {
                return wrong(format!("{:?}: 'experience' is below zero", it.name));
            }
        }
        if !difficulties.is_sorted_by_key(|it| it.level) || difficulties[0].level > 1 {
            return wrong("levels must rise from 1, one difficulty after the other".into());
        }
        let weekly = &main.weekly;
        for (name, (usual, more)) in [
            ("kill_tasks", weekly.kill_tasks),
            ("delivery_tasks", weekly.delivery_tasks),
        ] {
            if usual > more || more > MOST_TASKS {
                return wrong(format!(
                    "'{name}' is [usual, with the expansion], up to {MOST_TASKS}"
                ));
            }
        }
        if !weekly.multipliers.is_sorted_by_key(|it| it.0) {
            return wrong("'multipliers' go from fewer tasks to more".into());
        }
        let bounty = &main.bounty;
        let chances = [
            bounty.silver_chance,
            bounty.gold_chance,
            (0, bounty.platinum_chance),
        ];
        if chances
            .iter()
            .any(|&(first, most)| first > most || most > 100)
        {
            return wrong("chances are [first, most], in a hundred".into());
        }
        if bounty.steps == 0 || bounty.preferred_weight == 0 || main.elite.experience_times == 0 {
            return wrong(
                "'steps', 'preferred_weight' and 'experience_times' are at least 1".into(),
            );
        }
        if main.elite.hurts_less > 100 {
            return wrong("'hurts_less' is up to 100".into());
        }
        let mut offers = Vec::new();
        for offer in shop.offers {
            let prize = offer.prize();
            let prize = prize.map_err(|reason| format!("{SHOP}: {:?}: {reason}", offer.name))?;
            offers.push(TaskOffer {
                name: offer.name,
                description: offer.description,
                price: offer.price,
                prize,
            });
        }
        if offers.len() > MOST_OFFERS {
            return Err(format!("{SHOP}: there is room for {MOST_OFFERS} offers"));
        }
        let mut asked: Vec<Delivery> = Vec::new();
        for RawGroup { amount, items } in deliveries.groups {
            if amount.0 == 0 || amount.0 > amount.1 {
                return Err(format!(
                    "{DELIVERIES}: {amount:?}: 'amount' is [least, most], from 1 on"
                ));
            }
            for item in items {
                if asked.iter().any(|it| it.item == item) {
                    return Err(format!("{DELIVERIES}: item {item} is there twice"));
                }
                asked.push(Delivery { item, amount });
            }
        }
        Ok(Self {
            enabled: main.enabled,
            bounty: main.bounty,
            elite: main.elite,
            talisman: main.talisman,
            weekly: main.weekly,
            difficulties,
            deliveries: asked,
            offers,
        })
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::protobuf::Fields;

    const RULES: &str = include_str!("../../../data/systems/task-board/task-board.toml");

    fn read(main: &str, deliveries: &str, shop: &str) -> Result<TaskRules, String> {
        TaskRules::read(|name| {
            Ok(match name {
                MAIN => main.to_owned(),
                DELIVERIES => deliveries.to_owned(),
                _ => shop.to_owned(),
            })
        })
    }

    #[test]
    fn the_files_say_what_the_board_does() -> Result<(), String> {
        let rules = read(
            RULES,
            "[[group]]\namount = [1, 3]\nitems = [10, 11]",
            "[[offer]]\nname = \"A\"\nprice = 5\noutfit = [1, 2]\naddon = 2\n[[offer]]\nname = \"B\"\nprice = 6\nkit = [7, 8]",
        )?;
        assert_eq!(rules.difficulties[3].level, 400);
        assert_eq!(
            (rules.deliveries[1].item, rules.deliveries[1].amount),
            (11, (1, 3))
        );
        assert_eq!(rules.offers[1].prize, TaskPrize::Kit(7, Some(8)));
        Ok(())
    }

    /// The client marks what the weekly deliveries may ask for.
    #[test]
    #[ignore = "needs the content"]
    fn the_deliveries_are_those_of_the_client() -> Result<(), String> {
        const OBJECT: u64 = 1;
        const DELIVERY: u64 = 65;
        let data = concat!(env!("CARGO_MANIFEST_DIR"), "/../../data");
        let told = |error: &dyn std::fmt::Display| error.to_string();
        let file = std::fs::read(format!("{data}/items/appearances.dat"));
        let file = file.map_err(|it| told(&it))?;
        let mut marked = Vec::new();
        for field in Fields::new(&file) {
            let (OBJECT, object) = field.map_err(|it| told(&it))? else {
                continue;
            };
            let mut id = 0;
            for field in object.message().map_err(|it| told(&it))? {
                match field.map_err(|it| told(&it))? {
                    (1, number) => id = number.number().map_err(|it| told(&it))?,
                    (3, flags) => {
                        for flag in flags.message().map_err(|it| told(&it))? {
                            if let (DELIVERY, _) = flag.map_err(|it| told(&it))? {
                                marked.push(id);
                            }
                        }
                    }
                    _ => {}
                }
            }
        }
        let folder = format!("{data}/systems/task-board");
        let rules = TaskRules::read(|name| {
            std::fs::read_to_string(format!("{folder}/{name}")).map_err(|it| told(&it))
        })?;
        let mut asked: Vec<_> = rules.deliveries.iter().map(|it| it.item.into()).collect();
        asked.sort_unstable();
        marked.sort_unstable();
        assert_eq!((asked.len(), asked), (504, marked));
        Ok(())
    }

    #[test]
    fn mistakes_are_told_with_their_file() {
        let shop = "[[offer]]\nname = \"A\"\nprice = 5\n";
        for (main, deliveries, shop, told) in [
            (RULES, "", shop, "shop.toml: \"A\": it needs one"),
            (
                RULES,
                "[[group]]\namount = [1, 1]\nitems = [3, 3]",
                "",
                "item 3 is there twice",
            ),
            (
                RULES,
                "[[group]]\namount = [4, 1]\nitems = [3]",
                "",
                "'amount'",
            ),
            (
                &*RULES.replace("steps = 15", "steps = 0"),
                "",
                "",
                "'steps'",
            ),
            (
                &*RULES.replace("steps", "stops"),
                "",
                "",
                "task-board.toml: ",
            ),
        ] {
            let problem = read(main, deliveries, shop).err().unwrap_or_default();
            assert!(problem.contains(told), "{problem}");
        }
    }
}
