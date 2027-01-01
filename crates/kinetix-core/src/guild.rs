// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the world and the database tell each other about guilds.

use std::collections::BTreeMap;

/// A guild as it is kept.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct GuildRecord {
    pub id: u32,
    pub name: Box<str>,
    /// The message its members read.
    pub motto: Box<str>,
    /// What everyone may read about it.
    pub description: Box<str>,
    /// Shape, both colors and symbol, one byte each; zero for none.
    pub emblem: u32,
    pub takes_applications: bool,
    pub bank: u64,
    /// Unix time.
    pub founded_at: u64,
    /// False while it gathers its first vice leaders.
    pub is_active: bool,
    /// Unix time when it is over if it does not get what it lacks; zero for
    /// never.
    pub ends_at: u64,
    /// From the highest to the lowest.
    pub ranks: Vec<GuildRank>,
    /// Everyone who belongs to it, here or not, by character.
    pub members: BTreeMap<u32, GuildMember>,
    /// Who may join it, by character.
    pub invited: BTreeMap<u32, GuildInvitation>,
    /// Who asked to, by character.
    pub applicants: BTreeMap<u32, GuildApplicant>,
    /// While it has no leader: whom each vice leader wants.
    pub votes: BTreeMap<u32, u32>,
    /// What it announced, by when it begins.
    pub events: Vec<GuildEvent>,
}

impl GuildRecord {
    #[must_use]
    pub fn rank(&self, rank: u32) -> Option<&GuildRank> {
        self.ranks.iter().find(|it| it.id == rank)
    }

    /// Where a rank is, counted from the highest.
    #[must_use]
    pub fn place_of(&self, rank: u32) -> Option<usize> {
        self.ranks.iter().position(|it| it.id == rank)
    }

    /// The level of the rank of a member.
    #[must_use]
    pub fn level_of(&self, character: u32) -> Option<u8> {
        Some(self.rank(self.members.get(&character)?.rank)?.level)
    }

    /// The members of a level.
    pub fn members_of(&self, level: u8) -> impl Iterator<Item = (u32, &GuildMember)> {
        self.members.iter().filter_map(move |(&character, member)| {
            (self.rank(member.rank)?.level == level).then_some((character, member))
        })
    }

    /// Who leads it, unless nobody does or it is about to be deleted.
    #[must_use]
    pub fn leader(&self) -> Option<(u32, &GuildMember)> {
        self.members_of(LEADER)
            .find(|(_, member)| member.leaves_at == 0)
    }
}

/// The level of the rank of who leads a guild.
pub const LEADER: u8 = 3;
/// The level from which one answers for a guild.
pub const VICE_LEADER: u8 = 2;

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct GuildRank {
    pub id: u32,
    pub name: Box<str>,
    /// 1 for members, 2 for vice leaders, 3 for the leader. Many ranks may be
    /// for members: which one is higher is up to their order.
    pub level: u8,
    /// What a member has to reach to get it by itself.
    pub goal: Option<RankGoal>,
}

/// What a member is measured by, numbered as it is kept.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum GoalKind {
    /// Days in the guild.
    Days = 1,
    Level = 2,
    AchievementPoints = 3,
}

impl GoalKind {
    #[must_use]
    pub fn from_number(number: u8) -> Option<Self> {
        [Self::Days, Self::Level, Self::AchievementPoints]
            .into_iter()
            .find(|it| *it as u8 == number)
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct RankGoal {
    pub kind: GoalKind,
    pub amount: u32,
}

/// Something a guild invites to.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct GuildEvent {
    pub id: u32,
    pub title: Box<str>,
    pub text: Box<str>,
    /// Unix time.
    pub starts_at: u64,
    /// Whether it is for everyone, or only for the members.
    pub is_public: bool,
    /// The name of who announced it.
    pub by: Box<str>,
}

/// A character that has to do with a guild, as it was when it was last in the
/// world.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct GuildPerson {
    pub name: Box<str>,
    pub account: u32,
    /// Unix time; zero if it is not known.
    pub premium_until: u64,
    pub vocation: u8,
    pub experience: u64,
    pub achievement_points: u16,
}

