#include "global.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"

extern u32 IrqHandlerTable[];
void SlideSetupTextApart(void);
void DrawSlidingBox(void);
s32 FadeOutToWhite(u32 speed);
u16 FadeInFromWhite(u32 speed);
void DrawAllZones(void);

s32 RevealDuelField(void) {
    switch (DuelFieldState.step) {
        case 0:
            REG_WIN0H = WINDOW_RANGE(0, 240);
            REG_WIN0V = WINDOW_RANGE(80, 80);
            REG_WININ = WINCNT_ALL | WINCNT_BLD;
            REG_WINOUT = WINCNT_BLD | WINCNT_OBJ | WINCNT_BG3 | WINCNT_BG0;
            REG_DISPCNT = DISPCNT_WIN0 | DISPCNT_OBJ | DISPCNT_BG3 | DISPCNT_BG2 | DISPCNT_BG1;
            DuelFieldState.frames = 0;
            DuelFieldState.step++;
            break;
        case 1:
            DuelFieldState.frames += 1 << SAVE_ANIMATION_SPEED;
            REG_WIN0V = WINDOW_RANGE_BYTES(80 - DuelFieldState.frames, DuelFieldState.frames + 80);
            if (DuelFieldState.frames > 79) {
                DuelFieldState.frames = 0;
                REG_IME = 0;
                REG_IE &= ~IE_HBLANK;
                IrqHandlerTable[1] = (u32)SlideSetupTextApart;
                REG_IME = 1;
                REG_IME = 0;
                REG_IE |= IE_HBLANK;
                REG_IME = 1;
                REG_DISPCNT |= DISPCNT_BG0;
                DuelFieldState.step++;
            }
            break;
        case 2:
            DuelFieldState.frames += 1 << SAVE_ANIMATION_SPEED;
            DrawSlidingBox();
            if (DuelFieldState.frames > 39) {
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
