#ifndef GAME_TRIBUTE_H
#define GAME_TRIBUTE_H

#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);

/* whether a player has this card on the field to Tribute; a macro: the switch holds the id itself */
#define DEFINE_CAN_TRIBUTE(name, card_id)                                                             \
    u32 name(u32 player) {                                                                            \
        s32 i;                                                                                        \
                                                                                                      \
        for (i = 0; i < 5; i++) {                                                                     \
            u8 location = DUEL_FIELD->select.field[player][i];                                        \
                                                                                                      \
            if (location == LOCATION_NONE || IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) continue;    \
            switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {                             \
                case card_id:                                                                         \
                    if (CanTributeCard(location, TRIBUTE_FOR_NORMAL_SUMMON, LOCATION_NONE)) return 1; \
            }                                                                                         \
        }                                                                                             \
        return 0;                                                                                     \
    }

#endif