/// A character in a guild.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct GuildMember {
    pub who: GuildPerson,
    pub rank: u32,
    pub nick: Box<str>,
    /// Unix time.
    pub joined_at: u64,
    /// Unix time when the character is deleted; zero if it stays.
    pub leaves_at: u64,
    /// Whether the leader keeps it from getting ranks by itself.
    pub is_held: bool,
}

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct GuildInvitation {
    pub who: GuildPerson,
    /// Unix time.
    pub at: u64,
}

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct GuildApplicant {
    pub who: GuildPerson,
    pub message: Box<str>,
    /// Unix time.
    pub at: u64,
    /// The same; zero while nobody answered.
    pub refused_at: u64,
}

/// What two guilds agree on before a war.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct WarTerms {
    pub days: u16,
    /// Kills that win it; zero for no limit.
    pub kill_limit: u32,
    /// Gold each side puts at stake.
    pub fees: [u64; 2],
    pub comment: Box<str>,
}

impl WarTerms {
    /// The same, as the other side sees it.
    #[must_use]
    pub fn turned(mut self) -> Self {
        self.fees.reverse();
        self
    }
}

/// A war that did not begin yet.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct WarOffer {
    pub id: u32,
    /// The one that declared it comes first.
    pub guilds: [u32; 2],
    pub terms: WarTerms,
    /// Unix time of the last terms.
    pub at: u64,
    /// The guild that has to answer.
    pub turn: u32,
    pub is_accepted: bool,
}

/// A war that began and is not over.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct GuildWar {
    pub id: u32,
    pub guilds: [u32; 2],
    /// Gold each one put at stake, which is in no bank now.
    pub fees: [u64; 2],
    /// Unix time.
    pub started_at: u64,
    /// Deaths each one caused.
    pub kills: [u32; 2],
    /// Kills that win it; zero for no limit.
    pub kill_limit: u32,
    /// Unix time when it ends by itself; zero for never.
    pub ends_at: u64,
    /// Whose deaths counted in the last day, and when each did.
    pub fallen: Vec<(Box<str>, u64)>,
}

/// Why a war is over, numbered as it is kept.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum WarEnd {
    Kills = 1,
    Time = 2,
    Surrender = 3,
    /// One of the guilds is over.
    Disbanded = 4,
    /// It was declared, and the other guild did not want it.
    Refused = 5,
}

impl WarEnd {
    #[must_use]
    pub fn from_number(number: u8) -> Option<Self> {
        [
            Self::Kills,
            Self::Time,
            Self::Surrender,
            Self::Disbanded,
            Self::Refused,
        ]
        .into_iter()
        .find(|it| *it as u8 == number)
    }
}

/// A war that is over, as a guild remembers it.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct PastWar {
    pub id: u32,
    pub guilds: [u32; 2],
    pub names: [Box<str>; 2],
    pub kills: [u32; 2],
    pub started_at: u64,
    pub ended_at: u64,
    pub how: WarEnd,
    pub winner: Option<u32>,
    /// What the winner got of the other, in gold.
    pub prize: u64,
}

/// All that is known about guilds when a world opens.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct GuildBook {
    pub guilds: Vec<GuildRecord>,
    pub wars: Vec<GuildWar>,
    pub offers: Vec<WarOffer>,
    /// The guilds of declarations that were refused not long ago, and when.
    pub truces: Vec<([u32; 2], u64)>,
    /// Numbers that no guild, rank and war had before, or zero.
    pub next_guild: u32,
    pub next_rank: u32,
    pub next_war: u32,
    pub next_event: u32,
}

