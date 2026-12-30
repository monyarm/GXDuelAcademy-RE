#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/MonsterRecord.h"
#include "structs/DuelProgress.h"

void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
s32 RunEffectActivation(void);
void ListPendingEffects(void);
u16 RunChainBuilding(void);
u16 RunChainResolution(void);
s32 RunResponse(u32);
void RequestTargetSelectList(u32 player, const u8 *locations, u32 count);
void CopyTargetSelectResult(u8 *locations, s32 count);
void SortPendingEffects(const u8 *locations, s32 count);
s32 HandleWinCondition(void);

/* one frame of the waiting effects; 0 when there is nothing to do */
s32 RunPendingEffects(void) {
    switch (DUEL_FIELD->select.phase_step) {
        case 3:
            return 0;
    }
    if (!MonsterRecord.active && !DUEL_FIELD->select.command_running &&
        DUEL_FIELD->select.phase_step != BATTLE_PHASE_RESOLVE_DECLARATION) {
        if (RunEffectActivation()) return 1;
        if (EffectContext.pending_count && !EffectContext.chain_step && !EffectContext.resolve_step) {
            switch (EffectContext.pending_step) {
                case 0:
                    ListPendingEffects();
                    if (EffectContext.order_counts[0] > 1 || EffectContext.order_counts[1] > 1)
                        EffectContext.pending_step++;
                    else EffectContext.pending_step = 5;
                    return 1;
                case 1:
                    if (EffectContext.order_counts[0] > 1) {
                        RequestTargetSelectList(0, EffectContext.order_locations,
                                                EffectContext.order_counts[0]);
                        EffectContext.pending_step = 2;
                    } else EffectContext.pending_step = 3;
                    return 1;
                case 2:
                    CopyTargetSelectResult(EffectContext.order_locations, EffectContext.order_counts[0]);
                    EffectContext.pending_step++;
                case 3:
                    if (EffectContext.order_counts[1] > 1) {
                        RequestTargetSelectList(1,
                                                EffectContext.order_locations + EffectContext.order_counts[0],
                                                EffectContext.order_counts[1]);
                        EffectContext.pending_step = 4;
                    } else EffectContext.pending_step = 5;
                    return 1;
                case 4:
                    CopyTargetSelectResult(EffectContext.order_locations + EffectContext.order_counts[0],
                                           EffectContext.order_counts[1]);
                    EffectContext.pending_step++;
                case 5:
                    SortPendingEffects(EffectContext.order_locations, EffectContext.order_count);
                    EffectContext.pending_step++;
                    return 1;
                case 6:
                    LoadDataInWordChuncks(&EffectContext.respond_to[0],
                                          &EffectContext.pending[EffectContext.pending_count - 1],
                                          sizeof(struct CardEffectArgs));
                    if (HandleWinCondition()) {
                        END_DUEL();
                        return 1;
                    }
                    EffectContext.pending_count--;
                    if (EffectContext.pending_count == 0) EffectContext.pending_step = 0;
                    EffectContext.activation_step = ACTIVATION_START;
                    return 1;
            }
        }
        if (RunChainBuilding()) return 1;
        if (RunChainResolution()) return 1;
    }
    if (RunResponse(0)) return 1;
    return 0;
}
