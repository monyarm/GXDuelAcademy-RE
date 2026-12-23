#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

extern const u8 ui_duel_text_lose[], ui_duel_text_lose_pal_0[], ui_duel_text_lose_layout[];

s32 RunLoseScreen(void) {
    struct ObjAnime *object;
    u16 color = (u16)(SysState.frame_count % 23u) / 4 % 6u;

    switch (DuelState.screen_step) {
        case 0:
            LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x140, ui_duel_text_lose_pal_0, 192);
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, ui_duel_text_lose, 16, 16);
            object = &DuelFieldState.screen_object;
            ObjAnimeInit(object, ui_duel_text_lose_layout, OBJ_TILE_PALETTE(0x200, 10), 1);
            object->tiles_2d = 1;
            object->speed = 2;
            ObjAnimeSetAnim(object, 0, 0);
            DuelState.screen_step++;
            PlaySfx(SOUND_DUEL_LOSE);
            break;
        case 1:
            object = &DuelFieldState.screen_object;
            object->palette = color + 10;
            ObjAnimeDraw(object, SCREEN_POSITION(56, 46), 0, 0);
            if (!ObjAnimeUpdate(object)) DuelState.screen_step++;
            break;
        default:
            return 1;
    }
    return 0;
}
