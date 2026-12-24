#include "global.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"
#include "structs/Unk19EE0.h"

u16 AdvanceCardEffectPipeline(void);
s32 F_08021F80(void);

/* the end of a turn: the other duelist's turn starts once every effect has run */
s32 EndTurn(void) {
    DUEL_FIELD->select.turn_player = 1;
    if (SysState.duel_linked) {
        if (DuelEngine.unk_34F_2) {
            DUEL_FIELD->select.phase_state = 10;
            DUEL_FIELD->select.phase_frames = 0;
            UnkRam_02019EE0.phase_step++;
            return 0;
        }
        if (DuelEngine.unk_34F_4) return 0;
        if (AdvanceCardEffectPipeline()) return 0;
        if (!DuelEngine.unk_34F_1) return 0;
        DuelEngine.unk_34F_1 = 0;
    } else {
        if (!F_08021F80()) return 0;
    }
    UnkRam_02019EE0.phase_step -= 6;
    DUEL_FIELD->select.phase_state = 0;
    DUEL_FIELD->select.phase_frames = 0;
    if (SysState.duel_linked) DUEL_FIELD->select.unk_1C++;
    return 0;
}
