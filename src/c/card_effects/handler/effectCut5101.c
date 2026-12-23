#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
s32 EffectCut5101(struct CardEffectArgs *args, u32 target) {
    s32 i;
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!ConditionCut5101(args, target)) break;
                AskQuestion(str_select_monster_card_in_your_hand);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                if (PickFieldLocation(PICK_HAND)) PlaySfx(3);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_126:
                AskQuestion(str_select_1_spell_trap_card_in_your_hand);
                return EFFECT_HANDLER_STEP_125;
            case EFFECT_HANDLER_STEP_125:
                if (PickFieldLocation(PICK_HAND)) PlaySfx(3);
                return EFFECT_HANDLER_STEP_125;
            case EFFECT_HANDLER_STEP_124:
                AskQuestion(str_select_another_spell_trap_card_in_your_h);
                return EFFECT_HANDLER_STEP_123;
            case EFFECT_HANDLER_STEP_123:
                if (PickFieldLocation(PICK_HAND)) PlaySfx(3);
                return EFFECT_HANDLER_STEP_123;
            case EFFECT_HANDLER_STEP_122:
                do {
                    i = Random() % 3;
                } while (i == EffectContext.unk_7C7[1]);
                EffectContext.unk_7C7[1] = i;
                if (EffectContext.unk_7C7[0]) {
                    EffectContext.unk_7C7[0]--;
                    QueueActionParams(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS), 15,
                                      args->targets[EffectContext.unk_7C7[1]]);
                    return EFFECT_HANDLER_STEP_122;
                }
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->player,
                                  args->targets[EffectContext.unk_7C7[1]] << 8 | 15);
                return EFFECT_HANDLER_STEP_121;
            case EFFECT_HANDLER_STEP_121:
                for (i = 0; i <= 2; i++) {
                    if (i != EffectContext.unk_7C7[1]) F_080195A8(args->player, args->targets[i], 0, 0);
                }
                return EFFECT_HANDLER_STEP_120;
            case EFFECT_HANDLER_STEP_120:
                return 119;
        }
    }
    return 0;
}
