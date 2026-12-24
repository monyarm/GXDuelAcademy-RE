#include "global.h"
#include "structs/TextState.h"
#include "game/event.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

/* jumps to the script for the player's dorm */
s32 EventSwitchDorm(const u16 *scripts) {
    u32 script = 0;

    switch (SaveData.player.dorm) {
        case 0:
            script = scripts[0];
            break;
        case 1:
            script = scripts[1];
            break;
        case 2:
            script = scripts[2];
            break;
    }
    if (script != 0) {
        RoomState.script = GetEventScript(script);
        RoomState.script_jumped = 1;
    }
    return 1;
}
