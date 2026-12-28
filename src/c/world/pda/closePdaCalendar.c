#include "global.h"
#include "structs/PdaScreen.h"

extern const u8 scene_pda_ui_1[];
void FastClearMemory(void *dst, s32 size);
void BgResetOffsets(void);
void LoadSceneMap(void *map, u32, u32, u32, u32, const void *scene);
void LoadPdaIcons(void);
void DrawPdaPageHeader(void);
void ShowPdaScreen(void);

/* one step per call; 1 once the page is back */
s32 ClosePdaCalendar(void) {
    switch (PdaScreen.substep) {
        case 0:
            FastClearMemory(&OAM, sizeof(OAM));
            FastClearMemory(BG_MAP(2), 0x800);
            REG_DISPCNT &= ~DISPCNT_BG1;
            FastClearMemory(BG_MAP(3), 0x800);
            REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(3);
            LoadSceneMap(BG_MAP(3), 0, 0, 15, 8, scene_pda_ui_1);
            REG_DISPCNT |= DISPCNT_BG1;
            REG_DISPCNT &= (u16) ~(DISPCNT_BG3 | DISPCNT_WIN0 | DISPCNT_WIN1);
            BgResetOffsets();
            PdaScreen.substep++;
            break;
        case 1:
            LoadPdaIcons();
            PdaScreen.substep++;
            break;
        case 2:
            ShowPdaScreen();
            PdaScreen.substep++;
            break;
        case 3:
            DrawPdaPageHeader();
            PdaScreen.substep = 0;
            return 1;
    }
    return 0;
}
