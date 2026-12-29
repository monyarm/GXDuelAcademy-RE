#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"
#include "game/card.h"
#include "game/duel.h"

/* the AI takes the player's face-up monster with the highest ATK that it survives itself */
#define SELECT_STRONGEST(player)                                                                            \
    highest = -1;                                                                                           \
    for (i = 0; i < 5; i++) {                                                                               \
        u32 location = DUEL_FIELD->select.field[player][i];                                                 \
                                                                                                            \
        if (location != LOCATION_NONE) {                                                                    \
            s32 atk = LOCATION_U8_CARD(location).atk;                                                       \
                                                                                                            \
            if (LOCATION_U8_CARD(location).face_up && highest < atk && Duelist[1].life_points > (u32)atk) { \
                chosen = location;                                                                          \
                highest = atk;                                                                              \
            }                                                                                               \
        }                                                                                                   \
    }                                                                                                       \
    if (chosen != LOCATION_NONE && SelectEffectTarget(args, chosen)) return 1

/* a face-up monster, whose ATK the effect also deals as damage; the AI tries the player's before its own */
s32 SelectTargetDestroyAndDamage(struct CardEffectArgs *args) {
    if (args->player == 1) {
        s32 highest = -1;
        u8 chosen = LOCATION_NONE;
        s32 i, j;

        args->target_count = 0;
        SELECT_STRONGEST(0);
        SELECT_STRONGEST(1);
        for (i = 0; i < 2; i++) {
            for (j = 0; j < 5; j++) {
                u32 location = DUEL_FIELD->select.field[i][j];

                if (location != LOCATION_NONE && LOCATION_U8_CARD(location).face_up &&
                    SelectEffectTarget(args, location))
                    return 1;
            }
        }
        return 1;
    }
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_RING_OF_DESTRUCTION:
                case CARD_OFFERINGS_TO_THE_DOOMED:
                    AskQuestion(str_select_monster_to_destroy);
                    break;
                default:
                    AskQuestion(str_select_1_monster_as_a_target);
                    break;
            }
            EffectContext.select_target_step++;
            return 0;
    }
    if (SysState.keys_pressed & KEY_B) {
        EffectContext.select_target_step = 0;
        return 0;
    }
    if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER)) &&
        SelectEffectTarget(args, DUEL_FIELD->select.picked_location))
        return 1;
    return 0;
}
