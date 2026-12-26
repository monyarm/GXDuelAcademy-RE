#include "global.h"
#include "sheets.h"
#include "structs/ObjAnime.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"

extern const u8 ui_title_menu_buttons_layout[], ui_title_backdrop_layout[];
extern const u16 bg_title_scenery_palettes[][17][96];
extern const u16 bg_title_scenery_map_0[], ui_title_backdrop_pal_0[];
void CopyScreenMap(void *cells, const void *map, u32 size, u32 bank, u32 first_tile);
void DrawJapaneseTitleLogo(void);
void DrawEnglishTitleLogo(void);

/* the scenery at its time of day, the logo and the menu's sprites */
void LoadTitleScreen(void) {
    struct ObjAnime *objects, *object;
    s32 i;

    LOAD_TILES(BG_TILE_ADDRESS(0, 1), bg_title_scenery);
    LoadDataInWordChuncks(BG_PALETTE(0),
                          bg_title_scenery_palettes[TITLE_SCREEN->palette][TITLE_SCREEN->palette_step], 192);
    CopyScreenMap(BG_MAP(30), bg_title_scenery_map_0, MAP_SIZE(32, 64), 0, 0);
    if (IS_JAPANESE_ROM()) DrawJapaneseTitleLogo();
    else DrawEnglishTitleLogo();
    LOAD_SHEET(OBJ_TILE_ADDRESS(0), ui_title_backdrop);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x10), ui_title_backdrop_part2);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x200), ui_title_menu_buttons);
    LOAD_PALETTES(OBJ_PALETTE(0), ui_title_backdrop_pal_0, 7);
    for (i = 0, object = TITLE_SCREEN->objects, objects = object; i < 3; object++, i++) {
        if (i == 2) {
            ObjAnimeInit(&objects[2], ui_title_menu_buttons_layout, OBJ_TILE_PALETTE(512, 0), 1);
        } else {
            ObjAnimeInit(object, ui_title_backdrop_layout, 0, 1);
            ObjAnimeSetAnim(object, i, 1);
        }
        object->tiles_2d = 1;
        object->piece_palettes = 1;
    }
    REG_BG3VOFS = 328;
}
