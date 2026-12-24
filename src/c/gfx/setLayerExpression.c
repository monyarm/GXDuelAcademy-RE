#include "global.h"
#include "game/objanime.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

extern const void *const *const *const dialog_sprite_layouts_table[];

void LoadLayerFace(u32 index, u32 character, s32 face, u32 set, u8 *buffer);
u16 F_08001D7C(void);

/* gives a layer's character another expression */
void SetLayerExpression(u16 index, u16 expression, u8 *buffer) {
    struct LayerManager *layers = SysState.layers;
    struct Layer *layer;
    const void *layout;

    if (layers == NULL || index >= layers->count) return;
    layer = &layers->layers[index];
    layout = dialog_sprite_layouts_table[layer->unk_0][expression][layer->set];
    if (!layer->in_use) return;
    layer->expression = expression;
    LoadLayerFace(index, layer->unk_0, expression, layer->set, buffer);
    ObjAnimeInit(&layer->body, layout, layer->unk_A4 << 16, 1);
    layer->body.color_256 = 1;
    layer->body.tiles_2d = 1;
    ObjAnimeSetAnim(&layer->body, 0, 0);
    ObjAnimeInit(&layer->mouth, layout, layer->unk_A4 << 16, 1);
    layer->mouth.color_256 = 1;
    layer->mouth.tiles_2d = 1;
    if (layer->anim != 6 || layers->unk_6 & 2) ObjAnimeSetAnim(&layer->mouth, layer->anim, 0);
    else ObjAnimeSetAnim(&layer->mouth, layer->anim, 1);
    ObjAnimeInit(&layer->eyes, layout, layer->unk_A4 << 16, 1);
    layer->eyes.color_256 = 1;
    layer->eyes.tiles_2d = 1;
    ObjAnimeSetAnim(&layer->eyes, layer->blink_anim, 0);
    layer->blink_timer = F_08001D7C();
}
