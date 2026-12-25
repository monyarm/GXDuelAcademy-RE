#include "global.h"
#include "structs/CardListScreen.h"

void CardListVCount(void);

/* darkens the screen except for the lines 111 to 159 */
void DarkenAroundTextLines(void) {
    if ((u16)(REG_VCOUNT - 111) <= 48) {
        if (CardListScreen.popup_darkness) REG_BLDY = 0;
        if (CardListScreen.name_scrolls) CardListVCount();
    } else if (CardListScreen.popup_darkness) REG_BLDY = CardListScreen.popup_darkness;
}
