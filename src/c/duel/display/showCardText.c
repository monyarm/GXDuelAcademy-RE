#include "global.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

u16 ScrollCardTextKeys(void);
void DrawCardText(u16 shown);
void LoadCardTextWindow(u8 location);

/* while R is held; 1 when it is over */
s32 ShowCardText(u8 location) {
    if (DuelState.screen_running || PromptState.unk_0_0) {
        DuelFieldState.frames = 0;
        DuelFieldState.show_step = 0;
        DuelFieldState.step = 0;
        REG_DISPCNT &= ~(DISPCNT_WIN0 | DISPCNT_WIN1);
        DuelFieldState.flags &= ~FIELD_COVERED;
        ClearScreenFade();
        return 1;
    }
    switch (DuelFieldState.step) {
        case 0:
            DuelFieldState.flags |= FIELD_COVERED;
            REG_WIN0H = WINDOW_RANGE(0, 240);
            REG_WIN0V = WINDOW_RANGE(144, 160);
            REG_WIN1H = WINDOW_RANGE(16, 232);
            REG_WIN1V = WINDOW_RANGE(24, 120);
            REG_WININ = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
            REG_WINOUT = WINCNT_BG0 | WINCNT_BG1 | WINCNT_BG2 | WINCNT_BG3 | WINCNT_BLD;
            REG_BLDCNT = BLDCNT_STD | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
            REG_BLDALPHA = 0;
            REG_BLDY = 0;
            LoadCardTextWindow(location);
            DuelFieldState.step++;
            return 0;
        case 1:
            REG_DISPCNT |= DISPCNT_WIN0 | DISPCNT_WIN1;
            DuelFieldState.step++;
            return 0;
        case 2:
            REG_BLDALPHA = BLEND_WEIGHTS(DuelFieldState.frames * 4, BLEND_FULL - DuelFieldState.frames * 4);
            if (++DuelFieldState.frames > 4) {
                REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3);
                DuelFieldState.frames = 0;
                DuelFieldState.step++;
            }
            DrawCardText(1);
            return 0;
        case 3:
            REG_BLDY = DuelFieldState.frames * 2;
            if (++DuelFieldState.frames > 4) {
                DuelFieldState.frames = 0;
                DuelFieldState.step++;
            }
            DrawCardText(0);
            return 0;
        case 4:
            if (ScrollCardTextKeys()) {
                DuelFieldState.show_step = 0;
                DuelFieldState.step++;
            }
            return 0;
        case 5:
            REG_BLDY = 8 - DuelFieldState.frames * 2;
            if (++DuelFieldState.frames > 4) {
                REG_BLDCNT = BLDCNT_STD | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
                DuelFieldState.frames = 0;
                DuelFieldState.step++;
            }
            DrawCardText(0);
            return 0;
        case 6:
            REG_BLDALPHA = BLEND_WEIGHTS(BLEND_FULL - DuelFieldState.frames * 4, DuelFieldState.frames * 4);
            if (++DuelFieldState.frames > 4) {
                DuelFieldState.frames = 0;
                DuelFieldState.step++;
            }
            DrawCardText(1);
            return 0;
        case 7:
            REG_DISPCNT &= ~(DISPCNT_WIN0 | DISPCNT_WIN1);
            DuelFieldState.step++;
            return 0;
        case 8:
            DuelFieldState.flags &= ~FIELD_COVERED;
            DuelFieldState.step++;
            return 0;
        default:
            ClearScreenFade();
            DuelFieldState.step = 0;
            return 1;
    }
    return 0;
}
