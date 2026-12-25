#include "global.h"
#include "game/gfx.h"
#include "structs/Duelist.h"
#include "structs/DuelField.h"

void DrawFieldNumber(u32 position, u32 number, u32 digits, u32 palette, u32 padded, u32 priority);

void DrawHandCount(u8 player) {
    u32 count = Duelist[player].hand_count;

    DrawFieldNumber(SCREEN_POSITION(231, 116 - player * 104), count, 3, 2, 1, 1);
}
