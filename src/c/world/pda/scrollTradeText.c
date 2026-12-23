#include "global.h"
#include "structs/CardTrade.h"

/* scrolls the text of the card trade by a pixel and draws the column that comes in */
void ScrollTradeText(void) {
    u8 x = CardTrade.scroll + 48;

    if ((x & 7) == 0) {
        u8 column = (x >> 3) + 25;
        u8 tile;
        u16 cell;
        u16 *map;

        if (column > 31) column -= 32;
        tile = CardTrade.next_column + 25;
        if (tile >= CardTrade.text_width + 5) {
            s32 rest = tile - 5;

            tile = rest - CardTrade.text_width;
        }
        map = (u16 *)&VRAM + 0x500 + column;
        cell = tile + 288;
        if (tile > CardTrade.text_width) {
            map[0] = 0;
            ((u16 *)&VRAM + 0x520)[column] = 0;
        } else {
            map[0] = cell | 0x2000;
            ((u16 *)&VRAM + 0x520)[column] = (cell + 64) | 0x2000;
        }
        if (++CardTrade.next_column >= CardTrade.text_width + 5) CardTrade.next_column = 0;
    }
    {
        vu16 *offset = &REG_BG1HOFS;

        CardTrade.scroll = (s8)(CardTrade.scroll + 1);
        *offset = (s8)CardTrade.scroll;
    }
}
