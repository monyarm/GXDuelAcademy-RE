#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetFieldMonster(struct CardEffectArgs *args) {
    s32 player, i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            for (player = 0; player < 2; player++) {
                for (i = 0; i < 5; i++) {
                    u32 location = DUEL_FIELD->select.field[player][i];
                    if (location != LOCATION_NONE && CallCanTarget(args, location)) {
                        if (args->player) {
                            s32 pick = PickMonsterToDestroyForAi(args, 1, args->location);
                            if (pick != LOCATION_NONE && SelectEffectTarget(args, pick)) return 1;
                            pick = PickMonsterToDestroyForAi(args, 0, args->location);
                            if (pick != LOCATION_NONE && SelectEffectTarget(args, pick)) return 1;
                            SelectEffectTarget(args, location);
                            return 1;
                        }
                        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                            case CARD_EXILED_FORCE:
                            case CARD_SHIELD_CRASH:
                            case CARD_TRIBUTE_TO_THE_DOOMED:
                            case CARD_MAN_EATER_BUG:
                            case CARD_MICHIZURE:
                            case CARD_NEWDORIA:
                            case CARD_MAGICAL_MARIONETTE:
                            case CARD_WHITE_NINJA:
                            case CARD_ELEMENTAL_HERO_THUNDER_GIANT:
                                AskQuestion(str_select_monster_to_destroy);
                                break;
                            case CARD_KAISER_GLIDER:
                            case CARD_HANE_HANE:
                            case CARD_COMPULSORY_EVACUATION_DEVICE:
                                AskQuestion(str_select_monster_to_return_to_the_hand);
                                break;
                            default:
                                AskQuestion(str_select_1_monster_as_a_target);
                                break;
                        }
                        EffectContext.select_target_step++;
                        return 0;
                    }
                }
            }
            return 1;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_BOTH(PICK_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CallCanTarget(args, location) && SelectEffectTarget(args, location)) return 1;
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
