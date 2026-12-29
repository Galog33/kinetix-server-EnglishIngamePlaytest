// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Puts on the map what its file does not have, before anyone is in the world.

use kinetix_core::{Attribute, Attributes, Position};
use kinetix_data::{
    items::Role,
    marks::{Mark, Marked, Marks, Text},
};

use crate::{ItemHandle, World};

impl World {
    /// Adds what the owner of the server wrote for the map, and tells what is
    /// not where it should be. What is out of the map is not looked at: a
    /// server may use a part of it.
    pub fn mark_map(&mut self, marks: &Marks) -> Vec<String> {
        let mut wrong = Vec::new();
        for (list, name) in [
            (&marks.actions, Attributes::ACTION_ID),
            (&marks.uniques, Attributes::UNIQUE_ID),
        ] {
            for mark in list {
                self.mark(mark, name, &mut wrong);
            }
        }
        for (type_id, places) in &marks.items {
            for &at in places {
                if self.stack(at).is_some() && self.first_of(at, *type_id).is_none() {
                    self.lay_new(*type_id, at, &mut wrong);
                }
            }
        }
        for text in marks.signs.iter().chain(&marks.books) {
            if self.stack(text.at).is_some() {
                let is_book = marks.books.iter().any(|book| std::ptr::eq(book, text));
                let item = self.written_on(text, is_book, &mut wrong);
                if let Some(item) = item {
                    let words = Attribute::Text(text.text.clone());
                    self.set_attribute(item, Attributes::TEXT, Some(words));
                }
            }
        }
        wrong
    }

    fn mark(&mut self, mark: &Mark, name: &str, wrong: &mut Vec<String>) {
        for &at in &mark.at {
            let Some(places) = self.marked(mark.on, at) else {
                continue;
            };
            if places.is_empty() {
                let what = match mark.on {
                    Marked::Door => "door".into(),
                    Marked::Item(type_id) => format!("item {type_id}"),
                    Marked::Place => "ground".into(),
                };
                wrong.push(format!("there is no {what} at {at} for {}", mark.id));
            }
            for index in places {
                if let Some(item) = self.handle_at(at, index) {
                    let id = Some(Attribute::Number(mark.id.into()));
                    self.set_attribute(item, name, id);
                }
            }
        }
    }

    /// Which things of a tile, from below, a mark is for. None without a tile.
    fn marked(&self, on: Marked, at: Position) -> Option<Vec<usize>> {
        let mut types = self.stack(at)?.map(|item| item.type_id()).enumerate();
        Some(match on {
            Marked::Item(wanted) => {
                let found = types.find(|&(_, type_id)| type_id == wanted);
                found.map(|(index, _)| index).into_iter().collect()
            }
            Marked::Door => {
                let is_door = |type_id| {
                    self.types
                        .get(type_id)
                        .is_some_and(|it| it.role == Role::Door)
                };
                let doors = types.filter(|&(_, type_id)| is_door(type_id));
                doors.map(|(index, _)| index).collect()
            }
            Marked::Place => {
                let tops = [self.top_item(at, true), self.top_item(at, false)];
                let ground = types.next().map(|(index, _)| index);
                let mut all: Vec<_> = tops.into_iter().chain([ground]).flatten().collect();
                all.sort_unstable();
                all.dedup();
                all
            }
        })
    }

    fn handle_at(&mut self, at: Position, index: usize) -> Option<ItemHandle> {
        let pointed = self.point_at(at, index)?;
        self.hold(&pointed)
    }

    fn first_of(&self, at: Position, type_id: u16) -> Option<usize> {
        self.stack(at)?.position(|item| item.type_id() == type_id)
    }

    fn lay_new(
        &mut self,
        type_id: u16,
        at: Position,
        wrong: &mut Vec<String>,
    ) -> Option<ItemHandle> {
        let item = self.create_item(type_id, 1)?;
        if self.lay_down(at, item).is_err() {
            wrong.push(format!("item {type_id} has no room at {at}"));
            return None;
        }
        Some(item)
    }

    fn written_on(
        &mut self,
        text: &Text,
        is_book: bool,
        wrong: &mut Vec<String>,
    ) -> Option<ItemHandle> {
        let (type_id, at) = (text.item, text.at);
        let Some(shelf) = text.inside else {
            if let Some(index) = self.first_of(at, type_id) {
                return self.handle_at(at, index);
            }
            if is_book {
                return self.lay_new(type_id, at, wrong);
            }
            wrong.push(format!("there is no sign {type_id} at {at}"));
            return None;
        };
        let shelf = self.first_of(at, shelf);
        let shelf = shelf.and_then(|index| self.handle_at(at, index));
        let contents = shelf.and_then(|it| self.item_of(it)?.contents());
        let Some(contents) = contents else {
            wrong.push(format!("there is nothing to put book {type_id} in at {at}"));
            return None;
        };
        let book = self.create_item(type_id, 1)?;
        if self.put_inside(contents, book).is_err() {
            wrong.push(format!("book {type_id} does not fit at {at}"));
            return None;
        }
        Some(book)
    }
}
