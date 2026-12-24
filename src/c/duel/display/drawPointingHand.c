#include "global.h"
#include "structs/DuelFieldState.h"

void DrawPointingHand(u8 kind, u8 player, u8 zone, u8 index, u16 frame) {
    switch (DuelFieldState.layout) {
        case 0:
            DrawPointingHandLayout0(kind, player, zone, index, frame);
            break;
        case 1:
            DrawPointingHandLayout1(kind, player, zone, index, frame);
            break;
        case 2:
            DrawPointingHandLayout2(kind, player, zone, index, frame);
            break;
    }
}
