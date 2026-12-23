#include "global.h"
#include "structs/TextState.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

struct RoomNpc
{
    u8 unk_0[0xC];
    u16 character;
    u8 unk_E[0x9E];
};
extern struct RoomNpc UnkRam_03002EF0[2];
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
            if (UnkRam_03002EF0[i].character == character) {
                F_0800169C(i, expression, UnkRam_0203B610);
                break;
            }
        }
        return 0;
    }
    return 1;
}
