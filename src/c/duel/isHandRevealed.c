#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/DuelField.h"

extern const u16 card_number_to_id[];
u32 CountCardInZones(u16 card, u32 exclude, u32 players, u32 zones, u32 states, u32 a5);

/* 1 if the opponent may look at this player's hand: Ceremonial Bell, Mind on Air, Respect Play */
u32 IsHandRevealed(s32 player) {
    s32 i, j;

    for (i = 0; i < 2; i++) {
        for (j = 0; j < 5; j++) {
            u32 location = DUEL_FIELD->select.field[i][j];

            if (location == LOCATION_NONE) continue;
            if ((u32)(LOCATION_SLOT(location) - 100) <= 26) continue;
            if (!LOCATION_U8_CARD(location).face_up) continue;
            switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                case CARD_CEREMONIAL_BELL:
                    return 1;
                case CARD_MIND_ON_AIR:
                    if (player == OPPONENT(i)) return 1;
                    break;
            }
        }
    }
    if (DUEL_FIELD->select.turn_player == player)
        return (u16)CountCardInZones(CARD_RESPECT_PLAY, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                                     0x106, 1);
    return 0;
}
