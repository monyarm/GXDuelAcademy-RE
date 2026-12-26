#include "global.h"
#include "structs/CurrentStats.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* works out what a card's stats are now; a face-down card loses its counters */
void RefreshCardStats(s32 location) {
    struct CurrentStats stats;

    if (!LOCATION_CARD(location).face_up) {
        LOCATION_CARD(location).turn_counter = 0;
        LOCATION_CARD(location).spell_counters = 0;
    }
    GetCurrentStats(location, &stats, CURRENT_ALL);
    LOCATION_CARD(location).atk = stats.atk;
    LOCATION_CARD(location).def = stats.def;
    LOCATION_CARD(location).level = stats.level;
    LOCATION_CARD(location).race = stats.race;
    LOCATION_CARD(location).attribute = stats.attribute;
}
