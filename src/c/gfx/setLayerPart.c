#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"
#include "game/layer.h"

/* the same character in the other body and faces; call until it returns 1 */
u16 SetLayerPart(u16 index, u16 set, u8 *buffer) {
    struct LayerManager *layers = SysState.layers;
    struct Layer *layer;
    const void *layout;
    u16 done = 0;

    if (layers == NULL) return 1;
    if (index >= layers->count) return 1;
    layer = &layers->layers[index];
    layout = dialog_sprite_layouts_table[layer->character][layer->expression][set];
    layer->set = set;
    LOAD_LAYER_IN_STEPS(index, layer->character, layer->expression, set, layout, buffer)
    return done;
}
