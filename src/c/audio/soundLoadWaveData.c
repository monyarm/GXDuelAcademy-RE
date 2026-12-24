// compiler: agbcc
#include "global.h"
#include "structs/SfxDirect.h"
#include "structs/SoundDriver.h"

extern const u32 sound_waves[]; /* 16 bytes for each volume of each shape */

/* into the bank of wave RAM that does not play, which plays from then on */
void SoundLoadWaveData(struct SoundDriver *driver, u32 shape, u32 volume) {
    const u32 *wave = sound_waves;
    u32 bank;

    if (volume != 0) {
        if (shape & 128) {
            wave = (const u32 *)sfx_direct_table;
            shape &= 127;
        }
        wave += (shape * 16 + volume) * 4;
        REG_WAVE_RAM0 = wave[0];
        REG_WAVE_RAM1 = wave[1];
        REG_WAVE_RAM2 = wave[2];
        REG_WAVE_RAM3 = wave[3];
    } else {
        REG_WAVE_RAM0 = volume;
        REG_WAVE_RAM1 = volume;
        REG_WAVE_RAM2 = volume;
        REG_WAVE_RAM3 = volume;
    }
    bank = 0;
    if (!(driver->flags & SOUND_WAVE_BANK)) bank = 64;
    driver->flags ^= SOUND_WAVE_BANK;
    REG_SOUND3CNT_L = bank | 128;
}
