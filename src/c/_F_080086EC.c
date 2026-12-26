#include "global.h"
#include "structs/DuelState.h"

void F_080086EC(u32 n) {
    u16 mask = 1 << n;

    DuelState.unk_63C &= ~mask;
}
