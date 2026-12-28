# Event files (`src/data/events/*.evt`)

An `.evt` file is one event: the script the game starts, the scripts it branches to, and every text
they show.  `tools/export_events.py` writes them from the ROM (gitignored), `tools/format_events.py`
compiles the scripts and `tools/format_text_pool.py` the texts.  Parser and writer:
`tools/gxda/eventfile.py`; text codes: `tools/gxda/eventtext.py`.

```
event power_bond:
    syrus approaches
    syrus "Watch me, {jaden}!"
    syrus happy "I'll prove it!" pause
    syrus "Look." break
    syrus "This starts a new box."
    ask "(Will you duel?)":
        no:
            end
    duel syrus_power_bond:
        win, draw: jump over
        lose:
            syrus returns sad
            syrus "I lost..."
            end

label over:
    syrus "That was close."
end
```

## Blocks

- `event <name>:` is a script the game starts by its number; `src/data/event_names.jsonc` gives the
  numbers their names, also for the C code (`EVENT_<NAME>`, `event_ids.h`) and the file
  (`<name>.evt`). An event without a name is written with its number. `label <name>:` is one that several
  branches lead to (`jump <name>`); an event of the same file is reached with `jump event <name>`.
  The labels may stand in any order. An export takes their names from
  `src/data/event_labels.jsonc`.
- A branch is a block below it, or `jump` on its line. A branch that is not written goes on with the
  next command.
- Every block ends in `end`, `jump`, or a command with a branch for every case; the build stops
  otherwise. The `end` of an event or label stands below its name, without an indent.
  `falls_into next` runs on into the script with the next number.
- `unused:` holds commands after the end of a block, which the game never reaches.
- `stage:` puts everything in it in place at once, where it stands: `npc` (without it, a step of its
  own), `window` (the empty text window), `background`. An event that opens another screen
  (`give pack`, `enter`, ...) needs one after it too, because that screen clears the window and
  the characters.
- `cut:`, at the end of the file, holds the texts of the original that nothing shows: dropped lines and
  other versions of a scene. An empty one was dropped from the English game only; JP has its text.
  They are there so that the build gives the original ROM; a new event needs none.
- `#` starts a comment.

## Scenes

A scene is a block with a name and parameters. A line that fits its head stands for its body:

```
scene <who> enters from right [<mood=neutral>] [to <place=center>] [together]:
    npc <who> <mood> off_right
    move <who> <place> 30 [together]
```

With it, `sheppard enters from right happy to right` in an event is an `npc` and a `move` line.

- `[ ]` in the head may be left out; `<mood=neutral>` is the value then. In the body, a `[ ]` is there
  only if the call has it.
- `{who}` inside a text is the parameter. A whole text can be one too: `greets <friend> with <text>`.
- The body can hold anything a block can, other scenes and `jump` to labels of the event included.
- Scenes for all events are in the committed `src/data/events/lib.evt`; one at the top level of an
  event's file is for that event. The exporter writes a scene of `lib.evt` wherever its body stands in
  the original, so a new one there makes the exported files shorter (`export_events.py --force`,
  which overwrites edits). Do not put text of the game into `lib.evt`: it is committed.

A duel leaves neither window, characters nor music. Each block below a `duel`, and a label that only
duels lead to, starts with `<opponent> returns` (`lib.evt`: window, the opponent in the middle, the
song of the day) by itself. Write the line to change it (`syrus returns sad music confrontation`), or
`no_return` to start with an empty screen. A block that starts with a scene or `stage:` that puts
somebody there has nothing added.

## Speech

- `<character> [expression] "text" [pause|break|close]`; without a character it is narration.
- Lines of the same character follow each other in one speech: the next line is a new row.
  `pause` waits for a button before the next row, after `break` the next line starts with an empty
  box, `close` ends the text. Empty lines mean nothing. `say` before the character starts a new speech.
- Expressions: `neutral`, `happy`, `angry`, `sad`, `special`. Without one the face stays.
- The build warns when more than 4 rows (38 columns) come without a `pause` or `break`.

| Markup | Shows |
|---|---|
| `{player}`, `{player full}` | the player's name |
| `{syrus}`, `{syrus full}` | a character's short or full name |
| `{rank}`, `{rank king_of_games}` | the player's rank, a rank title |
| `{dorm}`, `{dorm slifer}` | the player's dorm, a dorm |
| `{lighthouse}`, `{area lighthouse}` | a place, the area it is in |
| `<power_bond>`, `[power_bond]` | a card's name by its number, the same as plain text |
| `{red}`, `{cyan}`, `{gold}`, `{hint}` ... `{/}` | coloured text; `{name}` and `{meeting}` are the colours of names and meeting places in mails |
| `{plain}` | the normal colour again, without a colour before it |
| `{pause}`, `{break}` | the same inside the text of a `menu` or `ask` |
| `{shake 20 3}` | shakes the screen: frames, strength |
| `{sfx cheering}` | a sound effect |
| `{face sheppard neutral}` | another portrait |
| `{string classroom}` | a UI text (`enum_extra` `string` in `event_opcodes.jsonc`, or its id) |
| `{raw $x}` | any other code of the game |
| `{{name}}` | a glyph of `sjis_ext.json` |

The duel replies in `characters.json` (`duel_accept`, `duel_decline`) are mails, with the same markup;
there `{place}` is the meeting place.

## Commands

