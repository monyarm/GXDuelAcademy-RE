#include "global.h"
#include "structs/RoomState.h"
#include "structs/RoomDialog.h"
#include "structs/RoomBackdrop.h"

void UploadLayers(void);

void ScrollRoomBackgrounds(void) {
    UploadLayers();
    if (RoomState.frame_callback) RoomState.frame_callback();
    if (!RoomState.background_off) {
        REG_BG0HOFS = RoomState.scroll_x;
        REG_BG0VOFS = RoomState.scroll_y;
        REG_BG2HOFS = RoomDialog.background_x + RoomState.scroll_x;
        REG_BG2VOFS = RoomDialog.background_y + RoomState.scroll_y;
        REG_BG3HOFS = RoomBackdrop.scroll_x;
        REG_BG3VOFS = RoomBackdrop.scroll_y;
    }
}
