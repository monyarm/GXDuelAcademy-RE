#include "global.h"
#include "game/field.h"

/* a card on the field, or an empty zone (LOCATION_NONE) */
void DrawCardInZone(u32 player, u32 zone, u16 face_up, u16 defense, u32 location) {
    if (zone <= 10)
        DrawZone(player, zone, location != LOCATION_NONE, GetCardFrame(location), 0, defense, face_up);
}
