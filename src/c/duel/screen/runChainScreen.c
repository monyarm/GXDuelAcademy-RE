#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

extern const u8 ui_duel_text_chain[], ui_duel_text_chain_pal_0[], ui_duel_text_chain_layout[];

s32 RunChainScreen(void) {
    struct ObjAnime *object;

    switch (DuelState.screen_step) {
        case 0:
            LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x140, ui_duel_text_chain_pal_0, 192);
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, ui_duel_text_chain, 16, 12);
            object = &DuelFieldState.screen_object;
            ObjAnimeInit(object, ui_duel_text_chain_layout, OBJ_TILE_PALETTE(0x200, 10), 1);
            object->tiles_2d = 1;
            object->speed = 3;
            object->piece_palettes = 1;
            ObjAnimeSetAnim(object, 0, 0);
            PlaySfx(SOUND_CHAIN);
            DuelState.screen_step++;
            break;
        case 1:
            object = &DuelFieldState.screen_object;
            ObjAnimeDraw(object, SCREEN_POSITION(0, 50), 0, 0);
            if (!ObjAnimeUpdate(object)) DuelState.screen_step++;
            break;
        default:
            return 1;
    }
    return 0;
}
