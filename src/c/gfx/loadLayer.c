#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"
#include "game/layer.h"

/* call until it returns 1; buffer: as for LoadLayerBody */
u16 LoadLayer(u16 index, u16 character, u16 expression, u16 set, u8 *buffer) {
    struct LayerManager *layers = SysState.layers;
    struct Layer *layer;
    const void *layout;
    u16 done = 0;

    if (layers == NULL) return 1;
    if (index >= layers->count) return 1;
    layer = &layers->layers[index];
    layout = dialog_sprite_layouts_table[character][expression][set];
    layer->character = character;
    layer->expression = expression;
    layer->set = set;
    LOAD_LAYER_IN_STEPS(index, character, expression, set, layout, buffer)
    return done;
}
