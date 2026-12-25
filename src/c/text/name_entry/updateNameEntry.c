#include "global.h"
#include "game/gfx.h"

u16 UpdateJapaneseNameEntry(void);
u16 UpdateLatinNameEntry(void);

s32 UpdateNameEntry(void) {
    u16 done;

    if (!IS_JAPANESE_ROM()) done = UpdateLatinNameEntry();
    else done = UpdateJapaneseNameEntry();
    return done;
}
