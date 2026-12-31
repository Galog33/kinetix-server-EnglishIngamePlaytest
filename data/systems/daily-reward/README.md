# Daily Prize

One prize a day for each character. The seven days repeat, and pick up every day makes a sequence. Everything stays in `daily-reward.toml`: change, save and open the server again. Wrong value appears on the console with motive, and the server does not open until fixed.

The day changes in the save server. Count the sequence and give each prize once is only with the server. If it stays closed for several days, count one: no one loses the sequence for this.

## What you usually change

- **The prizes:**  each `[[day]]` It's always two numbers: free bill and premium account.

| Escreva |  Give |
|---|---|
| `cosmetic_tokens = [2, 4]` | Appearance chips |
| `prey_wildcards = [1, 2]` | Cartas de prey |
| `item = 25718` e `amount = [1, 1]` | An item, in the store box. Without space or capacity, the prize awaits |
| `experience = [10, 25]` e `minutes = 30` | More experience, in percentage, for a few minutes of hunting |

- **Jokers (`most_jokers`):** One is granted per month, and each covers a missed day. Jokers are spent when the next reward is collected. If there are too few, the streak restarts and the jokers remain available.
- ** Sanctuary:** It's a free prize near him, and far away, it costs a collection chip.
- **Descanso (`[resting]`):**  how much stamina and soul come back in the rest areas for premium accounts.
- **Desligar:**  Delete all `[[day]]`.

The client shows seven days, no more, no less.

## In your scripts

```lua
-- after someone claims a reward; day ranges from 1 to 7
on.daily_reward(function(player, day, streak)
	if streak == 30 then
		player:give(3043, 1)
	end
end)

player:open("daily reward", at) -- opens the window; at is the shrine location
```
