#include "global.h"
#include "structs/TextState.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

extern u8 UnkRam_0203B610[];

void F_0800169C(u16 npc, u16 expression, void *);

/* argument: character << 8 | expression */
s32 EventNpcExpression(const u16 *args) {
    u32 character = *args >> 8;
    u32 expression = *args & 0xFF;
    u32 i;

    if (!RoomState.command_started) {
        RoomState.command_started = 1;
        for (i = 0; i < 2; i++) {
            if (RoomNpcs.layers[i].unk_0 == character) {
                F_0800169C(i, expression, UnkRam_0203B610);
                break;
            }
        }
        return 0;
    }
    return 1;
}
