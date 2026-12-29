#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

void AskQuestion(const char *text, ...);
void AskYesOrNoQuestion(const char *text);
void ReturnCardToDeck(u32 player, u32 location, u32 to_top, u32 source);

/* cut card 4503: puts a card of the hand at the bottom of the Deck */
enum EffectHandlerStep EffectCut4503(struct CardEffectArgs *args)
{
    char text[256];

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (args->player) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (Duelist[args->player].hand_count == 0) break;
            AskYesOrNoQuestion(str_will_you_place_a_card_in_your_hand_at_th);
            return 127;
        case 127:
            if (PromptState.answer == 0) break;
            AskQuestion(str_select_6_d_7_cards_in_your_hand_to_retur);
            return 126;
        case 126:
            if (PickFieldLocation(PICK_HAND)) {
                u8 picked = DUEL_FIELD->select.picked_location;
                ReturnCardToDeck(args->player, picked, 0, args->location);
                return 128;
            }
            return 126;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
