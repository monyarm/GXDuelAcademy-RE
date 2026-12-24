#include "global.h"
#include "event_ids.h"
#include "characters.h"
#include "structs/SysState.h"

/* if there is one */
u32 SendMailOfEvent(s32 event) {
    u32 mail = 0, character = 0, value = 0;

    if (event == EVENT_CARD_LIMITS_EVE) {
        mail = 3;
        character = CHARACTER_PROCTOR;
        value = 2;
    }
    if (mail != 0) {
        SysState.mail_waiting = 1;
        SysState.mail = mail;
        SysState.mail_character = character;
        SysState.mail_value = (u16)value;
        return 1;
    }
    return 0;
}
