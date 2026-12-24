#include "global.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"
#include "structs/Unk19EE0.h"

s32 F_0802F9C4(void);
void RefreshAllCardStats(void);
void QueueDuelCommandNoArgs(u16 command);

/* refreshes the cards' stats when they are due; in a link duel both sides do it, one after the other. Returns 0 while
   it is at it */
s32 F_080260CC(void) {
    if (DuelEngine.unk_350_1) return 1;
    if (!SysState.unk_208_3 || !DUEL_FIELD->select.turn_player) {
        switch ((s32)UnkRam_02019EE0.phase_step) {
            case 3:
            case 4:
            case 5:
            case 6:
                if (EffectContext.unk_7CA[0] == 0 && EffectContext.unk_7BC_10 == 0 && F_0802F9C4()) return 0;
                if (DUEL_FIELD->select.unk_18_0) {
                    if (SysState.unk_208_3) {
                        if (!DuelEngine.unk_34F_5) {
                            RefreshAllCardStats();
                            DuelFieldState.flags &= 0xFFFD;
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
                        DuelFieldState.flags &= 0xFFFD;
                        DUEL_FIELD->select.unk_18_0 = 0;
                    }
                    return 0;
                }
        }
    } else if (DuelEngine.unk_34F_5) {
        RefreshAllCardStats();
        DuelFieldState.flags &= 0xFFFD;
        QueueDuelCommandNoArgs(0xF009);
        DuelEngine.unk_34F_5 = 0;
        return 0;
    }
    return 1;
}
