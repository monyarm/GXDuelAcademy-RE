#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

void ClearSprites(void *map);
void BgResetOffsets(void);
void LoadExodiaWin(void);
void LoadDestinyBoardWin(void);
void LoadFinalCountdownWin(void);

void OpenSpecialWin(u16 kind) {
    FastClearMemory(&SpecialWinScreen, sizeof(SpecialWinScreen));
    FastClearMemory(&VRAM, 0x2000);
    ClearSprites(&ScreenWork);
    SysState.vblank_callback = NULL;
    BgResetOffsets();
    SpecialWinScreen.kind = kind;
    switch (kind) {
        case WIN_EXODIA:
            LoadExodiaWin();
            break;
        case WIN_DESTINY_BOARD:
            LoadDestinyBoardWin();
            break;
        case WIN_FINAL_COUNTDOWN:
            LoadFinalCountdownWin();
            break;
    }
    SpecialWinScreen.step = 0;
}
