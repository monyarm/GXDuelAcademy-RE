#include "global.h"
#include "sheets.h"
#include "game/duel_tiles.h"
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

            LOAD_PALETTES(OBJ_PALETTE(BANNER_PALETTE), ui_duel_text_just_a_moment_pal_0, BANNER_COLORS);
            LoadTiles2D(OBJ_TILE_ADDRESS(DUEL_TILE_BANNER), duel_text_just_a_moment_tiles[language], 16,
                        language ? 16 : 14);
            object = &DuelFieldState.objects[1];
            ObjAnimeInit(object, duel_text_just_a_moment_layouts[language],
                         OBJ_TILE_PALETTE(DUEL_TILE_BANNER, BANNER_PALETTE), 1);
            object->tiles_2d = 1;
            object->speed = 3;
            object->piece_palettes = 1;
            ObjAnimeSetAnim(object, 0, 0);
            DuelState.screen_step++;
            break;
        }
        case 1: {
            struct ObjAnime *object = &DuelFieldState.objects[1];

            ObjAnimeDraw(object, 0, 0, 0);
            if (!ObjAnimeUpdate(object)) DuelState.screen_step++;
            break;
        }
        default:
            return 1;
    }
    return 0;
}
