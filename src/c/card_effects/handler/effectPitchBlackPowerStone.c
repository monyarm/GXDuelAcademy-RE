#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/duel.h"

s32 ConditionPitchBlackPowerStone(struct CardEffectArgs *args, u32 target);
u32 CanTargetPitchBlackPowerStone(struct CardEffectArgs *args, u32 target);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void QueueAddSpellCounter(u32 location);
void RemoveSpellCounters(u32 location, u32 count);

/* gets 3 Spell Counters when it is activated; once in each turn of the player one of them can go to another card */
enum EffectHandlerStep EffectPitchBlackPowerStone(struct CardEffectArgs *args, u32 target)
{
    s32 player, i;
    u32 location;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (!TestCardFlagAt(args->location, CARD_FLAG_ACTIVATED)) {
                QueueActionParams(ACTION_SET_SPELL_COUNTERS, args->location, 3);
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->location,
                                  CARD_FLAG_ACTIVATED);
                return 127;
            }
            return EFFECT_HANDLER_STEP_100;
        case 127:
            if (DUEL_FIELD->select.turn_player != args->player) return EFFECT_HANDLER_STEP_DONE;
            if (!ConditionPitchBlackPowerStone(args, target)) return EFFECT_HANDLER_STEP_DONE;
            for (player = 0; player <= 1; player++)
                for (i = 0; i <= 9; i++)
                    if (CanTargetPitchBlackPowerStone(args, DUEL_FIELD->select.field[player][i])) {
                        AskYesOrNoQuestion(str_put_spell_counter_on_the_card);
                        return 120;
                    }
            return EFFECT_HANDLER_STEP_DONE;
        case 120:
            if (PromptState.answer == 0) return 10;
            AskQuestion(str_select_card_to_put_spell_counter_on);
            return 99;
        case EFFECT_HANDLER_STEP_100:
            if (!ConditionPitchBlackPowerStone(args, target)) return EFFECT_HANDLER_STEP_DONE;
            for (player = 0; player <= 1; player++)
                for (i = 0; i <= 9; i++)
                    if (CanTargetPitchBlackPowerStone(args, DUEL_FIELD->select.field[player][i])) {
                        AskQuestion(str_select_card_to_put_spell_counter_on);
                        return 99;
                    }
            return EFFECT_HANDLER_STEP_DONE;
        case 99:
            if (PickFieldLocation(PICK_BOTH(PICK_FIELD))) {
                location = DUEL_FIELD->select.picked_location;
                if (CanTargetPitchBlackPowerStone(args, location)) {
                    QueueActionParams(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD),
                                      (u16)location, 1);
                    QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->location,
                                      CARD_FLAG_ONCE_PER_TURN_EFFECT);
                    QueueAddSpellCounter(location);
                    RemoveSpellCounters(args->location, 1);
                    return EFFECT_HANDLER_STEP_DONE;
                }
            }
            return 99;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
