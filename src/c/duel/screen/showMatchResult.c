#include "global.h"
#include "structs/TextState.h"
#include "game/duel_tiles.h"
#include "game/gfx.h"
#include "game/text.h"
#include "gba/gba.h"
#include "sheets.h"
#include "strings/system_string.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"
#include "video.h"

void ClearScreenFade(void);
void DrawMatchResultSprites(s16 raised, DuelResult16 result);

#define SLIDE_FRAMES 12
#define SHOWN_FRAMES 96
#define NAMES_WIDTH  12 /* tiles */

/* the score of a match of link duels, with the duel that just ended, slides in over the darkened screen and out
   again; returns 1 when that is over */
s32 ShowMatchResult(DuelResult16 result) {
    s32 i, x, y;
    const char *name;
    s32 color;

    switch (DuelFieldState.step) {
        case 0:
            LOAD_SHEET(OBJ_TILE_ADDRESS(DUEL_TILE_BANNER), ui_duel_zone_parts);
            InitTextCanvas(NAMES_WIDTH, 4);
            TextState.ascii = USES_ASCII_FONT();
            TextState.large = 1;
            SELECT_FONT_GLYPHS();
            for (i = 0, y = 2; i < 2; i++) {
                switch (i) {
                    case 0:
                        name = str_you;
                        break;
                    case 1:
                        name = str_opponent;
                        break;
                }
                x = GetTextWidth(name);
                x = (NAMES_WIDTH * 8 - x) / 2;
                color = i == 0 ? TEXT_OUTLINE | 8 : TEXT_OUTLINE | 3;
                DrawText(x, y, color, name);
                DrawText(x, y, 15, name);
                y += 16;
            }
            CopyTextToObj(OBJ_TILE_ADDRESS(DUEL_TILE_BANNER + 4), 0);
            REG_BLDCNT = BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3 | BLDCNT_BLACK;
            REG_BLDY = 0;
            DuelFieldState.step++;
            return 0;
        case 1:
            REG_BLDY = ++DuelFieldState.frames;
            if (DuelFieldState.frames > 7) {
                DuelFieldState.frames = 0;
                DuelFieldState.step++;
            }
            return 0;
        case 2:
            DrawMatchResultSprites(SLIDE_FRAMES * 8 - DuelFieldState.frames * 8, result);
            if (++DuelFieldState.frames > SLIDE_FRAMES) {
                DuelFieldState.frames = 0;
                DuelFieldState.step++;
            }
            return 0;
        case 3:
            DrawMatchResultSprites(0, result);
            if (++DuelFieldState.frames > SHOWN_FRAMES) {
                DuelFieldState.frames = 0;
                DuelFieldState.step++;
            }
            return 0;
        case 4:
            DrawMatchResultSprites(DuelFieldState.frames * 8, result);
            if (++DuelFieldState.frames > SLIDE_FRAMES) {
                DuelFieldState.frames = 0;
                DuelFieldState.step++;
            }
            return 0;
        case 5:
            REG_BLDY = 8 - ++DuelFieldState.frames;
            if (DuelFieldState.frames > 7) {
                ClearScreenFade();
                DuelFieldState.frames = 0;
                DuelFieldState.step++;
            }
            return 0;
        default:
            DuelFieldState.step = 0;
            return 1;
    }
    return 0;
}
