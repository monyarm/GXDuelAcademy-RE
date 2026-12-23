#include "global.h"
#include "game/bg.h"
#include "structs/ScreenWork.h"

/* copies the entered name; 0 if there is none */
s32 F_080A94A0(u8 *name) {
    s32 i;

    if (!NAME_ENTRY_SCREEN->unk_0_1) {
        FastClearMemory(name, 9);
        for (i = 0; i < 8; i++) *name++ = NAME_ENTRY_SCREEN->name[i];
        return 1;
    }
    return 0;
}
