# Char Bazaar

Character auctions. Players list their characters through the client, bids are made on the website or in our client window, and the server handles payment and delivery. Everything is configured in `char-bazaar.toml`: edit it, save it and restart the server. An invalid value is reported in the console with the reason, and the server will not start until it is corrected.

## Common settings

| Setting | Meaning |
|---|---|
| `fee = 50` | Cost of creating an auction in transferable Tibia Coins |
| `commission_percent = 12` | Percentage of the sale price retained by the server |
| `minimum_bid = 57` | Minimum starting price |
| `minimum_days = 1` and `maximum_days = 29` | Allowed auction duration in days |
| `minimum_level = 8` | Minimum character level |
| `payment_days = 7` | Number of days a winning bidder without enough coins has to pay the remainder |
| `window = true` | In-game auction window. Set to false to use the website only. |
| `bids = true` | Bidding in the client window. Set to false for a read-only window. |

Fees and commissions apply to new auctions. Existing auctions retain the values in effect when they were created.

## How it works

- The auction begins at the next server save. Until it ends, nobody can log in with the character.
- When it ends, the server charges the winner, pays the seller and transfers the character and all its possessions to the winning account. Any marriage ends, and hirelings are renamed.
- If the winner lacks coins, payment is retried until the deadline. Failure to pay forfeits the reserved bid amount, and the character returns to its owner.
- If staff freeze the account of the seller or highest bidder, the auction is voided even if the account is later unfrozen. The fee and reserves are refunded.
- The fee is refunded when an auction is cancelled before starting or voided because of a frozen account, unpaid winning bid, or missing character or buyer. It is not refunded for an auction without bids or one cancelled after it starts.

## Disabling the system

Delete or rename `char-bazaar.toml`. New auctions cannot be created, and existing auctions run to completion. If the auction tables are missing from the website database, the client reports that the feature is unavailable.
