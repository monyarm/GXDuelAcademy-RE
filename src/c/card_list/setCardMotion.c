#include "global.h"
#include "structs/CardListScreen.h"

/* a new motion starts only once the running one has begun; 5 begins one */
void SetCardMotion(u16 motion) {
    struct CardListScreen *screen = &CardListScreen;
    u16 *running = &screen->card_motion;

    if ((*running & 15) == 0) {
        if (motion != 0 && motion != 4) *running = (*running & ~15) | 5;
    } else if (motion != 5) {
        *running = (*running & ~15) | (motion & 15);
    }
}
