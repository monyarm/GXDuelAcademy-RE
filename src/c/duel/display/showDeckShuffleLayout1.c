#include "global.h"
#include "structs/EndingScreen.h"
#include "audio_ids.h"
#include "structs/SpriteLayout.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/save.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

extern const void *const sprites_field_cards_a_tiles_table[];
extern const struct SpriteLayout *const sprites_field_cards_a_layouts_table[];
void DrawPile(u32 player, u32 zone, u16 shown, u32 a3);

#define OBJECT (&DuelFieldState.objects[1])

#define DRAW_CARDS(player)                                                               \
    do {                                                                                 \
        ObjAnimeDraw(OBJECT, (184 - (player) * 120) | (88 - (player) * 64) << 16, 0, 0); \
    } while (0)

/* five times over; 1 at the end */
s32 ShowDeckShuffleLayout1(s32 player) {
    switch (DuelState.screen_step) {
        case 0:
            DrawPile(player, ZONE_DECK, 0, 0);
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x5000, sprites_field_cards_a_tiles_table[3 - player], 16, 2);
            ObjAnimeInit(OBJECT, sprites_field_cards_a_layouts_table[3 - player], 0x2800001, 1);
            OBJECT->tiles_2d = 1;
            ObjAnimeSetAnim(OBJECT, 0, 0);
            DuelFieldState.frames = 0;
            DuelState.screen_step++;
            return 0;
        case 1: {
            u16 frame = DuelFieldState.frames;
            u8 pattern = frame / (4 - SAVE_ANIMATION_SPEED);
            const struct SpriteStep *step = &DuelFieldState.objects[1].anim->steps[pattern];

            if (frame == 0) PlaySfx(SOUND_CARD_SLIDE);
            ObjAnimeGetPattern(OBJECT, step->pattern);
            DRAW_CARDS(player);
            if (++DuelFieldState.frames >= 16 / (SAVE_ANIMATION_SPEED + 1)) {
                DuelFieldState.frames = 0;
                if (++DuelState.screen_substep > 4) DuelState.screen_step++;
            }
            return 0;
        }
        case 2:
            DrawPile(player, ZONE_DECK, 1, 0);
            DuelFieldState.frames = 0;
            break;
    }
    return 1;
}
