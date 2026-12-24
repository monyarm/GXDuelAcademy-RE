#include "global.h"
#include "structs/PdaMail.h"

extern const char *const char_duel_accept_table[], *const char_duel_decline_table[];

/* kind 0: a duelist accepts a duel, 1: declines it, else the number of a mail */
const char *GetDuelistReply(u16 kind, u16 duelist) {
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
