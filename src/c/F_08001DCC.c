#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

void F_08001DCC(u16 index, u16 a1, u16 a2) {
    struct LayerManager *manager = SysState.layers;
    struct Layer *layer;

    if (manager == NULL) return;
    if (index >= manager->count) return;
    layer = &manager->layers[index];
    layer->unk_A4 = a1;
    layer->unk_A6 = a2;
    layer->in_use = 0;
    layer->unk_AA_1 = 0;
    layer->unk_6 = 120;
    layer->unk_8 = 80;
}
