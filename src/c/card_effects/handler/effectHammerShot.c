#include "global.h"
#include "audio_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/duel.h"
#include "game/gfx.h"

/* destroys the face-up Attack Position monster with the highest ATK; the player picks among equal ones */
enum EffectHandlerStep EffectHammerShot(struct CardEffectArgs *args)
{
    char text[256];
    s32 highest;
    s32 count, atk;
    s32 player, i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            highest = -1;
            count = 0;
            atk = 0;
            for (player = 0; player <= 1; player++) {
                for (i = 0; i <= 4; i++) {
                    u32 location = DUEL_FIELD->select.field[player][i];

                    if (CanTargetFaceUpMonster(args, location)) {
                        s32 card_atk = LOCATION_U8_CARD(location).atk;

                        if (card_atk == atk) count++;
                        if (card_atk > atk) {
                            atk = card_atk;
                            highest = location;
                            count = 1;
                        }
                    }
                }
            }
            if (count == 0) return EFFECT_HANDLER_STEP_DONE;
            if (count != 1) {
                ReplaceNumberInTemplate(text, str_there_are_several_face_up_attack_positio, atk);
                AskQuestion(text);
                EffectContext.handler_value = atk;
                return 120;
            }
            DestroyCard(args->player, highest, args->location);
            return EFFECT_HANDLER_STEP_DONE;
        case 120:
            if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER | PICK_FACE_DOWN))) {
                u32 location = DUEL_FIELD->select.picked_location;

                if (CanTargetFaceUpMonster(args, location) &&
                    LOCATION_U8_CARD(location).atk == EffectContext.handler_value) {
                    DestroyCard(args->player, location, args->location);
                    return EFFECT_HANDLER_STEP_DONE;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 120;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
