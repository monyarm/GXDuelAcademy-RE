#include "global.h"
#include "sheets.h"
#include "game/duel_tiles.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/ObjAnime.h"

extern const u8 ui_duel_text_round_layout[];
extern const u16 ui_duel_text_round_pal_0[];
u16 ObjAnimeUpdate(struct ObjAnime *obj);

/* shows which round of a match starts (1..3) over the darkened field; 1 at the end */
u32 ShowRoundNumber(u32 round) {
    u32 index = round - 1;

    if (index <= 2) switch (DuelState.screen_step) {
            case 0: {
                struct ObjAnime *object;

                LOAD_PALETTES(OBJ_PALETTE(BANNER_PALETTE), ui_duel_text_round_pal_0, BANNER_COLORS);
                LOAD_SHEET(OBJ_TILE_ADDRESS(DUEL_TILE_BANNER), ui_duel_text_round);
                object = &DuelFieldState.objects[1];
                ObjAnimeInit(object, ui_duel_text_round_layout,
                             OBJ_TILE_PALETTE(DUEL_TILE_BANNER, BANNER_PALETTE), 1);
                object->tiles_2d = 1;
                object->speed = 2;
                object->piece_palettes = 1;
                ObjAnimeSetAnim(object, index, 0);
                DuelFieldState.scratch = 0;
                REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3);
                REG_BLDY = 0;
                DuelState.screen_step++;
                return 0;
            }
            case 1:
                REG_BLDY = ++DuelFieldState.scratch;
                if (DuelFieldState.scratch >= 8) DuelState.screen_step++;
                return 0;
            case 2: {
                struct ObjAnime *object = &DuelFieldState.objects[1];

                ObjAnimeDraw(object, SCREEN_POSITION(60, 42), 0, 0);
                if (!ObjAnimeUpdate(object)) DuelState.screen_step++;
                return 0;
            }
            case 3:
                REG_BLDY = --DuelFieldState.scratch;
                if (DuelFieldState.scratch == 0) DuelState.screen_step++;
                return 0;
        }
    return 1;
}
