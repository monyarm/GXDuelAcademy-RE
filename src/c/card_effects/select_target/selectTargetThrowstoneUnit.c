#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);
void AddEffectTargetU16(struct CardEffectArgs *args, s32 value);
void ReplaceStringInTemplate2(char *out, const char *template, const char *text);
void TributeCard(u32 player, u32 location, u32 source);

s32 SelectTargetThrowstoneUnit(struct CardEffectArgs *args) {
    char text[256];
    s32 player, k;

    switch (EffectContext.select_target_step) {
        case 0: {
            s32 i;
            args->target_count = 0;
#if !REGION_JP
            for (i = 0; i < 5; i++) {
                s32 location = DUEL_FIELD->select.field[args->player][i];
                if (location != LOCATION_NONE && LOCATION_CARD(location).race == TYPE_WARRIOR &&
                    (u16)CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location)) {
                    for (player = 0; player < 2; player++)
                        for (k = 0; k < 5; k++) {
                            u32 other = DUEL_FIELD->select.field[player][k];
                            if (other != LOCATION_NONE && other != location &&
                                LOCATION_SLOT(LOCATION_CARD(other).zone) == ZONE_MONSTER &&
                                LOCATION_CARD(other).face_up &&
                                (u32)LOCATION_CARD(other).def <= LOCATION_CARD(args->location).atk) {
                                ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_offer,
                                                         type_name_warrior);
                                AskQuestion(text);
                                EffectContext.select_target_step++;
                                return 0;
                            }
                        }
                }
            }
            return 1;
#else
            ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_offer, type_name_warrior);
            AskQuestion(text);
            EffectContext.select_target_step++;
            return 0;
#endif
        }
        case 1:
            if (PickFieldLocation(PICK_MONSTER)) {
                s32 location = DUEL_FIELD->select.picked_location;
                if (location != LOCATION_NONE && LOCATION_CARD(location).race == TYPE_WARRIOR &&
                    (u16)CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location)) {
                    for (player = 0; player < 2; player++)
                        for (k = 0; k < 5; k++) {
                            u32 other = DUEL_FIELD->select.field[player][k];
                            if (other != LOCATION_NONE && other != location &&
                                LOCATION_SLOT(LOCATION_CARD(other).zone) == ZONE_MONSTER &&
                                LOCATION_CARD(other).face_up &&
                                (u32)LOCATION_CARD(other).def <= LOCATION_CARD(args->location).atk) {
                                AddEffectTargetU16(args, LOCATION_CARD(location).atk);
                                SelectEffectTarget(args, location);
                                TributeCard(args->player, location, LOCATION_CARD(args->location).card);
                                EffectContext.select_target_step++;
                                return 0;
                            }
                        }
                }
                goto error;
            }
            break;
        case 2:
#if REGION_JP
            AskQuestion(str_select_monster_to_destroy);
            EffectContext.select_target_step++;
            return 0;
#else
        {
            for (player = 0; player < 2; player++)
                for (k = 0; k < 5; k++) {
                    u32 location = DUEL_FIELD->select.field[player][k];
                    if (location != LOCATION_NONE && LOCATION_CARD(location).face_up) {
                        u32 atk = LOCATION_CARD(args->location).atk;
                        if (args->targets[2] == args->location) atk = TARGETS_AS_NUMBER(args, 0);
                        if ((u32)LOCATION_CARD(location).def <= atk) {
                            AskQuestion(str_select_monster_to_destroy);
                            EffectContext.select_target_step++;
                            return 0;
                        }
                    }
                }
        }
            return 1;
#endif
        default:
            if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
                s32 location = DUEL_FIELD->select.picked_location;
                u32 atk = LOCATION_CARD(args->location).atk;
                if (args->targets[2] == args->location) atk = TARGETS_AS_NUMBER(args, 0);
                if ((u32)LOCATION_CARD(location).def <= atk && SelectEffectTarget(args, location)) return 1;
            error:
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
