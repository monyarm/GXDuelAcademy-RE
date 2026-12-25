#include "global.h"
#include "game/gfx.h"

void SetLanguage(u32 language);

void SetRomLanguage(void) {
    if (IS_JAPANESE_ROM()) SetLanguage(0);
    else SetLanguage(1);
}
