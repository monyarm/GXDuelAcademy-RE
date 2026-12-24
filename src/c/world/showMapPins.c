#include "global.h"
#include "structs/Sprite.h"
#include "structs/MapScreen.h"

void ShowMapPins(u16 show) {
    struct MapPin *pin = MapPins;
    u32 i;

    for (i = 0; i < 8; pin++, i++) {
        if (show && MapScreen.pins[i] & 1) SHOW_SPRITE(pin->sprite);
        else HIDE_SPRITE(pin->sprite);
    }
}
