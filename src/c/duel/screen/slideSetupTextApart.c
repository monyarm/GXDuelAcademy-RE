#include "global.h"
#include "structs/DuelFieldState.h"

/* the two halves of the setup screen's text slide away to the sides they are on */
void SlideSetupTextApart(void) {
    if (REG_VCOUNT < 80 || REG_VCOUNT == 227) REG_BG0VOFS = 40 - DuelFieldState.unk_6;
    else REG_BG0VOFS = DuelFieldState.unk_6 + (u16)-40;
}
