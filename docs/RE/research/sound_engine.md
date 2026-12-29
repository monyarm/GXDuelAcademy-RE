# Sound engine

Findings from the game code (file offsets; bus = +0x08000000). These
replace parts of the yugiohgx-da interpretation that `tools/gxda/sound.py`
was ported from.

## Samples

`SetVoiceSample(channel, id, ?, note)` picks a sample by a 16-bit id: the
low 12 bits index a pointer table chosen by the flag bits:

| id flags | table |
| --- | --- |
| bit 15 and bit 13 clear | sound archive `0x1EE230` (172 samples) |
| bit 15 set, bit 13 clear | pre-archive bank `0xF2D50` (37 samples, `src/audio/direct/`) |
| bit 13 set | RAM table `SoundDriver.extra_samples` |

Bit 14 plays the sample backwards (start at the end).

Every entry is a sample, header `{u32 rate, u32 length, s32 loop}` then
8-bit signed PCM at +12 (if length bit 31 is set the data starts at +76).
`loop < 0` means no loop. **The archive is not songs/SFX/instruments**: the
"type_id" the old parser keyed block types on is the rate field.

`rate` is 4096 x sample rate / 21024: playback step = rate x tune[mixer] x
note[n] >> 24, with `tune` = `0x5EF640` {4096, 4742, 5461, 6436, 8192}
(mixer at 21024 / 18157 / 15768 / 13379 / 10512 Hz; the tune index is the
byte at `0x03000B48 + 0x38A`) and `note` = `0x5ECCCC`, 1536 u16 entries,
4096 x 2^(n / 384): 32 steps per semitone, 4 octaves. Rates come out as
round sample rates (`0x800` = 10512 Hz for the direct bank; `0xC2D` 16000,
`0xB6A` 15000, `0xAA7` 14000, `0xF38` 20000, `0x85F` 11000, `0x79C` 10000,
`0x9E4` 13000 Hz), and note index 0 plays a sample at its recorded rate.

## Songs

`StartSong` starts song n from the table at `0x191970`: 46 records of 36
bytes = u32 data base (two u16 halves), then 16 u16 track offsets from the
base (unused tracks share one offset). `RequestSong` requests a song and sets
the tempo to 256 (1 delay unit = 1 frame).

`UpdateTracks` runs the 16 tracks once a frame. Tracks 0-3 drive the GB
PSG (square 1, square 2, wave, noise; output structs at sp+8 + 12t, written
to `0x04000062`...`0x0400007C`), tracks 4-15 play PCM through
`StartVoiceAt` -> `SetVoiceSample`. Eight SFX slots (UpdateSfxSlot) take over
tracks 0-3 and 15-12 while they play.

A track starts with a **delay**, then repeats `command [params] delay`.
The delay is a byte < 0xE0, or 0xE0-0xEF + 1 byte (12-bit), or 0xF0-0xFF +
2 bytes (16-bit), scaled by `SoundDriver.tempo`
(frames = tempo x delay >> 8 with an 8-bit carry). Delay 0 runs the next
command in the same frame.

`PlaySongWithSamples(song, samples, track)` lets one PCM track take the
sample of each note from a list, one after the other, in place of its own.

| byte | params | meaning |
| --- | --- | --- |
| 00-7F | - | PSG length/duty byte = byte - 4 |
| 80-8F | - | PSG duty byte = (byte & 63) << 6 |
| 90-9F | lo, hi, n | replay n events from track position hi:lo (which points at a delay), then return; the 9X's own delay is played after the last one. Low nibble != 15 also sets the duty byte to nibble - 4 |
| A0-AF | [v], id | note on: volume v in the low 3 bits (bit 3: a byte follows); sample id (>= 0xF0: 12-bit with the next byte). PSG tracks: square duty byte / wave shape |
| B0-BF | [v], id, s8 | as A0, pitch offset s8 semitones from the sample's rate |
| C0-CF | [v] | PCM: volume change; PSG: retrigger |
| D0-DF | [v], n | PSG square/wave: pitch = semitone n above C2 (x32); noise: setting n (table `0x5E70C0`); PCM: volume change (pitch kept) |
| E0-EF | - | note off |
| F0 | p | pan: <= 63 one side at p/63, else the other at (127-p)/63 |
| F1 | p | vibrato depth (LFO table `0x5EF30C`) |
| F2 | p / 1xxx | detune in 1/32 semitones: p - 64, or 12-bit - 0x400 |
| F3 | (2 bytes on PCM tracks) | loop point: the track restarts here when the song loops |
| F4 / F5 | p | volume envelope speeds |
| F6 | p | instrument: the sample of `SoundDriver.instruments[p]` replaces those of the notes (unused by the songs) |
| F7 / F8 / F9 | p | channel effects (SetEchoVolume / SetEchoDelay / SetVoiceEcho) |
| FA | s8 | not 0: an optional part starts, silent while `SoundDriver.plays_optional_parts` is 0; 0: it ends |
| FB | p | song volume (`SoundDriver.song_volume`, 128 = full) |
| FC | - | no-op |
| FD | - | end of track |
| FE | - | end of track, restarts with the song loop |
| FF | 00 / nn | end of song / loop all tracks to their F3 points |

