#include "global.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

u16 F_08001D7C(void);

void F_080014B0(u16 index, u16 on) {
    struct LayerManager *manager = SysState.layers;
    struct Layer *layer;

    if (manager == NULL) return;
    if (index >= manager->count) return;
    layer = &manager->layers[index];
    if (!layer->in_use) return;
    if (on == 1) {
        layer->unk_AA_2 = 1;
        if (layer->blink_anim == 2) layer->blink_timer = 0;
        else layer->blink_timer = F_08001D7C();
    } else layer->unk_AA_2 = 0;
}
