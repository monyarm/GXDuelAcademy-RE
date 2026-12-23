#include "global.h"
#include "structs/CardListScreen.h"

void FastClearMemory(void *dst, u32 size);
void F_080B2BC0(void);
void F_080AE6A0(void);
void F_080B2D54(void);
void F_080AE8F4(void);

/* draws both lists */
void F_080B9698(void) {
    u32 first_whole = CardListScreen.scroll[0].unk_0_5;
    u32 second_whole = CardListScreen.scroll[1].unk_0_5;

    FastClearMemory(&CardListScreen.bg_maps[1][4], 10 * 64);
    if (!first_whole) F_080B2BC0();
    else F_080AE6A0();
    if (!second_whole) F_080B2D54();
    else F_080AE8F4();
}
