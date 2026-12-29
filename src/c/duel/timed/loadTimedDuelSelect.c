#include "global.h"
#include "sheets.h"
#include "structs/Dialogue.h"
#include "structs/ObjAnime.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

extern u8 TimedDuelTextCanvas[], TimedDuelSprites[];
extern struct Dialogue TimedDuelDialogue;
extern const u8 scene_backgrounds_duel_puzzle[], ui_puzzle_numbers_pal_0[], ui_puzzle_numbers_pal_1[],
    ui_puzzle_puzzle_bars_pal_0[], ui_puzzle_puzzle_digits_pal[], ui_puzzle_puzzle_bars_layout[],
    ui_puzzle_puzzle_digits_layout[], ui_system_debug_font_pal[];
void *SetTextCanvas(void *pixels);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void LoadDebugFont(void);
void ClearSprites(void *map);
void CardPileBackgroundLoad(void *map, u32, u32, u32, u32, const void *scene);
void DrawTimedDuelTierTitles(void);

void LoadTimedDuelSelect(void) {
    struct ObjAnime *object;

    FadeScreenToBlack();
    FastClearMemory(&VRAM, 0x10000);
    FastClearMemory(&OAM, sizeof(OAM));
    BgResetOffsets();
    LoadDebugFont();
    SetTextCanvas(TimedDuelTextCanvas);
    ClearSprites(TimedDuelSprites);
    REG_DISPCNT = 0;
    SysState.gfx_flags = GFX_SPRITES;
    REG_BG0CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
    REG_BG1CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(1) | BGCNT_REG_64x32;
    REG_BG3CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(3) | BGCNT_SCREENBASE(3);
    InitDialogue(&TimedDuelDialogue, TimedDuelTextCanvas, 3, 66, 2, 5);
    CardPileBackgroundLoad(&VRAM, 0, 0, 1, 18, scene_backgrounds_duel_puzzle);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 2), ui_puzzle_numbers, 16 * 32);
    LOAD_PALETTES(BG_PALETTE(3), ui_puzzle_numbers_pal_0, 1);
    LOAD_PALETTES(BG_PALETTE(4), ui_puzzle_numbers_pal_1, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x200), ui_puzzle_puzzle_bars);
    LOAD_PALETTES(OBJ_PALETTE(0), ui_puzzle_puzzle_bars_pal_0, 5);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x210), ui_puzzle_puzzle_digits);
    LOAD_PALETTES(OBJ_PALETTE(5), ui_puzzle_puzzle_digits_pal, 1);
    object = &TIMED_DUEL_SELECT->objects[0];
    ObjAnimeInit(object, ui_puzzle_puzzle_bars_layout, OBJ_TILE_PALETTE(0x200, 0), 1);
    object->tiles_2d = 1;
    object->color_256 = 0;
    object->piece_palettes = 1;
    object++;
    ObjAnimeInit(object, ui_puzzle_puzzle_digits_layout, OBJ_TILE_PALETTE(0x210, 5), 1);
    object->tiles_2d = 1;
    object->color_256 = 0;
    *BG_COLOR(1) = 0;
    LOAD_PALETTES(OBJ_PALETTE(15), ui_system_debug_font_pal, 1);
    *OBJ_COLOR(241) = 0;
    DrawTimedDuelTierTitles();
    REG_DISPCNT = DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_OBJ;
}
