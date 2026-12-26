#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

void CopyByDma(void *dst, const void *src, u32 size);

void UploadLayers(void) {
    struct LayerManager *manager = SysState.layers;
    s32 i;

    if (manager == NULL) return;
    for (i = 0; i < 4; i++) {
        if (manager->uploads[i].tiles != NULL) {
            CopyByDma(manager->uploads[i].tiles_dst, manager->uploads[i].tiles, manager->uploads[i].size);
            manager->uploads[i].tiles = NULL;
        }
        if (manager->uploads[i].palette != NULL) {
            CopyByDma(manager->uploads[i].palette_dst, manager->uploads[i].palette, 224);
            manager->uploads[i].palette = NULL;
        }
    }
}

/* y << 16 | x */
u32 GetLayerPosition(u16 index) {
    struct LayerManager *manager = SysState.layers;
    struct Layer *layer;

    if (manager == NULL) return;
    if (index >= manager->count) return;
    layer = &manager->layers[index];
    if (!layer->in_use) return;
    return POSITION(layer->x, layer->y);
}
