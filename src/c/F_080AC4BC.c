#include "global.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
struct SaveDeck
{
    u8 unk_0[36];
};
extern struct SaveDeck UnkRam_02004AE8[];
void F_080AC4BC(u16 index) {
    char name[20];
    u32 selected;
    s32 color, i, tile;
    u16 *map;

    TextState.large = 1;
    InitTextCanvasClip(10, 2, 1, 12);
    if (CardListData.unk_E188_0) F_080AC43C(name, F_080BB120(index), (u16)(index + 1), 0);
    else F_080AC43C(name, &UnkRam_02004AE8[index], (u16)(index + 1), 0);
    name[10] = 0;
    DrawText(4, 3, 0x200B, name);
    selected = SAVE_DECK;
    color = 10;
    if (index == selected) color = 6;
    DrawText(4, 3, color, name);
    tile = index * 4; /* 20 tiles per name */
    tile += index;
    tile *= 4;
    tile += 0x142;
    CopyTextToBg((u8 *)&VRAM + 0x8000 + tile * 32, 0);
    map = CardListScreen.bg_maps[1][0];
    map += index * 64 + 128;
    for (i = 0; i <= 9; i++) *map++ = tile++;
    map += 22;
    for (i = 0; i <= 9; i++) *map++ = tile++;
}
