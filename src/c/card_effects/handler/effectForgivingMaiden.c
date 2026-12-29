#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"

s32 CountEffectCandidates(u32 player, enum CardId card, u32 location);
void FusionSummonDialogue(u32 player, u32 kind, enum CardId card, u32 source);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);

/* returns a monster from the Graveyard to the hand, or to the Deck */
enum EffectHandlerStep EffectForgivingMaiden(struct CardEffectArgs *args)
{
    switch (EffectContext.handler_step) {
        case 128:
            if (CountEffectCandidates(args->player, CARD_ORD_5109, 0) == 0) break;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_ORD_5193:
                case CARD_ORD_5196:
                    AskQuestion(str_select_monster_to_return_to_the_deck);
                    return 127;
                case CARD_ORD_5109:
                case CARD_THE_FORGIVING_MAIDEN:
                    AskQuestion(str_select_monster_to_return_to_the_hand);
                    return 127;
            }
            break;
        case 127:
            FusionSummonDialogue(args->player, 18, CARD_ORD_5109, 0);
            return 126;
        case 126:
            CleanupCardActions();
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_ORD_5193:
                    SendCardToGraveyard(DuelState.chosen[0].location, 16, args->location);
                    ProcessCardActions();
                    return 120;
                case CARD_ORD_5196:
                    SendCardToGraveyard(DuelState.chosen[0].location, 32, args->location);
                    ProcessCardActions();
                    return 120;
                case CARD_ORD_5109:
                    SendCardToGraveyard(DuelState.chosen[0].location, 4, args->location);
                    ProcessCardActions();
                    return 120;
                case CARD_THE_FORGIVING_MAIDEN:
                    SendCardToGraveyard(DuelState.chosen[0].location, 4, args->location);
                    ProcessCardActions();
                    return 120;
            }
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
