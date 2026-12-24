#include "global.h"
#include "structs/CardListScreen.h"

void CardListVCount(void);

/* darkens the screen except for the lines 111 to 159 */
void DarkenAroundTextLines(void) {
    if ((u16)(REG_VCOUNT - 111) <= 48) {
        if (CardListScreen.unk_18EA_0) REG_BLDY = 0;
        if (CardListScreen.unk_18D8_0) CardListVCount();
    } else if (CardListScreen.unk_18EA_0) REG_BLDY = CardListScreen.unk_18EA_0;
}