| Command | |
|---|---|
| `npc <who> <expression> <position> [slot n] [facing right]` | puts a character on stage; the slot is written only where it is not the free one |
| `move <who> <position> <frames> [together]` | slides them; `together`: does not wait for it |
| `expression <who> <expression>`, `turn <who> left` / `right` | |
| `ask "...":` `yes:` `no:` | |
| `menu "...":` with a line per option | |
| `random:` with `1:` `2:` ... | one of them by chance |
| `roll_exam_topic:`, `by_exam_topic:` with `battle:` `spells:` ... | picks the theme of the next practical exam; the one that was picked |
| `duel <duel>:` `win:` `lose:` `draw:` `otherwise:` | a duel of `duels.json`; `otherwise:` is for the results without a branch |
| `timed_duel <duel>:` `win:` `lose:` `otherwise:` | a timed duel of `duels.json`; `otherwise:` is for results without a branch |
| `written_exam <n>:` `pass:` `fail:` | |
| `by_dorm:` `slifer:` `ra:` `obelisk:` | |
| `if [not] flag <flag>:`, `if not met <who>:`, `if rank_above <rank>:` | |
| `if has_gift_card:` | a Level 4 or higher monster outside the deck, as `pick_gift_card` offers |
| `if has_spare_card:` `yes:` `no:` | any card outside the deck |
| `ask_name:` `entered:` | name entry; goes on if it is left with B |
| `give_dp <n>`, `lose_dp <n>` | |
| `pause <frames>` | waits |
| `window show`, `window hide` | opens or closes the text window |
| `play music <song>`, `stop music`, `play sound <sfx>` | music and sound effects |
| `enter <room>` | goes to a room |
| `give card <card>`, `give pack <pack>` | |
| `fade out <who>`, `fade in <who> <frames>` | fades a character out or in |
| `background <room> [<period=current_period>]` | inside `stage:`: loads a room background (`period` defaults to `current_period`) |
| `ending [stay_dark]` | runs the ending and returns to the room; `stay_dark` keeps the screen dark while fading back in |
| `edit deck` | opens the deck editor and returns to the room |
| `skill exam` | the timed-duel skill exam screen |
| `show test results` | the exam results screen |
| `check rank and dorm` | the exam result, rank and dorm check (`EventRankDormCheck`) |
| `pick gift card` | chooses a Level 4-or-above monster to give as a present |
| `open tutorial` | opens the tutorial/puzzle list |
| `enter name` | starts the name entry screen |
| `start_timer <counter> <days> [stay]` | counts down by the day; `stay`: stays on at 0 |
| `set flag <flag>`, `clear flag <flag>` | flags of `src/data/flags.jsonc`, a list: the place is the number |
| `mark met <who>`, `mark unmet <who>` | marks a character as met / not met |
| `unlock mail <who>` | unlocks the player's mail to a character |
| `set rank <rank>`, `set dorm <dorm>` | changes the player's rank or dorm |
| `set_counter`, `add_to_counter`, `subtract_from_counter <counter> <n>` | |
| `schedule <kind> <who> <room> <period> +<days> <event>` | plans an event; kinds: `enum ScheduleKind`; `<event>` may be a named event (also in another file) or the number of an existing event script |

All others are a name and its values (`src/data/event_opcodes.jsonc`). The raw opcode names
(`wait`, `window_open`, `music`, `goto_room`, `background`, `enter_name`, ...) are accepted too.
Packed values are checked against their field widths by the parser (for example `slot` is
`-1..2` and `fade in` takes `0..255` frames).

## Warnings

The build warns about a flag that is tested but never set (the game's code counts: `SetFlag` with a
constant or a `FLAG_` name, directly or through a macro such as `PLAN_DAY`), about a character that
moves, turns or changes the face without being put on stage on some way through the event, and
about a character put on stage in a slot already used by another character on the same path. Fades
and off-screen positions free the visible slot while keeping the character available to move,
speak, turn or change face. Warnings identify the source line (`file.evt:line`), and
`tools/gxda/eventcheck.py` produces none on the original events.

## Numbers and text ids

Files hold only the numbers of events, because the game's code can start those. The rest is derived
for all files together (`tools/gxda/eventids.py`):

- A branch takes the next free script number after the script before it in its file, level by level
  from the event, with those of `ask` last.
- A text takes the next free id after the text before it, in the order of the script numbers.
- What the original does differently is in the committed `src/data/event_ids.jsonc`
  (`export_events.py --ids` rewrites it from the ROMs). New events need nothing there.
- Behind a jump, or branches for every case, the original has an `end` that is never reached. The build
  adds it; `unreachable` in the same file lists the scripts with nothing or a jump there.

An event with a number above 1223 makes the table longer. When the ROM-derived `.evt` files are present, `tools/validate_data.py` also checks that `event_labels.jsonc` and `event_ids.jsonc` agree with the derived script and text numbering.

## Formatting

`tools/gxda/eventfile.py` has `format_evt`, and `python3 tools/format_evt.py [--check] [--diff] [files...]` formats the `.evt` files in place (all `src/data/events/*.evt` by default; `--check` reports files that would change and `--diff` prints a unified diff without writing). It normalizes indentation to four spaces, removes trailing spaces, collapses repeated blank lines, puts blank lines around stage blocks, dialogue paragraphs, branch blocks and top-level labels, keeps `#` comments, and folds a branch whose body is only a `jump` back onto one line (`win: jump won`). It does not add comments, align columns, or wrap long lines. See `evt_cookbook.md` for examples.

## JP

JP has the same scripts. Next to a US or EU ROM only its texts are extracted, to
`src/data/events/jp/<event>.txt`: a section per script (`event power_bond > no:`) with its texts in the order
of the `.evt` file; `text "..."` is one that is not speech. A script without a section keeps the base
text. With only the JP ROM, `src/data/events/jp/` has `.evt` files with the JP texts.
