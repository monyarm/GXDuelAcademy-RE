#include "global.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"
#include "structs/DuelProgress.h"

s32 F_0802F9C4(void);
void RefreshAllCardStats(void);
void QueueDuelCommandNoArgs(u16 command);

/* in a link duel both sides do it, one after the other. Returns 0 while it is at it */
s32 RefreshCardStatsWhenDue(void) {
    if (DuelEngine.unk_350_1) return 1;
    if (!SysState.duel_linked || !DUEL_FIELD->select.turn_player) {
        switch ((s32)DuelProgress.phase_step) {
            case 3:
            case 4:
            case 5:
            case 6:
                if (EffectContext.chain_step == 0 && EffectContext.respond_step == 0 && F_0802F9C4())
                    return 0;
                if (DUEL_FIELD->select.unk_18_0) {
                    if (SysState.duel_linked) {
                        if (!DuelEngine.unk_34F_5) {
                            RefreshAllCardStats();
                            DuelFieldState.flags &= ~FIELD_INFO_LOADED;
                            QueueDuelCommandNoArgs(0xF008);
                            DuelEngine.unk_34F_5 = 1;
                            DuelEngine.unk_34F_6 = 0;
                            return 0;
                        } else if (DuelEngine.unk_34F_6) {
                            DuelEngine.unk_34F_5 = 0;
                            DuelEngine.unk_34F_6 = 0;
                            DUEL_FIELD->select.unk_18_0 = 0;
                        }
                    } else {
                        RefreshAllCardStats();
                        DuelFieldState.flags &= ~FIELD_INFO_LOADED;
                        DUEL_FIELD->select.unk_18_0 = 0;
                    }
                    return 0;
                }
        }
    } else if (DuelEngine.unk_34F_5) {
        RefreshAllCardStats();
        DuelFieldState.flags &= ~FIELD_INFO_LOADED;
        QueueDuelCommandNoArgs(0xF009);
        DuelEngine.unk_34F_5 = 0;
        return 0;
    }
    return 1;
}
