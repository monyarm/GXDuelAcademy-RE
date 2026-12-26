#include "global.h"
#include "game/gfx.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

void SetLayerPosition(u16 layer, u32 position);

void PlaceMailSpeaker(void) {
    struct LayerManager *layers = SysState.layers;

    SetLayerPosition(0, POSITION(64, 104));
    layers->layers[0].priority = 3;
}
