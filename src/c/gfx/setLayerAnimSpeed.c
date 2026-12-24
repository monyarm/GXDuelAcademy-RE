#include "global.h"
#include "game/objanime.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

u16 GetRandomBlinkTime(void);

void SetLayerAnimSpeed(u8 value) {
    if (SysState.layers != NULL) SysState.layers->anim_speed = value;
}

/* with `keep`, not when it already runs */
void StartEyeAnimation(u16 i, u16 anim, u16 keep) {
    struct LayerManager *manager = SysState.layers;
    struct Layer *layer;

    if (manager == NULL || i >= manager->count) return;
    layer = &manager->layers[i];
    if (!layer->in_use) return;
    if (keep && anim == layer->blink_anim) return;
    ObjAnimeSetAnim(&layer->eyes, anim, 0);
    layer->blink_anim = anim;
    if (anim == 2) layer->blink_timer = 0;
    else layer->blink_timer = GetRandomBlinkTime();
}
