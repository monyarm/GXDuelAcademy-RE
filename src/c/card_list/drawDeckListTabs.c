#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

#define MAP(row, column) CardListScreen.bg_maps[2][0][(row) * 32 + (column)]

/* the two rows at the top of the deck editor's lists: the tab of the list that is shown in front of the other's */
void DrawDeckListTabs(void) {
    u16 tile = 2;
    s32 row, column;

    if (CardListData.unk_E188_11 == 1 || CardListData.unk_E188_11 == 3) {
        if (CardListData.unk_E188_15 == 1) {
            for (row = 0; row <= 1; row++) {
                for (column = 0; column < 9 - row; column++) MAP(row, column) = tile;
                MAP(row, column++) = 4;
                for (; column <= 29; column++) MAP(row, column) = 0;
                tile++;
            }
        } else {
            for (row = 0; row <= 1; row++) {
                for (column = 0; column < row + 8; column++) MAP(row, column) = 0;
                MAP(row, column++) = 0x404;
                for (; column <= 29; column++) MAP(row, column) = tile;
                tile++;
            }
        }
    }
}
