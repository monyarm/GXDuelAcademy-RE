#include "global.h"
#include "structs/TextState.h"
#include "game/event.h"

/* goes to the script of the last answer or random number; 0 is none */
s32 EventSwitch(const u16 *args) {
    u16 count = args[0];
    const u16 *scripts = args + 1;

    if (UnkRam_03002EC0.result >= 0 && UnkRam_03002EC0.result < count) {
        u16 script = scripts[UnkRam_03002EC0.result];

        if (script) {
            EVENT_JUMP(script);
        }
    }
    return 1;
}
