#include "global.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

/* not while the box is in use */
void DialogSetWindow(u32 window) {
    if (SysState.dialogue != NULL && !(SysState.dialogue->flags & DIALOGUE_IN_USE)) {
        if (window > DIALOGUE_WINDOW_GROWS) window = DIALOGUE_WINDOW_GROWS;
        SysState.dialogue->flags = (SysState.dialogue->flags & ~DIALOGUE_WINDOW) | WINDOW_FLAG(window);
    }
}
