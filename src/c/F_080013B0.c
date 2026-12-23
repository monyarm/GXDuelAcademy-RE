#include "global.h"
#include "game/objanime.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

u16 F_08001D7C(void);

void F_080013B0(u8 value) {
    if (SysState.layers != NULL) SysState.layers->unk_A = value;
}

/* starts an animation of the eyes of a character's layer; with `keep`, not when it already runs */
void F_080013D4(u16 i, u16 anim, u16 keep) {
    struct LayerManager *manager = SysState.layers;
    struct Layer *layer;

    if (manager == NULL || i >= manager->count) return;
    layer = &manager->layers[i];
    if (!layer->in_use) return;
    if (keep && anim == layer->blink_anim) return;
    ObjAnimeSetAnim(&layer->eyes, anim, 0);
    layer->blink_anim = anim;
    if (anim == 2) layer->blink_timer = 0;
    else layer->blink_timer = F_08001D7C();
}
