#include "global.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

void F_080B8548(void) {
    if (!CardListScreen.unk_180C_0) AddOamEntry(SCREEN_POSITION(200, 16), 0x40, 0x2AD6);
}
