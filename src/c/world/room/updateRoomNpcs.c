#include "global.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

u16 SlideRoomNpc(u32 index);
void SetLayerPosition(u16 layer, u32 position);
void UpdateLayers(void);

void UpdateRoomNpcs(void) {
    u32 i;

    if (!RoomState.npcs_off) {
        for (i = 0; i < 2; i++) {
            if (RoomNpcs.slides[i].moving && SlideRoomNpc(i) == 1) RoomNpcs.slides[i].moving = 0;
            SetLayerPosition(i, (u16)(RoomNpcs.slides[i].x - RoomState.scroll_x) |
                                    ((u16)RoomNpcs.slides[i].y - RoomState.scroll_y) << 16);
        }
    }
    UpdateLayers();
}
