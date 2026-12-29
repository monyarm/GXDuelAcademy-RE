#ifndef PDA_MAIL_H
#define PDA_MAIL_H

#include "characters.h"
#include "rooms.h"

/* a mail that arrives */
struct NewMail
{
    u16 mail; /* its place in pda_mails */
    Character8 character;
    Room8 room;
};

/* a mail of the PDA (src/data/pda_mails.json) */
struct PdaMail
{
    Character16 character;      /* who tells it; CHARACTER_EVERYONE: nobody */
    enum Expression expression; /* their portrait */
    enum Room room;             /* where they tell it */
    u16 unused_6;
    const char *text;
};
extern const struct PdaMail pda_mails[];

#endif
