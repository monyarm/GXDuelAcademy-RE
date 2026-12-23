#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"

extern const u8 sprites_field_hands[];
u32 GetCardAtPlace(u16 place);
#define PLACE(player, zone, index) ((u8)PLAYER_ZONE(player, zone) | (u8)(index) << 8)
u16 TestCardFlagAt(u32 location, u32 flag);
u16 PlaceToCursor(u32 place);
u32 GetPlacePoint(u16 cursor);
void F_080E3DA8(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* draws a bouncing mark over each monster of the turn player that can attack (field layout 0) */
void DrawAttackerMarksLayout0(void) {
    s32 i;

    if (!(DuelFieldState.flags & 128)) {
        F_080E3DA8((u8 *)&OBJ_VRAM + 0x1180,
                   sprites_field_hands + (DUEL_FIELD->select.turn_player * 2 + 44) * 512, 2, 2, 16);
        DuelFieldState.flags |= 128;
    }
    for (i = 0; i < 5; i++) {
        u32 location = GetCardAtPlace(PLACE(DUEL_FIELD->select.turn_player & 1, ZONE_MONSTER, i));

        if (location != LOCATION_NONE && TestCardFlagAt(location, CARD_FLAG_CAN_ATTACK)) {
            u32 position =
                GetPlacePoint(PlaceToCursor(PLACE(DUEL_FIELD->select.turn_player & 1, ZONE_MONSTER, i)));
            u16 x = position;
            u16 y = position >> 16;
            u32 bounce = SysState.frame_count >> 2 & 3;

            s32 rise;

            if (bounce == 3) bounce = 1;
            rise = bounce - 12;
            AddOamEntry(x | (y + rise) << 16, 64, 140);
        }
    }
}
