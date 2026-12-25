#include "global.h"
#include "game/bg.h"
#include "structs/ScreenWork.h"

/* 0 if there is none */
s32 CopyEnteredName(u8 *name) {
    s32 i;

    if (!NAME_ENTRY_SCREEN->cancelled) {
        FastClearMemory(name, 9);
        for (i = 0; i < 8; i++) *name++ = NAME_ENTRY_SCREEN->name[i];
        return 1;
    }
    return 0;
}
