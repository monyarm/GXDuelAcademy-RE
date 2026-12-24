#include "global.h"
#include "structs/CardListScreen.h"

s32 IsLowerMenuHalfChosen(void) {
    if (!CardListScreen.lower_menu_half) return 0;
    if (CardListScreen.menu_entry == 0 && CardListScreen.has_menu_halves == 1) return 1;
    return 0;
}
