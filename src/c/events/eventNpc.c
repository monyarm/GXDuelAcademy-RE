#include "global.h"
#include "structs/MapMenu.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

extern const u16 table_17D6F8C[];
extern char MessageText[];
u16 F_08001518(u16 layer, u16 character, u16 pose, u16 face, char *text);
void F_08001990(u16 layer);
void F_080014B0(u16 layer, u16 on);
void F_08001A08(u16 layer, u32 on);

/* puts a character into the room; the one that stood there leaves first */
s32 EventNpc(const u16 *args) {
    s32 index = (args[0] >> 14) - 1;
    s32 place = args[0] >> 8 & 15;
    s32 character = args[0] & 0xFF;
    s32 pose = args[1] >> 8;
    s32 face = (args[1] & 0xFF) - 1;

    if (!RoomState.command_started) {
        RoomState.command_started = 1;
        if (RoomNpcs.manager.layers[index].unk_0 != 0) {
            F_08001990(index);
            goto wait;
        }
    }
    if (F_08001518(index, character, pose, face, MessageText)) {
        RoomNpcs.slides[index].x = table_17D6F8C[place];
        RoomNpcs.slides[index].y = 88;
        F_080014B0(index, 1);
        F_08001A08(index, 1);
        return 1;
    }
wait:
    return 0;
}
