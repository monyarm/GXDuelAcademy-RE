#include "global.h"
#include "game/gfx.h"

u16 RunWesternBootScreens(void);
u16 RunJapaneseBootScreens(void);

s32 RunBootScreens(void) {
    u16 done;

    if (!IS_JAPANESE_ROM()) done = RunWesternBootScreens();
    else done = RunJapaneseBootScreens();
    return done;
}
