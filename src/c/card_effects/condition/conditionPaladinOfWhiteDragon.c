#include "global.h"
#include "game/duel.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionPaladinOfWhiteDragon(struct CardEffectArgs *args, u32 target) {
    enum Phase phase;
    switch (args->event) {
        case CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION:
            return 1;
        case 0:
            if (DUEL_FIELD->select.turn_player != args->player) return 0;
            phase = DUEL_FIELD->select.phase;
            if (phase != PHASE_MAIN_1 && phase != PHASE_MAIN_2) return 0;
            if (!ConditionCanActivate(args, target)) return 0;
            if (!(u16)CanTributeCard(args->location, TRIBUTE_FOR_EFFECT, args->location)) return 0;
            if (!CountEffectCandidates(args->player, CARD_PALADIN_OF_WHITE_DRAGON, 0)) return 0;
            return 1;
    }
    return 0;
}
