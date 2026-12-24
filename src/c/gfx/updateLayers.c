#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/ObjAnime.h"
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
    n = manager->unk_A >> 8;
    n += (u8)manager->unk_A;
    steps = Div(n, 16);
    manager->unk_A = ((u8)manager->unk_A) | (u8)Mod(n, 16) << 8;
    for (i = 0; i < manager->count; layer++, i++) {
        if (layer->unk_AA_1) {
            if (layer->blinking) {
                if (layer->blink_timer == 0) {
                    if (layer->eyes.ended) {
                        ObjAnimeSetAnim(&layer->eyes, 1, 0);
                        layer->blink_timer = GetRandomBlinkTime();
                    }
                } else if (layer->blink_anim == 1) {
                    if (--layer->blink_timer == 0) ObjAnimeSetAnim(&layer->eyes, 2, 0);
                }
            }
            for (n = 0; n < steps; n++) {
                ObjAnimeUpdate(&layer->eyes);
                ObjAnimeUpdate(&layer->mouth);
            }
            if (!(manager->unk_6 & 1)) {
                ObjAnimeDraw(&layer->mouth, layer->x | layer->y << 16, 0, *(u8 *)&layer->priority);
                ObjAnimeDraw(&layer->eyes, layer->x | layer->y << 16, 0, *(u8 *)&layer->priority);
                ObjAnimeDraw(&layer->body, layer->x | layer->y << 16, 0, *(u8 *)&layer->priority);
            }
        }
    }
}
