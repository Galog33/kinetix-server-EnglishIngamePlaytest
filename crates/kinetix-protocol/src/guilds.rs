// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The window about guilds, which only OTClient has: on the website, where
//! guilds are run in the official game, there is no protocol to follow.
//!
//! Both ways a message is lines of fields with tabs between them, and the
//! first field says what it is about. In a field a backslash comes before what
//! would end it: `\n`, `\t` and `\\`.

use std::fmt::{Display, Write as _};

use kinetix_core::{EventPlan, GoalKind, GuildDeed, RankGoal, WarTerms};

use crate::wire::Writer;

/// The number under which these texts travel.
pub(crate) const GUILDS: u8 = 233;

/// How the members of a guild are listed.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum MemberOrder {
    Rank,
    Name,
    Level,
    Vocation,
    /// Who is in the world comes first.
    Presence,
}

/// What the window asks for.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum GuildRequest {
    /// It opened: from now on it hears of what changes.
    Open,
    Close,
    /// Where the player stands.
    Own,
    List {
        page: u32,
        /// Only those that take applications.
        is_open: bool,
        search: Box<str>,
    },
    Page(u32),
    Members {
        guild: u32,
        page: u32,
        order: MemberOrder,
        search: Box<str>,
    },
    Invitations(u32),
    Applications(u32),
    News(u32),
    Wars(u32),
    PastWars {
        guild: u32,
        page: u32,
    },
    /// What the own guild announced.
    Events(u32),
    /// What all guilds announced for everyone.
    PublicEvents(u32),
    /// The only deed about someone who may be known to the database alone.
    Invite(Box<str>),
    Deed(GuildDeed),
}

impl GuildRequest {
    /// Nothing, if it is not written as the window does.
    pub(crate) fn read(text: &str) -> Option<Self> {
        let mut fields = text.split('\t');
        let verb = fields.next()?;
        let mut fields = Fields(fields);
        let request = Self::read_fields(verb, &mut fields)?;
        fields.0.next().is_none().then_some(request)
    }

    fn read_fields(verb: &str, fields: &mut Fields<'_>) -> Option<Self> {
        Some(match verb {
            "open" => Self::Open,
            "close" => Self::Close,
            "own" => Self::Own,
            "list" => Self::List {
                page: fields.number()?,
                is_open: fields.flag()?,
                search: fields.text()?,
            },
            "page" => Self::Page(fields.number()?),
            "members" => Self::Members {
                guild: fields.number()?,
                page: fields.number()?,
                order: match fields.0.next()? {
                    "rank" => MemberOrder::Rank,
                    "name" => MemberOrder::Name,
                    "level" => MemberOrder::Level,
                    "vocation" => MemberOrder::Vocation,
                    "presence" => MemberOrder::Presence,
                    _ => return None,
                },
                search: fields.text()?,
            },
            "invitations" => Self::Invitations(fields.number()?),
            "applications" => Self::Applications(fields.number()?),
            "news" => Self::News(fields.number()?),
            "wars" => Self::Wars(fields.number()?),
            "past-wars" => Self::PastWars {
                guild: fields.number()?,
                page: fields.number()?,
            },
            "events" => Self::Events(fields.number()?),
            "public-events" => Self::PublicEvents(fields.number()?),
            "invite" => Self::Invite(fields.text()?),
            _ => Self::Deed(read_deed(verb, fields)?),
        })
    }

    /// The word the window asked with, by which it knows the answer.
    #[must_use]
    pub fn verb(&self) -> &'static str {
        match self {
            Self::Open => "open",
            Self::Close => "close",
            Self::Own => "own",
            Self::List { .. } => "list",
            Self::Page(_) => "page",
            Self::Members { .. } => "members",
            Self::Invitations(_) => "invitations",
            Self::Applications(_) => "applications",
            Self::News(_) => "news",
            Self::Wars(_) => "wars",
            Self::PastWars { .. } => "past-wars",
            Self::Events(_) => "events",
            Self::PublicEvents(_) => "public-events",
            Self::Invite(_) => "invite",
            Self::Deed(deed) => verb_of(deed),
        }
    }
}

