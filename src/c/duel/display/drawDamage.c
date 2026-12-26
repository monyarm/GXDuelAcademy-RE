#include "global.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

void DrawDamageNumber(s32 x, s32 y, s32 number, s32 shape);

/* draws the damage to a player's life points, moving at the start with `animated` */
void DrawDamage(s32 player, s32 number, u16 animated) {
    s32 digits = 0;
    s32 rest = number;
    s32 x, y, palette, width, left, edge;

    do {
        digits++;
        rest /= 10;
    } while (rest != 0);
    if (SaveData.cards[0].simple_battle) {
        width = digits * 6;
        left = player * 80 + 80;
        x = width + left;
        if (width > 56) {
            switch (player) {
                case 0:
                    edge = x - 56;
                    x = edge + width;
                    break;
                case 1:
                    edge = x + 56;
                    x = edge - width;
                    break;
            }
        }
        y = 56;
        palette = 6;
    } else {
        width = digits * 6;
        left = player * 120 + 64;
        x = width + left;
        if (width > 56) {
            switch (player) {
                case 0:
                    edge = x - 56;
                    x = edge + width;
                    break;
                case 1:
                    edge = x + 56;
                    x = edge - width;
                    break;
            }
        }
        y = 72;
        palette = 2;
    }
    if (animated) palette -= HAS_BIT(SysState.frame_count, 2);
    DrawDamageNumber(x, y, -number, palette);
}
