// compiler: agbcc
#include "global.h"
#include "structs/SfxSlot.h"
#include "game/clamp.h"
#include "structs/SfxDirect.h"
#include "structs/SoundDriver.h"

extern const u8 sound_channel_rot[][8];
extern const u8 sound_interleave[][16];

s32 GetLowestSfxAttenuation(void);

/* not over a sound of a higher priority, nor over itself when that one says so */
void StartRequestedSfx(void) {
    struct SoundDriver *driver = &SoundDriver;
    const struct SfxDirect *sfx;
    const u8 *part;
    struct SfxSlot *slot;
    s32 priority;
    s32 slots;
    s32 x; /* the rotation, then the slots taken from other sounds, then the sound */
    s32 n; /* the parameters, then the sound, then its attenuation */
    s32 no_restart;
    s32 bits;
    s32 i;
    s32 last;
    const u8 *data;

    bits = driver->requested_sfx;
    if (bits < 0) return;
    if (bits & 0x2000) sfx = &((const struct SfxDirect *)driver->extra_sfx)[bits & 0xFFF];
    else sfx = &sfx_direct_table[bits & 0xFFF];

    n = *(const s32 *)sfx->params;
    priority = n & 255;
    n >>= 8;
    slots = n & 255;
    x = driver->sfx_rotation;
    part = &sound_channel_rot[x][7];
    if (x != 0) slots = (slots & 0xF0) | sound_interleave[x][slots & 15];
    n = driver->requested_sfx & 0xFFF;
    x = 0;
    for (bits = slots, slot = &driver->sfx_slots[SFX_SLOT_COUNT - 1], i = SFX_SLOT_COUNT - 1; i >= 0;
         bits >>= 1, slot--, i--) {
        if (bits & 1 && slot->flags & SFX_PLAYING) {
            if (slot->priority > priority) goto end;
            if (slot->sound == n && slot->no_restart) goto end;
            x |= slot->slots;
        }
    }
    driver->flags |= 0x1000;
    n = *(const u16 *)&sfx->params[2];
    no_restart = n & 255;
    n >>= 8;
    x &= ~slots;
    for (slot = &driver->sfx_slots[SFX_SLOT_COUNT - 1]; x != 0; slot--, x >>= 1) {
        if (x & 1) {
            slot->no_restart = 0;
            slot->attenuation = 16;
            slot->flags |= SFX_STOPPING;
        }
    }
    if (n & 128) {
        for (bits = slots, slot = &driver->sfx_slots[SFX_SLOT_COUNT - 1]; bits != 0; slot--, bits >>= 1) {
            if (bits & 1) {
                slot->attenuation = 16;
                slot->flags |= SFX_STOPPING;
            }
        }
        bits = GetLowestSfxAttenuation();
        n = (n & 31) * driver->sfx_volume >> 4;
        n = bits - n;
        if (n < 0) n = 0;
    } else {
        n = (16 - n) * driver->sfx_volume >> 4;
        AT_MOST(n, 16);
        n = 16 - n;
    }
    last = SFX_SLOT_COUNT - 1;
    x = driver->requested_sfx;
    x &= 0xFFF;
    for (bits = slots, i = last, slot = &driver->sfx_slots[last]; i >= 0; part--, slot--, bits >>= 1, i--) {
        if (bits & 1) {
            slot->flags = 0;
            slot->sound = x;
            slot->priority = priority;
            slot->slots = slots;
            slot->data = *(*part + sfx->tracks);
            data = driver->sfx_data;
            if (data != NULL) {
                slot->data = data;
                driver->sfx_data = data + 0x800;
            }
            slot->pitch = 0;
            slot->first_pitch = driver->sfx_pitch;
            slot->volume = driver->sfx_volume;
            *(u16 *)&slot->volume_right = *(u16 *)&driver->sfx_volume_right;
            slot->changed = 0;
            slot->pitch_step = driver->sfx_pitch_step;
            slot->target_pitch = driver->sfx_target_pitch;
            slot->no_restart = no_restart;
            slot->attenuation = n;
            slot->flags = SFX_PLAYING;
            slot->echo_active = 0;
        }
    }
    driver->flags |= 0x40;
    driver->flags &= ~(0x1000 | SOUND_STOP_SFX) & 0xFFFF;
end:
    driver->sfx_data = NULL;
    driver->requested_sfx = -1;
}
