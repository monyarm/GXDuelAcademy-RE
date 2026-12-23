#include "global.h"
#include "structs/RoomState.h"

struct Point
{
    u16 x;
    u16 y;
};
extern struct Point RoomDialog;
extern struct Point RoomBackdrop;

void UploadLayers(void);

/* scrolls the room's backgrounds */
void ScrollRoomBackgrounds(void) {
    UploadLayers();
    if (RoomState.unk_150) RoomState.unk_150();
    if (!RoomState.unk_154_4) {
        REG_BG0HOFS = RoomState.unk_4;
        REG_BG0VOFS = RoomState.unk_6;
        REG_BG2HOFS = RoomDialog.x + RoomState.unk_4;
        REG_BG2VOFS = RoomDialog.y + RoomState.unk_6;
        REG_BG3HOFS = RoomBackdrop.x;
        REG_BG3VOFS = RoomBackdrop.y;
    }
}
