#include "global.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

extern const u16 table_17D6F8C[];
extern char MessageText[];
u16 LoadLayer(u16 layer, u16 character, u16 pose, u16 face, char *text);
void HideLayer(u16 layer);
void SetLayerBlinking(u16 layer, u16 on);
void SetLayerPriority(u16 layer, u32 on);

/* puts a character into the room; the one that stood there leaves first */
s32 EventNpc(const u16 *args) {
    s32 index = (args[0] >> 14) - 1;
    s32 place = HIGH_BYTE(args[0]) & 15;
    s32 character = args[0] & 0xFF;
    s32 pose = HIGH_BYTE(args[1]);
    s32 face = (args[1] & 0xFF) - 1;

    if (!RoomState.command_started) {
        RoomState.command_started = 1;
        if (RoomNpcs.manager.layers[index].character != 0) {
            HideLayer(index);
            goto wait;
        }
    }
    if (LoadLayer(index, character, pose, face, MessageText)) {
        RoomNpcs.slides[index].x = table_17D6F8C[place];
        RoomNpcs.slides[index].y = 88;
        SetLayerBlinking(index, 1);
        SetLayerPriority(index, 1);
        return 1;
    }
wait:
    return 0;
}
