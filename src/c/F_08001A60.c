#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

s32 F_08001518(u32 layer, u16, u16, u16, u32);

s32 F_08001A60(u16 index, u32 a1) {
    struct LayerManager *manager = SysState.layers;

    if (manager && index < manager->count) {
        struct Layer *layer = &manager->layers[index];
        return F_08001518(index, layer->character, layer->expression, layer->set, a1);
    }
}
