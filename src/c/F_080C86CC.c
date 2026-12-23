#include "global.h"

extern u32 CardTrade;

void F_080C86CC(void) {
    FastClearMemory(&CardTrade, 56);
}
