#ifndef GAME_SHOP_LINES_H
#define GAME_SHOP_LINES_H

#include "strings/text_pool.h"
#include "structs/ShopState.h"

void ShopDialogueShow(const char *text, u32 expression, u32 a2);

/* Sadie's line is `sadie` bytes behind Dorothy's */
static inline void SayLine(const char *dorothy, u32 sadie, u32 expression) {
    const char *text;

    if (ShopState.sadie) text = dorothy + sadie;
    else text = dorothy;
    ShopDialogueShow(text, expression, 0);
}

#endif
