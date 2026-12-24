#include "global.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "rooms.h"
#include "room_frame_cases.inc"

/* the room's entry in room_frame_tiles_table; 0 is the default one */
u32 GetRoomFrameTiles(void) {
    u32 frame = 0;

    if (SysState.unk_208_3) return 0;
    switch (SaveData.room) { ROOM_FRAME_CASES(frame) }
    return frame;
}
