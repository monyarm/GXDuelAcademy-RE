#include "global.h"
#include "structs/TextState.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

extern struct LayerManager UnkRam_03002EF0;
extern char UnkRam_0203B610[];

u16 F_080017E8(u16 index, u16 part, void *);

/* character << 8 | part + 1 */
s32 EventNpcPart(const u16 *args) {
    u32 character = *args >> 8;
    u32 part = (*args & 0xFF) - 1;
    u32 done = 1;
    u32 i;

    if (!RoomState.command_started) RoomState.command_started = 1;
    for (i = 0; i < 2; i++) {
        if (UnkRam_03002EF0.layers[i].unk_0 == character) {
            done = F_080017E8(i, part, UnkRam_0203B610);
            break;
        }
    }
    return done;
}
