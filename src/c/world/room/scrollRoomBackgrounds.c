#include "global.h"
#include "structs/RoomState.h"

struct Point
{
    u16 x;
    u16 y;
};
extern struct Point UnkRam_030030D0;
extern struct Point UnkRam_03002EB8;

void F_08001F60(void);

/* scrolls the room's backgrounds */
void ScrollRoomBackgrounds(void) {
    F_08001F60();
    if (RoomState.unk_150) RoomState.unk_150();
    if (!RoomState.unk_154_4) {
        REG_BG0HOFS = RoomState.unk_4;
        REG_BG0VOFS = RoomState.unk_6;
        REG_BG2HOFS = UnkRam_030030D0.x + RoomState.unk_4;
        REG_BG2VOFS = UnkRam_030030D0.y + RoomState.unk_6;
        REG_BG3HOFS = UnkRam_03002EB8.x;
        REG_BG3VOFS = UnkRam_03002EB8.y;
    }
}
