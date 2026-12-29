#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"

void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);

/* takes a monster from the Fusion Deck: Cyber-Stein Special Summons it, Gale Dogra sends it to the Graveyard */
enum EffectHandlerStep EffectFromFusionDeck(struct CardEffectArgs *args)
{
    const char *question;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (Duelist[args->player].fusion_deck_count == 0) return EFFECT_HANDLER_STEP_DONE;
            if (args->player == 1) {
                if (PickListCardForAi(LOCATION_CARD(args->location).card, 0)) return 126;
                return EFFECT_HANDLER_STEP_DONE;
            }
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_CYBER_STEIN:
                    if (NoEmptyFieldSlots(args->player)) return EFFECT_HANDLER_STEP_DONE;
                    question = str_select_monster_in_the_list_to_special_su_2;
                    break;
                case CARD_GALE_DOGRA:
                    question = str_select_monster_in_the_list_to_discard_to;
                    break;
                default:
                    return EFFECT_HANDLER_STEP_DONE;
            }
            AskQuestion(question);
            return 127;
        case 127:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 126;
        case 126:
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_CYBER_STEIN:
                    RecordSpecialSummon(args->player, DuelState.chosen[0].location, 0, 1, 0);
                    return EFFECT_HANDLER_STEP_100;
                case CARD_GALE_DOGRA:
                    CleanupCardActions();
                    SendCardToGraveyard(DuelState.chosen[0].location, CARD_MOVE_BY(args->player & 1) | 1,
                                        args->location);
                    ProcessCardActions();
                    return EFFECT_HANDLER_STEP_100;
            }
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
