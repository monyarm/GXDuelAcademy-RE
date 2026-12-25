#include "global.h"
#include "structs/TextState.h"
#include "game/card_list.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

void StrCopy(char *dst, const char *src);
void FastClearMemory(void *dst, s32 size);
const char *GetTutorialDeckName(u32 deck);
void CopyCardListMaps(void);

void DrawDeckListTitles(void) {
    char name[16];
    u16 *map, *cell;
    s32 width, tile, i;

    StrCopy(name, str_deck_list);
    width = 8;
    TextState.large = 0;
    InitTextCanvas(8, 2);
    DrawText(3, 3, TEXT_OUTLINE | CARD_LIST_TEXT_WHITE, name);
    DrawText(3, 3, CARD_LIST_TEXT_BLACK, name);
    CopyTextToBg(BG_TILE_ADDRESS(2, 6), 0);
    cell = CardListScreen.bg_maps[1][0];
    PUT_TITLE_CELLS(cell, 6);
    map = &CardListScreen.bg_maps[1][0][22];
    FastClearMemory(map, 16);
    FastClearMemory(map + 32, 16);
    if (CardListData.tutorial) {
        const char *deck = GetTutorialDeckName(CardListScreen.deck);

        if (deck == NULL) name[0] = 0;
        else StrCopy(name, deck);
    } else StrCopy(name, SaveData.decks[CardListScreen.deck].name);
    name[8] = 0;
    TextState.large = 1;
    width = (GetTextWidth(name) + 9) / 8;
    if (width > 8) width = 8;
    InitTextCanvas(width, 2);
    DrawText(1, 2, TEXT_OUTLINE | CARD_LIST_TEXT_WHITE, name);
    DrawText(1, 2, CARD_LIST_TEXT_BLACK, name);
    CopyTextToBg(BG_TILE_ADDRESS(2, 0x16), 0);
    cell = CardListScreen.bg_maps[1][0];
    cell += 30 - width;
    PUT_TITLE_CELLS(cell, 22);
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
