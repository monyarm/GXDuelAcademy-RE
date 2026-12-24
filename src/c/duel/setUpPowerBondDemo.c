#include "global.h"
#include "structs/TextState.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

extern const u8 demo_power_bond_setup[];

void F_08007F58(const void *setup, u32 count);

void SetUpPowerBondDemo(void) {
    struct DuelField *field = DUEL_FIELD;

    field->duelist[0].life_points = 2500;
    field->duelist[1].life_points = 2000;
    switch (DuelState.unk_438_0) {
        case 1:
            field->select.unk_1C += 13;
            break;
        case 2:
            field->select.unk_1C += 14;
            break;
    }
    F_08007F58(demo_power_bond_setup, 15);
    DUEL_FIELD->select.turn_player = 1;
}
