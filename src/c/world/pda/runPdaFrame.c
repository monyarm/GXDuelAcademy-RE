#include "global.h"
#include "structs/PdaScreen.h"

u16 RunPdaPage(void);

/* a frame of the PDA; returns 1 when it is closed */
s32 RunPdaFrame(void) {
    s32 closed;

    if (PdaScreen.page != NULL) {
        PdaScreen.page();
        closed = 0;
    } else {
        closed = RunPdaPage();
    }
    return closed;
}
