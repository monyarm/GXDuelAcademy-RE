#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/SaveData.h"

extern u16 CurrentMusic;

void SetLanguage(u32 language);
void InitSystem(void);
void ReadSram(const void *sram, void *to, u32 size);
s32 IsSaveChecksumValid(void);
s32 IsSaveHeadValid(void);
void UpdateHeadChecksum(void);
void UpdateSaveChecksum(void);
void RunMainLoop(void);

#define SET_CARTRIDGE_LANGUAGE()           \
    if (IS_JAPANESE_ROM()) SetLanguage(0); \
    else SetLanguage(1)

void AgbMain(void) {
    s32 i;
    u8 *signature;

    SET_CARTRIDGE_LANGUAGE();
    InitSystem();
    CurrentMusic = 0xFFFF;
    ReadSram(&SRAM, &SaveData, sizeof(SaveData));
    if (!IsSaveChecksumValid()) {
        signature = SaveData.signature;
        for (i = 0; i < 8; i++) *signature++ = 0;
#if REGION_JP
    }
    if (SaveData.cards[0].language > 1) {
        SET_CARTRIDGE_LANGUAGE();
    }
#else
    } else if (IsSaveHeadValid()) {
        SET_CARTRIDGE_LANGUAGE();
        UpdateHeadChecksum();
        UpdateSaveChecksum();
    }
    SET_CARTRIDGE_LANGUAGE();
#endif
    RunMainLoop();
}
