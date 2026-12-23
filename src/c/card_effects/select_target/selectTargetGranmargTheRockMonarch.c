#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 SelectTargetGranmargTheRockMonarch(struct CardEffectArgs *args) {
    s32 player, i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (args->player) {
                for (player = 0; player < 2; player++) {
                    for (i = 0; i < 11; i++) {
                        u32 location = DUEL_FIELD->select.field[player][i];
                        if (location != LOCATION_NONE && CanTargetGranmargTheRockMonarch(args, location) &&
                            SelectEffectTarget(args, location))
                            return 1;
                    }
                }
                return 1;
            }
            AskQuestion(str_select_card_on_the_field_to_destroy);
            EffectContext.select_target_step++;
            break;
        default:
            if (PickFieldLocation(PICK_BOTH(PICK_FACE_DOWN_MONSTER | PICK_FACE_DOWN_SPELL_TRAP))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetGranmargTheRockMonarch(args, location) && SelectEffectTarget(args, location)) {
                    PlaySfx(SOUND_CONFIRM);
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
