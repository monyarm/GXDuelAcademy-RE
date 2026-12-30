#ifndef TIMED_DUEL_SCREEN_H
#define TIMED_DUEL_SCREEN_H

#include "structs/ObjAnime.h"

/* the sprites of the puzzle list; the cursors are among the digits */
enum PuzzleObject
{
    PUZZLE_BAR,
    PUZZLE_DIGITS,
    PUZZLE_ARROW_UP,
    PUZZLE_ARROW_DOWN,
    PUZZLE_OBJECT_COUNT,
};

/* the puzzle list (RunPuzzleScreen) */
struct TimedDuelScreen
{
    u16 solved[11];
    u8 entry_count:4;
    u8 first_entry:4;
    u8 chosen_entry:4;                           /* 5 for none */
    u16 chosen_puzzle:8 __attribute__((packed)); /* of the level, 4 to a row */
    u16 puzzle_count:8;
    u8 puzzle_open:1;       /* its duel or question runs instead of the list */
    u8 scroll_background:1; /* increments background_x and BG3HOFS each frame */
    u32 background_x:9;
    u32 open_step:4;
    u32 puzzle_step:4;
    u16 puzzle_substep:4 __attribute__((packed));
    u8 puzzle_screen_step:3;
    u8 unused_1C_6:2;
    u8 unused_1D[1];
    u16 slide;
    u16 (*run)(void);
    struct ObjAnime objects[PUZZLE_OBJECT_COUNT];
};
ASSERT_SIZE(TimedDuelScreen, 0x74);

extern struct TimedDuelScreen TimedDuelScreen;

/* the level under the cursor */
#define PUZZLE_LEVEL \
    ((TimedDuelScreen.first_entry + TimedDuelScreen.chosen_entry) % TimedDuelScreen.entry_count)

/* the choice of the timed duel (0x080C9000) uses the start of the same memory */
struct TimedDuelSelect
{
    u16 won[5];
    u16 chosen_tier:4; /* 5 for none */
    u16 chosen_duel:8; /* of the 20 of the tier, 4 to a row */
    u8 duel_open:1;
    u8 rules_open:1;
    u8 duel_step:4 __attribute__((packed));
    u8 list_step:4;
    u16 list_substep:4;
    u8 step:3;
    u8 unused_D_5:3;
    u16 slide;
    struct ObjAnime objects[2];
};
ASSERT_SIZE(TimedDuelSelect, 0x38);
#define TIMED_DUEL_SELECT ((struct TimedDuelSelect *)&TimedDuelScreen)

#endif
