#include "global.h"
#include "game/debug.h"
#include "game/duel.h"
#include "strings/duel_assertion_strings.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 CallCanTarget(struct CardEffectArgs *args, u32 location);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);

/* the strongest one that the effect can target: one that can attack first */
s32 PickMonsterToDestroyForAi(struct CardEffectArgs *args, u16 only_player, u32 except) {
    s32 players = 2;
    s32 picked, best;
    s32 player, i;

    if (only_player) players = 1;
    DebugPrintf(str_cpu_lockontargettomonster);
    picked = LOCATION_NONE;
    best = -1;
    for (player = 0; player < players; player++) {
        for (i = 0; i < 5; i++) {
            u32 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE && location != except && CallCanTarget(args, location) &&
                TestCardFlagAt(location, CARD_FLAG_CAN_ATTACK) &&
                best < (s32)LOCATION_U8_CARD(location).atk) {
                picked = location;
                best = LOCATION_U8_CARD(location).atk;
            }
        }
    }
    if (picked != LOCATION_NONE) return picked;
    best = -1;
    for (player = 0; player < players; player++) {
        for (i = 0; i < 5; i++) {
            u32 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE && location != except && CallCanTarget(args, location) &&
                best < (s32)LOCATION_U8_CARD(location).atk) {
                picked = location;
                best = LOCATION_U8_CARD(location).atk;
            }
        }
    }
    if (picked != LOCATION_NONE) return picked;
    for (player = 0; player < players; player++) {
        for (i = 0; i < 5; i++) {
            u32 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE && location != except && CallCanTarget(args, location))
                return location;
        }
    }
    return LOCATION_NONE;
}
