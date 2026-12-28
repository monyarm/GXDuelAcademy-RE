#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

u16 CanTargetFaceUpMonster(struct CardEffectArgs *args, u16 target);
u16 CanTargetOverpoweringEye(struct CardEffectArgs *args, u16 target);

s32 SelectTargetFaceUpMonster(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (args->player) {
                s32 location = FindAiEffectTarget(args, 1, -1);
                args->target_count = 0;
                if (location != LOCATION_NONE) SelectEffectTarget(args, location);
                return 1;
            }
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_RUSH_RECKLESSLY:
                case CARD_REINFORCEMENTS:
                case CARD_DEAL_OF_PHANTOM:
                case CARD_RISING_ENERGY:
                    AskQuestion(str_select_monster_to_increase_atk);
                    break;
                case CARD_CASTLE_WALLS:
                case CARD_THE_RELIABLE_GUARDIAN:
                    AskQuestion(str_select_monster_to_increase_def);
                    break;
                case CARD_SNAKE_FANG:
                    AskQuestion(str_select_monster_to_decrease_def);
                    break;
                case CARD_RYU_KISHIN_CLOWN:
                    AskQuestion(str_select_monster_to_change_position);
                    break;
                default:
                    AskQuestion(str_select_1_monster_as_a_target);
                    break;
            }
            EffectContext.select_target_step++;
            return 0;
        default:
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_ORD_5859:
                    if (PickEffectTarget(args, PICK_FACE_UP_MONSTER, 0, CanTargetFaceUpMonster)) return 1;
                    return 0;
                case CARD_OVERPOWERING_EYE:
                    if (PickEffectTarget(args, PICK_FACE_UP_MONSTER, 0, CanTargetOverpoweringEye)) return 1;
                    return 0;
                default:
                    if (PickEffectTarget(args, PICK_BOTH(PICK_FACE_UP_MONSTER), 0, NULL)) return 1;
                    return 0;
            }
            break;
    }
    return 0;
}
