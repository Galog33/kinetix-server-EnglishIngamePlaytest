// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

/// Why something about guilds was not done.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum GuildProblem {
    /// Guilds, or this about them, are not done in this world.
    Disabled,
    /// Not for who asks, or not any more: the window showed something old.
    NotAllowed,
    /// Who asks is in the middle of a fight.
    Fighting,
    /// The other one is.
    OtherFighting,
    NoGuild,
    HasGuild,
    OtherHasGuild,
    LowLevel,
    /// Leaders and vice leaders need premium time.
    Premium,
    OtherPremium,
    /// The account already has a leader or vice leader.
    HasOffice,
    OtherHasOffice,
    NotEnoughGold,
    NameLength,
    NameLetters,
    NameForbidden,
    NameTaken,
    /// The name written to confirm it is another.
    WrongName,
    NobodyNamed,
    NoSuchGuild,
    AlreadyInvited,
    TooMany,
    /// The guild has as many members as it may.
    Full,
    /// A guild that declared war invites nobody.
    AtWar,
    NoApplications,
    AlreadyApplied,
    /// It was refused not long ago.
    AppliedTooSoon,
    /// Leaders stay until another one leads.
    IsLeader,
    TooManyRanks,
    RankName,
    RankInUse,
    /// Every guild has a leader, vice leaders and members.
    LastRank,
    RankOrder,
    /// The guild is being formed, or about to be disbanded.
    NotReady,
    OtherNotReady,
    TooManyWars,
    OtherTooManyWars,
    AlreadyAtWar,
    /// That guild refused a war in the last days.
    Truce,
    Terms,
    /// A goal for a rank that nobody can have.
    RankGoal,
    EventTitle,
    /// It would have begun already, or begins too far from now.
    EventTime,
}

impl GuildProblem {
    /// The word by which a window knows it, which has the text in the
    /// language of the player.
    #[must_use]
    pub fn key(self) -> &'static str {
        match self {
            Self::Disabled => "disabled",
            Self::NotAllowed => "not-allowed",
            Self::Fighting => "fighting",
            Self::OtherFighting => "other-fighting",
            Self::NoGuild => "no-guild",
            Self::HasGuild => "has-guild",
            Self::OtherHasGuild => "other-has-guild",
            Self::LowLevel => "low-level",
            Self::Premium => "premium",
            Self::OtherPremium => "other-premium",
            Self::HasOffice => "has-office",
            Self::OtherHasOffice => "other-has-office",
            Self::NotEnoughGold => "gold",
            Self::NameLength => "name-length",
            Self::NameLetters => "name-letters",
            Self::NameForbidden => "name-forbidden",
            Self::NameTaken => "name-taken",
            Self::WrongName => "wrong-name",
            Self::NobodyNamed => "nobody-named",
            Self::NoSuchGuild => "no-such-guild",
            Self::AlreadyInvited => "already-invited",
            Self::TooMany => "too-many",
            Self::Full => "full",
            Self::AtWar => "at-war",
            Self::NoApplications => "no-applications",
            Self::AlreadyApplied => "already-applied",
            Self::AppliedTooSoon => "applied-too-soon",
            Self::IsLeader => "is-leader",
            Self::TooManyRanks => "too-many-ranks",
            Self::RankName => "rank-name",
            Self::RankInUse => "rank-in-use",
            Self::LastRank => "last-rank",
            Self::RankOrder => "rank-order",
            Self::NotReady => "not-ready",
            Self::OtherNotReady => "other-not-ready",
            Self::TooManyWars => "too-many-wars",
            Self::OtherTooManyWars => "other-too-many-wars",
            Self::AlreadyAtWar => "already-at-war",
            Self::Truce => "truce",
            Self::Terms => "terms",
            Self::RankGoal => "rank-goal",
            Self::EventTitle => "event-title",
            Self::EventTime => "event-time",
        }
    }
}
