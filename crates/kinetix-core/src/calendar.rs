// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

use jiff::{Timestamp, civil, tz::TimeZone};
use serde::Deserialize;

/// A moment as clocks where the server is show it.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, PartialOrd, Ord)]
pub struct Moment {
    pub date: Day,
    pub hour: u8,
    pub minute: u8,
    pub second: u8,
}

/// A day, written as "2026-12-31".
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, PartialOrd, Ord, Deserialize)]
#[serde(try_from = "String")]
pub struct Day {
    pub year: i16,
    pub month: i8,
    pub day: i8,
}

impl TryFrom<String> for Day {
    type Error = String;

    fn try_from(text: String) -> Result<Self, String> {
        Self::read(&text).ok_or_else(|| format!("{text:?} is not a day such as \"2026-12-31\""))
    }
}

impl Day {
    #[must_use]
    pub fn read(text: &str) -> Option<Self> {
        let mut parts = text.split('-');
        let (year, month, day) = (parts.next()?, parts.next()?, parts.next()?);
        if parts.next().is_some() {
            return None;
        }
        Self::new(year.parse().ok()?, month.parse().ok()?, day.parse().ok()?)
    }

    /// Nothing for a day that is not in the calendar.
    #[must_use]
    pub fn new(year: i16, month: i8, day: i8) -> Option<Self> {
        let is_near = (1970..=2200).contains(&year);
        civil::Date::new(year, month, day)
            .ok()
            .filter(|_| is_near)?;
        Some(Self { year, month, day })
    }

    #[must_use]
    pub fn at(self, hour: u8, minute: u8, second: u8) -> Moment {
        Moment {
            date: self,
            hour,
            minute,
            second,
        }
    }

    /// Its last second, in Unix time.
    #[must_use]
    pub fn end(self) -> u64 {
        self.at(23, 59, 59).unix()
    }

    /// From 0, a Monday, to 6.
    #[must_use]
    pub fn weekday(self) -> u8 {
        let date = civil::Date::new(self.year, self.month, self.day);
        let since = date.map_or(0, |date| date.weekday().to_monday_zero_offset());
        since.unsigned_abs()
    }

    /// The day some days later.
    #[must_use]
    pub fn plus(self, days: i32) -> Self {
        let date = civil::Date::new(self.year, self.month, self.day);
        let later = date.and_then(|date| date.checked_add(jiff::Span::new().try_days(days)?));
        later.map_or(self, |date| Self {
            year: date.year(),
            month: date.month(),
            day: date.day(),
        })
    }

    /// How many days it is after another one; less than zero if before.
    #[must_use]
    pub fn days_since(self, other: Self) -> i64 {
        let date = |day: Self| civil::Date::new(day.year, day.month, day.day);
        let (Ok(date), Ok(other)) = (date(self), date(other)) else {
            return 0;
        };
        date.duration_since(other).as_hours() / 24
    }
}

impl Moment {
    #[must_use]
    pub fn of(unix: u64) -> Self {
        let seconds = i64::try_from(unix).unwrap_or(0);
        let now = Timestamp::from_second(seconds)
            .unwrap_or_default()
            .to_zoned_datetime(TimeZone::system());
        let part = |value: i8| value.unsigned_abs();
        Self {
            date: Day {
                year: now.year(),
                month: now.month(),
                day: now.day(),
            },
            hour: part(now.hour()),
            minute: part(now.minute()),
            second: part(now.second()),
        }
    }

    /// In Unix time. A moment that clocks skip is the one right after it.
    #[must_use]
    pub fn unix(self) -> u64 {
        let part = |value: u8| i8::try_from(value).unwrap_or(0);
        let Day { year, month, day } = self.date;
        let (hour, minute, second) = (part(self.hour), part(self.minute), part(self.second));
        let moment = civil::DateTime::new(year, month, day, hour, minute, second, 0);
        let moment = moment.and_then(|moment| moment.to_zoned_datetime(TimeZone::system()));
        let seconds = moment.map_or(0, |moment| moment.timestamp().as_second());
        u64::try_from(seconds).unwrap_or(0)
    }
}

/// Unix time as "2026-12-24 08:05:09", in universal time.
#[must_use]
pub fn date_of(unix: u64) -> String {
    const DAY: u64 = 86_400;
    let (days, seconds) = (unix / DAY, unix % DAY);
    // Years that begin in March end with the leap day, which makes every
    // month start at a regular distance.
    let days = days + 719_468;
    let (era, of_era) = (days / 146_097, days % 146_097);
    let year = (of_era - of_era / 1_460 + of_era / 36_524 - of_era / 146_096) / 365;
    let of_year = of_era - (365 * year + year / 4 - year / 100);
    let month = (5 * of_year + 2) / 153;
    let day = of_year - (153 * month + 2) / 5 + 1;
    let (month, next) = if month < 10 {
        (month + 3, 0)
    } else {
        (month - 9, 1)
    };
    let year = year + era * 400 + next;
    let (hour, minute, second) = (seconds / 3_600, seconds / 60 % 60, seconds % 60);
    format!("{year:04}-{month:02}-{day:02} {hour:02}:{minute:02}:{second:02}")
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn moments_go_to_unix_time_and_back() {
        let day = Day::read("2026-12-31").unwrap_or_default();
        let moment = day.at(6, 30, 5);
        assert_eq!(Moment::of(moment.unix()), moment);
        assert_eq!(day.end() + 1, day.plus(1).at(0, 0, 0).unix());
        assert_eq!(Some(day.plus(1)), Day::new(2027, 1, 1));
        assert_eq!([0, 3, 4].map(|days| day.plus(days).weekday()), [3, 6, 0]);
        let apart = [-1, 0, 59, 366].map(|days| day.plus(days).days_since(day));
        assert_eq!(apart, [-1, 0, 59, 366]);
        for wrong in [
            "2026-02-30",
            "31/12/2026",
            "2026-12",
            "2026-12-31-1",
            "0-1-1",
        ] {
            assert_eq!(Day::read(wrong), None, "{wrong}");
        }
    }

    #[test]
    fn dates_follow_the_calendar() {
        for (unix, date) in [
            (0, "1970-01-01 00:00:00"),
            (951_782_400, "2000-02-29 00:00:00"),
            (1_798_113_909, "2026-12-24 12:05:09"),
            (4_107_542_399, "2100-02-28 23:59:59"),
        ] {
            assert_eq!(date_of(unix), date);
        }
    }
}
