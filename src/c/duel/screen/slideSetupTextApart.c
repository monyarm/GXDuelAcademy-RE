#include "global.h"
#include "structs/DuelFieldState.h"

#define LAST_LINE 227 /* of the V-blank: the next one is the top of the screen */
#define DISTANCE  40

/* the two halves of the setup screen's text slide away to the sides they are on */
void SlideSetupTextApart(void) {
    if (REG_VCOUNT < SCREEN_HEIGHT / 2 || REG_VCOUNT == LAST_LINE)
        REG_BG0VOFS = DISTANCE - DuelFieldState.frames;
    else REG_BG0VOFS = DuelFieldState.frames + (u16)-DISTANCE;
}
