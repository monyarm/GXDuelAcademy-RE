#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/ObjAnime.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

s32 Mod(s32, s32);
u16 GetRandomBlinkTime(void);

/* moves and draws the characters: the eyes blink, the mouth moves while speaking */
void UpdateLayers(void) {
    struct LayerManager *manager = SysState.layers;
    struct Layer *layer;
    s32 i;
    u32 steps, n;

    if (manager == NULL) return;
    layer = manager->layers;
    n = HIGH_BYTE(manager->anim_speed);
    n += LOW_BYTE(manager->anim_speed);
    steps = Div(n, 16);
    manager->anim_speed = HALFWORD(manager->anim_speed, Mod(n, 16));
    for (i = 0; i < manager->count; layer++, i++) {
        if (layer->visible) {
            if (layer->blinking) {
                if (layer->blink_timer == 0) {
                    if (layer->eyes.ended) {
                        ObjAnimeSetAnim(&layer->eyes, ANIM_EYES_OPEN, 0);
                        layer->blink_timer = GetRandomBlinkTime();
                    }
                } else if (layer->blink_anim == ANIM_EYES_OPEN) {
                    if (--layer->blink_timer == 0) ObjAnimeSetAnim(&layer->eyes, ANIM_EYES_BLINK, 0);
                }
            }
            for (n = 0; n < steps; n++) {
                ObjAnimeUpdate(&layer->eyes);
                ObjAnimeUpdate(&layer->mouth);
            }
            if (!(manager->flags & LAYERS_NOT_DRAWN)) {
                ObjAnimeDraw(&layer->mouth, SCREEN_POSITION(layer->x, layer->y), 0, layer->priority);
                ObjAnimeDraw(&layer->eyes, SCREEN_POSITION(layer->x, layer->y), 0, layer->priority);
                ObjAnimeDraw(&layer->body, SCREEN_POSITION(layer->x, layer->y), 0, layer->priority);
            }
        }
    }
}
