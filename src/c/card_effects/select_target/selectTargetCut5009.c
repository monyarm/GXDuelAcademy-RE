#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

/* used only by cut card 5009 (Riryoku); names from the Konami card id (YGOPRODeck) */
s32 SelectTargetCut5009(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!ConditionCut5009(args, 0)) return 1;
            AskQuestion(str_select_monster_to_halve_its_atk);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
                SelectEffectTarget(args, DUEL_FIELD->select.picked_location);
                EffectContext.select_target_step++;
            }
            return 0;
        case 2:
            AskQuestion(str_select_monster_to_increase_atk);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            }
            if (!PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) return 0;
            {
                u32 location = DUEL_FIELD->select.picked_location;
                if (args->targets[0] == location) {
                    PlaySfx(SOUND_ERROR);
                    return 0;
                }
                SelectEffectTarget(args, location);
            }
            return 1;
    }
    return 1;
}
