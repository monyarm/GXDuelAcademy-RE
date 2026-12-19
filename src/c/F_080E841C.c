#include "global.h"
#include "structs/ScreenWork.h"

void F_080E841C(u32 a0) {
    ObjAnimeDraw((u32)&ScreenWork + 28, a0, 0, 0);
    ObjAnimeUpdate((u32)&ScreenWork + 28);
}
