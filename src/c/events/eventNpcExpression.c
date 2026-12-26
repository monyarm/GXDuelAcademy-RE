#include "global.h"
#include "structs/TextState.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

extern u8 MessageText[];

void SetLayerExpression(u16 npc, u16 expression, void *);

/* argument: character << 8 | expression */
s32 EventNpcExpression(const u16 *args) {
    u32 character = HIGH_BYTE(*args);
    u32 expression = *args & 0xFF;
    u32 i;

    if (!RoomState.command_started) {
        RoomState.command_started = 1;
        for (i = 0; i < 2; i++) {
            if (RoomNpcs.manager.layers[i].character == character) {
                SetLayerExpression(i, expression, MessageText);
                break;
            }
        }
        return 0;
    }
    return 1;
}
