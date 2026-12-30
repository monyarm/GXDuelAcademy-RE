#include "global.h"
#include "game/link_duel.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"
#include "structs/DuelProgress.h"

s32 UpdateNegatedCards(void);
void RefreshAllCardStats(void);
void QueueDuelCommandNoArgs(u16 command);

/* in a link duel both sides do it, one after the other. Returns 0 while it is at it */
s32 RefreshCardStatsWhenDue(void) {
    if (DuelEngine.received_action_pending) return 1;
    if (!SysState.duel_linked || !DUEL_FIELD->select.turn_player) {
        switch ((s32)DuelProgress.phase_step) {
            case 3:
            case 4:
            case 5:
            case 6:
                if (EffectContext.chain_step == 0 && EffectContext.respond_step == 0 && UpdateNegatedCards())
                    return 0;
                if (DUEL_FIELD->select.stats_refresh_pending) {
                    if (SysState.duel_linked) {
                        if (!DuelEngine.stats_refresh_requested) {
                            RefreshAllCardStats();
                            DuelFieldState.flags &= ~FIELD_INFO_LOADED;
                            QueueDuelCommandNoArgs(DUEL_COMMAND_REFRESH_STATS);
                            DuelEngine.stats_refresh_requested = 1;
                            DuelEngine.stats_refresh_acknowledged = 0;
                            return 0;
                        } else if (DuelEngine.stats_refresh_acknowledged) {
                            DuelEngine.stats_refresh_requested = 0;
                            DuelEngine.stats_refresh_acknowledged = 0;
                            DUEL_FIELD->select.stats_refresh_pending = 0;
                        }
                    } else {
                        RefreshAllCardStats();
                        DuelFieldState.flags &= ~FIELD_INFO_LOADED;
                        DUEL_FIELD->select.stats_refresh_pending = 0;
                    }
                    return 0;
                }
        }
    } else if (DuelEngine.stats_refresh_requested) {
        RefreshAllCardStats();
        DuelFieldState.flags &= ~FIELD_INFO_LOADED;
        QueueDuelCommandNoArgs(DUEL_COMMAND_STATS_REFRESHED);
        DuelEngine.stats_refresh_requested = 0;
        return 0;
    }
    return 1;
}
