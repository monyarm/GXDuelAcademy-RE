#include "global.h"
#include "game/clamp.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

void SetLayerPriority(u16 index, u16 priority) {
    struct LayerManager *manager = SysState.layers;

    if (manager && index < manager->count) {
        struct Layer *layer = &manager->layers[index];

        if (layer->in_use) layer->priority = CLAMP(priority, 0, 3);
    }
}
