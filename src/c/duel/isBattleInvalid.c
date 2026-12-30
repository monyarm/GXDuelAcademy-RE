#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"

s32 CanMonsterAttack(s32 location);
s32 CanAttackDirectly(s32 player, s32 location);

s32 IsBattleInvalid(void) {
    s32 i;

    if (PLACE_ZONE(LOCATION_CARD(BattleState.attacker).zone) != ZONE_MONSTER ||
        !CanMonsterAttack(BattleState.attacker))
        return 1;
    for (i = 0; i <= 4; i++) {
        u32 monster = DUEL_FIELD->select.field[1 - DUEL_FIELD->select.turn_player][i];

        if (monster != BattleState.monsters[i]) return 1;
    }
    if (!BattleState.direct_attack) {
        if (BattleState.target != LOCATION_NONE &&
            PLACE_ZONE(LOCATION_CARD(BattleState.target).zone) != ZONE_MONSTER)
            return 1;
    } else if (!CanAttackDirectly(DUEL_FIELD->select.turn_player, BattleState.attacker)) return 1;
    if (!TestCardFlagAt(BattleState.attacker, CARD_FLAG_ATTACK_DECLARED)) return 1;
    return 0;
}
