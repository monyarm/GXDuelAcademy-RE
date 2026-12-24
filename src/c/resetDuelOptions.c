#include "global.h"
#include "structs/DuelEngine.h"

/* the halfwords cleared here are not DuelEngine.option_results: they lie 0x1D800 bytes behind it, in RAM no other
   traced code uses; probably a mistake in the original */
struct ResetArea
{
    struct DuelEngine engine;
    u8 unk_5E4[0x1DB04 - sizeof(struct DuelEngine)];
    u16 cleared[DUEL_OPTION_COUNT];
};

void ResetDuelOptions(void) {
    struct ResetArea *area = (struct ResetArea *)&DuelEngine;
    u32 zero = 0;
    u16 *cleared = area->cleared;
    u32 left = DUEL_OPTION_COUNT;

    do {
        *cleared++ = zero;
    } while (--left != 0);
    area->engine.options_set = 0;
}
