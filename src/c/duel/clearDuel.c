#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/BattleState.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"
#include "structs/EffectContext.h"
#include "structs/MonsterRecord.h"
#include "structs/PromptState.h"
#include "structs/Unk19EE0.h"

void FastClearMemory(void *dst, u32 size);

/* both sides start with 8000 Life Points */
s32 ClearDuel(void) {
    s32 player, i;

    FastClearMemory(&UnkRam_02019EE0, sizeof(UnkRam_02019EE0));
    FastClearMemory(DUEL_FIELD, sizeof(*DUEL_FIELD));
    FastClearMemory(&PromptState, sizeof(PromptState));
    FastClearMemory(&ActionQueue, sizeof(ActionQueue));
    FastClearMemory(&MonsterRecord, sizeof(MonsterRecord));
    FastClearMemory(&EffectContext, sizeof(EffectContext));
    FastClearMemory(&BattleState, sizeof(BattleState));
    FastClearMemory(&DuelEngine, sizeof(DuelEngine));
    DUEL_FIELD->select.duel_result = DUEL_DRAWN;
    for (player = 0; player < 2; player++) {
        FastClearMemory(&Duelist[player], sizeof(Duelist[player]));
        for (i = 0; i < 11; i++) DUEL_FIELD->select.field[player][i] |= LOCATION_NONE;
        for (i = 100; i < 127; i++) { /* the Tokens */
            Duelist[player].cards[i].zone = 0xFF;
            Duelist[player].cards[i].card = 0;
        }
    }
    UnkRam_02019EE0.shown_life_points[0] = 8000;
    UnkRam_02019EE0.shown_life_points[1] = 8000;
    return 1;
}
