// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Demon Oak: one at a time, ten blows to each part, and the way out.

use super::*;

const Q: &str = "local Q = 'U8_2.TheDemonOak.' ";
const AXE: u16 = 919;

#[test]
#[ignore = "needs the content and the map"]
fn the_oak_falls_after_ten_blows_to_each_part() {
    let mut game = start();
    stand(&mut game, 45);
    let (complaints, _guard) = Complaints::listen();
    game.fight(&format!(
        "{Q} for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end
        me:teleport(at(32716, 32344, 7)) assert(me:position() == at(32716, 32340, 7))
        assert(me:give(9388, 1)) me:teleport(at(32716, 32344, 7))
        assert(me:position() == at(32716, 32347, 7)) assert(me:quest(Q .. 'Progress') == 1 and me:carries(9388) == 0)
        assert(team[2]:give(9388, 1)) team[2]:teleport(at(32716, 32344, 7))
        assert(team[2]:position() == at(32716, 32340, 7) and team[2]:carries(9388) == 1, 'only one may be there')"
    ));
    let count = "(function() local all = 0
        for _, one in ipairs(world.around(at(32716, 32351, 7), 12)) do if not one:is_player() then all = all + 1 end end
        return all end)()";
    let parts: [(u16, Position); 4] = [
        (914, Position::new(32_716, 32_350, 7)),
        (915, Position::new(32_715, 32_351, 7)),
        (916, Position::new(32_717, 32_351, 7)),
        (917, Position::new(32_716, 32_351, 7)),
    ];
    let mut blows = 0;
    for (kind, near) in parts {
        let place = (-3..=3)
            .flat_map(|dx| (-3..=3).map(move |dy| (dx, dy)))
            .filter_map(|(dx, dy)| near.offset(dx, dy, 0))
            .find(|&it| game.types_at(it).contains(&kind));
        let place = place.unwrap_or_else(|| panic!("no part {kind}"));
        game.stand_beside(place);
        for blow in 1..=10 {
            game.fight("me:set_health(me:max_health())");
            game.work_on(AXE, place, kind);
            blows += 1;
            game.fight("assert(me:health() <= me:max_health() - 250, me:health())");
            if blow == 5 || blow == 10 {
                assert!(game.number(count) > 0, "blow {blow} to {kind}");
            }
            if blows < 40 {
                game.fight("for _, one in ipairs(world.around(at(32716, 32351, 7), 12)) do if not one:is_player() then one:vanish() end end");
            }
        }
    }
    game.fight("only('Demon') me:teleport(at(32716, 32346, 7))");
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'AxeBlowsFace') == 10 and me:quest(Q .. 'Done') == 0)"
    ));
    game.pull(Position::new(32_716, 32_345, 7));
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'Done') == 0) only('Demon'):vanish()"
    ));
    game.pull(Position::new(32_716, 32_345, 7));
    game.fight(&format!(
        "{Q} assert(me:position() == at(32716, 32340, 7)) assert(me:quest(Q .. 'Done') == 1)
        me:teleport(at(32716, 32344, 7)) assert(me:position() == at(32716, 32340, 7))
        me:teleport(at(32710, 32399, 7))"
    ));
    game.pull(Position::new(32_710, 32_398, 7));
    game.fight(&format!(
        "{Q} assert(me:position().z == 7) me:set_quest(Q .. 'Done', 2)"
    ));
    game.pull(Position::new(32_710, 32_398, 7));
    game.fight("assert(me:position() == at(32714, 32398, 8)) me:teleport(at(32713, 32394, 8))");
    game.pull(Position::new(32_712, 32_393, 8));
    game.pull(Position::new(32_714, 32_393, 8));
    game.fight(&format!("{Q} assert(me:carries(8077) == 1 and me:carries(14768) == 0 and me:quest(Q .. 'Done') == 3)"));
    quiet(&complaints);
}
