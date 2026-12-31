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
    for (more, pieces, bursas, expected) in [
        (0, 54, 0, "need 55 tentacle pieces"),
        (6, 5, 1, "Here is your bursa obscura"),
    ] {
        if more > 0 {
            game.check(&format!("me:hand({PIECE}, {more})"));
        }
        game.talk("hi");
        let offer = game.talk("bursa obscura").join(" ");
        assert!(offer.contains("55 tentacle pieces"), "{offer}");
        let said = game.talk("yes").join(" ");
        let has = (game.carried(PIECE), game.carried(BURSA));
        assert_eq!(has, (pieces, bursas), "{name}: {said}");
        assert!(said.contains(expected), "{name}: {said}");
        game.talk("bye");
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn bursa_sent_to_store_inbox_is_reported() {
    const PIECE: u16 = 11_666;
    const BURSA: u16 = 49_160;
    let mut game = strong();
    game.world.borrow_mut().equip(game.player, Vec::new());
    game.check(&format!("me:hand({PIECE}, 55)"));
    game.old("me:setCapacity(0)");
    game.hears(
        "Malunga",
        &["bursa obscura", "yes"],
        "delivered to your store inbox",
    );
    assert_eq!(game.carried(PIECE), 0);
    assert_eq!(game.carried(BURSA), 0);
    let world = game.world.borrow();
    let inbox = world
        .worn_handle(game.player, kinetix_game::slot::STORE_INBOX)
        .unwrap();
    let inside = world.item_of(inbox).unwrap().contents().unwrap();
    assert!(
        world
            .container(inside)
            .unwrap()
            .items()
            .any(|item| item.type_id() == BURSA)
    );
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
