#include "global.h"

extern u32 BaseMemoryAddr;

extern u16 UnkRam_0200A1C0;

extern u32 rom_game_code;

void F_080E1B9C(void) {
    u8 *v0;
    s32 v1;
    int new_var;
    if ((((u32)((u16 *)(&rom_game_code))[1]) >> 8) == 74) {
        F_080E14A4(0);
    } else {
        F_080E14A4(1);
    }
    F_080E1A24();
    UnkRam_0200A1C0 = 65535;
    F_080F2260(224 << 20, &BaseMemoryAddr, 24968);
    if (CheckConsistencyWRAMB() == 0) {
        v0 = (u8 *)(((u32)(&BaseMemoryAddr)) + 14414);
        new_var = 0;
        v1 = 7;
        do {
            *v0 = new_var;
            v0 = v0 + 1;
            v1 = v1 - 1;
        } while (v1 >= 0);
    } else if (CheckConsistencyYUGIOHGX() != 0) {
        if ((((u32)((u16 *)(&rom_game_code))[1]) >> 8) == 74) {
            F_080E14A4(0);
        } else {
            F_080E14A4(1);
        }
        F_080E6EF8();
        F_080E6F18();
    }
    if ((((u32)((u16 *)(&rom_game_code))[1]) >> 8) == 74) {
        F_080E14A4(0);
    } else {
        F_080E14A4(1);
    }
    F_080E19A0();
    return;
}