Pitch: PCM note index into `0x5ECCCC` (signed, -1536..1535); PSG index
into `0x5ED8CC` (GB frequency register | 0x8000; index 0 = register 44 =
C2). The wave channel picks a 16-byte waveform from `0x5E66C0` (or
`0xF2710` for shape ids >= 0x80) by shape x 16 + volume. PCM volume:
table `0x5E70CC[v][pan]` (the mixer reads the channel volume byte as v and
its left / right pan bytes as pan, 0..63) is v times a pan gain that runs from
0 to 1 over pan 0..61 (about pan / 61, slightly S-shaped; 1 from 61 on). It is
not exactly `floor(v * gain)`: the original was evidently made with float math
that adds a small, column-dependent bias (`floor((v + ~0.04) * gain)` fits all
but 4 entries). The build regenerates it exactly as `(v * H + K) >> 14` from one
[H, K] pair per pan column (`src/data/pan_gains.json`). The 7 KB after it are
unread: a GB-style nibble table `(a*b//15) << 4 | a*c//15` and
`round(256 * 2^(n/384))` (the 1/16 copy of the PCM pitch table).

## Song source (tools/gxda/songs.py)

The song data is fully canonical (every delay and command in its shortest
form, no 9X calls used, tracks stored back to back after the table), so it
rebuilds from lossless MIDI files: see the module docstring.  Only
~1.5% of commands (PSG length/duty bytes, F3/F7-F9, end commands,
volume-0 notes) travel as sequencer-specific meta events.

## Playback-style export (tools/gxda/music.py, `export_sound.py preview`)

`export_sound.py sf2` / `midi`: one MIDI channel per track (noise on the
drum channel with a noise kit, key = noise setting), PCM program = sample
id (bank = id / 128), PSG square/wave programs in bank 3, root key 60 =
a sample's recorded rate, detune as pitch bend (range 12), one pass with
`loopStart`/`loopEnd` markers. Not exported: vibrato, volume envelopes,
channel effects, which side F0 pans to (assumed MIDI-like), the PSG/PCM
mixing ratio, and the SFX sequences.

## Names of the sound effects

The names in `src/data/sfx_direct.json` come from where the game plays the effects, not from
listening. "?" marks a guess.

| Number | Name | Played for |
|---|---|---|
| 0 | `cursor` | moving in a menu |
| 1 | `confirm` | accept |
| 2 | `cancel` | the B button |
| 3 | `error` | an invalid choice |
| 4 | `card_flip` | ? a card turns in its zone |
| 5 | `card_slide` | ? a card moves to another zone |
| 6 | `card_vanish` | a card disappears in a light |
| 7 | `card_break` | a card breaks to pieces, and showing a card |
| 8 | `card_clash` | two monsters battle |
| 9 | `impact` | ? the same; "Timber!!!", "Crack!" |
| 10 | `turn_pass` | the hand that passes the turn |
| 11 | `chain` | the Chain banner |
| 12 | `effect_trigger` | ? the screen of an effect that triggers |
| 13 | `card_activate` | ? the screen of an activated card |
| 14 | `lp_damage` | LP go down |
| 15 | `lp_gain` | LP go up |
| 16 | `duel_start` | the Duel banner |
| 17 | `destiny_board_letter` | a letter of Destiny Board |
| 18 | `final_countdown_flame` | a flame of Final Countdown |
| 19 | `duel_win` | the Win banner |
| 20 | `duel_lose` | the Lose banner |
| 21 | `duel_draw` | the Draw banner |
| 22 | `success` | SUCCEEDED, a right answer |
| 23 | `failure` | FAILED, a wrong answer |
| 24 | `cutin_1` | ? the cut-in of a character |
| 25 | `cutin_2` | ? |
| 26 | `winged_kuriboh` | after the credits |
| 27 | `exam_page` | ? turning a page of the written exam |
| 28 | `door_knock` | "Knock knock knock..." |
| 29 | `coin_toss` | the coin screen |
| 30 | `dice_roll` | the dice screen |
| 31 | `splash` | a duelist falls into the ocean |
| 32 | `ocean_waves` | the beach |
| 33 | `drum_roll` | ? "This year's queen is..." |
| 34 | `cheering` | introductions, victories |
| 35 | `cymbal_crash` | ? right after 33 |
| 36 | `school_bell` | after school |
