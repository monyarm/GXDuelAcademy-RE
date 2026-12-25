#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

struct CurrentStats
{
    u8 unk_0[2];
    u16 race:5;
    u16 attribute:3;
    u8 level:4;
    u8 unk_3_4:4;
    s32 atk;
    s32 def;
};
void F_08012460(u8 location, struct CurrentStats *stats, u32 which);

/* works out what a card's stats are now; a face-down card loses its counters */
void RefreshCardStats(s32 location) {
    struct CurrentStats stats;

    if (!LOCATION_CARD(location).face_up) {
        LOCATION_CARD(location).turn_counter = 0;
        LOCATION_CARD(location).spell_counters = 0;
    }
    F_08012460(location, &stats, 31);
    LOCATION_CARD(location).atk = stats.atk;
    LOCATION_CARD(location).def = stats.def;
    LOCATION_CARD(location).level = stats.level;
    LOCATION_CARD(location).race = stats.race;
    LOCATION_CARD(location).attribute = stats.attribute;
}
