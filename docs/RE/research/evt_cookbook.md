# Event script cookbook

Practical examples for editing `src/data/events/*.evt`. The full syntax and command list live in
[`event_format.md`](event_format.md); opcode names, parameters, enum names and script labels come
from `src/data/eventopcodes.jsonc`, `src/data/events/*.jsonc` and the generated headers. Most
everyday effects can be written with the sugar below; every command can also be written with its
raw opcode name and numeric values.

## A minimal event

```
event exam_results:
    window show
    "Your results are in."

    if flag king_of_games_ceremony: jump king_of_games
    "Not yet..."
    end

label king_of_games:
    unlock mail jaden
    end
```

- Top-level blocks start with `event` or `label`; the writer separates them with blank lines.
- `end` closes a block. `if ...: jump label` branches to a named block; use `if not ...` to invert.
- `#` comments are allowed and are left alone by the formatter.

## Stage, scenes and speech

```
event welcome_jaden:
    stage:
        background duel_academy_classroom
        npc jaden happy center facing right

    jaden "Hey! Good to see you."

    jaden enters from left
    jaden eager "Let's duel!"
    jaden "Bring it on!" break
    jaden exits right

    end
```

- Put setup commands inside `stage:` when they happen before the first step.
- `npc <character> <expression> <position> [slot <n>] [facing left|right]` explicitly places a
  character; `move <character> <position> <frames> [together]` moves one already placed.
- Many common entrances, exits and poses are scene calls from `lib.evt` (for example
  `jaden enters from left`, `jaden exits right`, `jaden stays`). Use the explicit `npc`/`move` form
  when a scene does not match the staging you need.
- Dialogue lines group automatically when the speaker/expression repeats; `break` and `pause`
  are optional speech marks.

## Flags, counters, timers and dates

```
event first_day_plans:
    set flag met_jaden
    mark met jaden
    unlock mail jaden

    set_counter lessons_done 0
    add_to_counter lessons_done 1
    subtract_from_counter lessons_done 1

    start_timer exam_timer 10
    start_timer exam_timer 10 stay

    schedule meet jaden duel_academy_classroom day +1 entrance_ceremony
    end
```

- Flags have readable names from `flags.jsonc` (`FLAG_` names in C); `set flag`/`clear flag` update
  them and `if flag`/`if not flag` test them.
- Learn more about a character with `mark met <who>` / `mark unmet <who>` and open their mail with
  `unlock mail <who>`.
- `start_timer` counts down and turns off at zero unless `stay` is given.
- `schedule <kind> <who> <room> <period> +<days> <event>` stores a dated event. The event target
  may be a named event from another file, or the number of an existing event script; generated
  files are validated against the script table when present.

## Menus, questions and random branches

```
event choose_gift:
    menu "Do you want to give a card?":
        "Give card":
            give card 4007
            "Here you go."
            end
        "Don't give":
            "Maybe later."
            end
    end
```

- A `menu` with a colon has one branch per option text; use `switch:`/`random:` when you need
  numeric cases instead.
- `ask "What happened?"` creates `yes:`/`no:` branches; `ask_name:` has an `entered:` branch.
- `if has_gift_card`/`if has_spare_card:` branch on deck/gift state.
- `random:` with numbered cases picks one case at random; `roll_exam_topic:` and
  `by_exam_topic:` select the practical exam topic.

## Duels and timed duels

```
event duel_syrus:
    duel syrus:
        win: jump won
        lose: jump lost
        draw: jump drawn
    end

label won:
    "Nice work."
    end

label lost:
    "Let's try again next time."
    end

label drawn:
    "A tie? Let's settle it later."
    end
```

- `duel <duel>:` takes `win:`, `lose:` and `draw:` branches. Add `otherwise:` for any result with
  no branch when the script should continue instead of ending.
- `timed_duel <duel>:` is a timed duel; it takes `win:` and `lose:` branches and can also use
  `otherwise:`.
- `written_exam <n>:` uses `pass:` and `fail:`; `by_dorm:` uses `slifer:`, `ra:` and
  `obelisk:`. `ending` runs the ending normally; `ending stay_dark` keeps the screen dark while
  fading back in.

## Calls and reusing labels

```
event sample_event:
    if flag ready: jump ready_case
    jump fallback

label ready_case:
    "Ready!"
    jump finish

label fallback:
    "Not yet."
    jump finish

label finish:
    set flag handled
    end
```

- `jump <label>` ends the current path; every label must be reachable from an `event`.
- When a branch is only `win: jump won`, the formatter keeps it on one line. Multi-command
  branches stay indented blocks.

## Formatting and validation workflow

```
# Show a unified diff without touching files
python3 tools/format_evt.py --diff

# Check formatting in CI or before committing
python3 tools/format_evt.py --check

# Format all event scripts in place
python3 tools/format_evt.py

# Run the data/schema checks (also checks event metadata)
python3 tools/validate_data.py
```

The formatter (`tools/gxda/eventfile.py:format_evt`) normalizes indentation to four spaces,
removes trailing whitespace, collapses repeated blank lines, puts blank lines around stage blocks,
dialogue paragraphs, branch blocks and top-level labels, preserves `#` comments, and folds a branch
whose body is just a `jump` back onto one line. It does not add comments, align columns or wrap
long lines.

`tools/gxda/eventcheck.py` warns about flags that are never set, characters used before being put
on stage (including slot conflicts), with `file.evt:line` locations. When ROM-derived `.evt` files
are present, `tools/validate_data.py` also checks `event_labels.jsonc` and `event_ids.jsonc`
against the derived script/text numbering.
