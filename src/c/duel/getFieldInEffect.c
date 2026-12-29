#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 CountCardInZones(enum CardId card, u32 exclude, u16 players, enum ZoneMask zones,
                     enum CardStateMask states, u16 first_only);

/* the face-up Field Spell; without one, a face-up Maiden of the Aqua makes it Umi. 0 for none */
enum CardId GetFieldInEffect(void)
{
    s32 player;

    for (player = 0; player < 2; player++) {
        u8 location = DUEL_FIELD->select.field[player][ZONE_FIELD];

        if (location != LOCATION_NONE && LOCATION_U8_CARD(location).face_up)
            return card_number_to_id[LOCATION_U8_CARD(location).card];
    }
    if (CountFaceUpInZones(CARD_MAIDEN_OF_THE_AQUA, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER, 0)) return CARD_UMI;
    return 0;
}
