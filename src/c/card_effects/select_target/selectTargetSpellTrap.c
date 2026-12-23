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

s32 SelectTargetSpellTrap(struct CardEffectArgs *args) {
    s32 i;
    if (args->player) {
        args->target_count = 0;
        for (i = 5; i < 10; i++) {
            u32 location = DUEL_FIELD->select.field[0][i];
            if (location != LOCATION_NONE) {
                switch (card_number_to_id[LOCATION_CARD(location).card]) {
                    case CARD_SWORDS_OF_REVEALING_LIGHT:
                    case CARD_FAIRY_BOX:
                    case CARD_NIGHTMARES_STEELCAGE:
                    case CARD_BURNING_LAND:
                    case CARD_DESTINY_BOARD:
                    case CARD_BLIND_DESTRUCTION:
                    case CARD_THE_FIRST_SARCOPHAGUS:
                    case CARD_PYRAMID_OF_LIGHT:
                        if (SelectEffectTarget(args, location)) return 1;
                        break;
                }
            }
        }
        for (i = 5; i < 11; i++) {
            u32 location = DUEL_FIELD->select.field[0][i];
            if (location != LOCATION_NONE && SelectEffectTarget(args, location)) return 1;
        }
        for (i = 5; i < 11; i++) {
            u32 location = DUEL_FIELD->select.field[1][i];
            if (location != LOCATION_NONE && SelectEffectTarget(args, location)) return 1;
        }
        return 1;
    }
    switch (EffectContext.select_target_step) {
        case 0:
            AskQuestion(str_select_spell_trap_card_to_destroy);
            args->target_count = 0;
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_BOTH(PICK_FIELD))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CallCanTarget(args, location) && SelectEffectTarget(args, location)) return 1;
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
