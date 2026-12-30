#ifndef GAME_PDA_H
#define GAME_PDA_H

#include "structs/PdaDuelistsScreen.h"
#include "structs/PdaScreen.h"

/* where the icons lie, by the distance the page has slid; x and y of one */
#define PDA_MENU_COUNT        8
#define PDA_MENU_DISTANCES    15
#define PDA_DUELIST_DISTANCES 20
#define PDA_PLACE(x, y)       HALFWORD(x, y)
#define PDA_PLACE_X(place)    LOW_BYTE(place)
#define PDA_PLACE_Y(place)    HIGH_BYTE(place)
extern const u16 pda_menu_positions[PDA_MENU_DISTANCES][PDA_MENU_COUNT];
extern const u16 pda_menu_order[PDA_MENU_COUNT];
extern const u16 pda_menu_palettes[PDA_MENU_COUNT];
extern const u16 pda_duelist_positions[PDA_DUELIST_DISTANCES][PDA_DUELIST_COUNT];

/* the menu or the page's entries move in from `distance` steps away */
#define PDA_SLIDE_IN(distance)             \
    PdaScreen.slide = PDA_SLIDES_IN;       \
    PdaScreen.slide_distance = (distance); \
    PdaScreen.slide_frames = 0
#define PDA_SLIDE_OUT()               \
    PdaScreen.slide = PDA_SLIDES_OUT; \
    PdaScreen.slide_distance = 0;     \
    PdaScreen.slide_frames = 0

/* back to the menu */
#define CLOSE_PDA_PAGE()     \
    PdaScreen.page_step = 0; \
    PdaScreen.page = NULL;   \
    PDA_SLIDE_IN(15)

u32 DrawPdaMenu(void);

#endif
