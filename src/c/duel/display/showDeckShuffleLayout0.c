#include "global.h"
#include "audio_ids.h"
#include "structs/SpriteLayout.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/save.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

extern const void *const sprites_field_cards_b_tiles_table[];
extern const struct SpriteLayout *const sprites_field_cards_b_layouts_table[];
void F_08009FE4(u32 player, u32 zone, u16 shown, u32 a3);

#define OBJECT (&DuelFieldState.screen_object)

/* a player's deck is shuffled, five times over; returns 1 at the end */
s32 ShowDeckShuffleLayout0(s32 player) {
    switch (DuelState.screen_step) {
        case 0:
            F_08009FE4(player, ZONE_DECK, 0, 0);
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x5000, sprites_field_cards_b_tiles_table[22 - player], 16,
                        4 - player * 2);
            ObjAnimeInit(OBJECT, sprites_field_cards_b_layouts_table[22 - player], 0x2800001, 1);
            OBJECT->tiles_2d = 1;
            ObjAnimeSetAnim(OBJECT, 0, 0);
            DuelFieldState.unk_6 = 0;
            DuelState.screen_step++;
            return 0;
        case 1: {
            u16 frame = DuelFieldState.unk_6;
            u8 pattern = frame / (4 - SAVE_ANIMATION_SPEED);

            if (frame == 0) PlaySfx(SOUND_CARD_SLIDE);
            ObjAnimeGetPattern(OBJECT, pattern);
            ObjAnimeDraw(OBJECT, (184 - player * 136) | (80 - player * 48) << 16, 0, 0);
            if (++DuelFieldState.unk_6 >= 16 / (SAVE_ANIMATION_SPEED + 1)) {
                DuelFieldState.unk_6 = 0;
                if (++DuelState.screen_substep > 4) DuelState.screen_step++;
            }
            return 0;
        }
        case 2:
            F_08009FE4(player, ZONE_DECK, 1, 0);
            DuelFieldState.unk_6 = 0;
            break;
    }
    return 1;
}
