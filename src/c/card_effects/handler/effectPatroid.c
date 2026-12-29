#include "global.h"
#include "audio_ids.h"
#include "structs/TargetSelect.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
u16 CanTargetPatroid(struct CardEffectArgs *args, u32 location);
enum EffectHandlerStep EffectPatroid(struct CardEffectArgs *args)
{
    char text[256];
    s32 i;
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                QueueUseOncePerTurnEffect(args->location);
                for (i = 0; i <= 10; i++) {
                    u8 location = TargetSelect.field[OPPONENT(args->player)][i];
                    if (location != LOCATION_NONE && CanTargetPatroid(args, location)) {
                        AskQuestion(str_select_face_down_card_on_your_opponents);
                        return EFFECT_HANDLER_STEP_127;
                    }
                }
                AskQuestion(str_there_is_no_card_that_can_be_the_target);
                return 1;
            case EFFECT_HANDLER_STEP_127:
                if (PickFieldLocation(PICK_OPPONENT(PICK_FACE_DOWN_MONSTER | PICK_FACE_DOWN_SPELL_TRAP))) {
                    u32 location = DUEL_FIELD->select.picked_location;
                    if (CanTargetPatroid(args, (u8)location)) {
                        QueueActionParams(PLAYER_ACTION(args->player, ACTION_FLIP_CARD), (u8)location, 0);
                        args->targets[0] = location;
                        return EFFECT_HANDLER_STEP_126;
                    }
                    PlaySfx(SOUND_ERROR);
                }
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_126:
                ReplaceStringInTemplate2(text, str_you_will_see_the_details_of_the_card_5_s_2,
                                         GetCardNameFromOrdId(LOCATION_CARD(args->targets[0]).card));
                AskQuestion(text);
                return EFFECT_HANDLER_STEP_125;
            case EFFECT_HANDLER_STEP_125:
                ShowCardDetailsAt(args->targets[0]);
                return EFFECT_HANDLER_STEP_124;
            case EFFECT_HANDLER_STEP_124:
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_FLIP_CARD), args->targets[0], 0);
                return EFFECT_HANDLER_STEP_10;
        }
    }
    return 0;
}
