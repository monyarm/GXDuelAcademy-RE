#include "global.h"
#include "structs/LayerManager.h"

void ClearRoomNpcs(void) {
    CallsFastClearMemory(&RoomNpcs, sizeof(RoomNpcs));
    F_08001D90(&RoomNpcs.manager, 2, 0);
    F_080013B0(32);
}
