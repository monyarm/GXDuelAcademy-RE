#include "global.h"

s32 DiscardCard(u32 a0, u32 a1) {
    MoveCardToGraveyard(a0, a1, 255);
    return 1;
}
