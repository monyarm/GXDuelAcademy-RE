#include "global.h"
#include "card_ids.h"
#include "card_predicates/can_place_spell_counter_limit_1_cases.inc"
#include "card_predicates/can_place_spell_counter_limit_3_cases.inc"
#include "card_predicates/can_place_spell_counter_unlimited_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "game/duel_tiles.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldView.h"

u16 GetCursorPlace(void);
s32 GetCardAtPlace(u16 place);
u16 PlaceToCursor(u16 place);
u32 GetCursorPosition(u16 place);
void DrawFieldNumber(u32 position, u16 number, u8 digits, u16 palette, u16 padded, u8 priority);

#define BOX_DISTANCE 10 /* from one box up to the next */

/* a number in its box */
#define DRAW_COUNTER(number, tile)                                \
    DrawFieldNumber(POSITION(x + 21, y + 2), number, 3, 1, 1, 0); \
    AddOamEntry(POSITION(x, y), OBJ_32x16, tile)

#define CARD LOCATION_CARD(location)

/* over the card under the cursor, its turns and its Spell Counters in a speech bubble */
void DrawCursorCardCounter(void) {
    u16 place = GetCursorPlace();
    u8 zone = PLACE_ZONE(place); /* not read, the test below computes it again */
    s32 location = GetCardAtPlace(place);
    u16 turns = 0;
    u16 spell_counters = 0;
    u16 cursor, x, y;
    u32 position;

    if (location == LOCATION_NONE || DuelFieldState.flags & FIELD_MARKS_HIDDEN) return;
    if (PLACE_ZONE(place) == ZONE_HAND) return;
    switch (card_number_to_id[CARD.card]) {
        CAN_PLACE_SPELL_COUNTER_LIMIT_1_CASES
        CAN_PLACE_SPELL_COUNTER_LIMIT_3_CASES
        CAN_PLACE_SPELL_COUNTER_UNLIMITED_CASES
        if (CARD.face_up) spell_counters = CARD.spell_counters;
        break;
        case CARD_SWORDS_OF_REVEALING_LIGHT:
        case CARD_SPARK_GUN:
            if (CARD.face_up && CARD.turn_counter < 3u) turns = 3 - CARD.turn_counter;
            break;
        case CARD_NIGHTMARES_STEELCAGE:
            if (CARD.face_up && CARD.turn_counter < 2u) turns = 2 - CARD.turn_counter;
            break;
        case CARD_ORD_4877:
        case CARD_ORD_4890:
        case CARD_LEGENDARY_FIEND:
        case CARD_DARK_SNAKE_SYNDROME:
        case CARD_WAVE_MOTION_CANNON:
        case CARD_BALLOON_LIZARD:
        case CARD_BIG_CORE:
        case CARD_B_E_S_CRYSTAL_CORE:
            if (CARD.face_up) {
                turns = CARD.turn_counter;
                if (turns > 999) turns = 999;
            }
            break;
    }
    switch (PLACE_ZONE(CARD.zone)) {
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
            break;
        default:
            turns = 0;
            spell_counters = 0;
            break;
    }
    if (turns == 0 && spell_counters == 0) return;
    cursor = PlaceToCursor(place);
    position = GetCursorPosition(cursor);
    x = SCREEN_X(position);
    y = SCREEN_Y(position) - 8;
    if (DuelFieldState.layout == 2) {
        switch (FieldView.view) {
            case FIELD_VIEW_LOWER:
                if (CURSOR_ROW(cursor) > 2) return;
                break;
            case FIELD_VIEW_MIDDLE:
                if (CURSOR_ROW(cursor) < 2 || CURSOR_ROW(cursor) > 3) return;
                y += 2;
                break;
            case FIELD_VIEW_UPPER:
                if (CURSOR_ROW(cursor) <= 2) return;
                break;
        }
    }
    AddOamEntry(POSITION(x, y), OBJ_8x8, DUEL_TILE_BUBBLE_TAIL);
    y -= BOX_DISTANCE;
    if (turns != 0) {
        DRAW_COUNTER(turns, DUEL_TILE_TURN_COUNTER_BOX);
        y -= BOX_DISTANCE;
    }
    if (spell_counters != 0) {
        DRAW_COUNTER(spell_counters, DUEL_TILE_COUNTER_BOXES);
    }
}
