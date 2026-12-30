#include "global.h"
#include "structs/PdaScreen.h"
#include "game/gfx.h"
#include "game/pda.h"

u16 SlidePda(u32 last);
void Draw24x24Picture(s32 x, s32 y, u16 tile, u16 palette);

/* the first tile of an entry's 24x24 icon, four to a row (LoadPdaIcons) */
#define ICON_TILE(entry) ((entry) % 4 * 3 + (entry) / 4 * (3 * 32) + 832)

/* the frames around an icon */
#define FRAME          OBJ_TILE(0x38C, 0, 15)
#define FRAME_CHOSEN   OBJ_TILE(0x390, 0, 15)
#define FRAME_GLOW     OBJ_TILE(0x394, 0, 14)
#define FRAME_DISABLED OBJ_TILE(0x398, 0, 9)

static inline s32 PlaceX(s16 entry) {
    return PDA_PLACE_X(pda_menu_positions[0][entry]);
}

static inline s32 PlaceY(s16 entry) {
    return PDA_PLACE_Y(pda_menu_positions[0][entry]);
}

/* the entries' hexagons, while they slide and in their places; 1 once they do not move any more */
u32 DrawPdaMenu(void) {
    u16 ready;
    s32 i;
    s32 x, y, entry;

    if (PdaScreen.slide == PDA_GONE) return 1;
    if (PdaScreen.slide != PDA_IN_PLACE) {
        ready = SlidePda(PDA_MENU_DISTANCES);
        if (PdaScreen.slide_distance > PDA_MENU_DISTANCES - 1u) return ready;
    } else {
        ready = 1;
        PdaScreen.slide_distance = 0;
    }
    if (PdaScreen.slide_distance != 0) {
        for (i = 0; i < PDA_MENU_COUNT; i++) {
            entry = pda_menu_order[i];
            x = PDA_PLACE_X(pda_menu_positions[PdaScreen.slide_distance][entry]) + 121;
            y = PDA_PLACE_Y(pda_menu_positions[PdaScreen.slide_distance][entry]) + 100;
            if (PdaScreen.on_ds && entry == PDA_TRANSMIT)
                AddOamEntry(POSITION(x, y), OBJ_32x32, FRAME_DISABLED);
            else {
                Draw24x24Picture(x, y, ICON_TILE(entry), pda_menu_palettes[entry]);
                AddOamEntry(POSITION(x, y), OBJ_32x32, FRAME);
            }
        }
    } else {
        x = PlaceX(PdaScreen.entry) + 120;
        y = PlaceY(PdaScreen.entry) + 99;
        AddOamEntry(POSITION(x, y), OBJ_32x32, FRAME_GLOW);
        for (i = 0; i < PDA_MENU_COUNT; i++) {
            entry = pda_menu_order[i];
            x = PDA_PLACE_X(pda_menu_positions[0][entry]) + 121;
            y = PDA_PLACE_Y(pda_menu_positions[0][entry]) + 100;
            if (PdaScreen.on_ds && entry == PDA_TRANSMIT)
                AddOamEntry(POSITION(x, y), OBJ_32x32, FRAME_DISABLED);
            else Draw24x24Picture(x, y, ICON_TILE(entry), pda_menu_palettes[entry]);
        }
        x = PlaceX(PdaScreen.entry) + 121;
        y = PlaceY(PdaScreen.entry) + 100;
        AddOamEntry(POSITION(x, y), OBJ_32x32, FRAME_CHOSEN);
        for (i = 0; i < PDA_MENU_COUNT; i++) {
            entry = pda_menu_order[i];
            x = PDA_PLACE_X(pda_menu_positions[0][entry]) + 121;
            y = PDA_PLACE_Y(pda_menu_positions[0][entry]) + 100;
            if (!(PdaScreen.on_ds && entry == PDA_TRANSMIT) && PdaScreen.entry != entry)
                AddOamEntry(POSITION(x, y), OBJ_32x32, FRAME);
        }
    }
    return ready;
}
