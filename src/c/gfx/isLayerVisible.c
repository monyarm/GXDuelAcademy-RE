#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

s32 IsLayerVisible(u16 index) {
    struct LayerManager *layers = SysState.layers;
    struct Layer *layer;

    if (layers == NULL) return 0;
    if (index >= layers->count) return 0;
    layer = &layers->layers[index];
    if (!layer->in_use) return 0;
    return ((((u8 *)layer)[0xAA]) & 2) != 0;
}
