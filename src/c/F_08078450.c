#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

void ChangeBattlePosition(u32, u32, u32, u32);
void QueueActionParams(u32 action, u32 a, u32 b);

void F_08078450(u16 a) {
    QueueActionParams(59, DuelState.unk_1C_9, 8);
    switch (a) {
        case 2:
        case 3:
            ChangeBattlePosition(0, DuelState.unk_1C_9, 0, 0);
            break;
    }
    DUEL_FIELD->select.unk_59_0 = 0;
}
