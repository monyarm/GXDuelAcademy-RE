#include "global.h"
#include "structs/ObjAnime.h"
#include "audio_ids.h"
#include "sheets.h"
#include "strings/system_string.h"
#include "structs/ActionQueue.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/text.h"

extern const u8 ui_duel_coin_layout[];
extern const u16 ui_duel_coin_pal[];
extern const s16 sine_table[];

#define COIN_TILE 0x200
#define NAME_TILE 0x210

/* the coins stand side by side, each over its name, which is two sprites wide */
#define COIN_X(i)   (240 / (count + 1) * ((i) + 1))
#define IS_TAILS(i) HAS_BIT(results, i)
#define DRAW_COIN(i, y)                                                                            \
    if (!IS_TAILS(i)) ObjAnimeDraw(&DuelFieldState.objects[1], POSITION(COIN_X(i) - 16, y), 0, 0); \
    else ObjAnimeDraw(&DuelFieldState.objects[0], POSITION(COIN_X(i) - 16, y), 0, 0);
#define DRAW_COIN_NAME(i)                                                                               \
    AddOamEntry(POSITION(COIN_X(i) - 32, 72), OBJ_32x16, IS_TAILS(i) * 64 | OBJ_TILE(NAME_TILE, 0, 0)); \
    AddOamEntry(POSITION(COIN_X(i), 72), OBJ_32x16, IS_TAILS(i) * 64 | OBJ_TILE(NAME_TILE + 4, 0, 0));

/* the coins fall while the field is darkened. Returns 1 at the end; `results` has a bit for each coin, set for tails */
u16 RunCoinToss(u16 count, u16 results) {
    s32 i;

    switch (DuelState.screen_step) {
        case 0: {
            u32 player = ActionQueue.current.id >> 15;
            struct ObjAnime *heads, *tails;

            ClearScreenFade();
            REG_BLDCNT = BLDCNT_BLACK | BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3;
            DuelFieldState.flags |= FIELD_COVERED;
            LOAD_SHEET(OBJ_TILE_ADDRESS(COIN_TILE), ui_duel_coin);
            LOAD_PALETTES(OBJ_PALETTE(7), ui_duel_coin_pal, 1);
            heads = &DuelFieldState.objects[1];
            ObjAnimeInit(heads, ui_duel_coin_layout, OBJ_TILE_PALETTE(COIN_TILE, 7), 1);
            tails = &DuelFieldState.objects[0];
            ObjAnimeInit(tails, ui_duel_coin_layout, OBJ_TILE_PALETTE(COIN_TILE, 7), 1);
            heads->tiles_2d = 1;
            tails->tiles_2d = 1;
            ObjAnimeSetAnim(heads, 0, 1);
            ObjAnimeSetAnim(tails, 0, 1);
            InitTextCanvas(8, 4);
            TextState.ascii = USES_ASCII_FONT();
            TextState.large = 1;
            SELECT_FONT_GLYPHS();
            DuelFieldState.scratch = (64 - GetTextWidth(str_heads)) / 2;
            DuelFieldState.scratch_2 = (64 - GetTextWidth(str_tails)) / 2;
            DrawText(DuelFieldState.scratch, 1, TEXT_OUTLINE | (player == 0 ? TEXT_DARK_GRAY : TEXT_MAGENTA),
                     str_heads);
            DrawText(DuelFieldState.scratch, 1, TEXT_LIGHT_GRAY, str_heads);
            DrawText(DuelFieldState.scratch_2, 17,
                     TEXT_OUTLINE | (player == 0 ? TEXT_DARK_GRAY : TEXT_MAGENTA), str_tails);
            DrawText(DuelFieldState.scratch_2, 17, TEXT_LIGHT_GRAY, str_tails);
            CopyTextToObj(OBJ_TILE_ADDRESS(NAME_TILE), 0);
            DuelFieldState.frames = 0;
            DuelFieldState.scratch = 0;
            DuelFieldState.scratch_2 = 4 << 8 | 7; /* the frames that show the side, of tails and heads */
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

            ObjAnimeUpdate(&DuelFieldState.objects[1]);
            ObjAnimeUpdate(&DuelFieldState.objects[0]);
            for (i = 0; i < count; i++) {
                DRAW_COIN(i, 600 - height)
            }
            DuelFieldState.scratch += 3;
            if (DuelFieldState.scratch > 64) {
                DuelFieldState.scratch = 0;
                if (++DuelState.screen_substep > 1) {
                    ObjAnimeSetAnim(&DuelFieldState.objects[1], 1, 0);
                    ObjAnimeSetAnim(&DuelFieldState.objects[0], 2, 0);
                    DuelState.screen_step++;
                }
            }
            break;
        }
        case 3: {
            u32 running;

            for (i = 0; i < count; i++) {
                DRAW_COIN(i, 88)
            }
            running = ObjAnimeUpdate(&DuelFieldState.objects[1]);
            if (DuelFieldState.objects[0].frame < HIGH_BYTE(DuelFieldState.scratch_2))
                ObjAnimeUpdate(&DuelFieldState.objects[0]);
            if (DuelFieldState.objects[1].frame >= (u8)DuelFieldState.scratch_2) {
                for (i = 0; i < count; i++) {
                    DRAW_COIN_NAME(i)
                }
                if (!running) DuelState.screen_step++;
            }
            break;
        }
        case 4:
            for (i = 0; i < count; i++) {
                DRAW_COIN_NAME(i)
                DRAW_COIN(i, 88)
            }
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
