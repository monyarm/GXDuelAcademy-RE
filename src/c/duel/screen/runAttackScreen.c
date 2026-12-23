#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

extern const u8 ui_duel_text_direct_attack[], ui_duel_text_direct_attack_pal_0[],
    ui_duel_text_direct_attack_layout[];
extern const u8 ui_duel_text_direct_attack_2[], ui_duel_text_direct_attack_2_layout[];

s32 RunAttackScreen(u16 player) {
    struct ObjAnime *object;

    switch (DuelState.screen_step) {
        case 0:
            LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x140, ui_duel_text_direct_attack_pal_0, 192);
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000,
                        player ? ui_duel_text_direct_attack_2 : ui_duel_text_direct_attack, 16, 16);
            object = &DuelFieldState.screen_object;
            ObjAnimeInit(object,
                         player ? ui_duel_text_direct_attack_2_layout : ui_duel_text_direct_attack_layout,
                         OBJ_TILE_PALETTE(0x200, 10), 1);
            object->tiles_2d = 1;
            object->speed = 2;
            object->piece_palettes = 1;
            ObjAnimeSetAnim(object, 0, 0);
            DuelState.screen_step++;
            break;
        case 1:
            object = &DuelFieldState.screen_object;
            ObjAnimeDraw(object, SCREEN_POSITION(0, 50), 0, 0);
            if (!ObjAnimeUpdate(object)) DuelState.screen_step++;
            break;
        default:
            return 1;
    }
    return 0;
}
