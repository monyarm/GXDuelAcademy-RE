#include "global.h"
#include "structs/ObjAnime.h"
#include "audio_ids.h"
#include "sheets.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "game/gfx.h"
#include "game/objanime.h"

extern const u16 ui_duel_dice_pal_0[][16];
extern const u8 ui_duel_dice_layout[];
extern const s16 sine_table[];

#define DIE_TILE 0x200

/* the die bounces while the field is darkened, then its result is shown over it; returns 1 at the end */
u16 RunDieRoll(u32 player, u32 result) {
    switch (DuelState.screen_step) {
        case 0: {
            struct ObjAnime *rolling, *shown;

            ClearScreenFade();
            REG_BLDCNT = BLDCNT_BLACK | BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3;
            DuelFieldState.flags |= FIELD_COVERED;
            LOAD_SHEET(OBJ_TILE_ADDRESS(DIE_TILE), ui_duel_dice);
            LoadDataInWordChuncks(OBJ_PALETTE(7), ui_duel_dice_pal_0[player], sizeof(ui_duel_dice_pal_0[0]));
            rolling = &DuelFieldState.objects[1];
            ObjAnimeInit(rolling, ui_duel_dice_layout, OBJ_TILE_PALETTE(DIE_TILE, 7), 1);
            shown = &DuelFieldState.objects[0];
            ObjAnimeInit(shown, ui_duel_dice_layout, OBJ_TILE_PALETTE(DIE_TILE, 7), 1);
            rolling->tiles_2d = 1;
            shown->tiles_2d = 1;
            ObjAnimeSetAnim(rolling, 0, 1);
            ObjAnimeSetAnim(shown, result + 6, 0);
            DuelFieldState.frames = 0;
            DuelFieldState.scratch = 32;
            DuelState.screen_step++;
            break;
        }
        case 1:
            DuelFieldState.frames++;
            REG_BLDY = DuelFieldState.frames;
            if (DuelFieldState.frames > 7) DuelState.screen_step++;
            break;
        case 2: {
            u16 height = sine_table[DuelFieldState.scratch & 127] * (120 >> DuelState.screen_substep) / 256;

            ObjAnimeUpdate(&DuelFieldState.objects[1]);
            ObjAnimeDraw(&DuelFieldState.objects[1], SCREEN_POSITION(104, 600 - height), 0, 0);
            DuelFieldState.scratch += 3;
            if (DuelFieldState.scratch > 64) {
                PlaySfx(SOUND_DICE_ROLL);
                DuelFieldState.scratch = 0;
                if (++DuelState.screen_substep > 2) {
                    ObjAnimeSetAnim(&DuelFieldState.objects[1], result, 0);
                    DuelState.screen_step++;
                }
            }
            break;
        }
        case 3:
            ObjAnimeDraw(&DuelFieldState.objects[1], SCREEN_POSITION(104, 88), 0, 0);
            if (!ObjAnimeUpdate(&DuelFieldState.objects[1])) DuelState.screen_step++;
            break;
        case 4:
            ObjAnimeDraw(&DuelFieldState.objects[1], SCREEN_POSITION(104, 88), 0, 0);
            ObjAnimeDraw(&DuelFieldState.objects[0], SCREEN_POSITION(104, 48), 0, 0);
            if (!ObjAnimeUpdate(&DuelFieldState.objects[0])) DuelState.screen_step++;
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
