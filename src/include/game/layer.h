#ifndef GAME_LAYER_H
#define GAME_LAYER_H

#include "game/objanime.h"
#include "structs/LayerManager.h"
#include "structs/SysState.h"

extern const void *const *const *const dialog_sprite_layouts_table[]; /* [character][expression][set] */

void LoadLayerBody(u32 index, u32 character, u32 set, u8 *buffer);
void LoadLayerFace(u32 index, u32 character, s32 face, u32 set, u8 *buffer);
u16 GetRandomBlinkTime(void);

/* one of the three animations of `layer`; the tiles are in VRAM already */
#define INIT_LAYER_ANIM(part, layout)                               \
    ObjAnimeInit(&layer->part, layout, layer->first_tile << 16, 1); \
    layer->part.color_256 = 1;                                      \
    layer->part.tiles_2d = 1

/* one step a call: the body, the face, the animations; 1 when all are done */
#define LOAD_LAYER_IN_STEPS(index, character, expression, set, layout, buffer) \
    switch (layers->load_step) {                                               \
        case 0:                                                                \
            LoadLayerBody(index, character, set, buffer);                      \
            layers->load_step++;                                               \
            break;                                                             \
        case 1:                                                                \
            LoadLayerFace(index, character, expression, set, buffer);          \
            layers->load_step++;                                               \
            break;                                                             \
        case 2:                                                                \
            INIT_LAYER_ANIM(body, layout);                                     \
            ObjAnimeSetAnim(&layer->body, 0, 0);                               \
            INIT_LAYER_ANIM(mouth, layout);                                    \
            ObjAnimeSetAnim(&layer->mouth, ANIM_MOUTH_CLOSED, 0);              \
            layer->anim = ANIM_MOUTH_CLOSED;                                   \
            INIT_LAYER_ANIM(eyes, layout);                                     \
            ObjAnimeSetAnim(&layer->eyes, ANIM_EYES_OPEN, 0);                  \
            layer->blink_anim = ANIM_EYES_OPEN;                                \
            layer->blink_timer = GetRandomBlinkTime();                         \
            layer->in_use = 1;                                                 \
            layer->visible = 1;                                                \
            layers->load_step++;                                               \
            break;                                                             \
        default:                                                               \
            layers->load_step = 0;                                             \
            done = 1;                                                          \
            break;                                                             \
    }

#endif
