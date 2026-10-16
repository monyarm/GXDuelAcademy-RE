#include "global.h"

extern u32 PlayerDuelData;

void F_08005F40(void) {
    PlayerDuelData = 0;
    DrawDialogueNumber(40, 1, 0);
}
