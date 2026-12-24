#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"

void UnlinkCard(u32 location);

/* ends a card's link and those of the cards linked to it */
void BreakCardLinks(u16 location) {
    s32 i, j;

    UnlinkCard(location);
    for (i = 0; i < LOCATION_CARD(location).linked_by_count;) {
        s32 ends = 0;

        switch (LOCATION_CARD(location).linked_by[i] >> 8 & 15) {
            case 1:
            case 2:
            case 3:
            case 4:
            case 6:
            case 7:
            case 10:
            case 11:
            case 12:
            case 14:
            case 15:
                ends = 1;
                break;
        }
        if (ends) {
            LOCATION_CARD(location).linked_by_count--;
            for (j = i; j < LOCATION_CARD(location).linked_by_count; j++)
                LOCATION_CARD(location).linked_by[j] = LOCATION_CARD(location).linked_by[j + 1];
        } else {
            i++;
        }
    }
}
