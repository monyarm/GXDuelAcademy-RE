#include "global.h"
#include "structs/SaveData.h"
#include "game/fade.h"
#include "game/save.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 MenuTextCanvas[];
void ResetBgAffine(void);
void LoadDebugFont(void);
void BgResetOffsets(void);
void ClearScreenFade(void);
void *SetTextCanvas(void *pixels);
void DrawPushSelectButton(void);
void DrawLanguageSelectCard(u16 choice);
void FillLanguageSelectTileMap(void);
u16 FadeIn(s32 speed);

u32 StartLanguageSelect(void) {
    switch (SysState.step_3) {
        case 0:
            SysState.gfx_flags = 0;
            REG_DISPCNT = 0;
            SysState.step_3 = SysState.gfx_flags + 1;
            break;
        case 1:
            ResetBgAffine();
            LoadDebugFont();
            BgResetOffsets();
            ClearScreenFade();
            SetTextCanvas(MenuTextCanvas);
            DrawPushSelectButton();
            DrawLanguageSelectCard(LANGUAGE_SELECT_SCREEN->card);
            FillLanguageSelectTileMap();
            SysState.step_3++;
            break;
        default:
            REG_DISPCNT |= DISPCNT_BG0;
            return FadeIn(SAVE_ANIMATION_SPEED + 1);
    }
    return 0;
}