/// What the members of a guild read that happened, numbered as it is kept.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum GuildNewsKind {
    Founded = 1,
    Joined = 2,
    Left = 3,
    Excluded = 4,
    Invited = 5,
    InvitationCancelled = 6,
    InvitationDeclined = 7,
    Applied = 8,
    ApplicationRefused = 9,
    ApplicationWithdrawn = 10,
    Promoted = 11,
    Demoted = 12,
    Titled = 13,
    Deposited = 14,
    Withdrew = 15,
    RankAdded = 16,
    RankRenamed = 17,
    RankRemoved = 18,
    NewLeader = 19,
    WarDeclared = 20,
    WarAccepted = 21,
    WarRefused = 22,
    WarCancelled = 23,
    WarBegan = 24,
    WarWon = 25,
    WarLost = 26,
    WarDrawn = 27,
    /// A guild did not have the gold when it should begin.
    WarDelayed = 28,
    PageChanged = 29,
    ApplicationsOpened = 30,
    ApplicationsClosed = 31,
    /// For a guildhall.
    RentPaid = 32,
    SentToGuild = 33,
    GotFromGuild = 34,
    /// The character was deleted.
    Deleted = 35,
    /// Other terms for a war.
    WarTerms = 36,
    /// What it takes to get a rank by itself.
    RankGoal = 37,
    EventAnnounced = 38,
    EventChanged = 39,
    EventCancelled = 40,
    /// A member got a rank by itself.
    Advanced = 41,
    /// A member gets no rank by itself any more, or does again.
    Held = 42,
    Released = 43,
}

impl GuildNewsKind {
    #[must_use]
    pub fn from_number(number: u8) -> Option<Self> {
        [
            Self::Founded,
            Self::Joined,
            Self::Left,
            Self::Excluded,
            Self::Invited,
            Self::InvitationCancelled,
            Self::InvitationDeclined,
            Self::Applied,
            Self::ApplicationRefused,
            Self::ApplicationWithdrawn,
            Self::Promoted,
            Self::Demoted,
            Self::Titled,
            Self::Deposited,
            Self::Withdrew,
            Self::RankAdded,
            Self::RankRenamed,
            Self::RankRemoved,
            Self::NewLeader,
            Self::WarDeclared,
            Self::WarAccepted,
            Self::WarRefused,
            Self::WarCancelled,
            Self::WarBegan,
            Self::WarWon,
            Self::WarLost,
            Self::WarDrawn,
            Self::WarDelayed,
            Self::PageChanged,
            Self::ApplicationsOpened,
            Self::ApplicationsClosed,
            Self::RentPaid,
            Self::SentToGuild,
            Self::GotFromGuild,
            Self::Deleted,
            Self::WarTerms,
            Self::RankGoal,
            Self::EventAnnounced,
            Self::EventChanged,
            Self::EventCancelled,
            Self::Advanced,
            Self::Held,
            Self::Released,
        ]
        .into_iter()
        .find(|it| *it as u8 == number)
    }
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct GuildNews {
    /// Unix time.
    pub at: u64,
    pub kind: GuildNewsKind,
    pub who: Box<str>,
    /// The other character, or the other guild.
    pub whom: Box<str>,
    pub gold: u64,
    /// The rank or the title, for example.
    pub detail: Box<str>,
}

/// An event as someone writes it.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct EventPlan {
    pub title: Box<str>,
    pub text: Box<str>,
    /// Unix time.
    pub starts_at: u64,
    pub is_public: bool,
}

