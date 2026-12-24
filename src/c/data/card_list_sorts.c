#include "global.h"
#include "game/card_list.h"
#include "game/obj_frame.h"

s32 F_080B708C(u16 list, s32 a, s32 b);
s32 F_080B70B0(u16 list, s32 a, s32 b);
s32 F_080B70E4(u16 list, s32 a, s32 b);
s32 F_080B711C(u16 list, s32 a, s32 b);
s32 F_080B7154(u16 list, s32 a, s32 b);
s32 F_080B7188(u16 list, s32 a, s32 b);
s32 F_080B71BC(u16 list, s32 a, s32 b);
s32 F_080B7228(u16 list, s32 a, s32 b);
s32 F_080B71F0(u16 list, s32 a, s32 b);
s32 CompareListEntries(u16 list, s32 a, s32 b);
s32 F_080B7260(u16 list, s32 a, s32 b);
s32 CompareCardListUnowned(u16 list, s32 a, s32 b);

/* the orders of a card list */
const CompareCardListEntries card_list_sorts[] = {
    F_080B708C, F_080B70B0, F_080B70E4, F_080B711C,         F_080B7154, F_080B7188,
    F_080B71BC, F_080B7228, F_080B71F0, CompareListEntries, F_080B7260, CompareCardListUnowned,
};

/* the four corners of the cursor F_080B7790 draws, in three sizes */
const struct ObjFrame deck_cursor_frames[] = {
    {
        4,
        {
            {0, 0, 0, 0, 0, 0, 0},
            {1, 3, 0, 0, 0, 0, 1},
            {32, 0, 1, 0, 0, 0, 2},
            {33, 3, 1, 0, 1, 0, 0},
        },
    },
    {
        4,
        {
            {0, 1, 1, 0, 0, 0, 0},
            {1, 2, 1, 0, 0, 0, 1},
            {64, 1, 8, 0, 0, 0, 0},
            {65, 2, 8, 0, 0, 0, 1},
        },
    },
    {
        4,
        {
            {0, 2, 2, 0, 0, 0, 0},
            {2, 9, 2, 0, 0, 0, 0},
            {64, 2, 7, 0, 0, 0, 0},
            {66, 9, 7, 0, 0, 0, 0},
        },
    },
};
