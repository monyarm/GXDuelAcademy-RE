#include "global.h"
#include "structs/TextState.h"
#include "game/card_list.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

void FastClearMemory(void *dst, s32 size);
char *GetTutorialDeckName(u32 deck);
void DrawListPrompt(u32);
void CopyCardListMaps(void);

void DrawListTitles(void) {
    const char *second = NULL;
    const char *first;
    u32 names;
    u16 *map, *cell;
    s32 width, tile, i;
    u16 active;

    active = CardListData.active_list;
    switch (CardListData.screen) {
        case LIST_SCREEN_DECK_EDITOR:
            first = str_trunk;
            if (CardListData.tutorial) second = GetTutorialDeckName(CardListData.deck);
            else second = (char *)&SaveData.decks[CardListData.deck];
            names = 2;
            break;
        case LIST_SCREEN_SIDE_DECK_EDITOR:
            first = str_main;
            second = str_side;
            names = 2;
            break;
        case LIST_SCREEN_TRUNK_LIST:
            first = str_select_card_3;
            names = 1;
            break;
        case LIST_SCREEN_DUEL:
            DrawListPrompt(1);
            return;
        default:
            return;
    }
    map = CardListScreen.bg_maps[1][0];
    FastClearMemory(map, 16);
    FastClearMemory(map + 32, 16);
    if (names != 0) {
        width = 8;
        if (names == 1) width = 29;
        TextState.large = 1;
        InitTextCanvas(width, 2);
        DrawText(1, 2, TEXT_OUTLINE | CARD_LIST_TEXT_WHITE, first);
        DrawText(1, 2, CARD_LIST_TEXT_BLACK, first);
        CopyTextToBg(BG_TILE_ADDRESS(2, 6), 0);
        cell = map;
        PUT_TITLE_CELLS(cell, 6);
    }
    map = &CardListScreen.bg_maps[1][0][22];
    FastClearMemory(map, 16);
    FastClearMemory(map + 32, 16);
    if (names > 1) {
        TextState.large = 1;
        width = (GetTextWidth(second) + 9) / 8;
        if (width > 8) width = 8;
        InitTextCanvas(width, 2);
        if (second != NULL) {
            DrawText(1, 2, TEXT_OUTLINE | CARD_LIST_TEXT_WHITE, second);
            DrawText(1, 2, CARD_LIST_TEXT_BLACK, second);
        }
        CopyTextToBg(BG_TILE_ADDRESS(2, 0x16), 0);
        cell = &map[-22];
        cell = &cell[30 - width];
        PUT_TITLE_CELLS(cell, 22);
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
