#include "global.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

u16 SlideRoomNpc(u32 index);
void F_08002024(u16 layer, u32 position);
void UpdateLayers(void);

void UpdateRoomNpcs(void) {
    u32 i;

    if (!RoomState.unk_154_5) {
        for (i = 0; i < 2; i++) {
            if (RoomNpcs.slides[i].moving && SlideRoomNpc(i) == 1) RoomNpcs.slides[i].moving = 0;
            F_08002024(i, (u16)(RoomNpcs.slides[i].x - RoomState.scroll_x) |
                              ((u16)RoomNpcs.slides[i].y - RoomState.scroll_y) << 16);
        }
    }
    UpdateLayers();
}
