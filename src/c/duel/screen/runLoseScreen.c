#include "global.h"
#include "audio_ids.h"
#include "sheets.h"
#include "game/duel_tiles.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

extern const u8 ui_duel_text_lose_pal_0[], ui_duel_text_lose_layout[];

s32 RunLoseScreen(void) {
    struct ObjAnime *object;
    u16 color = BANNER_COLOR();

    switch (DuelState.screen_step) {
        case 0:
            LOAD_PALETTES(OBJ_PALETTE(BANNER_PALETTE), ui_duel_text_lose_pal_0, BANNER_COLORS);
            LOAD_SHEET(OBJ_TILE_ADDRESS(DUEL_TILE_BANNER), ui_duel_text_lose);
            object = &DuelFieldState.objects[1];
            ObjAnimeInit(object, ui_duel_text_lose_layout, OBJ_TILE_PALETTE(DUEL_TILE_BANNER, BANNER_PALETTE),
                         1);
            object->tiles_2d = 1;
            object->speed = 2;
            ObjAnimeSetAnim(object, 0, 0);
            DuelState.screen_step++;
            PlaySfx(SOUND_DUEL_LOSE);
            break;
        case 1:
            object = &DuelFieldState.objects[1];
            object->palette = color + BANNER_PALETTE;
            ObjAnimeDraw(object, SCREEN_POSITION(56, 46), 0, 0);
            if (!ObjAnimeUpdate(object)) DuelState.screen_step++;
            break;
        default:
            return 1;
    }
    return 0;
}
