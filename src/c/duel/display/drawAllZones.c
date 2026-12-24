#include "global.h"
#include "structs/DuelField.h"

/* the windows of the wipe or the setup before are no longer needed */
void DrawAllZones(void) {
    s32 player, zone;

    for (player = 0; player < 2; player++)
        for (zone = 0; zone < 15; zone++) DrawZoneContents(player, zone);
    REG_DISPCNT &= ~(DISPCNT_WIN0 | DISPCNT_WIN1);
}
