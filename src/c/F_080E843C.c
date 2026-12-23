#include "global.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"

void F_080E843C(u32 position) {
    ObjAnimeDraw(&TITLE_SCREEN->objects[1], position, 0, 0);
    ObjAnimeUpdate(&TITLE_SCREEN->objects[1]);
}
