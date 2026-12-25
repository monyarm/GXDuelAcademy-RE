#include "global.h"
#include "game/name_entry.h"
#include "sheets.h"

extern const u8 bg_name_entry_pal_0[];
extern const u16 *const bg_name_entry_maps[];
extern const u8 ui_name_entry_menu_tabs_layout[], ui_name_entry_menu_tabs_pal_0[];

#define CURSOR_TILE 32
#define MAP_WIDTH   30
#define MAP_HEIGHT  20

#define COPY_MAP(number, which)                                          \
    cell = BG_MAP_CELL(number, 0, 0);                                    \
    map = bg_name_entry_maps[which];                                     \
    for (row = 0; row < MAP_HEIGHT; row++) {                             \
        for (column = 0; column < MAP_WIDTH; column++) *cell++ = *map++; \
        cell += 32 - MAP_WIDTH;                                          \
    }

void LoadNameEntryGraphics(void) {
    u32 maps; /* the first of the language's two */
    s32 row, column;
    u16 *cell;
    const u16 *map;
    struct ObjAnime *cursor;

    LOAD_TILES(BG_TILE_ADDRESS(1, 0), bg_name_entry);
    LOAD_PALETTES(BG_PALETTE(0), bg_name_entry_pal_0, 5);
    if (IS_JAPANESE_ROM()) maps = 0;
    else maps = 2;
    COPY_MAP(1, maps)
    COPY_MAP(0, maps + 1)
    LOAD_SHEET(OBJ_TILE_ADDRESS(CURSOR_TILE), ui_name_entry_menu_tabs);
    LOAD_PALETTES(OBJ_PALETTE(0), ui_name_entry_menu_tabs_pal_0, 4);

    cursor = &NAME_CURSOR_OBJECT;
    ObjAnimeInit(cursor, ui_name_entry_menu_tabs_layout, OBJ_TILE_PALETTE(CURSOR_TILE, 3), 1);
    cursor->tiles_2d = 1;
    cursor->color_256 = 0;
    LoadDataInWordChuncks(&ScreenWork.objects[2], cursor, sizeof(struct ObjAnime));
    cursor->obj_mode = 1;
    switch (NAME_ENTRY_SCREEN->cursor) {
        case NAME_CURSOR_WORD:
            ObjAnimeSetAnim(&NAME_CURSOR_OBJECT, 2, 0);
            break;
        case NAME_CURSOR_BUTTON:
            ObjAnimeSetAnim(&NAME_CURSOR_OBJECT, 3, 0);
            break;
        case NAME_CURSOR_PAGE_WHEEL:
        case NAME_CURSOR_TURNING_WHEEL:
            ObjAnimeSetAnim(&NAME_CURSOR_OBJECT, NAME_CURSOR_ON_WHEEL_ANIM, 0);
            break;
        case NAME_CURSOR_LETTER:
            ObjAnimeSetAnim(&NAME_CURSOR_OBJECT, 0, 0);
            break;
        default:
            ObjAnimeSetAnim(&NAME_CURSOR_OBJECT, 1, 0);
            break;
    }
    LoadDataInWordChuncks(&ScreenWork.objects[0], &NAME_CURSOR_OBJECT, sizeof(struct ObjAnime));
    if (IS_JAPANESE_ROM()) UpdateNameEntryLetterPlace();
    else ObjAnimeSetAnim(&ScreenWork.objects[0], 0, 0);
    {
        struct ObjAnime *object = &NAME_CURSOR_OBJECT;

        object->piece_palettes = 1;
    }
}
