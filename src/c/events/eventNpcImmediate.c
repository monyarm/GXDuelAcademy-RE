#include "global.h"
#include "game/event.h"
#include "structs/LayerManager.h"

extern const u16 table_17D6F8C[];
u16 LoadLayer(u16 layer, u16 character, u16 pose, u16 face, char *text);
void SetLayerBlinking(u16 layer, u16 on);
void SetLayerPriority(u16 layer, u16 priority);

/* puts a character into the room at once */
s32 EventNpcImmediate(const u16 *args) {
    s32 index = NPC_LAYER(args[0]) - 1;
    s32 place = NPC_PLACE(args[0]);
    s32 character = NPC_CHARACTER(args[0]);
    s32 pose = HIGH_BYTE(args[1]);
    s32 face = (args[1] & 0xFF) - 1;
    u16 blinking = 1;
    u16 priority = 1;

    while (!LoadLayer(index, character, pose, face, NULL));
    RoomNpcs.slides[index].x = table_17D6F8C[place];
    RoomNpcs.slides[index].y = 88;
    RoomNpcs.slides[index].was_visible = 0;
    SetLayerBlinking(index, blinking);
    SetLayerPriority(index, priority);
    return 1;
}
