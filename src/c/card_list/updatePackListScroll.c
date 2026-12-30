#include "global.h"
#include "structs/PackOpening.h"

#define PACK_WIDTH 48 /* from one picture to the next */
#define SCROLL_END (PACK_WIDTH - 1)

/* where the pictures of the packs are while they move to the next one */
void UpdatePackListScroll(void) {
    u16 x;

    if (PackOpening.animation_state != PACK_LIST_STILL) {
        switch (PackOpening.animation_state) {
            case PACK_LIST_TO_PREVIOUS:
                PackOpening.animation_timer += 8;
                x = (PackOpening.scroll_x + PackOpening.animation_timer + 12) % 256;
                if (PackOpening.animation_timer > SCROLL_END) {
                    PackOpening.animation_state = PACK_LIST_STILL;
                    PackOpening.scroll_x = (PackOpening.scroll_x + PACK_WIDTH) % 256;
                    x = (PackOpening.scroll_x + 12) % 256;
                }
                break;
            case PACK_LIST_TO_NEXT:
                PackOpening.animation_timer += 8;
                x = (PackOpening.scroll_x + 256 - PackOpening.animation_timer + 12) % 256;
                if (PackOpening.animation_timer > SCROLL_END) {
                    PackOpening.animation_state = PACK_LIST_STILL;
                    PackOpening.scroll_x = (PackOpening.scroll_x + 256 - PACK_WIDTH) % 256;
                    x = (PackOpening.scroll_x + 12) % 256;
                }
                break;
            default:
                PackOpening.animation_state = PACK_LIST_STILL;
                return;
        }
        REG_BG1HOFS = 256 - x;
    }
}
