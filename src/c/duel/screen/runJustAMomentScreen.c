#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

extern const u8 ui_duel_text_just_a_moment_pal_0[];
/* by language: Japanese, others */
extern const u8 *const duel_text_just_a_moment_tiles[];
extern const u8 *const duel_text_just_a_moment_layouts[];

s32 RunJustAMomentScreen(void) {
    u32 language = !IS_JAPANESE_ROM();

    switch (DuelState.screen_step) {
        case 0: {
            struct ObjAnime *object;

            LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x140, ui_duel_text_just_a_moment_pal_0, 192);
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, duel_text_just_a_moment_tiles[language], 16,
                        language ? 16 : 14);
            object = &DuelFieldState.screen_object;
            ObjAnimeInit(object, duel_text_just_a_moment_layouts[language], OBJ_TILE_PALETTE(0x200, 10), 1);
            object->tiles_2d = 1;
            object->speed = 3;
            object->piece_palettes = 1;
            ObjAnimeSetAnim(object, 0, 0);
            DuelState.screen_step++;
            break;
        }
        case 1: {
            struct ObjAnime *object = &DuelFieldState.screen_object;

            ObjAnimeDraw(object, 0, 0, 0);
            if (!ObjAnimeUpdate(object)) DuelState.screen_step++;
            break;
        }
        default:
            return 1;
    }
    return 0;
}
