#include "global.h"
#include "structs/PlayerDuelData.h"


void F_08005F40(void) {
    *(u32 *)&PlayerDuelData = 0;
    DrawDialogueNumber(40, 1, 0);
}
