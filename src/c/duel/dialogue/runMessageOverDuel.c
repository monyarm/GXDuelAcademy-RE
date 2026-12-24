#include "global.h"
#include "structs/DeckPool.h"
#include "structs/Duelist.h"
#include "structs/PromptState.h"
#include "structs/Unk19EE0.h"

s32 F_08009814(void);
s32 F_08009824(void);
s32 F_08009C94(void);
s32 CheckDuelPhaseValid(void);

/* runs a message over the duel; 0 when none is shown */
s32 RunMessageOverDuel(void) {
    if (PromptState.unk_0_0) {
        switch (PromptState.unk_818) {
            case 0:
                if (F_08009814()) PromptState.unk_818++;
                return 1;
            case 1:
                if (CheckDuelPhaseValid() && UnkRam_02019EE0.phase_step > 1u &&
                    UnkRam_02019EE0.phase_step <= 8u && (Duelist[0].timer == 0 || Duelist[1].timer == 0)) {
                    PromptState.unk_818++;
                    return 1;
                }
                if (F_08009C94()) PromptState.unk_818++;
                return 1;
            case 2:
                if (F_08009824()) PromptState.unk_818++;
                return 1;
            default:
                PromptState.unk_0_0 = 0;
                return 1;
        }
    }
    return 0;
}

/* the bytes unk_C and unk_10 of a deck pool entry */
u32 F_08079FC0(u32 entry) {
    const u8 *pool = (const u8 *)deck_pool_table;
    u32 offset = entry * sizeof(struct DeckPoolEntry);
    const u8 *low = &pool[16];

    low = offset + low;
    pool += 12;
    return *(offset + pool) << 8 | *low;
}
