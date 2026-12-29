#include "global.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawDeckListRow(u16 index) {
    char name[20];
    u32 selected;
    s32 i, tile;
    enum CardListTextColor color;
    u16 *map;

    TextState.large = 1;
    InitTextCanvasClip(10, 2, 1, 12);
    if (CardListData.tutorial) FormatNumberedText(name, GetTutorialDeckName(index), (u16)(index + 1), 0);
    else FormatNumberedText(name, SaveData.decks[index].name, (u16)(index + 1), 0);
    name[10] = 0;
    DrawText(4, 3, TEXT_OUTLINE | CARD_LIST_TEXT_BLACK, name);
    selected = SAVE_DECK;
    color = CARD_LIST_TEXT_WHITE;
    if (index == selected) color = TEXT_YELLOW;
    DrawText(4, 3, color, name);
    tile = index * 4; /* 20 tiles per name */
    tile += index;
    tile *= 4;
    tile += 0x142;
    CopyTextToBg(BG_TILE_ADDRESS(2, tile), 0);
    map = CardListScreen.bg_maps[1][0];
    map += index * 64 + 128;
    for (i = 0; i <= 9; i++) *map++ = tile++;
    map += 22;
    for (i = 0; i <= 9; i++) *map++ = tile++;
}
