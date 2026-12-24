#include "global.h"
#include "structs/TextState.h"
#include "structs/DeckScreenRecord.h"

struct CurrentDeckScreen
{
    u16 row;
    u8 number;
};
extern struct CurrentDeckScreen CurrentDeckScreen;
void FastClearMemory(void *dst, u32 size);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* the debug menu's sprites: the cursor at the chosen row, and the row's two-digit number if it takes one */
void DrawDebugMenuSprites(void) {
    struct
    {
        u16 y, x, tile, affine;
    } obj[3];

    FastClearMemory(obj, sizeof(obj));
    obj[0].y = CurrentDeckScreen.row * 16 + 4;
    obj[0].x = 0;
    obj[0].tile = 1;
    if (deck_screen_records[CurrentDeckScreen.row].flags) {
        obj[1].y = CurrentDeckScreen.row * 16 + 4;
        obj[1].x = 112;
        obj[1].tile = ((u8)(CurrentDeckScreen.number / 10u) + 0x2CC) | 0x3000;
        obj[2].y = CurrentDeckScreen.row * 16 + 4;
        obj[2].x = 120;
        obj[2].tile = ((u8)(CurrentDeckScreen.number % 10u) + 0x2CC) | 0x3000;
    }
    LoadDataInWordChuncks((void *)&OAM, obj, sizeof(obj));
}
