#include "global.h"
#include "game/field.h"

/* `card` is its number */
void DrawTokenInZone(u32 player, u32 zone, u16 defense, u16 card) {
    if (zone <= 10) DrawZone(player, zone, card != 0, CARD_FRAME_TOKEN, 0, defense, 1);
}
