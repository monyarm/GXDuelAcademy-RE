#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/SaveData.h"

extern struct
{
    u8 unk_0;
    u8 show_cut_ins:1;
    u8 unk_1_1:7;
} UnkRam_0200A230[];

s32 F_08009EA0(void);

/* the end of the demo duel: puts the cut-in option back (F_080048A8 saved it) */
u32 F_080049B0(void) {
    switch (DUEL_FIELD->select.unk_24_15) {
        case 0:
            QueueActionParam(15, 1);
            DUEL_FIELD->select.unk_24_15++;
            break;
        case 1:
            if (F_08009EA0()) DUEL_FIELD->select.unk_24_15++;
            break;
        default:
            SAVE_SHOW_CUT_INS = UnkRam_0200A230->show_cut_ins;
            return 1;
    }
    return 0;
}
