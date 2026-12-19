#include "global.h"
#include "structs/ScreenWork.h"

void F_080E843C(u32 a0) {
    ObjAnimeDraw((u32)&ScreenWork + 48, a0, 0, 0);
    ObjAnimeUpdate((u32)&ScreenWork + 48);
}
