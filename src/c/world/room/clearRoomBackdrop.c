#include "global.h"

extern u32 RoomBackdrop;

void ClearRoomBackdrop(void) {
    CallsFastClearMemory(&RoomBackdrop, 8);
}
