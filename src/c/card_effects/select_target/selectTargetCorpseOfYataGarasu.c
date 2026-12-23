#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

#ifdef REGION_JP
#define FIRST_TEXT  0xDF2
#define SECOND_TEXT 0xE1C
#else
#define FIRST_TEXT  0xE60
#define SECOND_TEXT 0xE7C
#endif
s32 SelectTargetCorpseOfYataGarasu(struct CardEffectArgs *args) {
    s32 has_spirit, i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            has_spirit = 0;
            for (i = 0; !has_spirit && i < 5; i++) {
                u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];
                if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)) &&
                    LOCATION_U8_CARD(location).face_up && IsSpiritMonster(LOCATION_U8_CARD(location).card))
                    has_spirit = 1;
            }
            if (!has_spirit) {
                AddEffectTarget(args, 0);
                return 1;
            }
            if (args->player) {
                AddEffectTarget(args, 1);
                return 1;
            }
            AskMultiple(str_select_effect_to_activate, str_select_effect_to_activate + FIRST_TEXT,
                        str_select_effect_to_activate + SECOND_TEXT, 0);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            AddEffectTarget(args, PromptState.answer);
            return 1;
    }
    return 0;
}
