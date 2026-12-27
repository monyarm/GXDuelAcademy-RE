#include "global.h"
#include "structs/LayerManager.h"

void InitRoomLayers(void) {
    InitLayer(0, 0, 0);
    InitLayer(1, 480, 112);
    RoomNpcs.manager.layers[0].priority = 1;
    RoomNpcs.manager.layers[1].priority = 1;
}
