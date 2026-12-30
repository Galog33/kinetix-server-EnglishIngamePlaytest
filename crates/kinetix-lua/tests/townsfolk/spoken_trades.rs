// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What NPCs trade only with who names the thing, without a window.

use super::{classics::strong, *};

const LETTER: u16 = 3505;

impl Game {
    fn has_gold(&self, amount: u64) {
        self.old(&format!(
            "local has = me:getMoney() + me:getBankBalance() assert(has == {amount}, has)"
        ));
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn some_goods_are_traded_by_their_names() {
    const PLATE: u16 = 3366;
    const CASK: u16 = 8774;
    let mut game = strong();
    game.gold(0);

    let plate = ["magic plate armor", "yes"];
    game.hears("Sam", &plate, "do not have one");
    game.bring(PLATE, 1);
    game.hears("Sam", &["magic plate armor", "no"], "next time");
    game.hears("Sam", &plate, "your money");
    assert_eq!(game.carries(PLATE), 0);
    game.has_gold(6_400);

    let cask = ["cask of brown ale", "yes"];
    game.hears("Boozer", &cask, "Here you are");
    assert_eq!(game.carries(CASK), 1);
    game.has_gold(3_400);
    game.hears("Boozer", &["cask of brown ale"], "already sold");

    let pedestal = "crystal pedestal";
    game.hears("Telas", &[pedestal], "do not have any");
    for type_id in [9_063, 9_064, 9_066] {
        game.bring(type_id, 1);
    }
    game.hears("Telas", &[pedestal], "3 crystal pedestals for 1500");
    game.hears("Telas", &[pedestal, "yes"], "your money");
    game.has_gold(4_900);

    game.hears("Penny", &["letter"], "Here you are");
    assert_eq!(game.carries(LETTER), 1);
}

#[test]
#[ignore = "needs the content and the map"]
fn explorers_trade_with_their_members() {
    const ATLAS: u16 = 6108;
    const BROOCH: u16 = 4871;
    const HAMMER: u16 = 3208;
    const SOCIETY: &str = "U7_6.ExplorerSociety";
    for name in ["Angus", "Mortimer"] {
        let mut game = strong();
        game.gold(1_000);
        game.hears(name, &["atlas"], "higher rank");
        game.check(&format!("me:set_quest('{SOCIETY}.QuestLine', 35)"));
        game.hears(name, &["atlas", "yes"], "Here you are");
        assert_eq!(game.carries(ATLAS), 1);
        game.has_gold(850);
        game.hears(name, &["crown backpack"], "higher rank");
        game.hears(name, &["orichalcum pearl", "yes"], "Here you are");
        game.has_gold(770);

        game.bring(BROOCH, 2);
        for left in [1, 0] {
            game.hears(name, &["explorer brooch", "yes"], "reward");
            assert_eq!(game.carries(BROOCH), left);
        }
        game.has_gold(870);

        // The hammer is wanted once, from who found it.
        game.bring(HAMMER, 1);
        game.check(&format!(
            "me:set_quest('{SOCIETY}.GiantSmithHammer.Hammer', 1)"
        ));
        game.hears(name, &["giant smithhammer", "yes"], "Marvellous");
        assert_eq!(game.carries(HAMMER), 0);
        game.has_gold(1_120);
        assert_eq!(game.ask(name, &["giant smithhammer"]), "");
    }
}
