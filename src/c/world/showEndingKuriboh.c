#include "global.h"
#include "game/ending_picture.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/EndingScreen.h"

extern const void *const scene_card_rotation_winged_kuriboh[];

/* the card without its picture, and the Winged Kuriboh in its place */
u32 ShowEndingKuriboh(void) {
    struct EndingScreen *ending;
    s16 step;

    ObjAnimeDraw(&EndingScreen.objects[0], SCREEN_POSITION(56, 16), 0, 0);
    ending = &EndingScreen;
    step = ending->substep;
    if (step != 0) {
        if (step != 1) return 1;
        LoadEndingPicture(0, 16, 1, scene_card_rotation_winged_kuriboh[12], HALFWORD(0, 30));
        step = ending->substep;
    }
    ending->substep = step + 1;
    return 0;
}
