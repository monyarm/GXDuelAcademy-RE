#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

void SetLayerPosition(u16 index, u32 position) {
    struct LayerManager *layers = SysState.layers;
    struct Layer *layer;

    if (layers == NULL || index >= layers->count) return;
    layer = &layers->layers[index];
    if (!layer->in_use) return;
    layer->x = position;
    layer->y = HIGH_HALF(position);
}

/* nothing calls these */
void F_08002070(void) {}
void F_08002074(void) {}
void F_08002078(void) {}

s32 F_0800207C(void) {
    return 1;
}

s32 F_08002080(void) {
    return 1;
}

s32 F_08002084(void) {
    return 1;
}

s32 F_08002088(void) {
    return 1;
}

s32 F_0800208C(void) {
    return 0;
}

s32 F_08002090(void) {
    return 1;
}

s32 F_08002094(void) {
    return 1;
}

s32 F_08002098(void) {
    return 1;
}

s32 F_0800209C(void) {
    return 1;
}
