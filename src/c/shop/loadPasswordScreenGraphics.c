#include "global.h"
#include "sheets.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/SysState.h"

extern u8 PasswordTextCanvas[], ScreenTextCanvas[];
extern const u16 ui_system_debug_font_pal[], bg_gradient_pal_0[], bg_gradient_map_0[];
extern const u8 scene_password_entry_screen[], scene_text_background[];

void FadeScreenToBlack(void);
void ClearSprites(void *oam);
void CardPileBackgroundLoad(void *map, u32 bg, u32 first_tile, u32 palette, u32 tile, const void *scene);
void LoadPasswordGraphics(void);

void LoadPasswordScreenGraphics(void) {
    s32 column, row;
    u16 *map;
    const u16 *src;
    u16 tile;

    FadeScreenToBlack();
    FastClearMemory(&VRAM, 0x10000);
    FastClearMemory(&OAM, sizeof(OAM));
    LOAD_PALETTES(BG_PALETTE(0), ui_system_debug_font_pal, 1);
    *BG_COLOR(0) = 0;
    SetTextCanvas(PasswordTextCanvas);
    ClearSprites(ScreenTextCanvas);
    REG_DISPCNT = 0;
    SysState.gfx_flags = GFX_SPRITES;
    REG_BG0CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(0);
    REG_BG1CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(1);
    REG_BG2CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(1) | BGCNT_8BPP | BGCNT_SCREENBASE(2);
    REG_BG3CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(3);
    LOAD_TILES(BG_TILE_ADDRESS(2, 2), bg_gradient);
    LOAD_PALETTES(BG_PALETTE(1), bg_gradient_pal_0, 1);
    map = BG_MAP_CELL(0, 0, 0);
    src = bg_gradient_map_0;
    for (row = 0; row < SCREEN_TILE_HEIGHT; row++) {
        for (column = 0; column < SCREEN_TILE_WIDTH; column++) {
            u32 cell = *src++;

            *map++ = MAP_TILE(cell + 2, 1);
        }
        map += BG_MAP_WIDTH - SCREEN_TILE_WIDTH;
    }
    CardPileBackgroundLoad(BG_MAP(1), 1, 0, 2, 0x102, scene_password_entry_screen);
    /* the picture's colors, behind their number */
    src = (const u16 *)scene_text_background;
    src += 4;
    LOAD_PALETTES(BG_PALETTE(3), src, 1);
    LOAD_TILES(BG_TILE_ADDRESS(2, 0x186), ui_bg_tiles_yellow_grid);
    /* a box of 11 x 2 tiles in the upper right corner: left end, middle, right end */
    map = BG_MAP_CELL(3, 19, 0);
    tile = 0x186;
    map[0] = MAP_TILE(tile, 3);
    map[BG_MAP_WIDTH] = MAP_TILE(tile + 3, 3);
    map++;
    for (row = 0; row < 9; row++) {
        map[0] = MAP_TILE(tile + 1, 3);
        map[BG_MAP_WIDTH] = MAP_TILE(tile + 4, 3);
        map++;
    }
    map[0] = MAP_TILE(tile + 2, 3);
    map[BG_MAP_WIDTH] = MAP_TILE(tile + 5, 3);
    LoadPasswordGraphics();
    REG_DISPCNT = DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_OBJ;
}
