#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

// name: low confidence, shared by #5152; Assault on GHQ
s32 SelectTargetAssaultOnGhq(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_ORD_5132:
                    AskQuestion(str_select_1_of_your_monsters_to_remove);
                    break;
                case CARD_ORD_5152:
                    AskQuestion(str_select_1_of_your_monsters_to_recover);
                    break;
                case CARD_ASSAULT_ON_GHQ:
                    AskQuestion(str_select_monster_to_destroy);
                    break;
            }
            EffectContext.select_target_step++;
            break;
        case 1:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                break;
            }
            if (PickFieldLocation(PICK_MONSTER) &&
                SelectEffectTarget(args, DUEL_FIELD->select.picked_location))
                return 1;
            break;
    }
    return 0;
}
