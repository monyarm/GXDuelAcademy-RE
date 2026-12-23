#include "global.h"
#include "structs/DuelSettings.h"
#include "structs/DuelState.h"

void F_0809ACA8(void);
void F_0809AB78(void);
void F_0809B488(void);
void F_0809B590(void);
void F_0809B6B4(void);
void F_0809B800(void);
void F_0809ADCC(void);
void F_0809AFB0(void);
void F_0809B1E4(void);
void F_0809B910(void);

void F_0809B9AC(void) {
    switch (DuelState.unk_437_4) {
        case 2:
            if ((u8)DuelSettings.unk_0 != 3) F_0809ACA8();
            break;
        case 3:
        case 4:
            F_0809AB78();
            break;
        case 8:
            if ((u8)DuelSettings.unk_0 != 3) F_0809B488();
            break;
        case 9:
            F_0809B590();
            break;
        case 10:
            F_0809B6B4();
            break;
        case 11:
            F_0809B800();
            break;
        case 5:
            F_0809ADCC();
            break;
        case 6:
            F_0809AFB0();
            break;
        case 7:
            F_0809B1E4();
            break;
        case 1:
        case 12:
            F_0809B910();
            break;
    }
}
