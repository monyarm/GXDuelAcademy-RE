#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

u16 CanTargetSpell(struct CardEffectArgs *args, u16 target);

s32 SelectTargetSpell(struct CardEffectArgs *args) {
    s32 player, i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!CountCardInZones(0, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP | ZONE_MASK_FIELD,
                                  15, 0))
                return 1;
            if (args->player) {
                for (player = 0; player < 2; player++) {
                    for (i = 5; i < 11; i++) {
                        u32 location = DUEL_FIELD->select.field[player][i];
                        if (location != LOCATION_NONE && CanTargetSpell(args, location) &&
                            SelectEffectTarget(args, location))
                            return 1;
                    }
                }
                return 1;
            }
            AskQuestion(str_select_spell_card_to_destroy);
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_BOTH(PICK_FIELD))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetSpell(args, location) && SelectEffectTarget(args, location)) return 1;
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
