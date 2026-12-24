#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

extern const u8 ui_duel_text_surrender_pal_0[];
/* by language: Japanese, others */
extern const u8 *const duel_text_surrender_tiles[];
extern const u8 *const duel_text_surrender_layouts[];

/* the text fades in, waits and disappears */
s32 RunSurrenderScreen(void) {
    u32 language = !IS_JAPANESE_ROM();
    u16 color = (u16)(SysState.frame_count % 23u) / 4 % 6u;

    switch (DuelState.screen_step) {
        case 0: {
            struct ObjAnime *object;

            LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x140, ui_duel_text_surrender_pal_0, 192);
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, duel_text_surrender_tiles[language], 16, 16);
            object = &DuelFieldState.screen_object;
            ObjAnimeInit(object, duel_text_surrender_layouts[language], OBJ_TILE_PALETTE(0x200, 10), 1);
            object->tiles_2d = 1;
            object->obj_mode = 1;
            ObjAnimeSetAnim(object, 0, 0);
            REG_BLDCNT = 0x3F40;
            REG_BLDALPHA = 0x1000;
            DuelState.screen_step++;
            return 0;
        }
        case 1: {
            struct ObjAnime *object = &DuelFieldState.screen_object;

            object->palette = color + 10;
            ObjAnimeDraw(object, language ? SCREEN_POSITION(56, 56) : SCREEN_POSITION(56, 40), 0, 0);
            REG_BLDALPHA = (u8)(DuelFieldState.frames >> 1) | (u8)(16 - (DuelFieldState.frames >> 1)) << 8;
            if (++DuelFieldState.frames > 32) {
                DuelFieldState.frames = 0;
                DuelState.screen_step++;
                PlaySfx(SOUND_FAILURE);
            }
            return 0;
        }
        case 2: {
            struct ObjAnime *object = &DuelFieldState.screen_object;

            object->obj_mode = 0;
            object->palette = color + 10;
            ObjAnimeDraw(object, language ? SCREEN_POSITION(56, 56) : SCREEN_POSITION(56, 40), 0, 0);
            if (++DuelFieldState.frames > 31) {
                ClearScreenFade();
                DuelFieldState.frames = 0;
                DuelState.screen_step++;
            }
            return 0;
        }
        case 3: {
            struct ObjAnime *object = &DuelFieldState.screen_object;

            object->palette = color + 10;
            ObjAnimeDraw(object, language ? SCREEN_POSITION(56, 56) : SCREEN_POSITION(56, 40), 0, 0);
            if (!ObjAnimeUpdate(object)) DuelState.screen_step++;
            return 0;
        }
    }
    return 1;
}
