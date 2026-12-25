#include "global.h"
#include "game/duel.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/TokenRecord.h"

extern const struct TokenRecord token_records_lookup[];
void GetOriginalStats(s32 location, u32 *atk, u32 *def);

/* tiles of the bar at the bottom of the field */
enum InfoTile
{
    INFO_BLANK = 19,
    INFO_LEVEL,
    INFO_ATK,
    INFO_DEF,
    /* three before the digit 0 of each color */
    INFO_DIGITS = 23,
    INFO_DIGITS_RAISED = 36,
    INFO_DIGITS_LOWERED = 49,
};

#define INFO_CELL(offset)          (*(u16 *)((u8 *)&VRAM + (offset)))
#define DIGIT_TILE(number, digits) ((number) > 9 ? (number) % 10 + (digits) : (number) + (digits) + 3)

/* the tile of a digit in the color of the field's change; the last digit of a level above 9 */
#define GET_DIGIT(number, field, original)                                                       \
    tile = DIGIT_TILE(number, INFO_DIGITS);                                                      \
    if (LOCATION_CARD(location).field > original) tile = DIGIT_TILE(number, INFO_DIGITS_RAISED); \
    if (LOCATION_CARD(location).field < original) tile = DIGIT_TILE(number, INFO_DIGITS_LOWERED)

/* a value in 5 cells, right to left */
#define DRAW_VALUE(field, original, last)              \
    value = LOCATION_CARD(location).field;             \
    for (i = 0, cell = &INFO_CELL(last); i < 5; i++) { \
        if (i > 0 && value == 0) {                     \
            *cell = INFO_BLANK;                        \
        } else {                                       \
            GET_DIGIT(value % 10, field, original);    \
            *cell = tile;                              \
            value /= 10;                               \
        }                                              \
        cell--;                                        \
    }

/* the level, ATK and DEF of the card under the cursor */
void DrawCursorCardStats(u8 location) {
    u32 original_atk, original_def;
    u16 *cell = (u16 *)&VRAM;
    u32 original_level = LOCATION_CARD(location).level;
    u16 level;
    u16 tile, value;
    s32 i;

    GetOriginalStats(location, &original_atk, &original_def);
    if (IS_TOKEN_SLOT(LOCATION_SLOT(location)))
        original_level = token_records_lookup[LOCATION_CARD(location).card - 1].level;
    cell[0x257] = INFO_LEVEL;
    cell += 0x277;
    level = LOCATION_CARD(location).level;
    GET_DIGIT(level, level, original_level);
    *cell = tile;
    INFO_CELL(0x4B0) = INFO_ATK;
    DRAW_VALUE(atk, original_atk, 0x4BA)
    INFO_CELL(0x4F0) = INFO_DEF;
    DRAW_VALUE(def, original_def, 0x4FA)
    DuelFieldState.flags |= FIELD_INFO_STATS_DRAWN;
}
