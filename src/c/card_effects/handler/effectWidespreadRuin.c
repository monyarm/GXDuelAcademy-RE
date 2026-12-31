#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "strings/system_string.h"
#include "audio_ids.h"

void AskQuestion(const char *text);
void DestroyCard(u32 player, u32 location, u16 by);
void QueueActionParams(Action16 action, u16 a, u16 b);
void ReplaceNumberInTemplate(char *out, const char *template, u32 number);

static inline void QueueCardAction(enum Action action, u32 location, u32 value) {
    QueueActionParams(action, location, value);
}

/* destroys the opponent's face-up Attack Position monster with the highest ATK; asks which if several have it */
s32 EffectWidespreadRuin(struct CardEffectArgs *args) {
    char text[256];
    s32 highest;
    s32 count;
    s32 i;
    u8 strongest;

    if (args->negated) return 0;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            highest = -1;
            strongest = LOCATION_NONE;
            count = 0;
            for (i = 0; i < 5; i++) {
                u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];

                if (location != LOCATION_NONE) {
                    s32 atk = LOCATION_U8_CARD(location).atk;

                    if (atk == highest) count++;
                    if (atk > highest) {
                        highest = atk;
                        strongest = location;
                        count = 1;
                    }
                }
            }
            if (strongest == LOCATION_NONE) return 0;
            if (count == 1 || args->player) {
                DestroyCard(args->player, strongest, args->location);
                return 0;
            }
            ReplaceNumberInTemplate(text, str_there_are_several_face_up_attack_positio, highest);
            AskQuestion(text);
            EffectContext.handler_value = highest;
            EffectContext.handler_step = EFFECT_HANDLER_STEP_120;
            return EFFECT_HANDLER_STEP_120;
        case EFFECT_HANDLER_STEP_120:
            if (PickFieldLocation(PICK_MONSTER << (OPPONENT(args->player) * 16))) {
                u8 location = DUEL_FIELD->select.picked_location;
                u32 player = LOCATION_U8_CARD(location).zone >> 7;
                u32 zone = PLACE_ZONE(LOCATION_U8_CARD(location).zone);
                u32 face_up = LOCATION_U8_CARD(location).face_up;
                u32 defense_position = LOCATION_U8_CARD(location).defense_position;

                if (player == OPPONENT(args->player) && zone == ZONE_MONSTER && face_up &&
                    !defense_position && LOCATION_U8_CARD(location).atk == EffectContext.handler_value) {
                    QueueCardAction(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), location, 1);
                    DestroyCard(args->player, location, args->location);
                    return 0;
                }
                PlaySfx(SOUND_ERROR);
            }
            return EFFECT_HANDLER_STEP_120;
    }
    return 0;
}
