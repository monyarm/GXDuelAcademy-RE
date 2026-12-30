#include "global.h"
#include "game/deck_edit_boxes.h"

/* nothing reads these */
const u16 deck_edit_unused_columns[] = {0, 0};

/* x of the columns */
const u16 deck_edit_card_columns[] = {25, 49, 65, 81, 97, 113, 129, 145, 161, 177};

const struct ObjFrame deck_edit_boxes[8] = {
    {4, {0}, {{0, 0, 0, OBJ_8x8}, {1, 1, 0, OBJ_16x8}, {32, 0, 2, OBJ_8x16}, {33, 1, 2, OBJ_16x16}}},
    {4, {0}, {{0, 1, 1, OBJ_8x8}, {2, 8, 1, OBJ_8x8}, {64, 1, 9, OBJ_8x8}, {66, 8, 9, OBJ_8x8}}},
    {4, {0}, {{0, 2, 2, OBJ_8x8}, {2, 7, 2, OBJ_8x8}, {64, 2, 8, OBJ_8x8}, {66, 7, 8, OBJ_8x8}}},
    {4, {0}, {{0, 1, 1, OBJ_8x8}, {2, 8, 1, OBJ_8x8}, {64, 1, 9, OBJ_8x8}, {66, 8, 9, OBJ_8x8}}},
    {4, {0}, {{0, 0, 0, OBJ_8x8}, {1, 5, 0, OBJ_16x8}, {32, 0, 2, OBJ_8x16}, {33, 5, 2, OBJ_16x16}}},
    {4, {0}, {{0, 1, 1, OBJ_8x8}, {1, 4, 1, OBJ_16x8}, {64, 1, 9, OBJ_8x8}, {65, 4, 9, OBJ_16x8}}},
    {4, {0}, {{0, 2, 2, OBJ_8x8}, {1, 3, 2, OBJ_16x8}, {64, 2, 8, OBJ_8x8}, {65, 3, 8, OBJ_16x8}}},
    {4, {0}, {{0, 1, 1, OBJ_8x8}, {1, 4, 1, OBJ_16x8}, {64, 1, 9, OBJ_8x8}, {65, 4, 9, OBJ_16x8}}},
};
