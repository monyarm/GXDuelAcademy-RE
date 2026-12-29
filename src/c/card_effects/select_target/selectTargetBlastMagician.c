#include "global.h"
#include "audio_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

s32 CallCanTarget(struct CardEffectArgs *args, u32 target);
void RemoveSpellCounters(u32 location, u32 count);

/* a Spell Counter for each 700 ATK, rounded up */
static inline u32 CountersToDestroy(u32 location) {
    return (LOCATION_CARD(location).atk + 699u) / 700;
}

/* the targets: the number of counters, the monster */
s32 SelectTargetBlastMagician(struct CardEffectArgs *args) {
    char text[256];

    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_monster_to_destroy);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            }
            if (PickFieldLocation(PICK_BOTH(PICK_FIELD))) {
                u32 location = DUEL_FIELD->select.picked_location;

                if (CallCanTarget(args, location)) {
                    u32 count = CountersToDestroy(location);

                    ReplaceNumberInTemplate(text, str_you_must_remove_6_d_7_spell_counters_to, count);
                    AskYesOrNoQuestion(text);
                    EffectContext.select_target_step++;
                } else {
                    PlaySfx(SOUND_ERROR);
                }
            }
            return 0;
        case 2:
            if (PromptState.answer) {
                u32 location = DUEL_FIELD->select.picked_location;

                if (CallCanTarget(args, location)) {
                    u32 count = CountersToDestroy(location);

                    RemoveSpellCounters(args->location, count);
                    AddEffectTarget(args, count);
                    SelectEffectTarget(args, location);
                    return 1;
                }
            }
            EffectContext.select_target_step = 0;
            return 0;
    }
    return 0;
}
