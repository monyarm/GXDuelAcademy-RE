#include "global.h"
#include "game/layer.h"

void SetLayerExpression(u16 index, u16 expression, u8 *buffer) {
    struct LayerManager *layers = SysState.layers;
    struct Layer *layer;
    const void *layout;

    if (layers == NULL || index >= layers->count) return;
    layer = &layers->layers[index];
    layout = dialog_sprite_layouts_table[layer->character][expression][layer->set];
    if (!layer->in_use) return;
    layer->expression = expression;
    LoadLayerFace(index, layer->character, expression, layer->set, buffer);
    INIT_LAYER_ANIM(body, layout);
    ObjAnimeSetAnim(&layer->body, 0, 0);
    INIT_LAYER_ANIM(mouth, layout);
    if (layer->anim != ANIM_MOUTH_TALKING || layers->flags & LAYERS_TALK_ONCE)
        ObjAnimeSetAnim(&layer->mouth, layer->anim, 0);
    else ObjAnimeSetAnim(&layer->mouth, layer->anim, 1);
    INIT_LAYER_ANIM(eyes, layout);
    ObjAnimeSetAnim(&layer->eyes, layer->blink_anim, 0);
    layer->blink_timer = GetRandomBlinkTime();
}
