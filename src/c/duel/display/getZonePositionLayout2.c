#include "global.h"
#include "structs/FieldPosition.h"
#include "structs/TextState.h"
#include "game/duel.h"
u32 GetHandPositionLayout2(s32 player, s32 n);

/* the screen position of a zone (or of the n-th card of a hand) */
u32 GetZonePositionLayout2(s32 player, s32 zone, s32 n, u8 mode) {
    u16 x, y;

    if (zone == ZONE_HAND) {
        u32 position = GetHandPositionLayout2(player, n);

        x = position;
        y = SCREEN_Y(position);
    } else {
        if (zone > ZONE_FIELD) n = 0;
        x = field_positions_8[player][zone + n].x;
        y = field_positions_8[player][zone + n].y;
        if (mode == 2) {
            switch (zone) {
                case ZONE_MONSTER:
                case ZONE_FIELD:
                case ZONE_GRAVEYARD:
                case ZONE_REMOVED:
                    if (player != 0) y -= 48;
                    else y += 32;
            }
        }
    }
    return POSITION(x, y);
}
