#include "global.h"
#include "audio_ids.h"
#include "sheets.h"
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

            LOAD_PALETTES(OBJ_PALETTE(10), ui_duel_text_surrender_pal_0, 6);
            LoadTiles2D(OBJ_TILE_ADDRESS(0x200), duel_text_surrender_tiles[language], 16, 16);
            object = &DuelFieldState.objects[1];
            ObjAnimeInit(object, duel_text_surrender_layouts[language], OBJ_TILE_PALETTE(0x200, 10), 1);
            object->tiles_2d = 1;
            object->obj_mode = 1;
            ObjAnimeSetAnim(object, 0, 0);
            REG_BLDCNT = BLDCNT_STD | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
            REG_BLDALPHA = BLDALPHA_BUILD(0, 16);
            DuelState.screen_step++;
            return 0;
        }
        case 1: {
            struct ObjAnime *object = &DuelFieldState.objects[1];

            object->palette = color + 10;
            ObjAnimeDraw(object, language ? SCREEN_POSITION(56, 56) : SCREEN_POSITION(56, 40), 0, 0);
            REG_BLDALPHA = BLEND_WEIGHTS(DuelFieldState.frames >> 1, 16 - (DuelFieldState.frames >> 1));
            if (++DuelFieldState.frames > 32) {
                DuelFieldState.frames = 0;
                DuelState.screen_step++;
                PlaySfx(SOUND_FAILURE);
            }
            return 0;
        }
        case 2: {
            struct ObjAnime *object = &DuelFieldState.objects[1];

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
            struct ObjAnime *object = &DuelFieldState.objects[1];

            object->palette = color + 10;
            ObjAnimeDraw(object, language ? SCREEN_POSITION(56, 56) : SCREEN_POSITION(56, 40), 0, 0);
            if (!ObjAnimeUpdate(object)) DuelState.screen_step++;
            return 0;
        }
    }
    return 1;
}
