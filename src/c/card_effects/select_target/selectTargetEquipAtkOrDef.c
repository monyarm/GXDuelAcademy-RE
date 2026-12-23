#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

#ifdef REGION_JP
#define ATK_TEXT 0x1D78
#define DEF_TEXT 0x1D88
#else
#define ATK_TEXT 0x1CF6
#define DEF_TEXT 0x1D00
#endif

u16 CanTargetEquip(struct CardEffectArgs *args, u16 target);

/* nothing refers to it: equips a monster, then asks whether its ATK or its DEF gets 700 points */
s32 SelectTargetEquipAtkOrDef(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            AskQuestion(str_select_monster_to_equip);
            args->target_count = 0;
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            }
            if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetEquip(args, location)) {
                    if (SelectEffectTarget(args, location)) EffectContext.select_target_step++;
                } else {
                    PlaySfx(3);
                }
            }
            return 0;
        case 2:
            AskMultiple(str_which_points_will_you_increase_by_700,
                        str_which_points_will_you_increase_by_700 + ATK_TEXT,
                        str_which_points_will_you_increase_by_700 + DEF_TEXT, 0);
            EffectContext.select_target_step++;
            return 0;
    }
    AddEffectTarget(args, PromptState.answer + 1);
    return 1;
}
