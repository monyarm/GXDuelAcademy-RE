#include "global.h"
#include "audio_ids.h"
#include "sheets.h"
#include "game/duel_tiles.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

extern const u8 ui_duel_text_chain_pal_0[], ui_duel_text_chain_layout[];

s32 RunChainScreen(void) {
    struct ObjAnime *object;

    switch (DuelState.screen_step) {
        case 0:
            LOAD_PALETTES(OBJ_PALETTE(BANNER_PALETTE), ui_duel_text_chain_pal_0, BANNER_COLORS);
            LOAD_SHEET(OBJ_TILE_ADDRESS(DUEL_TILE_BANNER), ui_duel_text_chain);
            object = &DuelFieldState.objects[1];
            ObjAnimeInit(object, ui_duel_text_chain_layout,
                         OBJ_TILE_PALETTE(DUEL_TILE_BANNER, BANNER_PALETTE), 1);
            object->tiles_2d = 1;
            object->speed = 3;
            object->piece_palettes = 1;
            ObjAnimeSetAnim(object, 0, 0);
            PlaySfx(SOUND_CHAIN);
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
