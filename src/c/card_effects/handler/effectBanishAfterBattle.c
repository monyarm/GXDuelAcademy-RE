#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "structs/SaveData.h"

extern const char card_names[], card_names_jp[];
extern const u32 card_name_offsets_lookup[], card_name_offsets_jp[];

void AskYesOrNoQuestion(const char *question);
void CleanupCardActions(void);
void ProcessCardActions(void);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);

#define NAME_AT(location)                                                     \
    (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES                                 \
         ? card_names_jp + card_name_offsets_jp[LOCATION_CARD(location).card] \
         : card_names + card_name_offsets_lookup[LOCATION_CARD(location).card])

/* removes the monster from play that this one battled, and this one too unless it is D.D. Crazy Beast */
enum EffectHandlerStep EffectBanishAfterBattle(struct CardEffectArgs *args)
{
    char text[256], question[256];

    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (args->player == 1) {
                PromptState.answer = 1;
                return EFFECT_HANDLER_STEP_100;
            }
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_D_D_CRAZY_BEAST:
                case CARD_DIMENSIONAL_WARRIOR:
                case CARD_D_D_ASSAILANT:
                    PromptState.answer = 1;
                    return EFFECT_HANDLER_STEP_100;
                case CARD_D_D_WARRIOR_LADY:
                    ReplaceStringInTemplate2(text, str_will_you_remove_this_card_5_s_7_and_your,
                                             NAME_AT(args->location));
                    if (args->location == args->event_value)
                        ReplaceStringInTemplate2(question, text, NAME_AT(args->event_value_2));
                    else ReplaceStringInTemplate2(question, text, NAME_AT(args->event_value));
                    AskYesOrNoQuestion(question);
                    return EFFECT_HANDLER_STEP_100;
            }
            break;
        case EFFECT_HANDLER_STEP_100:
            if (!PromptState.answer) break;
            CleanupCardActions();
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_D_D_WARRIOR_LADY:
                case CARD_DIMENSIONAL_WARRIOR:
                case CARD_D_D_ASSAILANT:
                    switch (LOCATION_SLOT(LOCATION_CARD(args->event_value).zone)) {
                        case ZONE_MONSTER:
                        case ZONE_NONE:
                            SendCardToGraveyard(args->event_value,
                                                CARD_MOVE_BY(args->player) | CARD_DESTINATION_REMOVED,
                                                args->location);
                    }
            }
            switch (LOCATION_SLOT(LOCATION_CARD(args->event_value_2).zone)) {
                case ZONE_MONSTER:
                case ZONE_NONE:
                    SendCardToGraveyard(args->event_value_2,
                                        CARD_MOVE_BY(args->player) | CARD_DESTINATION_REMOVED,
                                        args->location);
            }
            ProcessCardActions();
            return EFFECT_HANDLER_STEP_10;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
