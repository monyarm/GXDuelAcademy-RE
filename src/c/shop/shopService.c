#include "global.h"
#include "strings/text_pool.h"
#include "structs/ShopState.h"

s32 CountPacksOnSale(void);
void ShopDialogueShow(const char *text, u32 expression, u32 a2);

/* Sadie's line is `sadie` bytes behind Dorothy's */
static inline void SayLine(const char *dorothy, u32 sadie, u32 expression) {
    struct ShopState *shop = &ShopState;
    const char *text;

    if (shop->sadie) text = dorothy + sadie;
    else text = dorothy;
    ShopDialogueShow(text, expression, 0);
}

void ShopService(void) {
    if (CountPacksOnSale() == 0) {
        SayLine(str_dorothy_sold_out, REGION_JP ? 34 : 30, 2);
        ShopState.next_substep = 12;
    } else {
        SayLine(str_dorothy_anything_catch_your_eye, REGION_JP ? 22 : 26, 0);
        ShopState.next_substep = 4;
    }
}
