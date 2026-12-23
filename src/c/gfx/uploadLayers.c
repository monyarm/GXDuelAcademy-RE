#include "global.h"
#include "structs/LayerManager.h"
#include "structs/MapMenu.h"
#include "structs/SysState.h"

void F_080E1D84(void *dst, const void *src, u32 size);

/* copies the tiles and palettes the layers wait for */
void UploadLayers(void) {
    struct LayerManager *manager = SysState.layers;
    s32 i;

    if (manager == NULL) return;
    for (i = 0; i < 4; i++) {
        if (manager->uploads[i].tiles != NULL) {
            F_080E1D84(manager->uploads[i].tiles_dst, manager->uploads[i].tiles, manager->uploads[i].size);
            manager->uploads[i].tiles = NULL;
        }
        if (manager->uploads[i].palette != NULL) {
            F_080E1D84(manager->uploads[i].palette_dst, manager->uploads[i].palette, 224);
            manager->uploads[i].palette = NULL;
        }
    }
}

/* a layer's position, y << 16 | x */
u32 GetLayerPosition(u16 index) {
    struct LayerManager *manager = SysState.layers;
    struct Layer *layer;

    if (manager == NULL) return;
    if (index >= manager->count) return;
    layer = &manager->layers[index];
    if (!layer->in_use) return;
    return layer->unk_8 << 16 | layer->unk_6;
}
