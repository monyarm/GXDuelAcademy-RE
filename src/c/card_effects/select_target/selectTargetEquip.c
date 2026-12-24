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

s32 SelectTargetEquip(struct CardEffectArgs *args) {
    s32 i;
    u32 number; /* never set: the original looks up a stray card here */
    switch (args->origin) {
        case ORIGIN_HAND:
        case ORIGIN_SET:
            if (IsUnionMonster(LOCATION_CARD(args->location).card)) return 1;
            break;
        case ORIGIN_FACE_UP:
            if (IsUnionMonster(LOCATION_CARD(args->location).card)) return 1;
            break;
        case ORIGIN_GRAVEYARD:
            return 1;
        case ORIGIN_MONSTER:
            if (!IsUnionMonster(LOCATION_CARD(args->location).card)) return 1;
            break;
    }
    if (args->player) {
        args->target_count = 0;
        for (i = 0; i < 5; i++) {
            u32 location = DUEL_FIELD->select.field[1][i];
            if (location != LOCATION_NONE && CallCanTarget(args, location)) {
                switch (card_number_to_id[number]) {
                    case CARD_MAHA_VAILO:
                        if (SelectEffectTarget(args, location)) return 1;
                        break;
                }
            }
        }
        for (i = 0; i < 5; i++) {
            u32 location = DUEL_FIELD->select.field[1][i];
            if (location != LOCATION_NONE && CallCanTarget(args, location) &&
                SelectEffectTarget(args, location))
                return 1;
        }
        for (i = 0; i < 5; i++) {
            u32 location = DUEL_FIELD->select.field[0][i];
            if (location != LOCATION_NONE && CallCanTarget(args, location) &&
                SelectEffectTarget(args, location))
                return 1;
        }
        return 1;
    }
    switch (EffectContext.select_target_step) {
        case 0:
            AskQuestion(str_select_monster_to_equip);
            args->target_count = 0;
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if ((u16)CallCanTarget(args, location) && SelectEffectTarget(args, location)) return 1;
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
