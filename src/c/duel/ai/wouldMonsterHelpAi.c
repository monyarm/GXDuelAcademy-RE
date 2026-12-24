#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/BattleForecast.h"

s32 FindFreeMonsterZone(u32 player, u32 from);
void SaveDuelistsForAi(u32 location);
void RestoreDuelistsForAi(void);
s32 SimulateAiAttacks(struct BattleForecast *forecast);

/* whether the AI's attacks would go well with one more monster on its field */
s32 WouldMonsterHelpAi(s32 location) {
    struct BattleForecast forecast;
    s32 better = 0;

    SaveDuelistsForAi(location);
    if (location != LOCATION_NONE && FindFreeMonsterZone(1, 0) != -1) {
        LOCATION_CARD(location).zone = PLAYER_ZONE(1, ZONE_MONSTER);
        LOCATION_CARD(location).zone_index = FindFreeMonsterZone(1, 0);
    }
    if (SimulateAiAttacks(&forecast)) {
        if (forecast.score > 0) better = 1;
        if (forecast.destroyed > forecast.lost) better = 1;
    }
    RestoreDuelistsForAi();
    return better;
}
