#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

s32 SelectTargetCopycat(struct CardEffectArgs *args) {
    if (args->player) {
        s32 location = PickMonsterToDestroyForAi(args, 1, -1);
        args->target_count = 0;
        if (location != LOCATION_NONE) SelectEffectTarget(args, location);
        return 1;
    }
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!CountMonsters(OPPONENT(args->player))) return 1;
            AskQuestion(str_select_opponents_monster_to_switch_atk);
            EffectContext.select_target_step++;
            break;
        default:
            if (PickFieldLocation(PICK_OPPONENT(PICK_FACE_UP_MONSTER))) {
                if (SelectEffectTarget(args, DUEL_FIELD->select.picked_location)) return 1;
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
