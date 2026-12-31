#include "global.h"
#include "game/mail.h"
#include "structs/PdaMail.h"

extern const char *const char_duel_accept_table[], *const char_duel_decline_table[];

/* what a mail says; the answers to a duel are each duelist's own */
const char *GetDuelistReply(u16 mail, u16 duelist) {
    u32 count = 8;

    switch (mail) {
        case MAIL_ACCEPTS_DUEL:
            if (duelist < count) return char_duel_accept_table[duelist];
            break;
        case MAIL_DECLINES_DUEL:
            if (duelist < count) return char_duel_decline_table[duelist];
            break;
        default:
            return pda_mails[mail].text;
    }
    return NULL;
}
