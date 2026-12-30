#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/fuh_rin_ka_zan.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

u32 FuhRinKaZanEffects(struct CardEffectArgs *args, u32 target);
void AskMultiple(const char *question, const char *a, const char *b, const char *c);
void CleanupCardActions(void);
void DrawCards(u32 player, u32 count);
void ProcessCardActions(void);
void RequestRandomDiscard(u32 player, u32 cause, u32 count);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);

enum EffectHandlerStep EffectFuhRinKaZan(struct CardEffectArgs *args, u32 target)
{
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            EffectContext.handler_counter = FuhRinKaZanEffects(args, target) & 15;
            EffectContext.handler_location = 0;
            switch ((s32)mask_bit_lists[EffectContext.handler_counter].count) {
                case 0:
                    AskQuestion(str_there_is_no_valid_effect_you_can_select);
                    return 1;
                case 1:
                    EffectContext.handler_location = mask_bit_lists[EffectContext.handler_counter].bits[0];
                    return EFFECT_HANDLER_STEP_100;
                case 2:
                    AskMultiple(str_select_effect_to_activate,
                                fuh_rin_ka_zan_texts[mask_bit_lists[EffectContext.handler_counter].bits[0]],
                                fuh_rin_ka_zan_texts[mask_bit_lists[EffectContext.handler_counter].bits[1]],
                                NULL);
                    return EFFECT_HANDLER_STEP_120;
                case 3:
                    AskMultiple(str_select_effect_to_activate,
                                fuh_rin_ka_zan_texts[mask_bit_lists[EffectContext.handler_counter].bits[0]],
                                fuh_rin_ka_zan_texts[mask_bit_lists[EffectContext.handler_counter].bits[1]],
                                fuh_rin_ka_zan_texts[mask_bit_lists[EffectContext.handler_counter].bits[2]]);
                    return EFFECT_HANDLER_STEP_120;
            }
            PromptState.answer = 2;
            EffectContext.handler_step--;
        case EFFECT_HANDLER_STEP_127:
            switch (PromptState.answer) {
                case 0:
                    EffectContext.handler_location = FUH_RIN_KA_ZAN_DISCARD;
                    return EFFECT_HANDLER_STEP_100;
                case 1:
                    EffectContext.handler_location = FUH_RIN_KA_ZAN_DRAW;
                    return EFFECT_HANDLER_STEP_100;
            }
            AskMultiple(str_select_effect_to_activate, str_destroy_all_monsters_on_opponents_field,
                        str_destroy_all_spell_trap_cards_on_opponent, str_select_different_effect);
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_126:
            switch (PromptState.answer) {
                case 0:
                    EffectContext.handler_location = FUH_RIN_KA_ZAN_DESTROY_MONSTERS;
                    return EFFECT_HANDLER_STEP_100;
                case 1:
                    EffectContext.handler_location = FUH_RIN_KA_ZAN_DESTROY_SPELLS_TRAPS;
                    return EFFECT_HANDLER_STEP_100;
            }
            AskMultiple(str_select_effect_to_activate, str_discard_2_random_cards_in_opponents_han,
                        str_draw_2_cards_from_your_deck, str_select_different_effect);
            return EFFECT_HANDLER_STEP_127;
        case EFFECT_HANDLER_STEP_120:
            EffectContext.handler_location =
                mask_bit_lists[EffectContext.handler_counter].bits[PromptState.answer];
            EffectContext.handler_step = EFFECT_HANDLER_STEP_100;
        case EFFECT_HANDLER_STEP_100:
            switch (EffectContext.handler_location) {
                case FUH_RIN_KA_ZAN_DESTROY_MONSTERS:
                    CleanupCardActions();
                    for (i = 0; i < 5; i++) {
                        u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];

                        if (location != LOCATION_NONE)
                            SendCardToGraveyard(location,
                                                CARD_MOVE_BY(args->player & 1) | CARD_MOVE_DESTROYED |
                                                    CARD_DESTINATION_GRAVEYARD,
                                                args->location);
                    }
                    ProcessCardActions();
                    break;
                case FUH_RIN_KA_ZAN_DESTROY_SPELLS_TRAPS:
                    CleanupCardActions();
                    for (i = 0; i < 11; i++) {
                        s32 found = 0;
                        u8 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];

                        if (location == LOCATION_NONE) continue;
                        if (i > 4) found = 1;
                        switch ((s32)CARD_STATS_RACE(card_stats[LOCATION_U8_CARD(location).card])) {
                            case TYPE_SPELL:
                            case TYPE_TRAP:
                                found = 1;
                        }
                        if (found)
                            SendCardToGraveyard(location,
                                                CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED |
                                                    CARD_DESTINATION_GRAVEYARD,
                                                args->location);
                    }
                    ProcessCardActions();
                    break;
                case FUH_RIN_KA_ZAN_DISCARD:
                    RequestRandomDiscard(OPPONENT(args->player), 1, 2);
                    return EFFECT_HANDLER_STEP_10;
                case FUH_RIN_KA_ZAN_DRAW:
                    DrawCards(args->player, 2);
                    break;
            }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
