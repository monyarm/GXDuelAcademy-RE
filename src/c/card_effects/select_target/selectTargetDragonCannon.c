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
#include "structs/TargetSelect.h"

static inline s32 FieldLocation(s32 player, s32 slot) {
    return DUEL_FIELD->select.field[player][slot];
}

s32 SelectTargetDragonCannon(struct CardEffectArgs *args) {
    s32 i;

    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (args->player) {
                switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                    case CARD_XY_DRAGON_CANNON:
                    case CARD_XZ_TANK_CANNON:
                        for (i = 5; i < 11; i++) {
                            s32 location = FieldLocation(0, i);
                            if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)) &&
                                CallCanTarget(args, location) && SelectEffectTarget(args, location))
                                return 1;
                        }
                        return 1;
                    case CARD_XYZ_DRAGON_CANNON:
                    case CARD_BLOWBACK_DRAGON:
                        for (i = 0; i < 11; i++) {
                            s32 location = FieldLocation(0, i);
                            if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)) &&
                                CallCanTarget(args, location) && SelectEffectTarget(args, location))
                                return 1;
                        }
                        return 1;
                    case CARD_YZ_TANK_DRAGON:
                        for (i = 0; i < 5; i++) {
                            s32 location = FieldLocation(0, i);
                            if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)) &&
                                CallCanTarget(args, location) && SelectEffectTarget(args, location))
                                return 1;
                        }
                        return 1;
                }
                return 1;
            }
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_XY_DRAGON_CANNON:
                case CARD_XZ_TANK_CANNON:
                    AskQuestion(str_select_opponents_spell_trap_card_to_des);
                    break;
                case CARD_XYZ_DRAGON_CANNON:
                case CARD_BLOWBACK_DRAGON:
                    AskQuestion(str_select_opponents_card_to_destroy);
                    break;
                case CARD_YZ_TANK_DRAGON:
                    AskQuestion(str_select_monster_to_destroy);
                    break;
                default:
                    return 1;
            }
            EffectContext.select_target_step++;
            return 0;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            }
            {
                s32 mask;
                switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                    case CARD_XY_DRAGON_CANNON:
                        mask = PICK_FACE_UP_SPELL_TRAP;
                        break;
                    case CARD_XYZ_DRAGON_CANNON:
                    case CARD_BLOWBACK_DRAGON:
                        mask = PICK_FIELD;
                        break;
                    case CARD_XZ_TANK_CANNON:
                        mask = PICK_FACE_DOWN_SPELL_TRAP;
                        break;
                    case CARD_YZ_TANK_DRAGON:
                        mask = PICK_ATTACK | PICK_DEFENSE | PICK_FACE_DOWN;
                        break;
                }
                if (PickFieldLocation(PICK_OPPONENT(mask))) {
                    s32 location = DUEL_FIELD->select.picked_location;
                    if (CallCanTarget(args, location) && SelectEffectTarget(args, location)) return 1;
                    PlaySfx(SOUND_ERROR);
                }
            }
            return 0;
    }
}
