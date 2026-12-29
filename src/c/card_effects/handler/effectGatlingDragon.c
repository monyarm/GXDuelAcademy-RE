#include "global.h"
#include "structs/TargetSelect.h"
#include "audio_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/duel.h"
#include "game/gfx.h"

s32 SelectEffectTarget(struct CardEffectArgs *args, u32 target);
void SetTargetSelectRequest(u32 player, enum TargetRequest request, u32 arg, u32 arg2);
s32 CountCardInZones(enum CardId card, u32 except, u32 players, enum ZoneMask zones,
                     enum CardStateMask states, u32 first_only);
s32 PickMonsterToDestroyForAi(struct CardEffectArgs *args, u32 only_player, u32 source);
void QueueUseOncePerTurnEffect(u32 location);

/* tosses 3 coins and destroys as many monsters as came up heads */
enum EffectHandlerStep EffectGatlingDragon(struct CardEffectArgs *args)
{
    s32 location;
    s32 player, i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            QueueUseOncePerTurnEffect(args->location);
            SetTargetSelectRequest(args->player, REQUEST_THREE_COINS, 0, 0);
            return 127;
        case 127:
            if (DUEL_FIELD->select.answers[0] == 0) return EFFECT_HANDLER_STEP_DONE;
            EffectContext.handler_counter = DUEL_FIELD->select.answers[0];
            EffectContext.handler_step--;
        case 126:
            if (EffectContext.handler_counter == 0) return EFFECT_HANDLER_STEP_DONE;
            if (CountCardInZones(0, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER,
                                 STATE_FACE_DOWN | STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0) == 0)
                return EFFECT_HANDLER_STEP_DONE;
            if (args->player == 1) {
                location = PickMonsterToDestroyForAi(args, 1, args->location);
                if (location != LOCATION_NONE && SelectEffectTarget(args, location)) {
                    DestroyCard(args->player, location, args->location);
                    if (--EffectContext.handler_counter == 0) return EFFECT_HANDLER_STEP_DONE;
                    return 126;
                }
                location = PickMonsterToDestroyForAi(args, 0, args->location);
                if (location != LOCATION_NONE && SelectEffectTarget(args, location)) {
                    DestroyCard(args->player, location, args->location);
                    if (--EffectContext.handler_counter == 0) return EFFECT_HANDLER_STEP_DONE;
                    return 126;
                }
                for (player = 0; player <= 1; player++)
                    for (i = 0; i <= 4; i++) {
                        location = TargetSelect.field[player][i];
                        if (location != LOCATION_NONE && SelectEffectTarget(args, location)) {
                            DestroyCard(args->player, location, args->location);
                            if (--EffectContext.handler_counter == 0) return EFFECT_HANDLER_STEP_DONE;
                            return 126;
                        }
                    }
                return EFFECT_HANDLER_STEP_DONE;
            }
            AskQuestion(str_select_monster_to_destroy);
            return 125;
        case 125:
            if (PickFieldLocation(PICK_BOTH(PICK_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (SelectEffectTarget(args, location)) {
                    DestroyCard(args->player, location, args->location);
                    if (--EffectContext.handler_counter == 0) return EFFECT_HANDLER_STEP_DONE;
                    return 126;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 125;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
