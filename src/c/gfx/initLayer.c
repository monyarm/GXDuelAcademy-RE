#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

void InitLayer(u16 index, u16 first_tile, u16 first_color) {
    struct LayerManager *manager = SysState.layers;
    struct Layer *layer;

    if (manager == NULL) return;
    if (index >= manager->count) return;
    layer = &manager->layers[index];
    layer->first_tile = first_tile;
    layer->first_color = first_color;
    layer->in_use = 0;
    layer->visible = 0;
    layer->x = 120;
    layer->y = 80;
}
