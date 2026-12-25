#include "global.h"
#include "sheets.h"
#include "game/duel_tiles.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

extern const u8 ui_duel_text_direct_attack_pal_0[], ui_duel_text_direct_attack_layout[];
extern const u8 ui_duel_text_direct_attack_2_layout[];

s32 RunAttackScreen(u16 player) {
    struct ObjAnime *object;

    switch (DuelState.screen_step) {
        case 0:
            LOAD_PALETTES(OBJ_PALETTE(BANNER_PALETTE), ui_duel_text_direct_attack_pal_0, BANNER_COLORS);
            LoadTiles2D(OBJ_TILE_ADDRESS(DUEL_TILE_BANNER),
                        player ? ui_duel_text_direct_attack_2 : ui_duel_text_direct_attack, 16, 16);
            object = &DuelFieldState.objects[1];
            ObjAnimeInit(object,
                         player ? ui_duel_text_direct_attack_2_layout : ui_duel_text_direct_attack_layout,
                         OBJ_TILE_PALETTE(DUEL_TILE_BANNER, BANNER_PALETTE), 1);
            object->tiles_2d = 1;
            object->speed = 2;
            object->piece_palettes = 1;
            ObjAnimeSetAnim(object, 0, 0);
            DuelState.screen_step++;
            break;
        case 1:
            object = &DuelFieldState.objects[1];
            ObjAnimeDraw(object, SCREEN_POSITION(0, 50), 0, 0);
            if (!ObjAnimeUpdate(object)) DuelState.screen_step++;
            break;
        default:
            return 1;
    }
    return 0;
}
