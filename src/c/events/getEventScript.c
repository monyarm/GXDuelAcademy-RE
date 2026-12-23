#include "global.h"
#include "game/event.h"

extern const u16 event_script_table[]; /* halfword offsets into event_scripts */
extern const u16 event_scripts[];

const u16 *GetEventScript(u32 script) {
    return event_scripts + event_script_table[script];
}
