#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"
extern struct
{
    u16 page:4;
    u16 unk_0_4:8;
    u16 unk_0_12:4;
    u8 unk_2[146];
} SpecialWinScreen;
void ClearSprites(void *map);
void BgResetOffsets(void);
void F_08083970(void);
void F_08084758(void);
void F_08082824(void);

/* opens one of the three pages */
void F_08084328(u16 page) {
    FastClearMemory(&SpecialWinScreen, sizeof(SpecialWinScreen));
    FastClearMemory(&VRAM, 0x2000);
    ClearSprites(&ScreenWork);
    SysState.vblank_callback = NULL;
    BgResetOffsets();
    SpecialWinScreen.page = page;
    switch (page) {
        case 0:
            F_08083970();
            break;
        case 1:
            F_08084758();
            break;
        case 2:
            F_08082824();
            break;
    }
    SpecialWinScreen.unk_0_4 = 0;
}
