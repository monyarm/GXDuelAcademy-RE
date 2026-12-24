#include "global.h"
#include "structs/ObjAnime.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

extern u8 UnkRam_0202B440[], UnkRam_0203B440[], UnkRam_0202B2A0[];
extern const u8 scene_backgrounds_duel_puzzle[], ui_puzzle_numbers[], ui_puzzle_numbers_pal_0[],
    ui_puzzle_numbers_pal_1[], ui_puzzle_puzzle_bars[], ui_puzzle_puzzle_bars_pal_0[],
    ui_puzzle_puzzle_digits[], ui_puzzle_puzzle_digits_pal[], ui_puzzle_puzzle_bars_layout[],
    ui_puzzle_puzzle_digits_layout[], ui_system_debug_font_pal[];
void *SetTextCanvas(void *pixels);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void F_080E27CC(void);
void ClearSprites(void *map);
void F_080BD394(void *a, void *b, u32 c, u32 d, u32 e, u32 f);
void CardPileBackgroundLoad(void *map, u32, u32, u32, u32, const void *scene);
void DrawTimedDuelTierTitles(void);

/* sets up the choice of the timed duel */
void LoadTimedDuelSelect(void) {
    struct ObjAnime *object;

    FadeScreenToBlack();
    FastClearMemory(&VRAM, 0x10000);
    FastClearMemory(&OAM, sizeof(OAM));
    BgResetOffsets();
    F_080E27CC();
    SetTextCanvas(UnkRam_0202B440);
    ClearSprites(UnkRam_0203B440);
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG0CNT = 7;
    REG_BG1CNT = 0x4105;
    REG_BG3CNT = 0x30C;
    F_080BD394(UnkRam_0202B2A0, UnkRam_0202B440, 3, 66, 2, 5);
    CardPileBackgroundLoad(&VRAM, 0, 0, 1, 18, scene_backgrounds_duel_puzzle);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x4040, ui_puzzle_numbers, 16 * 32);
    LoadDataInWordChuncks((u8 *)&PLTT + 0x60, ui_puzzle_numbers_pal_0, 32);
    LoadDataInWordChuncks((u8 *)&PLTT + 0x80, ui_puzzle_numbers_pal_1, 32);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, ui_puzzle_puzzle_bars, 16, 16);
    LoadDataInWordChuncks(&OBJ_PLTT, ui_puzzle_puzzle_bars_pal_0, 5 * 32);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x4200, ui_puzzle_puzzle_digits, 16, 16);
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0xA0, ui_puzzle_puzzle_digits_pal, 32);
    object = &TIMED_DUEL_SELECT->objects[0];
    ObjAnimeInit(object, ui_puzzle_puzzle_bars_layout, 0x200 << 16, 1);
    object->tiles_2d = 1;
    object->color_256 = 0;
    object->piece_palettes = 1;
    object++;
    ObjAnimeInit(object, ui_puzzle_puzzle_digits_layout, 0x210 << 16 | 5, 1);
    object->tiles_2d = 1;
    object->color_256 = 0;
    *(u16 *)((u8 *)&PLTT + 2) = 0;
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x1E0, ui_system_debug_font_pal, 32);
    *(u16 *)((u8 *)&OBJ_PLTT + 0x1E2) = 0;
    DrawTimedDuelTierTitles();
    REG_DISPCNT = DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_OBJ;
}
