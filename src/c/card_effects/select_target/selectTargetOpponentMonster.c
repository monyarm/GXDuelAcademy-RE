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

s32 SelectTargetOpponentMonster(struct CardEffectArgs *args) {
    if (args->origin == ORIGIN_FACE_UP && args->event == 2) return 1;
    if (args->player) {
        s32 location = PickMonsterToDestroyForAi(args, 1, LOCATION_NONE);
        args->target_count = 0;
        if (location != LOCATION_NONE) SelectEffectTarget(args, location);
        return 1;
    }
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!CountMonsters(OPPONENT(args->player))) return 1;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_CRASS_CLOWN:
                case CARD_GRAVEKEEPERS_GUARD:
                case CARD_GALE_LIZARD:
                case CARD_GOLEM_SENTRY:
                case CARD_GUARDIAN_STATUE:
                    AskQuestion(str_select_opponents_monster_to_return_to_t);
                    break;
                case CARD_DREAM_CLOWN:
                case CARD_BARREL_DRAGON:
                case CARD_KRYUEL:
                case CARD_THOUSAND_KNIVES:
                case CARD_SWARM_OF_SCARABS:
                case CARD_OLD_VINDICTIVE_MAGICIAN:
                case CARD_BLADE_RABBIT:
                case CARD_GEARFRIED_THE_SWORDMASTER:
                    AskQuestion(str_select_opponents_monster_to_destroy);
                    break;
                case CARD_RELINQUISHED:
                case CARD_THOUSAND_EYES_RESTRICT:
                    AskQuestion(str_select_opponents_monster_to_absorb);
                    break;
                default:
                    AskQuestion(str_select_opponents_monster_as_a_target);
                    break;
            }
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_OPPONENT(PICK_MONSTER))) {
                if (SelectEffectTarget(args, DUEL_FIELD->select.picked_location)) return 1;
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
