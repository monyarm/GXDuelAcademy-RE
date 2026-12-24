#include "global.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/PdaRecordScreen.h"
#include "structs/PdaScreen.h"
void F_080C29F4(void);
void F_080C2D40(u32 duelist);
extern const u16 ui_pda_schedule_panels_pal[];
extern const u8 ui_pda_schedule_panels[];

/* opens the duel record screen */
s32 F_080C3090(void) {
    switch (PdaScreen.substep) {
        case 0:
            FastClearMemory(&PdaRecordScreen, sizeof(PdaRecordScreen));
            PdaRecordScreen.unk_0_4 = 1;
            PdaRecordScreen.unk_0_7 = 1;
            FastClearMemory((u8 *)&VRAM + 0x1000, 0x800);
            F_080C29F4();
            PdaScreen.substep++;
            break;
        case 1:
            F_080C2D40(PdaRecordScreen.duelist);
            PdaScreen.substep++;
            break;
        case 2:
            LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x140, ui_pda_schedule_panels_pal, 32);
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, ui_pda_schedule_panels, 22, 12);
            PdaScreen.substep = 0;
            return 1;
    }
    return 0;
}
