#include "global.h"
#include "structs/RoomBackdrop.h"

void CallsFastClearMemory(void *dst, u32 size);

void ClearRoomBackdrop(void) {
    CallsFastClearMemory(&RoomBackdrop, sizeof(RoomBackdrop));
}
