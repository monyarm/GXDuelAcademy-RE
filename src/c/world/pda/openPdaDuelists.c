#include "global.h"
#include "sheets.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/PdaDuelistsScreen.h"
#include "structs/PdaScreen.h"
void LoadPdaDuelistIcons(void);
void DrawDuelistBio(u32 duelist);
extern const u16 ui_pda_schedule_panels_pal[];

s32 OpenPdaDuelists(void) {
    switch (PdaScreen.substep) {
        case 0:
            FastClearMemory(&PdaDuelistsScreen, sizeof(PdaDuelistsScreen));
            PdaDuelistsScreen.column = 1;
            PdaDuelistsScreen.center_row = 1;
            FastClearMemory(BG_MAP(2), 0x800);
            LoadPdaDuelistIcons();
            PdaScreen.substep++;
            break;
        case 1:
            DrawDuelistBio(PdaDuelistsScreen.duelist);
            PdaScreen.substep++;
            break;
        case 2:
            LOAD_PALETTES(OBJ_PALETTE(10), ui_pda_schedule_panels_pal, 1);
            LOAD_SHEET(OBJ_TILE_ADDRESS(0x200), ui_pda_schedule_panels);
            PdaScreen.substep = 0;
            return 1;
    }
    return 0;
}
