#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
s32 CountCardInZones(enum CardId card, s32 exclude, u16 players, enum ZoneMask zones,
                     enum CardStateMask states, s32 first_only);

s32 ConditionHugeRevolution(struct CardEffectArgs *args) {
    if (DUEL_FIELD->select.turn_player == args->player) {
        switch (DUEL_FIELD->select.phase) {
            case PHASE_MAIN_1:
            case PHASE_MAIN_2:
                if (CountCardInZones(CARD_PEOPLE_RUNNING_ABOUT, 255, PLAYER_MASK(args->player), 1, 14, 0) &&
                    CountCardInZones(CARD_OPPRESSED_PEOPLE, 255, PLAYER_MASK(args->player), 1, 14, 0) &&
                    CountCardInZones(CARD_UNITED_RESISTANCE, 255, PLAYER_MASK(args->player), 1, 14, 0))
                    return 1;
        }
    }
    return 0;
}
