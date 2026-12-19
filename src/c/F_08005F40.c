#include "global.h"
#include "structs/Duelist.h"


void F_08005F40(void) {
    *(u32 *)&Duelist = 0;
    DrawDialogueNumber(40, 1, 0);
}
