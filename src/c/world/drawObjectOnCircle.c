#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/ObjAnime.h"
#include "structs/TextState.h"
#include "game/objanime.h"
extern const s16 sine_table[];

/* draws the object on a circle around the middle of the screen */
void DrawObjectOnCircle(s32 radius, s32 n, u8 angle) {
    u8 step = -(n * 128) / 8;
    s32 x, y;

    angle = angle + step;
    x = (radius * sine_table[angle & 127]) / 256 + 120;
    y = (radius * sine_table[(angle + 32) & 127]) / 256 + 80;
    ObjAnimeDraw(&EndingScreen.objects[1], POSITION(x, y), 0, 1);
}
