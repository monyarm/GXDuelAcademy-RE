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
void LayerStub1(void) {}
void LayerStub2(void) {}
void LayerStub3(void) {}

s32 LayerStub4(void) {
    return 1;
}

s32 LayerStub5(void) {
    return 1;
}

s32 LayerStub6(void) {
    return 1;
}

s32 LayerStub7(void) {
    return 1;
}

s32 LayerStub8(void) {
    return 0;
}

s32 LayerStub9(void) {
    return 1;
}

s32 LayerStub10(void) {
    return 1;
}

s32 LayerStub11(void) {
    return 1;
}

s32 LayerStub12(void) {
    return 1;
}
