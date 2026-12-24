#include "global.h"
#include "structs/CardListScreen.h"

void FastClearMemory(void *dst, u32 size);
void PlaceFirstListNames(void);
void DrawFirstListPictures(void);
void PlaceSecondListNames(void);
void DrawSecondListPictures(void);

void DrawBothLists(void) {
    u32 first_whole = CardListScreen.scroll[0].as_pictures;
    u32 second_whole = CardListScreen.scroll[1].as_pictures;

    FastClearMemory(&CardListScreen.bg_maps[1][4], 10 * 64);
    if (!first_whole) PlaceFirstListNames();
    else DrawFirstListPictures();
    if (!second_whole) PlaceSecondListNames();
    else DrawSecondListPictures();
}
