#include "global.h"
#include "game/irq.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"

void SlideSetupTextApart(void);
void DrawSlidingBox(void);
s32 FadeOutToWhite(u32 speed);
u16 FadeInFromWhite(u32 speed);
void DrawAllZones(void);

#define MIDDLE        (SCREEN_HEIGHT / 2)
#define TEXT_DISTANCE 40 /* SlideSetupTextApart */
#define NEXT_FRAME()  DuelFieldState.frames += 1 << SAVE_ANIMATION_SPEED

/* the field shows from the middle on, in place of the setup screen; 1 at the end */
s32 RevealDuelField(void) {
    switch (DuelFieldState.step) {
        case 0:
            REG_WIN0H = FULL_WIDTH;
            REG_WIN0V = WINDOW_RANGE(MIDDLE, MIDDLE);
            REG_WININ = WINCNT_ALL | WINCNT_BLD;
            REG_WINOUT = WINCNT_BLD | WINCNT_OBJ | WINCNT_BG3 | WINCNT_BG0;
            REG_DISPCNT = DISPCNT_WIN0 | DISPCNT_OBJ | DISPCNT_BG3 | DISPCNT_BG2 | DISPCNT_BG1;
            DuelFieldState.frames = 0;
            DuelFieldState.step++;
            break;
        case 1:
            NEXT_FRAME();
            REG_WIN0V = WINDOW_RANGE_BYTES(MIDDLE - DuelFieldState.frames, DuelFieldState.frames + MIDDLE);
            if (DuelFieldState.frames >= MIDDLE) {
                DuelFieldState.frames = 0;
                REG_IME = 0;
                REG_IE &= ~IE_HBLANK;
                IrqHandlerTable[IRQ_HBLANK] = (u32)SlideSetupTextApart;
                REG_IME = 1;
                REG_IME = 0;
                REG_IE |= IE_HBLANK;
                REG_IME = 1;
                REG_DISPCNT |= DISPCNT_BG0;
                DuelFieldState.step++;
            }
            break;
        case 2:
            NEXT_FRAME();
            DrawSlidingBox();
            if (DuelFieldState.frames >= TEXT_DISTANCE) {
                REG_IME = 0;
                REG_IE &= ~IE_HBLANK;
                REG_IME = 1;
                REG_BG0VOFS = 0;
                REG_DISPCNT &= ~DISPCNT_WIN0;
                DuelFieldState.frames = 0;
                DuelFieldState.step++;
            }
            break;
        case 3:
            if (FadeOutToWhite(4)) {
                DrawAllZones();
                DuelFieldState.step++;
            }
            break;
        case 4:
            return FadeInFromWhite(4);
    }
    return 0;
}
