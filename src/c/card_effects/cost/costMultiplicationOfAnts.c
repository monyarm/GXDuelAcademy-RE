#include "global.h"
#include "structs/TargetSelect.h"
#include "audio_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/special_summon.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 CanTargetMultiplicationOfAnts(struct CardEffectArgs *args, u32 target);

static inline void AskForInsect(char *text) {
    ReplaceStringInTemplate2(text, str_select_5_s_7_to_offer, type_name_insect);
    AskQuestion(text);
    EffectContext.cost_step++;
}

/* the Tributed monster is also the effect's target, but not in the Japanese version */
static inline void TributeInsect(struct CardEffectArgs *args, u16 location) {
    if (!REGION_JP) SelectEffectTarget(args, location);
    TributeCard(args->player, location, args->location);
}

s32 CostMultiplicationOfAnts(struct CardEffectArgs *args) {
    char text[256];

    if (EffectContext.cost_step == 0) {
#if REGION_JP
        if (args->player == 1) return 1;
        AskForInsect(text);
        return 0;
#else
        s32 i;

        args->target_count = 0;
        for (i = 0; i < 5; i++) {
            s32 location = TargetSelect.field[args->player][i];

            if (location != LOCATION_NONE && CanTargetMultiplicationOfAnts(args, location)) {
                /* the AI offers its first Insect */
                if (args->player) {
                    TributeInsect(args, location);
                    return 1;
                }
                AskForInsect(text);
                return 0;
            }
        }
        return 1;
#endif
    }
    if (PickFieldLocation(REGION_JP ? PICK_FACE_UP_MONSTER : PICK_MONSTER)) {
        u16 location = DUEL_FIELD->select.picked_location;

        if (CanTargetMultiplicationOfAnts(args, location)) {
            TributeInsect(args, location);
            return 1;
        }
        PlaySfx(SOUND_ERROR);
    }
    return 0;
}
