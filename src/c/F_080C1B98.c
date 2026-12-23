#include "global.h"
#include "structs/TextState.h"

struct PdaMail
{
    u32 unk_0;
    u32 unk_4;
    const char *text;
};

extern const char *const char_duel_accept_table[], *const char_duel_decline_table[];
extern const struct PdaMail pda_mails[];

/* kind 0: a duelist accepts a duel, 1: declines it, else the number of a mail */
const char *F_080C1B98(u16 kind, u16 duelist) {
    u32 count = 8;

    switch (kind) {
        case 0:
            if (duelist < count) return char_duel_accept_table[duelist];
            break;
        case 1:
            if (duelist < count) return char_duel_decline_table[duelist];
            break;
        default:
            return pda_mails[kind].text;
    }
    return NULL;
}
