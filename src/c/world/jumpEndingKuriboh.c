#include "global.h"
#include "structs/ObjAnime.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/EndingScreen.h"

extern const u16 sine_table[];
void ClearScreenFade(void);
s32 FadeOutWith(s32 speed, u32 control);
void ObjAnimeSetAnim(struct ObjAnime *obj, u16 anim, u16 loop);

/* it takes off, jumps over the card and falls behind it while the screen turns dark */
s32 JumpEndingKuriboh(void) {
    s32 x, y;

    switch (EndingScreen.substep) {
        case 0:
            ObjAnimeDraw(&EndingScreen.objects[0], SCREEN_POSITION(56, 16), 0, 0);
            if (!ObjAnimeUpdate(&EndingScreen.objects[0])) {
                ObjAnimeSetAnim(&EndingScreen.objects[0], 1, 1);
                EndingScreen.substep++;
            }
            return 0;
        case 1: {
            u8 time = EndingScreen.count++;

            x = time * 14 / 32 + 56;
            y = -(sine_table[EndingScreen.count] * 48 / 256) + 8;
            ObjAnimeDraw(&EndingScreen.objects[0], POSITION(x, y), 0, 0);
            ObjAnimeUpdate(&EndingScreen.objects[0]);
            if (EndingScreen.count > 31) {
                ClearScreenFade();
                ObjAnimeSetAnim(&EndingScreen.objects[0], 2, 1);
                EndingScreen.count = 0;
                EndingScreen.substep++;
            }
            return 0;
        }
        case 2: {
            u8 time = EndingScreen.count++;

            x = time * 14 / 96 + 70;
            y = -(sine_table[(u8)(EndingScreen.count / 3) + 32] * 48 / 256) + 8;
            FadeOutWith(1, BLDCNT_BLACK | BLDCNT_BG3);
            ObjAnimeDraw(&EndingScreen.objects[0], POSITION(x, y), 0, 0);
            ObjAnimeUpdate(&EndingScreen.objects[0]);
            if (EndingScreen.count > 95) {
                REG_WIN0V = WINDOW_RANGE(57, 105);
                REG_WIN0H = WINDOW_RANGE(83, 163);
                REG_WININ = WINCNT_ALL;
                REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
                REG_DISPCNT = DISPCNT_OBJ | DISPCNT_WIN0;
                ObjAnimeSetAnim(&EndingScreen.objects[0], 3, 0);
                EndingScreen.count = 0;
                EndingScreen.substep++;
            }
            return 0;
        }
    }
    ObjAnimeDraw(&EndingScreen.objects[0], SCREEN_POSITION(84, 8), 0, 0);
    return 1;
}