fn read_deed(verb: &str, fields: &mut Fields<'_>) -> Option<GuildDeed> {
    use GuildDeed as Deed;
    Some(match verb {
        "found" => Deed::Found {
            name: fields.text()?,
            motto: fields.text()?,
            description: fields.text()?,
            emblem: fields.number()?,
        },
        "uninvite" => Deed::Uninvite(fields.number()?),
        "join" => Deed::Join(fields.number()?),
        "decline" => Deed::Decline(fields.number()?),
        "apply" => Deed::Apply {
            guild: fields.number()?,
            message: fields.text()?,
        },
        "unapply" => Deed::Unapply(fields.number()?),
        "answer" => Deed::Answer {
            character: fields.number()?,
            accepts: fields.flag()?,
        },
        "give-rank" => Deed::GiveRank {
            character: fields.number()?,
            rank: fields.number()?,
        },
        "give-title" => Deed::GiveTitle {
            character: fields.number()?,
            title: fields.text()?,
        },
        "exclude" => Deed::Exclude(fields.number()?),
        "leave" => Deed::Leave,
        "add-rank" => Deed::AddRank(fields.text()?),
        "rename-rank" => Deed::RenameRank {
            rank: fields.number()?,
            name: fields.text()?,
        },
        "move-rank" => Deed::MoveRank {
            rank: fields.number()?,
            place: fields.number()?,
        },
        "remove-rank" => Deed::RemoveRank(fields.number()?),
        "rank-goal" => Deed::SetRankGoal {
            rank: fields.number()?,
            goal: fields.goal()?,
        },
        "announce" => Deed::Announce(fields.event()?),
        "change-event" => Deed::ChangeEvent {
            event: fields.number()?,
            plan: fields.event()?,
        },
        "cancel-event" => Deed::CancelEvent(fields.number()?),
        "deposit" => Deed::Deposit(fields.number()?),
        "withdraw" => Deed::Withdraw(fields.number()?),
        "motto" => Deed::Motto(fields.text()?),
        "describe" => Deed::Describe(fields.text()?),
        "emblem" => Deed::Emblem(fields.number()?),
        "take-applications" => Deed::TakeApplications(fields.flag()?),
        "pass-leadership" => Deed::PassLeadership {
            character: fields.number()?,
            name: fields.text()?,
        },
        "disband" => Deed::Disband(fields.text()?),
        "vote" => Deed::Vote(fields.number()?),
        "declare-war" => Deed::DeclareWar {
            enemy: fields.text()?,
            terms: fields.terms()?,
        },
        "change-terms" => Deed::ChangeTerms {
            war: fields.number()?,
            terms: fields.terms()?,
        },
        "accept-war" => Deed::AcceptWar(fields.number()?),
        "refuse-war" => Deed::RefuseWar(fields.number()?),
        "cancel-war" => Deed::CancelWar(fields.number()?),
        "surrender" => Deed::Surrender {
            war: fields.number()?,
            name: fields.text()?,
        },
        _ => return None,
    })
}

fn verb_of(deed: &GuildDeed) -> &'static str {
    match deed {
        GuildDeed::Found { .. } => "found",
        GuildDeed::Uninvite(_) => "uninvite",
        GuildDeed::Join(_) => "join",
        GuildDeed::Decline(_) => "decline",
        GuildDeed::Apply { .. } => "apply",
        GuildDeed::Unapply(_) => "unapply",
        GuildDeed::Answer { .. } => "answer",
        GuildDeed::GiveRank { .. } => "give-rank",
        GuildDeed::GiveTitle { .. } => "give-title",
        GuildDeed::Exclude(_) => "exclude",
        GuildDeed::Leave => "leave",
        GuildDeed::AddRank(_) => "add-rank",
        GuildDeed::RenameRank { .. } => "rename-rank",
        GuildDeed::MoveRank { .. } => "move-rank",
        GuildDeed::RemoveRank(_) => "remove-rank",
        GuildDeed::SetRankGoal { .. } => "rank-goal",
        GuildDeed::Announce(_) => "announce",
        GuildDeed::ChangeEvent { .. } => "change-event",
        GuildDeed::CancelEvent(_) => "cancel-event",
        GuildDeed::Deposit(_) => "deposit",
        GuildDeed::Withdraw(_) => "withdraw",
        GuildDeed::Motto(_) => "motto",
        GuildDeed::Describe(_) => "describe",
        GuildDeed::Emblem(_) => "emblem",
        GuildDeed::TakeApplications(_) => "take-applications",
        GuildDeed::PassLeadership { .. } => "pass-leadership",
        GuildDeed::Disband(_) => "disband",
        GuildDeed::Vote(_) => "vote",
        GuildDeed::DeclareWar { .. } => "declare-war",
        GuildDeed::ChangeTerms { .. } => "change-terms",
        GuildDeed::AcceptWar(_) => "accept-war",
        GuildDeed::RefuseWar(_) => "refuse-war",
        GuildDeed::CancelWar(_) => "cancel-war",
        GuildDeed::Surrender { .. } => "surrender",
    }
}

struct Fields<'a>(std::str::Split<'a, char>);

impl Fields<'_> {
    fn number<T: std::str::FromStr>(&mut self) -> Option<T> {
        self.0.next()?.parse().ok()
    }

    fn flag(&mut self) -> Option<bool> {
        match self.0.next()? {
            "0" => Some(false),
            "1" => Some(true),
            _ => None,
        }
    }

    fn text(&mut self) -> Option<Box<str>> {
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

    /// Its kind and amount, or a zero in the place of the kind for none.
    #[expect(clippy::option_option, reason = "no goal is not a mistake")]
    fn goal(&mut self) -> Option<Option<RankGoal>> {
        let (kind, amount) = (self.number()?, self.number()?);
        if kind == 0 {
            return Some(None);
        }
        let kind = GoalKind::from_number(kind)?;
        Some(Some(RankGoal { kind, amount }))
    }

    fn event(&mut self) -> Option<EventPlan> {
        Some(EventPlan {
            starts_at: self.number()?,
            is_public: self.flag()?,
            title: self.text()?,
            text: self.text()?,
        })
    }

    fn terms(&mut self) -> Option<WarTerms> {
        Some(WarTerms {
            days: self.number()?,
            kill_limit: self.number()?,
            fees: [self.number()?, self.number()?],
            comment: self.text()?,
        })
    }
}

