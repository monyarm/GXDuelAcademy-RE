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

/* the four corners of the cursor DrawSortOrderCursor draws, in three sizes */
const struct ObjFrame sort_order_cursor_frames[] = {
    {
        4,
        {0},
        {
            {0, 0, 0, OBJ_8x8},
            {1, 3, 0, OBJ_16x8},
            {32, 0, 1, OBJ_8x16},
            {33, 3, 1, OBJ_16x16},
        },
    },
    {
        4,
        {0},
        {
            {0, 1, 1, OBJ_8x8},
            {1, 2, 1, OBJ_16x8},
            {64, 1, 8, OBJ_8x8},
            {65, 2, 8, OBJ_16x8},
        },
    },
    {
        4,
        {0},
        {
            {0, 2, 2, OBJ_8x8},
            {2, 9, 2, OBJ_8x8},
            {64, 2, 7, OBJ_8x8},
            {66, 9, 7, OBJ_8x8},
        },
    },
};
