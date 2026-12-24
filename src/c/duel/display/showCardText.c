#include "global.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

u16 ScrollCardTextKeys(void);
void DrawCardText(u16 shown);
void DrawCardArtWithDescription(u8 location);

/* shows a card with its text over the duel while R is held; 1 when it is over */
s32 ShowCardText(u8 location) {
    if (DuelState.screen_running || PromptState.unk_0_0) {
        DuelFieldState.unk_6 = 0;
        DuelFieldState.unk_0_17 = 0;
        DuelFieldState.step = 0;
        REG_DISPCNT &= ~(DISPCNT_WIN0 | DISPCNT_WIN1);
        DuelFieldState.flags &= ~FIELD_COVERED;
        ClearScreenFade();
        return 1;
    }
    switch (DuelFieldState.step) {
        case 0:
            DuelFieldState.flags |= FIELD_COVERED;
            REG_WIN0H = 240;
            REG_WIN0V = 0x90A0;
            REG_WIN1H = 0x10E8;
            REG_WIN1V = 0x1878;
            REG_WININ = 0x3F3F;
            REG_WINOUT = 47;
            REG_BLDCNT = 0x3F40;
            REG_BLDALPHA = 0;
            REG_BLDY = 0;
            DrawCardArtWithDescription(location);
            DuelFieldState.step++;
            return 0;
        case 1:
            REG_DISPCNT |= DISPCNT_WIN0 | DISPCNT_WIN1;
            DuelFieldState.step++;
            return 0;
        case 2:
            REG_BLDALPHA = (u8)(DuelFieldState.unk_6 * 4) | (u8)(16 - DuelFieldState.unk_6 * 4) << 8;
            if (++DuelFieldState.unk_6 > 4) {
                REG_BLDCNT = 206;
                DuelFieldState.unk_6 = 0;
                DuelFieldState.step++;
            }
            DrawCardText(1);
            return 0;
        case 3:
            REG_BLDY = DuelFieldState.unk_6 * 2;
            if (++DuelFieldState.unk_6 > 4) {
                DuelFieldState.unk_6 = 0;
                DuelFieldState.step++;
            }
            DrawCardText(0);
            return 0;
        case 4:
            if (ScrollCardTextKeys()) {
                DuelFieldState.unk_0_17 = 0;
                DuelFieldState.step++;
            }
            return 0;
        case 5:
            REG_BLDY = 8 - DuelFieldState.unk_6 * 2;
            if (++DuelFieldState.unk_6 > 4) {
                REG_BLDCNT = 0x3F40;
                DuelFieldState.unk_6 = 0;
                DuelFieldState.step++;
            }
            DrawCardText(0);
            return 0;
        case 6:
            REG_BLDALPHA = (u8)(16 - DuelFieldState.unk_6 * 4) | (u8)(DuelFieldState.unk_6 * 4) << 8;
            if (++DuelFieldState.unk_6 > 4) {
                DuelFieldState.unk_6 = 0;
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
