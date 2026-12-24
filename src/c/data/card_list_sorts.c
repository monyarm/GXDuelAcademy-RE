#include "global.h"
#include "game/card_list.h"
#include "game/obj_frame.h"

s32 CompareCardNumbers(u16 list, s32 a, s32 b);
s32 CompareCardNames(u16 list, s32 a, s32 b);
s32 CompareCardAtk(u16 list, s32 a, s32 b);
s32 CompareCardDef(u16 list, s32 a, s32 b);
s32 CompareCardKinds(u16 list, s32 a, s32 b);
s32 CompareCardRaces(u16 list, s32 a, s32 b);
s32 CompareCardAttributes(u16 list, s32 a, s32 b);
s32 CompareCardSubtypes(u16 list, s32 a, s32 b);
s32 CompareCardLevels(u16 list, s32 a, s32 b);
s32 CompareListEntries(u16 list, s32 a, s32 b);
s32 CompareListOrder(u16 list, s32 a, s32 b);
s32 CompareCardListUnowned(u16 list, s32 a, s32 b);

/* the orders of a card list */
const CompareCardListEntries card_list_sorts[] = {
    CompareCardNumbers, CompareCardNames,   CompareCardAtk,        CompareCardDef,
    CompareCardKinds,   CompareCardRaces,   CompareCardAttributes, CompareCardSubtypes,
    CompareCardLevels,  CompareListEntries, CompareListOrder,      CompareCardListUnowned,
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
