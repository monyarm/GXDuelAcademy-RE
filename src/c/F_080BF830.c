#include "global.h"
#include "structs/MapMenu.h"
#include "structs/PdaScreen.h"

extern const u8 scene_pda_ui_1[];
void FastClearMemory(void *dst, s32 size);
void BgResetOffsets(void);
void F_080C45E0(void *map, u32, u32, u32, u32, const void *scene);
void F_080C46A4(void);
void F_080C4BDC(void);
void ShowPdaScreen(void);

/* opens a PDA page, one step per call; 1 once it is shown */
s32 F_080BF830(void) {
    switch (PdaScreen.unk_12) {
        case 0:
            FastClearMemory(&OAM, sizeof(OAM));
            FastClearMemory((u8 *)&VRAM + 0x1000, 0x800);
            REG_DISPCNT &= ~DISPCNT_BG1;
            FastClearMemory((u8 *)&VRAM + 0x1800, 0x800);
            REG_BG0CNT = 0x304;
            F_080C45E0((u8 *)&VRAM + 0x1800, 0, 0, 15, 8, scene_pda_ui_1);
            REG_DISPCNT |= DISPCNT_BG1;
            REG_DISPCNT &= 0x97FF;
            BgResetOffsets();
            PdaScreen.unk_12++;
            break;
        case 1:
            F_080C46A4();
            PdaScreen.unk_12++;
            break;
        case 2:
            ShowPdaScreen();
            PdaScreen.unk_12++;
            break;
        case 3:
            F_080C4BDC();
            PdaScreen.unk_12 = 0;
            return 1;
    }
    return 0;
}
