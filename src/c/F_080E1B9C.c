#include "global.h"
#include "structs/SaveData.h"

extern u16 UnkRam_0200A1C0;

extern u32 rom_game_code;

void F_080E1B9C(void) {
    u8 *v0;
    s32 v1;
    int new_var;
    if ((((u32)((u16 *)(&rom_game_code))[1]) >> 8) == 74) {
        SetLanguage(0);
    } else {
        SetLanguage(1);
    }
    F_080E1A24();
    UnkRam_0200A1C0 = 65535;
    ReadSram((u32)&SRAM, &SaveData, sizeof(SaveData));
    if (IsSaveChecksumValid() == 0) {
        v0 = SaveData.signature;
        new_var = 0;
        v1 = 7;
        do {
            *v0 = new_var;
            v0 = v0 + 1;
            v1 = v1 - 1;
        } while (v1 >= 0);
#ifdef REGION_JP
    }
    if (SaveData.cards[0].language > 1) {
        if ((((u32)((u16 *)(&rom_game_code))[1]) >> 8) == 74) {
            SetLanguage(0);
        } else {
            SetLanguage(1);
        }
    }
#else
    } else if (IsSaveHeadValid() != 0) {
        if ((((u32)((u16 *)(&rom_game_code))[1]) >> 8) == 74) {
            SetLanguage(0);
        } else {
            SetLanguage(1);
        }
        UpdateHeadChecksum();
        UpdateSaveChecksum();
    }
    if ((((u32)((u16 *)(&rom_game_code))[1]) >> 8) == 74) {
        SetLanguage(0);
    } else {
        SetLanguage(1);
    }
#endif
    F_080E19A0();
    return;
}
