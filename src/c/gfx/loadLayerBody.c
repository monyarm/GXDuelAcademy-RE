#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

extern const void *const *const dialog_sprite_tiles_table[];
extern const void *const dialog_sprite_palettes_table[];

u32 ReturnsTwo(u32 character);
void CopyData(void *dst, const void *src, u32 size);
void BlendPixelRowsWithOffset(const void *src, void *dst, u32 first_color, u32 size);
void CopyPixelsWithColorOffset(const void *src, void *dst, u32 first_color, u32 size);

/* into VRAM, or into a buffer that waits for the next VBlank */
void LoadLayerBody(u32 index, u32 character, u32 set, u8 *buffer) {
    struct LayerManager *layers = SysState.layers;
    struct Layer *layer;
    u32 kind = set;
    s32 body;
    u32 i;

    if (kind == 0) kind = ReturnsTwo(character);
    body = 0;
    if (kind == 1) body = 6;
    if (layers == NULL || index >= layers->count) return;
    layer = &layers->layers[index];
    if (buffer == NULL) {
        BlendPixelRowsWithOffset(dialog_sprite_tiles_table[character][body],
                                 OBJ_TILE_ADDRESS(layer->first_tile), layer->first_color, 0x2400);
        CopyData(OBJ_COLOR(layer->first_color), dialog_sprite_palettes_table[character], 224);
        return;
    }
    CopyPixelsWithColorOffset(dialog_sprite_tiles_table[character][body], buffer, layer->first_color, 0x2400);
    for (i = 0; i <= 3; i++) {
        if (layers->uploads[i].tiles == NULL) {
            layers->uploads[i].tiles = buffer;
            layers->uploads[i].palette = dialog_sprite_palettes_table[character];
            layers->uploads[i].tiles_dst = OBJ_TILE_ADDRESS(layer->first_tile);
            layers->uploads[i].palette_dst = OBJ_COLOR(layer->first_color);
            layers->uploads[i].size = 0x2400;
            return;
        }
    }
}
