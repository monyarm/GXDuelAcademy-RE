#include "global.h"
#include "structs/SysState.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/link_duel.h"
#include "strings/system_string.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/PromptState.h"
#include "structs/UpkeepCost.h"

s32 FindUpkeepCost(s32 location);
u16 CanPayUpkeep(u32 player, u32 location);
s32 WantsToPayUpkeep(s32 location);
void DestroyCard(s32 player, s32 target, u16 source);
void PayLifePoints(u32 player, u32 amount);
void RequestTribute(u32 player, u32 except, enum TributeFor tribute_for, u32 source);
void RequestSpellCounters(u32 player, u32 count);
void AskYesOrNoQuestion(const char *question);
const char *GetCardNameFromOrdId(u32 card);
void ReplaceStringInTemplate2(char *out, const char *format, const char *text);
void ReplaceNumberInTemplate(char *out, const char *format, s32 number);
u32 QueueDuelCommandOneArg(u16 command, u16 a);

#define WAIT_FOR_ANSWER 10 /* from the other side of a link duel */
#define STEP            DUEL_FIELD->select.upkeep_step

/* who has the card, and pays */
#define PAYER() LOCATION_PLAYER(LOCATION_CARD(location).zone)

/* asks for what the card at location costs in each Standby Phase; it is destroyed if the player cannot or will
   not pay. 1 at the end */
s32 RunUpkeepCost(s32 location) {
    char text[256];
    char template[256];
    s32 entry;

    switch (STEP) {
        case 0:
            if (!CanPayUpkeep(PAYER(), location)) {
                DestroyCard(PAYER(), location, location);
                return 1;
            }
            if (PAYER() == 0) {
                entry = FindUpkeepCost(location);
                switch (upkeep_costs[entry].kind) {
                    case UPKEEP_LIFE_POINTS:
                        ReplaceStringInTemplate2(template, str_you_must_pay_6_d_7_lp_to_maintain_5_s_7,
                                                 GetCardNameFromOrdId(LOCATION_CARD(location).card));
                        ReplaceNumberInTemplate(text, template, upkeep_costs[entry].amount);
                        AskYesOrNoQuestion(text);
                        break;
                    case UPKEEP_TRIBUTE:
                        ReplaceStringInTemplate2(template, str_will_you_offer_a_monster_on_your_field_t_2,
                                                 GetCardNameFromOrdId(LOCATION_CARD(location).card));
                        AskYesOrNoQuestion(template);
                        break;
                    case UPKEEP_SPELL_COUNTER:
                        ReplaceStringInTemplate2(template, str_you_must_remove_1_spell_counter_to_maint,
                                                 GetCardNameFromOrdId(LOCATION_CARD(location).card));
                        AskYesOrNoQuestion(template);
                        break;
                    default:
                        DestroyCard(PAYER(), location, location);
                        return 1;
                }
            } else if (SysState.duel_linked) {
                /* always the same card, whichever has the cost */
                QueueDuelCommandOneArg(DUEL_COMMAND_QUESTION, CardIdToNumber(CARD_ARMOR_EXE));
                STEP = WAIT_FOR_ANSWER;
                return 0;
            } else PromptState.answer = WantsToPayUpkeep(location);
            STEP++;
            return 0;
        case WAIT_FOR_ANSWER:
            if (DuelEngine.question_answered) {
                PromptState.answer = DuelEngine.question_answer;
                STEP = 1;
            }
            return 0;
        case 1:
            entry = FindUpkeepCost(location);
            if (!PromptState.answer) {
                DestroyCard(PAYER(), location, location);
                return 1;
            }
            switch (upkeep_costs[entry].kind) {
                case UPKEEP_LIFE_POINTS:
                    PayLifePoints(PAYER(), upkeep_costs[entry].amount);
                    STEP++;
                    return 0;
                case UPKEEP_TRIBUTE:
                    RequestTribute(PAYER(), location, TRIBUTE_FOR_EFFECT, location);
                    STEP++;
                    return 0;
                case UPKEEP_SPELL_COUNTER:
                    RequestSpellCounters(PAYER(), 1);
                    STEP++;
                    return 0;
            }
    }
    return 1;
}
