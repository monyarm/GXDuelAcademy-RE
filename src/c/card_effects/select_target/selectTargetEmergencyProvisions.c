#include "global.h"
#include "audio_ids.h"
#include "structs/TargetSelect.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

s32 SelectTargetEmergencyProvisions(struct CardEffectArgs *args) {
    s32 i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            EffectContext.select_target_step++;
        case 1:
            for (i = 5; i < 11; i++) {
                if (CanTargetEmergencyProvisions(args, TargetSelect.field[args->player][i])) {
                    AskQuestion(str_select_spell_trap_card_to_send_to_the_gr);
                    EffectContext.select_target_step++;
                    return 0;
                }
            }
            return 1;
        case 2:
            if (PickFieldLocation(PICK_SPELL_TRAP)) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetEmergencyProvisions(args, location)) {
                    MoveCardToGraveyard(args->player, location, args->location);
                    args->target_count++;
                    EffectContext.select_target_step++;
                } else {
                    PlaySfx(SOUND_ERROR);
                }
            }
            return 0;
        case 3:
            for (i = 5; i < 11; i++) {
                if (CanTargetEmergencyProvisions(args, TargetSelect.field[args->player][i])) {
                    AskYesOrNoQuestion(str_will_you_send_another_card_to_the_gravey);
                    EffectContext.select_target_step++;
                    return 0;
                }
            }
            return 1;
        case 4:
            if (!PromptState.answer) return 1;
            EffectContext.select_target_step = 1;
            return 0;
    }
    return 1;
}
