#include "global.h"
#include "characters.h"
#include "game/mail.h"
#include "structs/PdaMail.h"

/* who tells a mail, with which face and where; nobody leaves the values as they are */
void GetPdaMail(u16 mail, u16 *character, u16 *expression, u16 *number, u16 *room) {
    if (mail < 50) {
        switch (mail) {
            case MAIL_ACCEPTS_DUEL:
            case MAIL_DECLINES_DUEL:
                return;
            case 2:
                *number = mail;
        }
        if (pda_mails[mail].character != CHARACTER_EVERYONE) {
            *character = pda_mails[mail].character;
            *room = pda_mails[mail].room;
            *expression = pda_mails[mail].expression;
        }
    }
}
