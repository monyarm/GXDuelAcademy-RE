#include "global.h"
#include "structs/LayerManager.h"
#include "game/objanime.h"
#include "structs/SysState.h"

/* with `keep`, not when it already runs */
void SetLayerAnim(u16 i, u16 anim, u16 keep) {
    struct LayerManager *manager = SysState.layers;
    struct Layer *layer;

    if (manager == NULL || i >= manager->count) return;
    layer = &manager->layers[i];
    if (!layer->in_use) return;
    if (keep && anim == layer->anim) return;
    if (anim != ANIM_MOUTH_TALKING || manager->flags & LAYERS_TALK_ONCE)
        ObjAnimeSetAnim(&layer->mouth, anim, 0);
    else ObjAnimeSetAnim(&layer->mouth, ANIM_MOUTH_TALKING, 1);
    layer->anim = anim;
}
