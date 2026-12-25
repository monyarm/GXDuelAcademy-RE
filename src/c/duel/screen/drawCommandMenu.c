#include "global.h"
#include "game/gfx.h"
#include "structs/CommandMenu.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

extern u8 card_command_palettes[];
void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u16 flip);
u32 GetPlacePoint(u16 cursor);
u32 GetFieldCursorPosition(u16 cursor);
u32 GetPlacePositionLayout2(u16 cursor);

#define CURSOR_PLACE (DuelFieldState.cursor_column | DuelFieldState.cursor_row << 8)
/* how far the lines have moved apart, 16 when the menu is open */
#define OPENED (CommandMenu.open_frames * speed)

static inline s32 StillClosed(s32 speed) {
    return OPENED - 16;
}
/* the text's cells, from the left edge on */
static inline s32 CellX(s32 cell) {
    return cell * 16 + 8;
}
static inline s32 TextY(s32 row) {
    return row * 16 + 2;
}

/* the commands above or below the cursor, one of them chosen */
void DrawCommandMenu(void) {
    u32 position;
    u16 x, y;
    u16 i, j;
    u16 tile = 0x200;
    u16 row = 0;
    u8 cells;
    s32 speed;
    u16 slash_y;
    s32 right;

    cells = CommandMenu.width / 16;
    speed = 1 << (SAVE_ANIMATION_SPEED + 1);
    if (CommandMenu.width % 16) cells++;
    switch (DuelFieldState.layout) {
        case 0:
            position = GetPlacePoint(CURSOR_PLACE);
            if (DuelFieldState.cursor_row == 0) position |= SCREEN_POSITION(0, 113);
            break;
        case 1:
            position = GetFieldCursorPosition(CURSOR_PLACE);
            if (DuelFieldState.cursor_row == 0) position |= SCREEN_POSITION(0, 122);
            break;
        case 2:
            position = GetPlacePositionLayout2(CURSOR_PLACE);
            if (DuelFieldState.cursor_row == 0) position |= SCREEN_POSITION(0, 115);
            break;
    }
    x = position + 6;
    y = SCREEN_Y(position);
    if (DuelFieldState.cursor_row < 5) {
        slash_y = y - 14;
        y -= 14;
    } else {
        slash_y = y + 8;
        y += 40;
    }
    if (CellX(cells) + x > 232) x = 224 - cells * 16;
    else if (DuelFieldState.layout == 0 && DuelFieldState.cursor_row == 5) x -= 8;
    if (y - CommandMenu.count * 16 < 0) y = CommandMenu.count * 16;
    for (i = 1, right = CellX(cells) + x; i < 16; i++) {
        if (DuelState.commands >> i & 1) {
            u8 slides = i > 1 && CommandMenu.count > 1;

            y -= 16;
            {
                u16 palette = 0;

                if (i == DuelState.command) {
                    palette = CommandMenu.wait >> 2 & 1 ? 0 : card_command_palettes[i];
                    AddOamEntry(SCREEN_POSITION(x - 18, slides ? y - StillClosed(speed) : y), OBJ_16x16,
                                OBJ_TILE(446 + i * 2, 0, card_command_palettes[i]));
                }
                AddOamEntry(SCREEN_POSITION(x, y + row * 16 - OPENED * row), OBJ_8x16,
                            OBJ_TILE(2, 0, palette));
                AddOamEntry(SCREEN_POSITION(right, y + row * 16 - OPENED * row), OBJ_8x16,
                            OBJ_TILE(5, 0, palette));
                for (j = 0; j < cells; j++) {
                    u32 cell = CellX(j);

                    cell += x;
                    AddOamEntry(SCREEN_POSITION(cell, TextY(row) + y - OPENED * row), OBJ_16x16,
                                OBJ_TILE(tile + j * 2, 0, card_command_palettes[i]));
                    cell |= SCREEN_POSITION(0, y + row * 16 - OPENED * row);
                    AddOamEntry(cell, OBJ_16x16, OBJ_TILE(3, 0, palette));
                }
            }
            tile += 64;
            row++;
        }
    }
    x = position + 6;
    if (DuelFieldState.layout == 0 && DuelFieldState.cursor_row == 5) x -= 8;
    if (DuelFieldState.cursor_row < 5)
        AddOamEntry(POSITION(x, slash_y + StillClosed(speed)), OBJ_8x16, OBJ_TILE(1, 1, 0));
    else
        AddFlippedOamEntry(POSITION(x, slash_y - StillClosed(speed)), OBJ_8x16, OBJ_TILE(1, 1, 0),
                           OBJ_ATTR1_VFLIP);
}
