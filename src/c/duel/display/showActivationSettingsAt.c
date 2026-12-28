#include "global.h"
#include "game/duel.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"

u32 GetShownCardFlags(u32 location);

/* LOCATION_NONE only forgets the last one */
void ShowActivationSettingsAt(u16 location) {
    DuelState.settings_location = location;
    if (location != LOCATION_NONE) {
        DuelState.settings_card = LOCATION_CARD(location).card;
        DuelState.settings_flags = GetShownCardFlags(location);
        DuelState.settings_open = 1;
        DuelState.unused_434_5 = 0;
        DuelState.unused_434_12 = 0;
        DuelState.settings_step = 0;
        DuelState.overlay = OVERLAY_ACTIVATION_SETTINGS;
    }
}
