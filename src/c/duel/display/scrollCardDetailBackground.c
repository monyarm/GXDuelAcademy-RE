#include "global.h"
#include "structs/CardDetailScreen.h"

void ScrollCardDetailBackground(void) {
    if (CardDetailScreen.text_width >= 224) {
        CardDetailScreen.background_x++;
        CardDetailScreen.background_x %= 512;
        REG_BG1HOFS = CardDetailScreen.background_x;
    }
}
