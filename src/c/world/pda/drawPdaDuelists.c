#include "global.h"
#include "structs/PdaDuelistsScreen.h"
#include "structs/PdaScreen.h"
#include "game/gfx.h"
#include "game/pda.h"

u16 SlidePda(u32 last);
void AddOamEntry8bpp(u32 position, u32 shape, u16 tile);

/* a duelist's icon as LoadPdaDuelistIcons loads it; `chosen` is 0 or 4 */
#define ICON_TILE(duelist, chosen) \
    (((u16)((duelist) % 4 * 8) + (u16)((duelist) / 4 * 8 + (chosen)) * 32 + 8) / 2)

/* the duelists' icons, while they slide and in their places; 1 once they do not move any more */
u32 DrawPdaDuelists(void) {
    u16 ready;
    s32 i;
    s32 x, y;

    if (PdaScreen.slide == PDA_GONE) return 1;
    if (PdaScreen.slide != PDA_IN_PLACE) {
        ready = SlidePda(PDA_DUELIST_DISTANCES);
        if (PdaScreen.slide_distance > PDA_DUELIST_DISTANCES - 1u) return ready;
    } else {
        ready = 1;
        PdaScreen.slide_distance = 0;
    }
    if (PdaScreen.slide_distance == 0) {
        x = PDA_PLACE_X(pda_duelist_positions[0][PdaDuelistsScreen.duelist]) + 142;
        y = PDA_PLACE_Y(pda_duelist_positions[0][PdaDuelistsScreen.duelist]) + 34;
        AddOamEntry(POSITION(x, y), OBJ_32x32, OBJ_TILE(0x394, 0, 14));
    }
    for (i = 0; i < PDA_DUELIST_COUNT; i++) {
        x = PDA_PLACE_X(pda_duelist_positions[PdaScreen.slide_distance][i]) + 143;
        y = PDA_PLACE_Y(pda_duelist_positions[PdaScreen.slide_distance][i]) + 35;
        if (ready && i == PdaDuelistsScreen.duelist)
            AddOamEntry8bpp(POSITION(x, y), OBJ_32x32, ICON_TILE(i, 4));
        else AddOamEntry8bpp(POSITION(x, y), OBJ_32x32, ICON_TILE(i, 0));
    }
    return ready;
}

/* a chosen duelist's icon in the middle place; not called */
void DrawChosenPdaDuelist(u16 duelist) {
    s32 x = PDA_PLACE_X(pda_duelist_positions[0][0]) + 143;
    s32 y = PDA_PLACE_Y(pda_duelist_positions[0][0]) + 35;

    AddOamEntry8bpp(POSITION(x, y), OBJ_32x32, ICON_TILE(duelist, 4));
}
