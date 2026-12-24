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
                                 (u8 *)&OBJ_VRAM + layer->unk_A4 * 32, layer->unk_A6, 0x2400);
        CopyData((u16 *)&OBJ_PLTT + layer->unk_A6, dialog_sprite_palettes_table[character], 224);
        return;
    }
    CopyPixelsWithColorOffset(dialog_sprite_tiles_table[character][body], buffer, layer->unk_A6, 0x2400);
    for (i = 0; i <= 3; i++) {
        if (layers->uploads[i].tiles == NULL) {
            layers->uploads[i].tiles = buffer;
            layers->uploads[i].palette = dialog_sprite_palettes_table[character];
            layers->uploads[i].tiles_dst = (u8 *)&OBJ_VRAM + layer->unk_A4 * 32;
            layers->uploads[i].palette_dst = (u16 *)&OBJ_PLTT + layer->unk_A6;
            layers->uploads[i].size = 0x2400;
            return;
        }
    }
}
