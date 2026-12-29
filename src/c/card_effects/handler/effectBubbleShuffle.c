#include "global.h"
#include "card_ids.h"
#include "audio_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/text.h"

u16 ConditionBubbleShuffle(struct CardEffectArgs *args, u32 target);
u16 ConditionOnSummon(struct CardEffectArgs *args, u32 target);
u16 ConditionDeckHasMatch(struct CardEffectArgs *args, u32 target);
u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);
void TributeCard(u32 player, u32 location, u32 source);
u32 CanTargetBlockAttack(struct CardEffectArgs *args, u32 target);
s32 SelectEffectTarget(struct CardEffectArgs *args, u32 target);
void ChangeBattlePosition(u32 player, u32 location, u32 turns, u32 unused);

/* turns Elemental Hero Bubbleman and a monster of the opponent to Defense Position, Tributes Bubbleman and Special
   Summons an Elemental Hero from the hand */
enum EffectHandlerStep EffectBubbleShuffle(struct CardEffectArgs *args, u32 target)
{
    char text[256];
    u32 location;
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (!ConditionBubbleShuffle(args, target)) return EFFECT_HANDLER_STEP_DONE;
            args->target_count = 0;
            ReplaceStringInTemplate2(
                text, str_select_5_s_7_to_switch_to_defense_positi,
                GetCardNameFromOrdId((u16)CardIdToNumber(CARD_ELEMENTAL_HERO_BUBBLEMAN)));
            AskQuestion(text);
            return 127;
        case 127:
            if (PickFieldLocation(PICK_FACE_UP_MONSTER)) {
                location = DUEL_FIELD->select.picked_location;
                if (!LOCATION_CARD(location).defense_position && LOCATION_CARD(location).face_up &&
                    card_number_to_id[LOCATION_CARD(location).card] == CARD_ELEMENTAL_HERO_BUBBLEMAN) {
                    QueueActionParam(PLAYER_ACTION(args->location, ACTION_REFRESH_SELECTED_CARD), location);
                    SelectEffectTarget(args, location);
                    return 126;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 127;
        case 126:
            AskQuestion(str_select_opponents_monster_to_switch_to_d);
            return 125;
        case 125:
            if (PickEffectTarget(args, PICK_OPPONENT(PICK_MONSTER & ~PICK_DEFENSE), 0,
                                 CanTargetBlockAttack)) {
                QueueActionParam(PLAYER_ACTION(args->location, ACTION_REFRESH_SELECTED_CARD),
                                 args->targets[1]);
                return 124;
            }
            return 125;
        case 124:
            for (i = 0; i <= 1; i++) ChangeBattlePosition(args->player, args->targets[i], 0, 0);
            return 123;
        case 123:
            if (ConditionOnSummon(args, target) && ConditionDeckHasMatch(args, target) &&
                CanTributeCard(args->targets[0], TRIBUTE_FOR_EFFECT, args->location)) {
                TributeCard(args->player, args->targets[0], args->location);
                return 122;
            }
            return EFFECT_HANDLER_STEP_DONE;
        case 122:
            AskQuestion(str_select_monster_in_the_list_to_special_su_3);
            return 121;
        case 121:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 120;
        case 120:
            RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, 0);
            return 10;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
