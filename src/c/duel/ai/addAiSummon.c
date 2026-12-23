#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/Duelist.h"

extern const u16 card_number_to_id[];

/* adds a summon the AI could make to its list if the card is not in it yet: the card's location and the kind
   of summon.  Returns the list's length */
s32 AddAiSummon(u16 *list, s32 count, s32 location, s32 kind) {
    s32 i;

    for (i = 0; i < count; i++)
        if (*(u8 *)&list[i] == location) return count;
    switch (kind) {
        case 1:
            switch ((s32)LOCATION_CARD(location).level) {
                case 1:
                case 2:
                case 3:
                case 4:
                    break;
                case 5:
                case 6:
                    kind = 2;
                    break;
                default:
                    kind = 3;
                    break;
            }
            break;
        case 8:
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_ORD_5222:
                case CARD_SOUL_OF_PURITY_AND_LIGHT:
                case CARD_SPIRIT_OF_FLAMES:
                case CARD_AQUA_SPIRIT:
                case CARD_THE_ROCK_SPIRIT:
                case CARD_GARUDA_THE_WIND_SPIRIT:
                case CARD_INFERNO:
                case CARD_FENRIR:
                case CARD_GIGANTES:
                case CARD_SILPHEED:
                case CARD_CHAOS_SORCERER:
                case CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING:
                case CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END:
                    kind = 7;
                    break;
            }
            break;
    }
    list[count++] = (u8)location | (u8)kind << 8;
    return count;
}
