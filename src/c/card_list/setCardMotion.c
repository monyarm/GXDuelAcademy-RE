#include "global.h"
#include "structs/CardListScreen.h"

/* A hidden card first has to enter, whatever the motion asked for. */
void SetCardMotion(CardMotion16 motion) {
    struct CardListScreen *screen = &CardListScreen;
    u16 *running = &screen->card_motion;

    if ((*running & CARD_MOTION_MASK) == CARD_MOTION_HIDDEN) {
        if (motion != CARD_MOTION_HIDDEN && motion != CARD_MOTION_LEAVE)
            *running = (*running & ~CARD_MOTION_MASK) | CARD_MOTION_ENTER;
    } else if (motion != CARD_MOTION_ENTER) {
        *running = (*running & ~CARD_MOTION_MASK) | (motion & CARD_MOTION_MASK);
    }
}
