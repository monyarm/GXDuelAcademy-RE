#include "global.h"
#include "structs/Duelist.h"
#include "audio_ids.h"
#include "game/action.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 PickFieldLocation(enum PickMask mask);
void AskQuestion(const char *text);
void DestroyCard(s32 player, s32 location, u16 by);
void ReplaceNumberInTemplate(char *out, const char *template, s32 number);

static inline void DestroyTarget(s32 player, u8 location, u8 by) {
    DestroyCard(player, location, by);
}

/* at the end of the opponent's turn it destroys the face-up monster with the highest ATK, which the player chooses among
   equal ones (args->targets); in the player's Standby Phase it destroys itself if they hold four cards or less */
enum EffectHandlerStep EffectBottomlessShiftingSand(struct CardEffectArgs *args)
{
    char text[256];
    s32 i, k;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (args->origin == ORIGIN_FACE_UP && args->event == END_PHASE &&
        LOCATION_PLAYER(LOCATION_CARD(args->location).zone) != DUEL_FIELD->select.turn_player &&
        LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_SPELL_TRAP) {
        s32 best = -1;

        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                args->target_count = 0;
                args->targets[0] = LOCATION_NONE;
                for (i = 0; i < 2; i++) {
                    for (k = 0; k < 5; k++) {
                        u32 location = DUEL_FIELD->select.field[i][k];
                        s32 atk;

                        if (location == LOCATION_NONE || !LOCATION_U8_CARD(location).face_up ||
                            LOCATION_SLOT(LOCATION_U8_CARD(location).zone) != ZONE_MONSTER)
                            continue;
                        atk = LOCATION_U8_CARD(location).atk;
                        if (best < atk) {
                            args->target_count = 1;
                            args->targets[0] = location;
                            best = atk;
                        } else if (best == atk) {
                            args->targets[args->target_count] = location;
                            args->target_count++;
                        }
                    }
                }
                switch (args->target_count) {
                    case 0:
                        return EFFECT_HANDLER_STEP_DONE;
                    case 1:
                        QueueActionParam(ACTION_REFRESH_SELECTED_CARD, args->targets[0]);
                        DestroyCard(args->player, args->targets[0], args->location);
                        return EFFECT_HANDLER_STEP_DONE;
                }
                if (args->target_count > 1u) {
                    if (args->player == 1) {
                        QueueActionParam(ACTION_REFRESH_SELECTED_CARD, args->targets[0]);
                        DestroyCard(args->player, args->targets[0], args->location);
                        return EFFECT_HANDLER_STEP_DONE;
                    }
                    ReplaceNumberInTemplate(text, str_there_are_several_face_up_monsters_with,
                                            LOCATION_CARD(args->targets[0]).atk);
                    AskQuestion(text);
                    return EFFECT_HANDLER_STEP_127;
                }
                return EFFECT_HANDLER_STEP_DONE;
            case EFFECT_HANDLER_STEP_127:
                for (i = 0; i < args->target_count; i++)
                    QueueActionParams(ACTION_HIGHLIGHT_ZONE, args->targets[i], 1);
                return EFFECT_HANDLER_STEP_126;
            case EFFECT_HANDLER_STEP_126:
                if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
                    s32 location = DUEL_FIELD->select.picked_location;

                    if (LOCATION_CARD(location).atk == LOCATION_CARD(args->targets[0]).atk) {
                        for (i = 0; i < args->target_count; i++)
                            QueueActionParams(ACTION_HIGHLIGHT_ZONE, args->targets[i], 0);
                        QueueActionParam(ACTION_REFRESH_SELECTED_CARD, location);
                        DestroyCard(args->player, location, args->location);
                        return EFFECT_HANDLER_STEP_DONE;
                    }
                    PlaySfx(SOUND_ERROR);
                }
                return EFFECT_HANDLER_STEP_126;
        }
    }
    if (args->origin == ORIGIN_FACE_UP && args->event == STANDBY_PHASE &&
        LOCATION_PLAYER(LOCATION_CARD(args->location).zone) == DUEL_FIELD->select.turn_player &&
        LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_SPELL_TRAP &&
        Duelist[args->player].hand_count <= 4u) {
        u16 location = args->location;

        DestroyTarget(args->player, location, args->location);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
