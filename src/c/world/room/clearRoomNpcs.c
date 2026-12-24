#include "global.h"
#include "structs/LayerManager.h"

void ClearRoomNpcs(void) {
    CallsFastClearMemory(&RoomNpcs, sizeof(RoomNpcs));
    InitLayers(&RoomNpcs.manager, 2, 0);
    SetLayerAnimSpeed(32);
}
