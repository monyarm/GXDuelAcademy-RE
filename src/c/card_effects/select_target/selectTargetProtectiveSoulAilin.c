#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

#ifdef REGION_JP
#define FIRST_TEXT  0xE46
#define SECOND_TEXT (FIRST_TEXT + 38)
#else
#define FIRST_TEXT  0xE9A
#define SECOND_TEXT (FIRST_TEXT + 34)
#endif
extern const u8 str_d_magic_lock3_c[];
extern const u8 str_d_magic_lock3_c_1[];

s32 SelectTargetProtectiveSoulAilin(struct CardEffectArgs *args, u32 target) {
    if (args->sub_event == 6) {
        switch (EffectContext.select_target_step) {
            case 0: {
                s32 choices;
                args->target_count = 0;
                choices = (u16)TestCardFlagAt(args->location, 14) != 0;
                if (F_080618F8(args->player, args->location)) choices |= 2;
                switch (choices) {
                    case 1:
                    case 2:
                        AddEffectTarget(args, choices - 1);
                        return 1;
                    case 0:
                        AgbAssert(str_d_magic_lock3_c, 0x80D, str_d_magic_lock3_c_1, 1);
                        return 1;
                    default:
                        AskMultiple(str_select_effect_to_activate, str_select_effect_to_activate + FIRST_TEXT,
                                    str_select_effect_to_activate + SECOND_TEXT, 0);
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
