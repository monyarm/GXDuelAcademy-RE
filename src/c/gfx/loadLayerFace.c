#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

extern const void *const *const dialog_sprite_tiles_table[];

u32 ReturnsTwo(u32 character);
void BlendPixelRowsWithOffset(const void *src, void *dst, u32 first_color, u32 size);
void CopyPixelsWithColorOffset(const void *src, void *dst, u32 first_color, u32 size);

/* into VRAM, or into a buffer that waits for the next VBlank */
void LoadLayerFace(u32 index, u32 character, s32 face, u32 set, u8 *buffer) {
    struct LayerManager *layers = SysState.layers;
    struct Layer *layer;
    u32 i;

    if (layers == NULL || index >= layers->count) return;
    layer = &layers->layers[index];
    if (set == 0) set = ReturnsTwo(character);
    if (set == 1) face += 6;
    if (buffer == NULL) {
        BlendPixelRowsWithOffset(dialog_sprite_tiles_table[character][face],
                                 (u8 *)&OBJ_VRAM + 0x2400 + layer->first_tile * 32, layer->first_color,
                                 0x1800);
        return;
    }
    CopyPixelsWithColorOffset(dialog_sprite_tiles_table[character][face], buffer + 0x2400, layer->first_color,
                              0x1800);
    for (i = 0; i <= 3; i++) {
        if (layers->uploads[i].tiles == NULL) {
            layers->uploads[i].tiles = buffer + 0x2400;
            layers->uploads[i].palette = NULL;
            layers->uploads[i].tiles_dst = (u8 *)&OBJ_VRAM + 0x2400 + layer->first_tile * 32;
            layers->uploads[i].palette_dst = NULL;
            layers->uploads[i].size = 0x1800;
            return;
        }
    }
}
