#include "global.h"
#include "duels.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

struct SavedOptions
{
    u8 unk_0;
    u8 show_cut_ins:1;
    u8 unk_1_1:7;
};
extern struct SavedOptions UnkRam_0200A230;

s32 F_080048A8(void) {
    if (DUEL_FIELD->select.unk_24_15 == 0) {
        switch (SysState.unk_20A) {
            case POWER_BOND_DUEL:
            case CYBER_END_DUEL:
                DuelState.unk_1C_30 = 0;
                DuelState.unk_0_0 = 9;
                DUEL_FIELD->select.unk_24_15++;
                return 0;
            case SCRIPTED_DUEL:
                F_080079F4();
                break;
        }
    }
    UnkRam_0200A230.show_cut_ins = SAVE_SHOW_CUT_INS;
    SAVE_SHOW_CUT_INS = 1;
    return 1;
}
