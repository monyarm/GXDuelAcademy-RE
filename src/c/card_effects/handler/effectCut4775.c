#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

const char *GetCardNameFromOrdId(u16 card);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void AskYesOrNoQuestion(const char *text);

/* used only by cut card 4775 (Drill Bug); names from the Konami card id (YGOPRODeck) */
enum EffectHandlerStep EffectCut4775(struct CardEffectArgs *args)
{
    char text[128];

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (args->player) {
                PromptState.answer = 1;
                return 127;
            }
            ReplaceStringInTemplate2(text, str_will_you_place_5_s_7_on_top_of_your_deck,
                                     GetCardNameFromOrdId(CardIdToNumber(CARD_ORD_4769)));
            AskYesOrNoQuestion(text);
            return 127;
        default:
            return EFFECT_HANDLER_STEP_DONE;
    }
}
