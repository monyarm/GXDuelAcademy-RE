#include "global.h"
#include "structs/TextState.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

extern char MessageText[];

u16 SetLayerPart(u16 index, u16 part, void *);

/* character << 8 | part + 1 */
s32 EventNpcPart(const u16 *args) {
    u32 character = HIGH_BYTE(*args);
    u32 part = (*args & 0xFF) - 1;
    u32 done = 1;
    u32 i;

    if (!RoomState.command_started) RoomState.command_started = 1;
    for (i = 0; i < 2; i++) {
        if (RoomNpcs.manager.layers[i].character == character) {
            done = SetLayerPart(i, part, MessageText);
            break;
        }
    }
    return done;
}
