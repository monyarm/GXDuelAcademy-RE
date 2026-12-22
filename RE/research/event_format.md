# Event files (`src/data/events/*.evt`)

An `.evt` file is one event: the script the game starts, the scripts it branches to, and every text
they show.  `tools/export_events.py` writes them from the ROM (gitignored), `tools/format_events.py`
compiles the scripts and `tools/format_text_pool.py` the texts.  Parser and writer:
`tools/gxda/eventfile.py`; text codes: `tools/gxda/eventtext.py`.

```
event 561:
    setup:
        npc syrus neutral off_right
    music song_30
    window_open
    move syrus center 20
    syrus "Watch me, {jaden}!"
    syrus happy "I'll prove it!" pause
    syrus "Look."

    syrus "This starts a new box."
    ask "(Will you duel?)":
        no:
            end
    duel syrus_power_bond:
        win, draw: jump over
        lose:
            syrus sad "I lost..."
            end

label over:
    end
```

## Blocks

- `event <number>:` is a script the game starts by its number. `label <name>:` is one that several
  branches lead to (`jump <name>`); an event of the same file is reached with `jump event <number>`.
- A branch is a block below it, or `jump` on its line. A branch that is not written goes on with the
  next command.
- Every block ends in `end`, `jump`, or a command with a branch for every case; the build stops
  otherwise. `falls_into next` runs on into the script with the next number.
- `unused:` holds commands after the end of a block, which the game never reaches.
- `setup:` holds the commands that run together before the script: `npc`, `dialog_reserve`,
  `background`.
- `#` starts a comment.

## Speech

- `<character> [expression] "text" [pause|close]`; without a character it is narration.
- Lines of the same character follow each other in one speech: the next line is a new row, a line
  after an empty line starts with an empty box. `pause` waits for a button before the next row,
  `close` ends the text. `say` before the character starts a new speech.
- Expressions: `neutral`, `happy`, `angry`, `sad`, `special`. Without one the face stays.
- `cut "..."` is a text no command uses.
- The build warns when more than 4 rows (38 columns) come without a `pause`.

| Markup | Shows |
|---|---|
| `{player}`, `{player full}` | the player's name |
| `{syrus}`, `{syrus full}` | a character's short or full name |
| `{rank}`, `{rank king_of_games}` | the player's rank, a rank title |
| `{dorm}`, `{dorm slifer}` | the player's dorm, a dorm |
| `{lighthouse}`, `{area lighthouse}` | a place, the area it is in |
| `<power_bond>`, `[power_bond]` | a card's name by its number, the same as plain text |
| `{red}`, `{cyan}`, `{gold}`, `{hint}` ... `{/}` | coloured text |
| `{shake 20 3}` | shakes the screen: frames, strength |
| `{sfx 12}` | a sound effect |
| `{face sheppard neutral}` | another portrait |
| `{string 101}` | a UI text by its id |
| `{raw $x}` | any other code of the game |
| `{{name}}` | a glyph of `sjis_ext.json` |

The duel replies in `characters.json` (`duel_accept`, `duel_decline`) are mails, with the same markup;
there `{place}` is the meeting place.

## Commands

| Command | |
|---|---|
| `npc <who> <expression> <position> [slot n] [part n]` | puts a character on stage; the slot is written only where it is not the free one |
| `move <who> <position> <frames> [together]` | slides them; `together`: does not wait for it |
| `expression <who> <expression>`, `part <who> <n>` | |
| `ask "...":` `yes:` `no:` | |
| `menu "...":` with a line per option | |
| `random:`, `roll7 <n>:`, `switch:` with `1:` `2:` ... | |
| `duel <duel>:` `win:` `lose:` `draw:` `otherwise:` | a duel of `duels.json`; `otherwise:` has the commands after it |
| `written_exam <n>:` `pass:` `fail:` | |
| `by_dorm:` `slifer:` `ra:` `obelisk:` | |
| `if [not] flag <flag>:`, `if not met <who>:`, `if rank_above <rank>:` | |
| `if cards:` `then:` `else:`; `if some_cards:` | tests of the player's cards, not traced further |
| `give_dp <n>`, `lose_dp <n>` | |
| `start_timer <counter> <days> [stay]` | counts down by the day; `stay`: stays on at 0 |
| `set_counter`, `add_to_counter`, `subtract_from_counter <counter> <n>` | |
| `schedule <kind> <who> <room> <period> +<days> <event>` | plans an event; kinds: `enum ScheduleKind` |

All others are a name and its values (`src/data/event_opcodes.jsonc`).

## Numbers and text ids

Files hold only the numbers of events, because the game's code can start those. The rest is derived
for all files together (`tools/gxda/eventids.py`):

- A branch takes the next free script number after the script before it in its file, level by level
  from the event, with those of `ask` last.
- A text takes the next free id after the text before it, in the order of the script numbers.
- What the original does differently is in the committed `src/data/event_ids.jsonc`
  (`export_events.py --ids` rewrites it from the ROMs). New events need nothing there.

An event with a number above 1223 makes the table longer.

## JP

JP has the same scripts. Next to a US or EU ROM only its texts are extracted, to
`src/data/events/jp/<event>.txt`: a section per script (`event 561 > no:`) with its texts in the order
of the `.evt` file; `text "..."` is one that is not speech. A script without a section keeps the base
text. With only the JP ROM, `src/data/events/jp/` has `.evt` files with the JP texts.
