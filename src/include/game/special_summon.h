#ifndef GAME_SPECIAL_SUMMON_H
#define GAME_SPECIAL_SUMMON_H

#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
const char *GetCardNameFromOrdId(u16 card);
void AskQuestion(const char *text);
s32 PickFieldLocation(enum PickMask mask);
u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);
void TributeCard(u32 player, u32 location, u32 source);

/* asks the player to Tribute a monster by name for a Special Summon from the hand; 1 once it is Tributed */
#define DEFINE_OFFER_MONSTER(name, offered, mask)                                                   \
    s32 name(void) {                                                                                \
        char text[256];                                                                             \
                                                                                                    \
        switch (DUEL_FIELD->select.summon_cost_step) {                                              \
            case 0:                                                                                 \
                ReplaceStringInTemplate2(text, str_select_5_s_7_to_offer,                           \
                                         GetCardNameFromOrdId((u16)CardIdToNumber(offered)));       \
                AskQuestion(text);                                                                  \
                DUEL_FIELD->select.summon_cost_step++;                                              \
                return 0;                                                                           \
            case 1:                                                                                 \
                if (PickFieldLocation(mask)) {                                                      \
                    u32 location = DUEL_FIELD->select.picked_location;                              \
                                                                                                    \
                    if (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)) && \
                        card_number_to_id[LOCATION_CARD(location).card] == offered &&               \
                        CanTributeCard(location, TRIBUTE_FOR_NORMAL_SUMMON, LOCATION_NONE)) {       \
                        TributeCard(LOCATION_PLAYER(LOCATION_CARD(location).zone), location,        \
                                    DuelState.command_location);                                    \
                        return 1;                                                                   \
                    }                                                                               \
                }                                                                                   \
                return 0;                                                                           \
        }                                                                                           \
    }

#endif
