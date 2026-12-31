#ifndef GAME_MAIL_H
#define GAME_MAIL_H

#include "structs/SysState.h"

/* the mails code knows by number (pda_mails) */
enum Mail
{
    MAIL_ACCEPTS_DUEL = 0,
    MAIL_DECLINES_DUEL = 1,
    MAIL_NEXT_BANLIST = 3, /* the next ban list holds from now on */
};

/* the PDA opens with it (RunPdaNewMail) */
#define SEND_MAIL(number, from, in_room) \
    {                                    \
        SysState.mail_waiting = 1;       \
        SysState.mail = number;          \
        SysState.mail_character = from;  \
        SysState.mail_room = in_room;    \
    }

#endif
