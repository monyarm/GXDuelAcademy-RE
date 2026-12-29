#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/MonsterRecord.h"
#include "strings/system_string.h"

s32 PickFieldLocation(enum PickMask mask);
u16 CardIdToNumber(u16 id);
const char *GetCardNameFromOrdId(u16 card);
s32 CountEmptyFieldSlots(u32 player);

#define IN_MONSTER_ZONE(location) (LOCATION_SLOT(LOCATION_CARD(location).zone) == ZONE_MONSTER)

/* asks for the three cut cards 4377 to 4379 on the field, one after the other; 1 when all are chosen */
u32 OfferForCut4380(void) {
    char text[256];
    u32 location, card;
    s32 frees_zone;

    switch (DUEL_FIELD->select.summon_cost_step) {
        case 0:
            DUEL_FIELD->select.summon_cost_cards = 0;
            DUEL_FIELD->select.summon_cost_step++;
        case 1:
            ReplaceStringInTemplate2(
                text, str_select_5_s_7_to_offer,
                GetCardNameFromOrdId(CardIdToNumber(CARD_ORD_4377 + DUEL_FIELD->select.summon_cost_paid)));
            AskQuestion(text);
            DUEL_FIELD->select.summon_cost_step++;
            break;
        default:
            if (!PickFieldLocation(PICK_MONSTER)) break;
            location = DUEL_FIELD->select.picked_location;
            card = LOCATION_CARD(location).card;
            if (!LOCATION_CARD(location).face_up) break;
            if (card_number_to_id[card] == CARD_ORD_4377 + DUEL_FIELD->select.summon_cost_paid) {
                QueueActionParam(ACTION_REFRESH_SELECTED_CARD, (u8)location);
                switch (DUEL_FIELD->select.summon_cost_paid) {
                    case 0:
                        DUEL_FIELD->select.summon_cost_cards = (u16)(location | 0xFF00);
                        break;
                    case 1:
                        DUEL_FIELD->select.summon_cost_cards =
                            LOW_BYTE(DUEL_FIELD->select.summon_cost_cards) | location << 8;
                        break;
                    case 2:
                        if (CountEmptyFieldSlots(0) == 0) {
                            frees_zone = 0;
                            if (IN_MONSTER_ZONE(LOW_BYTE(DUEL_FIELD->select.summon_cost_cards)))
                                frees_zone = 1;
                            if (IN_MONSTER_ZONE((u8)HIGH_BYTE(DUEL_FIELD->select.summon_cost_cards)))
                                frees_zone = 1;
                            if (IN_MONSTER_ZONE(location)) frees_zone = 1;
                            if (!frees_zone) {
                                PlaySfx(SOUND_ERROR);
                                DUEL_FIELD->select.summon_cost_step = 0;
                                return 0;
                            }
                        }
                        RecordSpecialSummonAskPosition(0, DuelState.command_location, 1, 1);
                        MonsterRecord.tributes = DUEL_FIELD->select.summon_cost_cards | HALVES(0, location);
                        DUEL_FIELD->select.summon_cost_step++;
                        return 1;
                }
                DUEL_FIELD->select.summon_cost_step = 1;
                DUEL_FIELD->select.summon_cost_paid++;
            } else {
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
