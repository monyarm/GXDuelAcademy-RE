#include "global.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"

void DrawNameEntryLetterPlace(void) {
    if (NAME_ENTRY_SCREEN->length <= 7u) {
        u32 x = NAME_ENTRY_SCREEN->length * 8;

        x += 88;
        ObjAnimeDraw(&NAME_ENTRY_SCREEN->objects[0], POSITION(x, 4), 0, 2);
    }
}
