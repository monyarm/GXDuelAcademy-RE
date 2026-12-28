#include "global.h"
#include "structs/CardStats.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/duel.h"

s32 CanActivateInResponse(struct CardEffectArgs *args, s32 location);
extern const u32 card_stats[];

s32 GetResponseCommands(struct CardEffectArgs *args, s32 location) {
    if (LOCATION_CARD(location).zone & LOCATION_PLAYER_BIT) {
        switch ((s32)PLACE_ZONE(LOCATION_CARD(location).zone)) {
            case ZONE_MONSTER:
            case ZONE_SPELL_TRAP:
            case ZONE_FIELD:
                if (LOCATION_CARD(location).face_up) return 2;
                break;
        }
        return 0;
    }
    switch ((s32)PLACE_ZONE(LOCATION_CARD(location).zone)) {
        case ZONE_MONSTER:
        case ZONE_HAND:
            break;
        case ZONE_SPELL_TRAP:
            switch ((s32)CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card])) {
                case TYPE_TRAP:
                case TYPE_SPELL:
                    break;
                default:
                    return 2;
            }
            break;
        default:
            return 2;
    }
    if (!CanActivateInResponse(args, location)) return 2;
    return 0x82;
}
