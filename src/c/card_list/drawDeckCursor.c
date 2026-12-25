#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void FastClearMemory(void *dst, s32 size);
void CopyCardListMaps(void);

void DrawDeckCursor(u16 whole) {
    s32 row, column;

    if (CardListData.screen != LIST_SCREEN_DECK_EDITOR) return;
    if (whole) {
        for (row = 0; row < 2; row++) {
            for (column = 0; column < 30; column++) {
                if (column == 9 - row) CardListScreen.bg_maps[2][0][row * 32 + column] = 0xC04;
                else if (column < 9 - row) CardListScreen.bg_maps[2][0][row * 32 + column] = 0;
                else CardListScreen.bg_maps[2][0][row * 32 + column] = 2;
            }
        }
        for (; row < 4; row++) {
            for (column = 0; column < 30; column++) CardListScreen.bg_maps[2][0][row * 32 + column] = 2;
        }
    }
    for (row = 4; row < 20; row++) {
        if ((row - 4) / 2 == CardListScreen.deck) FastClearMemory(CardListScreen.bg_maps[2][row], 20);
        else
            for (column = 0; column < 10; column++) CardListScreen.bg_maps[2][0][row * 32 + column] = 2;
        if (whole)
            for (column = 10; column < 30; column++) CardListScreen.bg_maps[2][0][row * 32 + column] = 2;
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
