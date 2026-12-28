#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/SaveData.h"

extern struct
{
    u8 unused_0;
    u8 show_cut_ins:1;
    u8 unused_1_1:7;
} DemoDuel[];

s32 FadeOutDuelDisplay(void);

/* puts the cut-in option back (StartDemoDuelScript saved it) */
u32 EndDemoDuel(void) {
    switch (DUEL_FIELD->select.phase_state) {
        case 0:
            QueueActionParam(ACTION_END_DUEL, 1);
            DUEL_FIELD->select.phase_state++;
            break;
        case 1:
            if (FadeOutDuelDisplay()) DUEL_FIELD->select.phase_state++;
            break;
        default:
            SAVE_SHOW_CUT_INS = DemoDuel->show_cut_ins;
            return 1;
    }
    return 0;
}
