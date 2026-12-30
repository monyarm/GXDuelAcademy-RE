#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 CanTargetOpponentFaceUp(struct CardEffectArgs *args, u32 target);
s32 PickFieldLocation(enum PickMask mask);
void AskQuestion(const char *text);
void DestroyCard(u32 player, u32 location, u32 by);
void ReplaceNumberInTemplate(char *out, const char *template, s32 number);

/* destroys the opponent's face-up monster with the lowest ATK (Fissure) or the highest DEF (Smashing Ground); the
   player chooses among equal ones */
enum EffectHandlerStep EffectDestroyOpponentMonsterByStat(struct CardEffectArgs *args)
{
    char text[256];
    s32 best, found, count, i, value;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            found = -1;
            count = 0;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_FISSURE:
                    best = 99999;
                    break;
                case CARD_SMASHING_GROUND:
                    best = 0;
                    break;
            }
            for (i = 0; i < 5; i++) {
                s32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];

                if (location == LOCATION_NONE || !CanTargetOpponentFaceUp(args, location)) continue;
                switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                    case CARD_FISSURE:
                        value = LOCATION_CARD(location).atk;
                        break;
                    case CARD_SMASHING_GROUND:
                        value = LOCATION_CARD(location).def;
                        break;
                }
                if (value == best) count++;
                switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                    case CARD_FISSURE:
                        if (value < best) {
                            best = value;
                            found = location;
                            count = 1;
                        }
                        break;
                    case CARD_SMASHING_GROUND:
                        if (value > best) {
                            best = value;
                            found = location;
                            count = 1;
                        }
                        break;
                }
            }
            switch (count) {
                case 0:
                    return EFFECT_HANDLER_STEP_DONE;
                case 1:
                    DestroyCard(args->player, found, args->location);
                    return EFFECT_HANDLER_STEP_DONE;
            }
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_FISSURE:
                    ReplaceNumberInTemplate(text, str_there_are_several_face_up_monsters_with, best);
                    break;
                case CARD_SMASHING_GROUND:
                    ReplaceNumberInTemplate(text, str_there_are_several_face_up_monsters_with_2, best);
                    break;
            }
            AskQuestion(text);
            EffectContext.handler_value = best;
            return EFFECT_HANDLER_STEP_120;
        case EFFECT_HANDLER_STEP_120:
            if (PickFieldLocation(PICK_MONSTER << OPPONENT(args->player) * 16)) {
                s32 location = DUEL_FIELD->select.picked_location;

                if (CanTargetOpponentFaceUp(args, location)) {
                    s32 is_best = 0;

                    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                        case CARD_FISSURE:
                            if (LOCATION_CARD(location).atk == EffectContext.handler_value) is_best = 1;
                            break;
                        case CARD_SMASHING_GROUND:
                            if (LOCATION_CARD(location).def == EffectContext.handler_value) is_best = 1;
                            break;
                    }
                    if (is_best) {
                        DestroyCard(args->player, location, args->location);
                        return EFFECT_HANDLER_STEP_DONE;
                    }
                }
                PlaySfx(SOUND_ERROR);
            }
            return EFFECT_HANDLER_STEP_120;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
