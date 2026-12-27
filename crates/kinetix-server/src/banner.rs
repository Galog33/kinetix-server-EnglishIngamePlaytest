// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the console shows first: which server this is and who made it.

use std::io::{self, Write};

const NAME: &str = r"
   _  ___            _   _
  | |/ (_)_ __   ___| |_(_)_  __
  | ' /| | '_ \ / _ \ __| \ \/ /
  | . \| | | | |  __/ |_| |>  <
  |_|\_\_|_| |_|\___|\__|_/_/\_\   S E R V E R
";

/// Shows it. A console that is not there is no reason not to open.
pub fn show() {
    let _ = write(&mut io::stdout().lock());
}

fn write(out: &mut impl Write) -> io::Result<()> {
    writeln!(out, "{NAME}")?;
    writeln!(out, "  Kinetix Server {}", env!("CARGO_PKG_VERSION"))?;
    writeln!(out, "  Created by {}", env!("CARGO_PKG_AUTHORS"))?;
    writeln!(
        out,
        "  Copyright (C) 2026 {}. License {}, with no warranty.",
        env!("CARGO_PKG_AUTHORS"),
        env!("CARGO_PKG_LICENSE")
    )?;
    writeln!(out, "  {}\n", env!("CARGO_PKG_REPOSITORY"))?;
    out.flush()
}

#[cfg(test)]
mod tests {
    #[test]
    fn it_names_the_server_and_its_author() {
        let mut shown = Vec::new();
        super::write(&mut shown).unwrap();
        let shown = String::from_utf8(shown).unwrap();
        assert!(shown.contains("Kinetix Server"));
        assert!(shown.contains("Created by Lucas Giovanni"));
        assert!(shown.contains("GPL-2.0-only"));
        // Any console can show it.
        assert!(shown.is_ascii());
    }
}
