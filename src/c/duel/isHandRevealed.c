#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/DuelField.h"

extern const u16 card_number_to_id[];
u32 CountCardInZones(enum CardId card, u32 exclude, u32 players, enum ZoneMask zones,
                     enum CardStateMask states, u32 first_only);

/* 1 if the opponent may look at this player's hand: Ceremonial Bell, Mind on Air, Respect Play */
u32 IsHandRevealed(s32 player) {
    u8 location;
    s32 i, j;

    for (i = 0; i < 2; i++) {
        SWITCH_CARDS_IN_ZONES_IF(j, location, i, ZONE_MONSTER, ZONE_MONSTER + 4,
                                 LOCATION_U8_CARD(location).face_up) {
            case CARD_CEREMONIAL_BELL:
                return 1;
            case CARD_MIND_ON_AIR:
                if (player == OPPONENT(i)) return 1;
                break;
        }
    }
    if (DUEL_FIELD->select.turn_player == player)
        return (u16)CountCardInZones(CARD_RESPECT_PLAY, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                                     0x106, 1);
    return 0;
}
