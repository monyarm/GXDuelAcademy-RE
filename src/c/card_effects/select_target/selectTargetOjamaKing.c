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
#include "structs/PromptState.h"

s32 PickFieldPlace(void);
void AddEffectTarget(struct CardEffectArgs *args, u8 location);
void AskYesOrNoQuestion(const char *question);

/* the byte a target list has for a place on the field */
static inline u32 PlaceAsTarget(s32 player, u8 slot) {
    return player << 7 | LOCATION_SLOT(slot);
}

static inline u16 FirstPlaceOf(u8 player) {
    return LOCATION(player, 0);
}

s32 SelectTargetOjamaKing(struct CardEffectArgs *args) {
    s32 i;

    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (args->player == 1) return 1;
            EffectContext.select_target_step++;
            EffectContext.select_target_value = CountEmptyFieldSlots(OPPONENT(args->player));
            if (EffectContext.select_target_value > 3u) EffectContext.select_target_value = 3;
        case 1:
            if (EffectContext.select_target_value == 0) return 1;
            if (args->target_count == 0) AskYesOrNoQuestion(str_will_you_make_your_opponents_monster_ca);
            else AskYesOrNoQuestion(str_will_you_make_another_opponents_monster);
            EffectContext.select_target_step++;
            return 0;
        case 2:
            if (!PromptState.answer) return 1;
            AskQuestion(str_select_monster_card_zone_location_to_ren);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            if (PickFieldPlace()) {
                u32 at = DUEL_FIELD->select.picked_place;
                u8 player = PLACE_PLAYER(at);
                u8 zone = LOCATION_SLOT(at);
                s32 slot = LOCATION_SLOT(HIGH_BYTE(at));
                if (zone == 0 && player == OPPONENT(args->player) &&
                    DUEL_FIELD->select.field[player][slot] == LOCATION_NONE &&
                    !HAS_BIT(Duelist[player].blocked_monster_zones, slot)) {
                    s32 is_new = 1;
                    for (i = 0; i < args->target_count && is_new; i++)
                        if (args->targets[i] == PlaceAsTarget(player & 1, slot)) is_new = 0;
                    if (is_new) {
                        PlaySfx(SOUND_CONFIRM);
                        AddEffectTarget(args, PlaceAsTarget(player & 1, 0) | slot);
                        QueueActionParam(PLAYER_ACTION(args->player, ACTION_POINT_TO_ZONE),
                                         HALFWORD(FirstPlaceOf(player), slot));
                        EffectContext.select_target_value--;
                        EffectContext.select_target_step = 1;
                        return 0;
                    }
                }
                PlaySfx(SOUND_ERROR);
            }
            return 0;
    }
    return 1;
}
