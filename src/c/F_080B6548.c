#include "global.h"
#include "structs/CardListScreen.h"

void F_080AF5D8(void);

/* darkens the screen except for the lines 111 to 159 */
void F_080B6548(void) {
    if ((u16)(REG_VCOUNT - 111) <= 48) {
        if (CardListScreen.unk_18EA_0) REG_BLDY = 0;
        if (CardListScreen.unk_18D8_0) F_080AF5D8();
    } else if (CardListScreen.unk_18EA_0) REG_BLDY = CardListScreen.unk_18EA_0;
}
