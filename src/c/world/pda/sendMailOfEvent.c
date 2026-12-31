#include "global.h"
#include "event_ids.h"
#include "characters.h"
#include "game/mail.h"

/* if there is one */
u32 SendMailOfEvent(s32 event) {
    u32 mail = 0, character = 0, value = 0;

    if (event == EVENT_CARD_LIMITS_EVE) {
        mail = MAIL_NEXT_BANLIST;
        character = CHARACTER_PROCTOR;
        value = 2;
    }
    if (mail != 0) {
        SEND_MAIL(mail, character, value)
        return 1;
    }
    return 0;
}
