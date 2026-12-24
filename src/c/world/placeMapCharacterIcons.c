#include "global.h"
#include "structs/MapIcon.h"
#include "structs/MapMenu.h"

void PlaceMapCharacterIcons(void) {
    struct MapIcon *icon = MapCharacterIcons;
    struct MapMenuEntry *entry = MapMenu;
    u32 i;

    for (i = 0; i <= MAP_MENU_LAST; icon++, entry++, i++) {
        icon->sprite->x = entry->sprites[0]->x + 128;
        icon->sprite->y = entry->sprites[0]->y;
    }
}
