#include "global.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"

void F_080A9750(void) {
    if (ScreenWork.unk_2_4 <= 7u) {
        u32 x = ScreenWork.unk_2_4 * 8;

        x += 88;
        ObjAnimeDraw(&ScreenWork.objects[0], POSITION(x, 12), 0, 2);
    }
}
