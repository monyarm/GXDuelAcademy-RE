#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

extern const u16 ai_group_magnet_warriors[];
void RecordSpecialSummonAskPosition(u32 player, u32 location, u32 face_up, enum SummonFlags flags);

/* a card's going frees a place for the one that is summoned */
#define OPENS_A_ZONE(location) \
    if (LOCATION_SLOT(LOCATION_CARD(location).zone) == ZONE_MONSTER) opens_zone = 1

/* Valkyrion is summoned for the three Magnet Warriors, chosen one after another; 1 when that is done */
s32 OfferMagnetWarriors(void) {
    char text[256];

    switch (DUEL_FIELD->select.summon_cost_step) {
        case 0:
            DUEL_FIELD->select.summon_cost_cards = 0;
            DUEL_FIELD->select.summon_cost_paid = 0;
            DUEL_FIELD->select.summon_cost_step++;
        case 1:
            ReplaceStringInTemplate2(text, str_select_5_s_7_to_offer,
                                     GetCardNameFromOrdId((u16)CardIdToNumber(
                                         ai_group_magnet_warriors[DUEL_FIELD->select.summon_cost_paid])));
            AskQuestion(text);
            DUEL_FIELD->select.summon_cost_step++;
            return 0;
        case 2:
            if (PickFieldLocation(241)) {
                u32 location = DUEL_FIELD->select.picked_location;

                if (location != LOCATION_NONE &&
                    card_number_to_id[LOCATION_CARD(location).card] ==
                        ai_group_magnet_warriors[DUEL_FIELD->select.summon_cost_paid]) {
                    QueueActionParam(ACTION_REFRESH_SELECTED_CARD, location);
                    switch (DUEL_FIELD->select.summon_cost_paid) {
                        case 0:
                            DUEL_FIELD->select.summon_cost_cards = HALFWORD(location, LOCATION_NONE);
                            DUEL_FIELD->select.summon_cost_step = 1;
                            DUEL_FIELD->select.summon_cost_paid++;
                            return 0;
                        case 1:
                            DUEL_FIELD->select.summon_cost_cards =
                                HALFWORD((u8)DUEL_FIELD->select.summon_cost_cards, location);
                            DUEL_FIELD->select.summon_cost_step = 1;
                            DUEL_FIELD->select.summon_cost_paid++;
                            break;
                        case 2:
                            if (CountEmptyFieldSlots(0) == 0) {
                                s32 opens_zone = 0;

                                OPENS_A_ZONE(LOW_BYTE(DUEL_FIELD->select.summon_cost_cards));
                                OPENS_A_ZONE(LOW_BYTE(HIGH_BYTE(DUEL_FIELD->select.summon_cost_cards)));
                                OPENS_A_ZONE(location);
                                if (!opens_zone) {
                                    ReplaceStringInTemplate2(text,
                                                             str_you_cannot_special_summon_5_s_7_because,
                                                             GetCardNameFromOrdId((u16)CardIdToNumber(
                                                                 CARD_VALKYRION_THE_MAGNA_WARRIOR)));
                                    AskQuestion(text);
                                    DUEL_FIELD->select.summon_cost_step = 0;
                                    DUEL_FIELD->select.summon_cost_paid = 0;
                                    return 0;
                                }
                            }
                            CleanupCardActions();
                            SendCardToGraveyard((u8)DUEL_FIELD->select.summon_cost_cards, 1, LOCATION_NONE);
                            SendCardToGraveyard(HIGH_BYTE(DUEL_FIELD->select.summon_cost_cards), 1,
                                                LOCATION_NONE);
                            SendCardToGraveyard(location, 1, LOCATION_NONE);
                            ProcessCardActions();
                            DUEL_FIELD->select.summon_cost_step++;
                            return 0;
                    }
                }
            }
            return 0;
        case 3:
            RecordSpecialSummonAskPosition(0, DuelState.command_location, 1, SUMMON_PROPER);
            DUEL_FIELD->select.summon_cost_step++;
            return 0;
        default:
            return 1;
    }
}
