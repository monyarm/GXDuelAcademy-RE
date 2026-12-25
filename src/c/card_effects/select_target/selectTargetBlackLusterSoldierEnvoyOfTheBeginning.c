#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetBlackLusterSoldierEnvoyOfTheBeginning(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_1_monster_on_the_field_to_remove);
            EffectContext.select_target_step++;
            break;
        case 1:
            if (PickFieldLocation(PICK_BOTH(PICK_MONSTER))) {
                if (SelectEffectTarget(args, DUEL_FIELD->select.picked_location)) {
                    QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->location,
                                      CARD_FLAG_NO_ATTACK_THIS_TURN);
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            if (SysState.keys_pressed & KEY_B) EffectContext.select_target_step = 0;
            break;
    }
    return 0;
}
