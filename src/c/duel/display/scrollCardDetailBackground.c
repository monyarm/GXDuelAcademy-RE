#include "global.h"
#include "structs/CardDetailScreen.h"

void ScrollCardDetailBackground(void) {
    if (CardDetailScreen.unk_14 >= 224) {
        CardDetailScreen.unk_18++;
        CardDetailScreen.unk_18 %= 512;
        REG_BG1HOFS = CardDetailScreen.unk_18;
    }
}
