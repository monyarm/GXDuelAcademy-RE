#include "global.h"
#include "structs/DeckPool.h"
#include "structs/Duelist.h"
#include "structs/PromptState.h"
#include "structs/DuelProgress.h"

s32 OpenQuestion(void);
s32 CloseQuestion(void);
s32 RunQuestion(void);
s32 IsDuelTimed(void);

/* 0 when none is shown */
s32 RunMessageOverDuel(void) {
    if (PromptState.open) {
        switch (PromptState.step) {
            case 0:
                if (OpenQuestion()) PromptState.step++;
                return 1;
            case 1:
                if (IsDuelTimed() && DuelProgress.phase_step > 1u && DuelProgress.phase_step <= 8u &&
                    (Duelist[0].timer == 0 || Duelist[1].timer == 0)) {
                    PromptState.step++;
                    return 1;
                }
                if (RunQuestion()) PromptState.step++;
                return 1;
            case 2:
                if (CloseQuestion()) PromptState.step++;
                return 1;
            default:
                PromptState.open = 0;
                return 1;
        }
    }
    return 0;
}

/* both numbers of a timed duel, draft_number in the high byte */
u32 GetTimedDuelNumbers(u32 entry) {
    const u8 *pool = (const u8 *)deck_pool_table;
    u32 offset = entry * sizeof(struct DeckPoolEntry);
    const u8 *low = &pool[16];

    low = offset + low;
    pool += 12;
    return *(offset + pool) << 8 | *low;
}
