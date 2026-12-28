#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

s32 LoadLayer(u32 layer, u16, u16, u16, u32);

s32 ReloadLayer(u16 index, u32 buffer) {
    struct LayerManager *manager = SysState.layers;

    if (manager && index < manager->count) {
        struct Layer *layer = &manager->layers[index];
        return LoadLayer(index, layer->character, layer->expression, layer->set, buffer);
    }
}
