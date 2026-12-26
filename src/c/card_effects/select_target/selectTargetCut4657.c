#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

/* used only by cut card 4657 (Kunai with Chain); names from the Konami card id (YGOPRODeck) */
s32 SelectTargetCut4657(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!CountMonstersInState(args->player, 1, 0)) return 1;
            AskQuestion(str_select_your_monster_to_equip);
            EffectContext.select_target_step++;
            return 0;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            }
            if (PickFieldLocation(PICK_FACE_UP_MONSTER) &&
                SelectEffectTarget(args, DUEL_FIELD->select.picked_location))
                return 1;
            break;
    }
    return 0;
}
