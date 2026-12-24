#ifndef GAME_PDA_H
#define GAME_PDA_H

#include "structs/PdaScreen.h"

/* PdaScreen.slide */
enum PdaSlide
{
    PDA_SLIDES_IN,
    PDA_IN_PLACE,
    PDA_SLIDES_OUT,
    PDA_GONE,
};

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
