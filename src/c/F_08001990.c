#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

void F_08001990(u16 index) {
    struct LayerManager *manager = SysState.layers;

    if (manager && index < manager->count) {
        struct Layer *layer = &manager->layers[index];

        if (layer->in_use) layer->unk_AA_1 = 0;
    }
}
