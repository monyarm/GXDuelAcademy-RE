#include "global.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"

void DrawTitleMenuSecondEntry(u32 position) {
    ObjAnimeDraw(&TITLE_SCREEN->objects[1], position, 0, 0);
    ObjAnimeUpdate(&TITLE_SCREEN->objects[1]);
}
