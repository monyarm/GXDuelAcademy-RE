#include "global.h"
#include "structs/ObjAnime.h"
#include "sheets.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/PackOpening.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

extern u8 PasswordTextCanvas[], ScreenTextCanvas[];
extern const u16 bg_card_spread_map_0[];
extern const u8 bg_card_spread_pal_0[], scene_pack_opening_briefcase[], scene_pack_opening_controls[],
    ui_pack_card_backs_pal[], fx_transition_patterns_pal[], fx_transition_patterns_layout[];
void *SetTextCanvas(void *pixels);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void ClearSprites(void *map);
void CardPileBackgroundLoad(void *map, u32 bank, u32 tile, u32 x, u32 y, const void *scene);

void LoadPackOpeningGraphics(void) {
    u16 *map;
    const u16 *cells;
    s32 x, y, i;
    struct ObjAnime *object;

    FadeScreenToBlack();
    BgResetOffsets();
    FastClearMemory(&VRAM, 0x10000);
    FastClearMemory(&OAM, sizeof(OAM));
    SetTextCanvas(PasswordTextCanvas);
    ClearSprites(ScreenTextCanvas);
    REG_DISPCNT = 0;
    SysState.gfx_flags = GFX_SPRITES;
    REG_BG0CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(0);
    REG_BG1CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(1) | BGCNT_REG_64x32;
    REG_BG2CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(1) | BGCNT_8BPP | BGCNT_SCREENBASE(3) | BGCNT_REG_64x32;
    REG_BG3CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(5) | BGCNT_REG_64x32;
    LOAD_TILES(BG_TILE_ADDRESS(2, 2), bg_card_spread);
    LOAD_PALETTES(BG_PALETTE(1), bg_card_spread_pal_0, 1);
    map = (u16 *)BG_MAP(0);
    cells = bg_card_spread_map_0;
    for (y = 0; y < SCREEN_TILE_HEIGHT; y++) {
        for (x = 0; x < SCREEN_TILE_WIDTH; x++) *map++ = *cells++ + MAP_TILE(2, 1);
        map += BG_MAP_WIDTH - SCREEN_TILE_WIDTH;
    }
    CardPileBackgroundLoad(BG_MAP(2), 1, 0, 2, 2, scene_pack_opening_briefcase);
    CardPileBackgroundLoad(BG_MAP(5), 3, 0x200, 4, 0x102, scene_pack_opening_controls);
    REG_BG3HOFS = 272 + ShopState.slide_position;
    LOAD_SHEET(OBJ_TILE_ADDRESS(2), ui_card_info_frame_small);
    LOAD_PALETTES(OBJ_PALETTE(0), ui_pack_card_backs_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(18), ui_pack_opening_bits);
    LOAD_PALETTES(OBJ_PALETTE(0), fx_transition_patterns_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(10), ui_pack_card_backs);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x110), fx_transition_patterns);

    object = PackOpening.glows;
    ObjAnimeInit(object, fx_transition_patterns_layout, OBJ_TILE_PALETTE(0x110, 0), 1);
    object->tiles_2d = 1;
    object->color_256 = 0;
    {
        struct ObjAnime *first = object;

        for (i = 1; i < (s32)ARRAY_SIZE(PackOpening.glows); i++)
            LoadDataInWordChuncks(&first[i], first, sizeof(*first));
    }
    REG_DISPCNT = DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
}