/// A message for the window, filled field by field.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct GuildAnswer(String);

impl GuildAnswer {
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

pub fn guild_answer(writer: &mut Writer, answer: &GuildAnswer) {
    crate::extended::extended(writer, GUILDS, &answer.0);
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{ClientMessage, ExtendedRequest};

    fn asked(text: &str) -> Option<GuildRequest> {
        let length = u16::try_from(text.len()).unwrap().to_le_bytes();
        let bytes = [&[0x32, 233], &length[..], text.as_bytes()].concat();
        match ClientMessage::parse(&bytes).unwrap() {
            ClientMessage::Extended(ExtendedRequest::Guild(request)) => Some(*request),
            ClientMessage::Extended(ExtendedRequest::Unknown(233)) => None,
            other => panic!("{other:?}"),
        }
    }

    #[test]
    fn everything_the_window_asks_for_is_understood() {
        for text in [
            "open",
            "close",
            "own",
            "list\t0\t1\tred",
            "page\t7",
            "members\t7\t2\tlevel\t",
            "invitations\t0",
            "applications\t0",
            "news\t3",
            "wars\t7",
            "past-wars\t7\t1",
            "invite\tAna",
            "found\tRed Rose\tHail\tWe hunt\t16777216",
            "uninvite\t5",
            "join\t7",
            "decline\t7",
            "apply\t7\tHi",
            "unapply\t7",
            "answer\t5\t1",
            "give-rank\t5\t12",
            "give-title\t5\tFox",
            "exclude\t5",
            "leave",
            "add-rank\tElite",
            "rename-rank\t12\tElite",
            "move-rank\t12\t3",
            "remove-rank\t12",
            "rank-goal\t12\t2\t100",
            "rank-goal\t12\t0\t0",
            "events\t0",
            "public-events\t1",
            "announce\t1800000000\t1\tHunt\tBring runes",
            "change-event\t4\t1800000000\t0\tHunt\t",
            "cancel-event\t4",
            "deposit\t18446744073709551615",
            "withdraw\t1",
            "motto\tHail",
            "describe\tWe hunt",
            "emblem\t0",
            "take-applications\t0",
            "pass-leadership\t5\tRed Rose",
            "disband\tRed Rose",
            "vote\t5",
            "declare-war\tMages\t30\t100\t1000\t600\tFor the tower",
            "change-terms\t9\t30\t100\t1000\t600\t",
            "accept-war\t9",
            "refuse-war\t9",
            "cancel-war\t9",
            "surrender\t9\tRed Rose",
        ] {
            let request = asked(text).unwrap_or_else(|| panic!("{text}"));
            assert_eq!(text.split('\t').next(), Some(request.verb()));
            // Neither with a field more, nor with one less.
            assert_eq!(asked(&format!("{text}\t")), None, "{text}");
            if let Some((less, _)) = text.rsplit_once('\t') {
                assert_eq!(asked(less), None, "{text}");
            }
        }
    }

    #[test]
    fn fields_are_read_as_they_were_written() {
        let motto = |text: &str| Some(GuildRequest::Deed(GuildDeed::Motto(text.into())));
        assert_eq!(asked("motto\ta\\nb\\tc\\\\n"), motto("a\nb\tc\\n"));
        let war = GuildDeed::DeclareWar {
            enemy: "Mages".into(),
            terms: WarTerms {
                days: 30,
                kill_limit: 100,
                fees: [1000, 600],
                comment: "".into(),
            },
        };
        let text = "declare-war\tMages\t30\t100\t1000\t600\t";
        assert_eq!(asked(text), Some(GuildRequest::Deed(war)));
        for wrong in [
            "",
            "dance",
            "motto\ta\\",
            "motto\ta\\x",
            "deposit\t-1",
            "deposit\t18446744073709551616",
            "deposit\t1.5",
            "deposit\t",
            "answer\t5\t2",
            "move-rank\t12\t256",
            "rank-goal\t12\t4\t1",
            "rank-goal\t12\t1\t-1",
            "announce\tsoon\t1\tHunt\t",
            "announce\t1800000000\t2\tHunt\t",
            "members\t7\t0\tgold\t",
        ] {
            assert_eq!(asked(wrong), None, "{wrong:?}");
        }
    }

    #[test]
    fn answers_keep_what_is_in_their_fields() {
        let mut answer = GuildAnswer::new("members");
        answer.field(7).line("a\tb").field("c\nd\\").flag(true);
        let mut writer = Writer::default();
        guild_answer(&mut writer, &answer);
        let text = b"members\t7\na\\tb\tc\\nd\\\\\t1";
        let length = u8::try_from(text.len()).unwrap();
        let bytes = [&[0x32, 233, length, 0], &text[..]].concat();
        assert_eq!(writer.into_bytes(), bytes);
    }
}
