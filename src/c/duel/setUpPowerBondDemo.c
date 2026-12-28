#include "global.h"
#include "structs/TextState.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

extern const u8 demo_power_bond_setup[];

void LoadDemoDuelSetup(const void *setup, u32 count);

void SetUpPowerBondDemo(void) {
    struct DuelField *field = DUEL_FIELD;

    field->duelist[0].life_points = 2500;
    field->duelist[1].life_points = 2000;
    switch (DuelState.starting_player) {
        case 1:
            field->select.turn += 13;
            break;
        case 2:
            field->select.turn += 14;
            break;
    }
    LoadDemoDuelSetup(demo_power_bond_setup, 15);
    DUEL_FIELD->select.turn_player = 1;
}
