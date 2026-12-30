#include "global.h"
#include "structs/TextState.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/text.h"
#include "sheets.h"
#include "strings/system_string.h"
#include "structs/ActionQueue.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/ObjAnime.h"

extern const u8 ui_duel_coin_layout[];
extern const u16 ui_duel_coin_pal[];
extern const s16 sine_table[];

#define COIN_TILE 0x200
#define NAME_TILE 0x210
#define COIN      (&DuelFieldState.objects[1])
/* two sprites wide */
#define DRAW_ANSWER()                                    \
    AddOamEntry(POSITION(92, 72), OBJ_32x16, NAME_TILE); \
    AddOamEntry(POSITION(124, 72), OBJ_32x16, NAME_TILE + 4)

/* one coin that a side was called for falls, and "Correct!" or "Miss!" appears over it (see RunCoinToss). Returns 1
   at the end. */
s32 RunCoinCall(u16 heads, u16 called, u16 correct) {
    s32 width;
    s32 color;
    const char *answer = str_miss;

    if (correct) answer = str_correct_call;
    switch (DuelState.screen_step) {
        case 0: {
            u32 player = ACTION_PLAYER();
            struct ObjAnime *coin;

            ClearScreenFade();
            REG_BLDCNT = BLDCNT_BLACK | BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3;
            DuelFieldState.flags |= FIELD_COVERED;
            LOAD_SHEET(OBJ_TILE_ADDRESS(COIN_TILE), ui_duel_coin);
            LOAD_PALETTES(OBJ_PALETTE(7), ui_duel_coin_pal, 1);
            coin = COIN;
            ObjAnimeInit(coin, ui_duel_coin_layout, OBJ_TILE_PALETTE(COIN_TILE, 7), 1);
            coin->tiles_2d = 1;
            ObjAnimeSetAnim(coin, 0, 1);
            InitTextCanvas(8, 2);
            TextState.ascii = USES_ASCII_FONT();
            TextState.large = 1;
            SELECT_FONT_GLYPHS();
            width = GetTextWidth(answer);
            width = (64 - width) / 2;
            color = TEXT_OUTLINE | (player == 0 ? TEXT_DARK_GRAY : TEXT_MAGENTA);
            DrawText(width, 1, color, answer);
            DrawText(width, 1, TEXT_LIGHT_GRAY, answer);
            CopyTextToObj(OBJ_TILE_ADDRESS(NAME_TILE), 0);
            DuelFieldState.frames = 0;
            DuelFieldState.scratch = 0;
            DuelFieldState.scratch_2 = heads ? 7 : 4; /* the frame that shows the side */
            DuelState.screen_step++;
            break;
        }
        case 1:
            DuelFieldState.frames++;
            REG_BLDY = DuelFieldState.frames;
            if (DuelFieldState.frames > 7) {
                DuelState.screen_step++;
                PlaySfx(SOUND_COIN_TOSS);
            }
            break;
        case 2: {
            u16 height = sine_table[DuelFieldState.scratch & 127] * (80 >> DuelState.screen_substep) / 256;

            ObjAnimeUpdate(COIN);
            ObjAnimeDraw(COIN, POSITION(104, 600 - height), 0, 0);
            DuelFieldState.scratch += 3;
            if (DuelFieldState.scratch > 64) {
                DuelFieldState.scratch = 0;
                if (++DuelState.screen_substep > 1) {
                    ObjAnimeSetAnim(COIN, 2 - heads, 0);
                    DuelState.screen_step++;
                }
            }
            break;
        }
        case 3: {
            u16 running;

            ObjAnimeDraw(COIN, POSITION(104, 88), 0, 0);
            running = ObjAnimeUpdate(COIN);
            if (COIN->frame >= DuelFieldState.scratch_2) {
                DRAW_ANSWER();
                if (called == 0) DuelState.screen_step++;
                else if (!running) DuelState.screen_step++;
            }
            break;
        }
        case 4:
            DRAW_ANSWER();
            ObjAnimeDraw(COIN, POSITION(104, 88), 0, 0);
            if (++DuelState.screen_substep > 32) DuelState.screen_step++;
            break;
        case 5:
            DuelFieldState.frames--;
            REG_BLDY = DuelFieldState.frames;
            if (DuelFieldState.frames == 0) {
                ClearScreenFade();
                DuelFieldState.flags &= ~FIELD_COVERED;
                return 1;
            }
            break;
    }
    return 0;
}
