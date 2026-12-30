#include "global.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/DuelField.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
u16 CanMonsterAttack(u32 location);
void MarkMonsterCanAttack(void);
void MarkMonsterCannotAttack(void);

/* marks the monsters that can attack now, all others not; returns whether a mark changed */
s32 RefreshMonsterAttackFlags(void) {
    s32 in_battle = 1;
    s32 changed = 0;
    s32 player, i;

    if (DUEL_FIELD->select.phase != PHASE_BATTLE) in_battle = 0;
    for (player = 0; player < 2; player++) {
        for (i = 0; i < 5; i++) {
            u32 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE) {
                s32 face_up = LOCATION_CARD(location).face_up; /* never used */
                u16 marked = TestCardFlagAt(location, CARD_FLAG_CAN_ATTACK);

                if (in_battle) {
                    if (CanMonsterAttack(location)) {
                        if (!marked) {
                            ActionQueue.current.params[0] = location;
                            MarkMonsterCanAttack();
                            changed = 1;
                        }
                    } else if (marked) {
                        ActionQueue.current.params[0] = location;
                        MarkMonsterCannotAttack();
                        changed = 1;
                    }
                } else if (marked) {
                    ActionQueue.current.params[0] = location;
                    MarkMonsterCannotAttack();
                    changed = 1;
                }
            }
        }
    }
    return changed;
}
