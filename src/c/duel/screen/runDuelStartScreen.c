#include "global.h"
#include "audio_ids.h"
#include "sheets.h"
#include "game/duel_tiles.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

extern const u8 ui_duel_text_duel_pal_0[], ui_duel_text_duel_layout[];

/* "Duel!": a flash and a band of light behind the text open and close */
s32 RunDuelStartScreen(void) {
    switch (DuelState.screen_step) {
        case 0: {
            struct ObjAnime *object;

            LOAD_PALETTES(OBJ_PALETTE(BANNER_PALETTE), ui_duel_text_duel_pal_0, 3);
            LOAD_SHEET(OBJ_TILE_ADDRESS(DUEL_TILE_BANNER), ui_duel_text_duel);
            object = &DuelFieldState.objects[1];
            ObjAnimeInit(object, ui_duel_text_duel_layout, OBJ_TILE_PALETTE(DUEL_TILE_BANNER, BANNER_PALETTE),
                         1);
            object->tiles_2d = 1;
            object->speed = 2;
            object->piece_palettes = 1;
            ObjAnimeSetAnim(object, 0, 0);
            REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3);
            REG_WIN0H = WINDOW_RANGE(0, 240);
            REG_WIN0V = WINDOW_RANGE(68, 68);
            REG_WININ = WINCNT_ALL;
            REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
            REG_DISPCNT |= DISPCNT_WIN0;
            DuelFieldState.scratch = 68;
            DuelFieldState.scratch_2 = 120;
            DuelFieldState.scratch_3 = 0;
            DuelState.screen_step++;
            return 0;
        }
        case 1: {
            struct ObjAnime *object;

            switch (DuelFieldState.objects[1].frame) {
                case 0:
                case 1:
                case 2:
                case 3:
                    REG_BLDY = (DuelFieldState.objects[1].frame + 1) * 2;
                    break;
                case 4:
                    REG_WIN0V = WINDOW_RANGE_BYTES(DuelFieldState.scratch - 3, DuelFieldState.scratch + 3);
                    break;
                case 5:
                    REG_WIN0V = WINDOW_RANGE_BYTES(DuelFieldState.scratch - 6, DuelFieldState.scratch + 6);
                    break;
                case 6:
                    REG_WIN0V = WINDOW_RANGE_BYTES(DuelFieldState.scratch - 8, DuelFieldState.scratch + 8);
                    break;
                case 7:
                    REG_WIN0V = WINDOW_RANGE_BYTES(DuelFieldState.scratch - 16, DuelFieldState.scratch + 16);
                    break;
                case 8:
                    if (DuelFieldState.scratch_3 == 0) {
                        PlaySfx(SOUND_DUEL_START);
                        DuelFieldState.scratch_3++;
                    }
                    break;
                case 11:
                case 12:
                case 13:
                case 14:
                    REG_BLDY = 8 - (DuelFieldState.objects[1].frame - 10) * 2;
                    break;
            }
            object = &DuelFieldState.objects[1];
            ObjAnimeDraw(object, SCREEN_POSITION(0, 52), 0, 0);
            if (!ObjAnimeUpdate(object)) DuelState.screen_step++;
            return 0;
        }
        case 2:
            REG_BLDCNT = 0;
            REG_BLDY = 0;
            REG_DISPCNT &= ~DISPCNT_WIN0;
            DuelState.screen_step++;
            return 0;
    }
    return 1;
}
