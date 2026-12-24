#include "global.h"
#include "structs/Duelist.h"
#include "game/debug.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

extern const u8 str_d_magic_lock3_c[];
extern const u8 str_d_magic_lock3_c_1[];

s32 SelectTargetProtectiveSoulAilin(struct CardEffectArgs *args, u32 target) {
    if (args->origin == ORIGIN_FACE_UP) {
        switch (EffectContext.select_target_step) {
            case 0: {
                s32 choices;
                args->target_count = 0;
                choices = (u16)TestCardFlagAt(args->location, CARD_FLAG_ONCE_PER_TURN_EFFECT) != 0;
                if (CanLinkedCardSpecialSummon(args->player, args->location)) choices |= 2;
                switch (choices) {
                    case 1:
                    case 2:
                        AddEffectTarget(args, choices - 1);
                        return 1;
                    case 0:
                        ASSERT_FAILED(str_d_magic_lock3_c, 2061);
                        return 1;
                    default:
                        AskMultiple(str_select_effect_to_activate, str_change_position_of_equip_monster,
                                    str_remove_equipped_card_to_special_summon_i, 0);
                        EffectContext.select_target_step++;
                        return 0;
                }
            }
            default:
                AddEffectTarget(args, PromptState.answer);
                return 1;
        }
    }
    return (u16)SelectTargetEquip(args, target);
}
