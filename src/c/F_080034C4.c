#include "global.h"
#include "structs/CardDetailScreen.h"

/* scrolls the background behind the card */
void F_080034C4(void) {
    if (CardDetailScreen.unk_14 >= 224) {
        CardDetailScreen.unk_18++;
        CardDetailScreen.unk_18 %= 512;
        REG_BG1HOFS = CardDetailScreen.unk_18;
    }
}
