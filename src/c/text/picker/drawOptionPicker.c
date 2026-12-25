#include "global.h"
#include "structs/OptionPicker.h"
#include "game/gfx.h"
#include "game/bg.h"
#include "structs/SysState.h"

void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u16 flip);

/* once into the BG's map, or each frame as sprites */
void DrawOptionPicker(void) {
    struct OptionPicker *picker = SysState.option_picker;
    s32 i;

    if (picker == NULL) return;
    if (picker->flags & OPTION_PICKER_ON_BG) {
        u32 block = BG_MAP_BLOCK(picker->bg);
        u32 place = picker->screen_offset * 2 + (u32)&VRAM;
        u16 *map = (u16 *)(block + place);
        u16 *next = map + 32;
        u16 palette = picker->palette << 12;
        u16 blank;

        if (picker->drawn) return;
        {
            u32 first = picker->tile;
            u32 count = picker->width * 2 + 9;

            blank = count + first;
        }
        if (picker->option != 0) {
            u16 tile = picker->tile;

            *map++ = tile++ | palette;
            *map++ = tile++ | palette;
            *next++ = tile++ | palette;
            *next++ = tile | palette;
        } else {
            *map++ = blank | palette;
            *map++ = blank | palette;
            *next++ = blank | palette;
            *next++ = blank | palette;
        }
        if (picker->icons != NULL) {
            u16 tile = picker->tile + 4;

            *map++ = blank | palette;
            *next++ = blank | palette;
            *map++ = tile++ | palette;
            *map++ = tile++ | palette;
            *next++ = tile++ | palette;
            *next++ = tile++ | palette;
            tile = picker->tile + 8;
            for (i = 0; i < picker->width - 3; i++) *map++ = tile++ | palette;
            for (i = 0; i < picker->width - 3; i++) *next++ = tile++ | palette;
        } else {
            u16 tile = picker->tile + 8;

            for (i = 0; i < picker->width; i++) *map++ = tile++ | palette;
            for (i = 0; i < picker->width; i++) *next++ = tile++ | palette;
        }
        if (picker->option < picker->count - 1) {
            u16 tile = picker->tile;

            *map++ = (tile + 1) | palette | SCREEN_HFLIP;
            *map = tile | palette | SCREEN_HFLIP;
            tile += 3;
            *next++ = tile-- | palette | SCREEN_HFLIP;
            *next = tile | palette | SCREEN_HFLIP;
        } else {
            *map++ = blank | palette;
            *map = blank | palette;
            *next++ = blank | palette;
            *next = blank | palette;
        }
        picker->drawn = 1;
    } else {
        u32 mosaic, shape;
        s32 x, left;
        u16 tile;

        if (SysState.obj_affine == NULL) return;
        mosaic = 0;
        if (picker->changing && (picker->flags & OPTION_PICKER_CHANGE) == OPTION_PICKER_MOSAIC)
            mosaic = OBJ_ATTR0_MOSAIC;
        if (picker->icons != NULL) x = picker->x - (picker->width - 3) * 4 - 28;
        else x = picker->x - picker->width * 4 - 16;
        if (picker->option != 0 && picker->option < picker->count) {
            if (picker->moved_right) shape = picker->changing ? OBJ_ATTR0_HIDE : 0;
            else shape = mosaic;
            AddOamEntry(POSITION((u16)x, picker->y), shape | OBJ_16x16,
                        OBJ_TILE(picker->tile, picker->priority, picker->palette));
        }
        x += 16;
        if (picker->icons != NULL) {
            x += 8;
            AddOamEntry(POSITION((u16)x, picker->y), mosaic | OBJ_16x16,
                        OBJ_TILE(picker->tile + 2, picker->priority, picker->palette));
            left = picker->width - 3;
            x += 16;
        } else left = picker->width;
        tile = picker->tile + 4;
        while (left >= 4) {
            AddOamEntry(POSITION((u16)x, picker->y), mosaic | OBJ_32x16,
                        OBJ_TILE(tile, picker->priority, picker->palette));
            x += 32;
            tile += 4;
            left -= 4;
        }
        while (left >= 2) {
            AddOamEntry(POSITION((u16)x, picker->y), mosaic | OBJ_16x16,
                        OBJ_TILE(tile, picker->priority, picker->palette));
            x += 16;
            tile += 2;
            left -= 2;
        }
        while (left > 0) {
            AddOamEntry(POSITION((u16)x, picker->y), mosaic | OBJ_8x16,
                        OBJ_TILE(tile, picker->priority, picker->palette));
            x += 8;
            tile++;
            left--;
        }
        if (picker->option < picker->count - 1) {
            if (!picker->moved_right) shape = picker->changing ? OBJ_ATTR0_HIDE : 0;
            else shape = mosaic;
            AddFlippedOamEntry(POSITION((u16)x, picker->y), shape | OBJ_16x16,
                               OBJ_TILE(picker->tile, picker->priority, picker->palette), OBJ_ATTR1_HFLIP);
        }
    }
}
