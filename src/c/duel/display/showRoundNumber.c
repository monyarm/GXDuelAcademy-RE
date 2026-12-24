#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/ObjAnime.h"

extern const u8 ui_duel_text_round[], ui_duel_text_round_layout[];
extern const u16 ui_duel_text_round_pal_0[];
u16 ObjAnimeUpdate(struct ObjAnime *obj);

/* shows which round of a match starts (1..3) over the darkened field; 1 at the end */
u32 ShowRoundNumber(u32 round) {
    u32 index = round - 1;

    if (index <= 2) switch (DuelState.screen_step) {
            case 0: {
                struct ObjAnime *object;

                LoadDataInWordChuncks((u16 *)&OBJ_PLTT + 0xA0, ui_duel_text_round_pal_0, 192);
                LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, ui_duel_text_round, 16, 12);
                object = &DuelFieldState.screen_object;
                ObjAnimeInit(object, ui_duel_text_round_layout, OBJ_TILE_PALETTE(0x200, 10), 1);
                object->tiles_2d = 1;
                object->speed = 2;
                object->piece_palettes = 1;
                ObjAnimeSetAnim(object, index, 0);
                DuelFieldState.scratch = 0;
                REG_BLDCNT = 0xCE;
                REG_BLDY = 0;
                DuelState.screen_step++;
                return 0;
            }
            case 1:
                REG_BLDY = ++DuelFieldState.scratch;
                if (DuelFieldState.scratch >= 8) DuelState.screen_step++;
                return 0;
            case 2: {
                struct ObjAnime *object = &DuelFieldState.screen_object;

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