/// What one does about guilds in the window for them.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum GuildDeed {
    Found {
        name: Box<str>,
        motto: Box<str>,
        description: Box<str>,
        emblem: u32,
    },
    /// Takes back the invitation of a character.
    Uninvite(u32),
    /// Accepts the invitation of a guild.
    Join(u32),
    Decline(u32),
    Apply {
        guild: u32,
        message: Box<str>,
    },
    Unapply(u32),
    /// Answers a character that applied.
    Answer {
        character: u32,
        accepts: bool,
    },
    GiveRank {
        character: u32,
        rank: u32,
    },
    GiveTitle {
        character: u32,
        title: Box<str>,
    },
    Exclude(u32),
    Leave,
    AddRank(Box<str>),
    RenameRank {
        rank: u32,
        name: Box<str>,
    },
    MoveRank {
        rank: u32,
        place: u8,
    },
    RemoveRank(u32),
    /// What it takes to get a rank by itself, or that nobody does.
    SetRankGoal {
        rank: u32,
        goal: Option<RankGoal>,
    },
    /// Whether a member is kept from getting ranks by itself.
    Hold {
        character: u32,
        is_held: bool,
    },
    Announce(EventPlan),
    ChangeEvent {
        event: u32,
        plan: EventPlan,
    },
    CancelEvent(u32),
    Deposit(u64),
    Withdraw(u64),
    Motto(Box<str>),
    Describe(Box<str>),
    Emblem(u32),
    TakeApplications(bool),
    /// The name of the guild confirms it, here and below.
    PassLeadership {
        character: u32,
        name: Box<str>,
    },
    Disband(Box<str>),
    Vote(u32),
    /// The fees of the terms are those of who writes them, and of the other.
    DeclareWar {
        enemy: Box<str>,
        terms: WarTerms,
    },
    ChangeTerms {
        war: u32,
        terms: WarTerms,
    },
    AcceptWar(u32),
    RefuseWar(u32),
    CancelWar(u32),
    Surrender {
        war: u32,
        name: Box<str>,
    },
}

/// What changed about guilds in the world.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum GuildChange {
    /// With its ranks and who founded it.
    Founded(Box<GuildRecord>),
    /// It is over, with all that is of it but its wars.
    Gone {
        guild: u32,
    },
    /// What everyone may see of it.
    Page {
        guild: u32,
        description: Box<str>,
        emblem: u32,
        takes_applications: bool,
    },
    Standing {
        guild: u32,
        is_active: bool,
        ends_at: u64,
    },
    Invited {
        guild: u32,
        character: u32,
        at: u64,
    },
    Uninvited {
        guild: u32,
        character: u32,
    },
    Applied {
        guild: u32,
        character: u32,
        message: Box<str>,
        at: u64,
    },
    ApplicantRefused {
        guild: u32,
        character: u32,
        at: u64,
    },
    /// It joined some guild, took it back or it was too long ago.
    ApplicationGone {
        guild: u32,
        character: u32,
    },
    Vote {
        guild: u32,
        by: u32,
        for_whom: u32,
    },
    /// Nobody is elected any more.
    VotesGone {
        guild: u32,
    },
    News {
        guild: u32,
        news: Box<GuildNews>,
    },
    /// Something was announced, or is another way now.
    Event {
        guild: u32,
        event: Box<GuildEvent>,
    },
    EventGone {
        guild: u32,
        event: u32,
    },
    /// A war was declared, or has other terms or an answer.
    Offer {
        offer: Box<WarOffer>,
        names: [Box<str>; 2],
    },
    OfferGone {
        war: u32,
    },
    WarBegan {
        war: u32,
        at: u64,
        ends_at: u64,
    },
    Bank {
        guild: u32,
        gold: u64,
    },
    Motto {
        guild: u32,
        text: Box<str>,
    },
    /// All its ranks, in order. Those that are not here are gone.
    Ranks {
        guild: u32,
        ranks: Vec<GuildRank>,
    },
    /// Someone came, or has another place.
    Member {
        guild: u32,
        character: u32,
        rank: u32,
        nick: Box<str>,
        joined_at: u64,
        is_held: bool,
    },
    Left {
        guild: u32,
        character: u32,
    },
    Kill {
        war: u32,
        /// The guild of the killer.
        by: u32,
        killer: Box<str>,
        victim: Box<str>,
        at: u64,
    },
    WarOver {
        war: u32,
        at: u64,
        /// Nobody, if both killed as many.
        winner: Option<u32>,
        how: WarEnd,
        prize: u64,
    },
}
