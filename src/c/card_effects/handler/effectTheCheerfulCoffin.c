#include "global.h"
#include "audio_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"

s32 ConditionTheCheerfulCoffin(struct CardEffectArgs *args, u32 target);
void AskYesOrNoQuestion(const char *text);
void AskQuestion(const char *text);
s32 PickFieldLocation(enum PickMask mask);
void DiscardCard(u32 player, u32 location, u32 unused);
void PlaySfx(enum Sound sound);

/* discards up to 3 Monster Cards from the hand */
enum EffectHandlerStep EffectTheCheerfulCoffin(struct CardEffectArgs *args, u32 target)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            EffectContext.handler_counter = 3;
            EffectContext.handler_step--;
        case 127:
            if (EffectContext.handler_counter == 0) break;
            if (!ConditionTheCheerfulCoffin(args, target)) break;
            if (EffectContext.handler_counter == 3) {
                PromptState.answer = 1;
                return 126;
            }
            AskYesOrNoQuestion(str_will_you_discard_a_monster_card_in_your);
            return 126;
        case 126:
            if (PromptState.answer == 0) break;
            AskQuestion(str_select_monster_card_in_your_hand_to_disc);
            return 125;
        case 125:
            if (PickFieldLocation(PICK_HAND)) {
                u8 location = DUEL_FIELD->select.picked_location;

                u32 card = LOCATION_U8_CARD(location).card;

                if (CARD_STATS_RACE(card_stats[card]) <= 20) {
                    PlaySfx(SOUND_CONFIRM);
                    DiscardCard(args->player, location, 0);
                    EffectContext.handler_counter--;
                    return 127;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 125;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
