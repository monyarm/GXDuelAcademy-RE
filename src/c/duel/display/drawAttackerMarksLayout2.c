#include "global.h"
#include "game/duel.h"
u32 GetCardAtPlace(u16 place); /* a u8 in game/field.h */
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"
#include "structs/FieldView.h"

extern const u8 sprites_field_hands_c[];
u16 PlaceToCursor(u32 place);
u32 GetPlacePositionLayout2(u16 cursor);
u16 TestCardFlagAt(u32 location, u32 flag);
void F_080E3DA8(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* draws a marker over the monsters of the duelist whose turn it is that can attack */
void DrawAttackerMarksLayout2(void) {
    s32 i;

    if (!(DuelFieldState.flags & 128)) {
        F_080E3DA8((u8 *)&OBJ_VRAM + 0x1180,
                   sprites_field_hands_c + (DUEL_FIELD->select.turn_player * 4 + 24) * 512, 2, 4, 16);
        DuelFieldState.flags |= 128;
    }
    for (i = 0; i <= 4; i++) {
        u32 card = GetCardAtPlace((u8)PLAYER_ZONE(DUEL_FIELD->select.turn_player & 1, 0) | (u8)i << 8);
        u32 position;
        u16 x, y;
        s32 bounce;

        if (card == LOCATION_NONE || !TestCardFlagAt(card, CARD_FLAG_CAN_ATTACK)) continue;
        position = GetPlacePositionLayout2(
            PlaceToCursor((u8)PLAYER_ZONE(DUEL_FIELD->select.turn_player & 1, 0) | (u8)i << 8));
        x = position;
        y = position >> 16;
        if (DUEL_FIELD->select.turn_player == 0) {
            if (FieldView.view == 3) y = 135;
        } else {
            if (FieldView.view == 1) y = 496;
        }
        bounce = SysState.frame_count >> 2 & 3;
        if (bounce == 3) bounce = 1;
        AddOamEntry((x - 7) | (y - 12 + bounce) << 16, 0x8080, 0x48C);
    }
}
