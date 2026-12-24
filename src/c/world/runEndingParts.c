#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"

extern const u8 scene_title_konami_logo[];
s32 RunEndingCongratulations(void);
s32 RunEndingCredits(void);
s32 RunEndingCard(void);
void BgResetOffsets(void);
void ClearScreenFade(void);
void FastClearMemory(void *dst, s32 size);
void DrawPictureOnScreen(u32, u32, u32, const void *scene, u32);
s32 FadeOut(u32);
s32 FadeIn(u32);

/* where the Winged Kuriboh has landed */
#define KURIBOH_PLACE SCREEN_POSITION(84, 8)

s32 RunEndingParts(void) {
    switch (EndingScreen.part) {
        case 0:
            if (RunEndingCongratulations()) EndingScreen.part++;
            return 0;
        case 1:
            if (RunEndingCredits()) {
                BgResetOffsets();
                EndingScreen.part++;
            }
            return 0;
        case 2:
            if (EndingScreen.last_card_shown) {
                SysState.vblank_callback = NULL;
                REG_DISPCNT |= DISPCNT_OBJ;
                EndingScreen.part++;
            }
            return 0;
        case 3:
            if (EndingScreen.part_step > 1) ObjAnimeDraw(&EndingScreen.objects[0], KURIBOH_PLACE, 0, 0);
            if (RunEndingCard()) EndingScreen.part++;
            return 0;
        case 4:
            ObjAnimeDraw(&EndingScreen.objects[0], KURIBOH_PLACE, 0, 0);
            if (++EndingScreen.substep > 95) {
                ClearScreenFade();
                REG_DISPCNT = DISPCNT_OBJ;
                REG_BLDCNT = BLDCNT_BLACK | BLDCNT_ALL | BLDCNT_BACKDROP;
                REG_BLDY = 0;
                EndingScreen.substep = 0;
                EndingScreen.part++;
            }
            return 0;
        case 5:
            ObjAnimeDraw(&EndingScreen.objects[0], KURIBOH_PLACE, 0, 0);
            if (FadeOut(1)) {
                FastClearMemory((u8 *)&VRAM + 0xF000, 0x800);
                DrawPictureOnScreen(0, 32, 358, scene_title_konami_logo, 0x1E00);
                REG_DISPCNT = DISPCNT_BG3;
                EndingScreen.substep = 0;
                EndingScreen.part++;
            }
            return 0;
        case 6:
            if (FadeIn(1)) {
                EndingScreen.substep = 0;
                EndingScreen.part++;
            }
            return 0;
        case 7:
            if (++EndingScreen.substep > 191) {
                EndingScreen.substep = 0;
                EndingScreen.part++;
            }
            return 0;
    }
    return 1;
}
