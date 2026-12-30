// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Texts of the windows that only OTClient has, for what the official game does
//! on its website, where there is no protocol to follow.
//!
//! Both ways a message is lines of fields with tabs between them, and the
//! first field says what it is about. In a field a backslash comes before what
//! would end it: `\n`, `\t` and `\\`.

use std::fmt::{Display, Write as _};

use crate::wire::Writer;

pub(crate) struct Fields<'a>(std::str::Split<'a, char>);

impl<'a> Fields<'a> {
    /// The verb of a request and the fields after it.
    pub fn of(text: &'a str) -> Option<(&'a str, Self)> {
        let mut fields = text.split('\t');
        let verb = fields.next()?;
        Some((verb, Self(fields)))
    }

    pub fn word(&mut self) -> Option<&'a str> {
        self.0.next()
    }

    /// Whether there are no more of them.
    pub fn end(&mut self) -> bool {
        self.0.next().is_none()
    }

    pub fn number<T: std::str::FromStr>(&mut self) -> Option<T> {
        self.0.next()?.parse().ok()
    }

    pub fn flag(&mut self) -> Option<bool> {
        match self.0.next()? {
            "0" => Some(false),
            "1" => Some(true),
            _ => None,
        }
    }

    pub fn text(&mut self) -> Option<Box<str>> {
        let mut text = String::new();
        let mut letters = self.0.next()?.chars();
        while let Some(letter) = letters.next() {
            text.push(match letter {
                '\\' => match letters.next()? {
                    'n' => '\n',
                    't' => '\t',
                    '\\' => '\\',
                    _ => return None,
                },
                _ => letter,
            });
        }
        Some(text.into())
    }
}

/// A message for the window, filled field by field.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct WindowAnswer(String);

impl WindowAnswer {
    /// With the word that says what it is.
    #[must_use]
    pub fn new(kind: &str) -> Self {
        Self(kind.to_owned())
    }

    /// Begins a line, with its first field.
    pub fn line(&mut self, field: impl Display) -> &mut Self {
        self.0.push('\n');
        self.write(field);
        self
    }

    pub fn field(&mut self, field: impl Display) -> &mut Self {
        self.0.push('\t');
        self.write(field);
        self
    }

    pub fn flag(&mut self, field: bool) -> &mut Self {
        self.field(u8::from(field))
    }

    fn write(&mut self, field: impl Display) {
        // Writing to a text does not fail.
        let _ = write!(Escaped(&mut self.0), "{field}");
    }
}

struct Escaped<'a>(&'a mut String);

impl std::fmt::Write for Escaped<'_> {
    fn write_str(&mut self, text: &str) -> std::fmt::Result {
        for letter in text.chars() {
            match letter {
                '\n' => self.0.push_str("\\n"),
                '\t' => self.0.push_str("\\t"),
                '\\' => self.0.push_str("\\\\"),
                _ => self.0.push(letter),
            }
        }
        Ok(())
    }
}

/// Writes an answer under the number of its window.
pub(crate) fn window_answer(writer: &mut Writer, number: u8, answer: &WindowAnswer) {
    crate::extended::extended(writer, number, &answer.0);
}
