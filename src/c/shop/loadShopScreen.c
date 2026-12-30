#include "global.h"
#include "rooms.h"
#include "sheets.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/Dialogue.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

extern const struct SizedData *const *const location_bg_tiles_table[];
extern const struct SizedData *const *const location_bg_map_table[];
extern const u8 *const *const location_bg_palette_table[];
extern u8 PasswordTextCanvas[], ScreenTextCanvas[];
extern struct Dialogue ShopDialogue;
extern const u8 scene_text_background[];
void *SetTextCanvas(void *pixels);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void ClearSprites(void *map);
void LoadDebugFont(void);
void CopyData(void *dst, const void *src, u32 size);
void LoadShopkeeper(u32 sadie);
void DrawShopLabelBox(u32 cell, u32 width);
void LoadShopPackSprites(void);
void LoadShownPacks(void);

#define ROOM_TILE      0x100
#define BOX_TILE       0xAA /* ui_bg_tiles_yellow_grid; the tile behind it is empty */
#define SHOPKEEPER_GAP 0x15C

#define FILL_MAP(map, tile)    \
    cell = (u16 *)BG_MAP(map); \
    for (i = 0; i < BG_MAP_WIDTH * BG_MAP_WIDTH; i++) *cell++ = tile

/* the shop: the room behind the keeper, the text box and the packs, as `screen` says */
void LoadShopScreen(ShopScreen16 screen) {
    u16 map[BG_MAP_WIDTH * BG_MAP_WIDTH];
    s32 i;
    u16 *cell;
    const struct SizedData *const *tiles;
    const struct SizedData *const *maps;
    const u8 *const *palettes;

    FadeScreenToBlack();
    BgResetOffsets();
    cell = (u16 *)BG_MAP(0);
    FastClearMemory(cell, 0x10000);
    FastClearMemory(&OAM, sizeof(OAM));
    LoadDebugFont();
    SetTextCanvas(PasswordTextCanvas);
    ClearSprites(ScreenTextCanvas);
    REG_DISPCNT = 0;
    SysState.gfx_flags = GFX_SPRITES;
    REG_BG0CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(0);
    REG_BG1CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(1);
    REG_BG2CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(2);
    REG_BG3CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(3);

    /* the map's tiles count from 1, its palettes from 0 */
    tiles = location_bg_tiles_table[ROOM_DUEL_ACADEMY_SHOP];
    maps = location_bg_map_table[ROOM_DUEL_ACADEMY_SHOP];
    palettes = location_bg_palette_table[ROOM_DUEL_ACADEMY_SHOP];
    LoadDataInWordChuncks(BG_TILE_ADDRESS(0, ROOM_TILE), tiles[0]->data, tiles[0]->size);
    LoadDataInWordChuncks(map, maps[0]->data, maps[0]->size);
    for (i = 0; i < SCREEN_TILE_HEIGHT * BG_MAP_WIDTH; i++) *cell++ = map[i] + MAP_TILE(ROOM_TILE - 1, 2);
    CopyData(BG_PALETTE(2), palettes[0], 8 * 32);

    FILL_MAP(1, SHOPKEEPER_GAP);
    LoadShopkeeper(ShopState.sadie);
    FILL_MAP(2, 0xBA);
    LOAD_TILES(BG_TILE_ADDRESS(2, BOX_TILE), ui_bg_tiles_yellow_grid);
    /* the picture's colors, behind their number */
    LOAD_PALETTES(BG_PALETTE(1), scene_text_background + 8, 1);
    DrawShopLabelBox(19, 11);
    FILL_MAP(3, 0xBA);
    InitDialogue(&ShopDialogue, PasswordTextCanvas, 3, 292, 228, 0);
    LoadShopPackSprites();
    switch (screen) {
        case SHOP_SCREEN_ENTERED:
            REG_BG1HOFS = 240;
            REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
            REG_WININ = WINCNT_BG0 | WINCNT_BG2 | WINCNT_BG3 | WINCNT_OBJ | WINCNT_BLD;
            REG_WIN0V = WINDOW_RANGE(0, 160);
            REG_WIN0H = WINDOW_RANGE(0, 240);
            REG_DISPCNT |= DISPCNT_WIN0;
            break;
        case SHOP_SCREEN_PACKS:
            LoadShownPacks();
            break;
    }
    REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG3 | DISPCNT_OBJ;
}
