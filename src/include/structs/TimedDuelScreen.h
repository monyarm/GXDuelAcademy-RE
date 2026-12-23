#ifndef TIMED_DUEL_SCREEN_H
#define TIMED_DUEL_SCREEN_H

#include "structs/ObjAnime.h"

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct TimedDuelScreen
{
    u8 unk_0[0xA];
    u16 unk_A_0:4;
    u16 unk_A_4:8;
    u16 unk_A_12:4;
    u16 date_year:6; /* a struct Date without its padding */
    u16 date_month:4;
    u16 date_day:6;
    u16 unk_E;
    u8 unk_10[6];
    u8 entry_count:4;  /* rows of the list */
    u8 first_entry:4;  /* shown */
    u8 chosen_entry:4; /* 5 for none */
    u8 unk_17_4:4;
    u32 unk_18_0:12;
    u8 unk_18_12:1;
    u8 unk_18_13:1;
    u32 unk_18_14:9;
    u32 unk_18_23:4;
    u32 puzzle_step:4; /* _F_080EA36C */
    u32 unk_18_31:1;
    u8 unk_1C_0:3;
    u8 puzzle_screen_step:3; /* RunPuzzleScreen */
    u8 unk_1C_6:2;
    u8 unk_1D[1];
    u16 unk_1E;
    u32 unk_20;
    struct ObjAnime objects[2];       /* _F_080EB160, _F_080C98CC */
    struct ObjAnime scroll_arrows[2]; /* up, down (F_080EAFB0) */
}; /* size 0x74 */

extern struct TimedDuelScreen TimedDuelScreen;

/* the choice of the timed duel (0x080C9000) uses the start of the same memory */
struct TimedDuelSelect
{
    u8 unk_0[0xA];
    u8 unk_A_0:4;
    u8 unk_A_4:4;
    u8 unk_B_0:4;
    u8 pack_choice_open:1; /* TimedDuelPackChoiceSm runs instead of the list */
    u8 rules_open:1;       /* TimedDuelRulesPopupSm */
    u8 unk_B_6:2;
    u8 unk_C_0:2;
    u8 list_step:4; /* TimedDuelSelectionSm */
    u8 unk_C_6:2;
    u8 unk_D_0:2;
    u8 step:3; /* RunTimedDuelSelect */
    u8 unk_D_5:3;
    u8 unk_E[2];
};
#define TIMED_DUEL_SELECT ((struct TimedDuelSelect *)&TimedDuelScreen)

#endif
