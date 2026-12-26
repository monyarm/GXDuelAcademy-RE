#include "global.h"
#include "structs/Sprite.h"
#include "game/gfx.h"
#include "game/text.h"
#include "strings/text_pool.h"
#include "structs/EventWork.h"
#include "structs/RoomState.h"
#include "structs/TextState.h"

extern const u8 *const exam_ui_tiles_table[];
extern const u16 *const exam_ui_palettes_table[];
extern const u16 ui_system_debug_font_pal[];
void CallsFastClearMemory(void *dst, u32 size);
void CopyData(void *dst, const void *src, u32 size);
void ReplaceIntegerInTemplate(char *out, const char *template, s32 value);

#define DIGITS_TILE 0x1E0 /* three digits of 2x4 tiles, a column between them */
#define TEXT_TILE   0x260

/* shows the number and the time limit of a timed duel in the window RunTimedDuelNotice opens */
void OpenTimedDuelNotice(u32 number, u32 time_limit, u32 tier) {
    char text[64], template[64];
    u8 *tiles;
    u32 least = 1, i;
    s32 x;

    CallsFastClearMemory(text, 128);
    if (number < least) number = least;
    if (number > 999) number = 999;
    CopyData(OBJ_PALETTE(7), exam_ui_palettes_table[13], 32);
    tiles = OBJ_TILE_ADDRESS(DIGITS_TILE);
    LoadTiles2D(tiles, exam_ui_tiles_table[Div(number, 100) + 14], 2, 4);
    tiles += 2 * 32;
    for (i = 0; i < 4; i++) {
        CallsFastClearMemory(tiles, 32);
        tiles += 32 * 32;
    }
    tiles = OBJ_TILE_ADDRESS(DIGITS_TILE + 3);
    LoadTiles2D(tiles, exam_ui_tiles_table[Div(Mod(number, 100), 10) + 14], 2, 4);
    tiles += 2 * 32;
    for (i = 0; i < 4; i++) {
        CallsFastClearMemory(tiles, 32);
        tiles += 32 * 32;
    }
    tiles = OBJ_TILE_ADDRESS(DIGITS_TILE + 6);
    LoadTiles2D(tiles, exam_ui_tiles_table[Mod(number, 10) + 14], 2, 4);
    RoomState.counters[0] = CreateSprites(RoomState.sprites, SCREEN_POSITION(88, 40), HALVES(8, 4),
                                          HALVES(DIGITS_TILE, 7), SPRITE_HIDDEN);
    for (i = 0; i < RoomState.counters[0]; i++) {
        SET_SPRITE_PRIORITY(RoomState.sprites[i], 0);
        SET_SPRITE_ORDER(RoomState.sprites[i], 0);
    }
    InitTextCanvas(32, 2);
    SET_TEXT_FONT(1, 1, 0);
    ReplaceIntegerInTemplate(template, str_time_limit_left, Div(time_limit, 60));
    ReplaceIntegerInTemplate(text, template, Mod(time_limit, 60));
    x = (SCREEN_WIDTH - GetTextWidth(text)) >> 1;
    DrawText(x, 1, TEXT_OUTLINE | TEXT_UNREAD | TEXT_WHITE, text);
    DrawText(x, 1, TEXT_UNREAD | TEXT_DARK_BLUE, text);
    CopyTextToObj(OBJ_TILE_ADDRESS(TEXT_TILE), 0);
    CopyData(OBJ_PALETTE(14), ui_system_debug_font_pal, 32);
    RoomState.counters[1] = CreateSprites(&RoomState.sprites[RoomState.counters[0]], SCREEN_POSITION(0, 100),
                                          HALVES(30, 2), HALVES(TEXT_TILE, 14), SPRITE_HIDDEN);
    for (i = 0; i < RoomState.counters[1]; i++) {
        /* the original's mistake: these start at counters[0], which is only right for as many digits as text sprites */
        struct Sprite **sprite = &RoomState.sprites[RoomState.counters[1] + i];

        SET_SPRITE_PRIORITY(*sprite, 0);
        SET_SPRITE_ORDER(*sprite, 0);
    }
    EventWork.frames_left = 10;
    EventWork.result = 0;
    REG_WININ = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
    REG_WINOUT = WINCNT_BUILD(WINCNT_ALL & ~WINCNT_OBJ, WINCNT_ALL | WINCNT_BLD);
    REG_WIN0H = WINDOW_RANGE(120, 120);
    REG_WIN0V = WINDOW_RANGE(80, 80);
    REG_DISPCNT |= DISPCNT_WIN0;
}
