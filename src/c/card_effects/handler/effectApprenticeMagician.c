#include "global.h"
#include "audio_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/gfx.h"

s32 CallCanTarget(struct CardEffectArgs *args, u32 target);
s32 ConditionApprenticeMagician(struct CardEffectArgs *args, u32 target);
s32 ConditionDeckHasMatch(struct CardEffectArgs *args, u32 target);
void RecordSpecialSummon(u32 player, u32 location, u32 defense, u32 face_up, u32 flags);
void QueueAddSpellCounter(u32 location);

/* Summoned, it puts a Spell Counter on a card; destroyed in battle, it Sets a Level 2 or lower Spellcaster from the
   Deck */
enum EffectHandlerStep EffectApprenticeMagician(struct CardEffectArgs *args, u32 target)
{
    s32 player, i;
    u32 location;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (args->event) {
        case 6:
        case 7:
        case 8:
            switch (EffectContext.handler_step) {
                case 128:
                    if (args->player == 1) return EFFECT_HANDLER_STEP_DONE;
                    for (player = 0; player <= 1; player++)
                        for (i = 0; i <= 9; i++) {
                            u32 at = DUEL_FIELD->select.field[player][i];

                            if (at != LOCATION_NONE && CallCanTarget(args, at)) {
                                AskYesOrNoQuestion(str_put_spell_counter_on_the_card);
                                return 127;
                            }
                        }
                    return EFFECT_HANDLER_STEP_DONE;
                case 127:
                    if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_DONE;
                    AskQuestion(str_select_card_to_put_spell_counter_on);
                    return 126;
                case 126:
                    if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER | PICK_FACE_UP_SPELL_TRAP))) {
                        location = DUEL_FIELD->select.picked_location;
                        if (CallCanTarget(args, location)) {
                            QueueActionParams(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD),
                                              (u16)location, 1);
                            QueueAddSpellCounter(location);
                            return EFFECT_HANDLER_STEP_DONE;
                        }
                        PlaySfx(SOUND_ERROR);
                    }
                    return 126;
            }
            return EFFECT_HANDLER_STEP_DONE;
        case 13:
            switch (EffectContext.handler_step) {
                case 128:
                    if (args->player == 1) return EFFECT_HANDLER_STEP_DONE;
                    if (!ConditionApprenticeMagician(args, target)) return EFFECT_HANDLER_STEP_DONE;
                    AskYesOrNoQuestion(str_will_you_set_a_monster_on_the_field);
                    return 127;
                case 127:
                    if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_DONE;
                    if (ConditionDeckHasMatch(args, target)) {
                        AskQuestion(str_select_card_in_the_list_to_set_on_the_fi);
                        return 126;
                    }
                    AskQuestion(str_there_is_no_card_that_can_be_the_target);
                    return 10;
                case 126:
                    FusionSummonDialogue(args->player, 18,
                                         card_number_to_id[LOCATION_CARD(args->location).card], 0);
                    return 125;
                case 125:
                    RecordSpecialSummon(args->player, DuelState.chosen[0].location, 1, 0, 0);
                    return 10;
                case 10:
                    QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
                    return EFFECT_HANDLER_STEP_DONE;
            }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
