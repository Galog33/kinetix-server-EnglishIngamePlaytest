// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Things given to NPCs for others.

use super::classics::strong;

#[test]
#[ignore = "needs the content and the map"]
fn tentacle_pieces_become_a_bursa_obscura() {
    const PIECE: u16 = 11_666;
    const BURSA: u16 = 49_160;
    // The Dread Guardian, who comes with a world change, trades the same.
    let name = "Malunga";
    let mut game = strong();
    game.check(&format!("me:hand({PIECE}, 54)"));
    let npc = game.npc(name);
    game.visit(npc);
    for (more, pieces, bursas) in [(0, 54, 0), (6, 5, 1)] {
        if more > 0 {
            game.check(&format!("me:hand({PIECE}, {more})"));
        }
        game.talk("hi");
        game.talk("bursa obscura");
        let said = game.talk("yes").join(" ");
        let has = (game.carried(PIECE), game.carried(BURSA));
        assert_eq!(has, (pieces, bursas), "{name}: {said}");
        game.talk("bye");
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn cledwyn_charges_an_amulet_for_five_tokens() {
    const TOKEN: u16 = 22_516;
    let mut game = strong();
    game.check(&format!("me:hand({TOKEN}, 9) me:hand(54510, 1)"));
    let npc = game.npc("Cledwyn");
    game.visit(npc);
    for (tokens, charged) in [(4, 1), (4, 1)] {
        game.talk("hi");
        game.talk("enchant");
        game.talk("flamingo amulet of valor");
        let said = game.talk("yes").join(" ");
        assert_eq!(game.carried(TOKEN), tokens, "{said}");
        // It goes to the neck when that is free, and is another type there.
        let has = game.carried(53_197) + game.carried(53_198);
        assert_eq!((game.carried(54_510), has), (0, charged));
        game.talk("bye");
    }
}
