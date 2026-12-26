#include "global.h"
#include "audio_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/duel.h"
#include "game/gfx.h"

s32 CanUseDonZaloogChoice(struct CardEffectArgs *args, u32 target, s32 choice);
void AskMultiple(const char *text, const char *a, const char *b, const char *c);
void AddEffectTarget(struct CardEffectArgs *args, u32 target);
s32 SelectEffectTarget(struct CardEffectArgs *args, u32 target);

/* asks which of the two effects to use (discard from the hand 0, from the Deck 1), or neither (2) */
s32 SelectTargetDonZaloog(struct CardEffectArgs *args, u32 target) {
    u16 possible;
    s32 i;

    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (args->player != 0) return 1;
            possible = 0;
            for (i = 0; i <= 1; i++)
                if (CanUseDonZaloogChoice(args, target, i)) possible |= MASK_BIT(i);
            switch (possible) {
                case 0:
                    return 1;
                case 1:
                    AskMultiple(str_select_effect_to_activate, str_randomly_select_and_discard_1_card,
                                str_effect_does_not_activate, NULL);
                    EffectContext.select_target_step = 1;
                    return 0;
                case 2:
                    AskMultiple(str_select_effect_to_activate, str_discard_top_2_cards_on_your_opponents_deck,
                                str_effect_does_not_activate, NULL);
                    EffectContext.select_target_step = 2;
                    return 0;
                case 3:
                    AskMultiple(str_select_effect_to_activate, str_randomly_select_and_discard_1_card,
                                str_discard_top_2_cards_on_your_opponents_deck, str_effect_does_not_activate);
                    EffectContext.select_target_step = 3;
                    return 0;
            }
            return 1;
        case 1:
            switch (PromptState.answer) {
                case 0:
                    AddEffectTarget(args, 0);
                    break;
                case 1:
                    AddEffectTarget(args, 2);
                    break;
            }
            EffectContext.select_target_step = 5;
            return 0;
        case 2:
            switch (PromptState.answer) {
                case 0:
                    AddEffectTarget(args, 1);
                    break;
                case 1:
                    AddEffectTarget(args, 2);
                    break;
            }
            EffectContext.select_target_step = 5;
            return 0;
        case 3:
            AddEffectTarget(args, PromptState.answer);
            EffectContext.select_target_step = 5;
            return 0;
        case 11:
            if (PickFieldLocation(PICK_BOTH(PICK_SPELL_TRAP))) {
                if (SelectEffectTarget(args, DUEL_FIELD->select.picked_location)) {
                    PlaySfx(SOUND_CONFIRM);
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 0;
        case 12:
            if (PickFieldLocation(PICK_BOTH(PICK_FIELD))) {
                if (SelectEffectTarget(args, DUEL_FIELD->select.picked_location)) {
                    PlaySfx(SOUND_CONFIRM);
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 0;
        case 13:
            if (PickFieldLocation(PICK_OPPONENT(PICK_MONSTER))) {
                if (SelectEffectTarget(args, DUEL_FIELD->select.picked_location)) {
                    PlaySfx(SOUND_CONFIRM);
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 0;
    }
    return 1;
}
