#include "global.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"

void DrawTitleMenuFirstEntry(u32 position) {
    ObjAnimeDraw(&TITLE_SCREEN->objects[0], position, 0, 0);
    ObjAnimeUpdate(&TITLE_SCREEN->objects[0]);
}
