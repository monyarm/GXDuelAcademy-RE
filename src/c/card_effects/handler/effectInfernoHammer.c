#include "global.h"
#include "structs/TargetSelect.h"
#include "card_ids.h"
#include "audio_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/duel.h"
#include "game/gfx.h"

/* turns a face-up monster of the opponent face-down */
enum EffectHandlerStep EffectInfernoHammer(struct CardEffectArgs *args)
{
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (args->player == 1) return EFFECT_HANDLER_STEP_DONE;
            if (CountCardInZones(CARD_LIGHT_OF_INTERVENTION, LOCATION_NONE, PLAYER_MASK_BOTH,
                                 ZONE_MASK_SPELL_TRAP,
                                 STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_IN_EFFECT, 1))
                return EFFECT_HANDLER_STEP_DONE;
            for (i = 0; i <= 4; i++) {
                u32 location = TargetSelect.field[1 - args->player][i];

                if (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)) &&
                    CanTargetOpponentFaceUp(args, location)) {
                    AskYesOrNoQuestion(str_will_you_switch_your_opponents_face_up);
                    return 127;
                }
            }
            AskQuestion(str_there_is_no_card_that_can_be_the_target);
            return 10;
        case 127:
            if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_DONE;
            AskQuestion(str_select_monster_to_switch_to_face_down_de);
            return 126;
        case 126:
            if (PickFieldLocation(PICK_OPPONENT(PICK_FACE_UP_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;

                if (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)) &&
                    CanTargetOpponentFaceUp(args, location)) {
                    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), location);
                    if (LOCATION_U8_CARD(location).defense_position) FlipFieldCard(args->player, location, 0);
                    else ChangeBattlePosition(args->player, location, 1, 0);
                    return EFFECT_HANDLER_STEP_DONE;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 126;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
