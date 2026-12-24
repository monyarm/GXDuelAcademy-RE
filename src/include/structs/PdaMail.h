#ifndef PDA_MAIL_H
#define PDA_MAIL_H

/* a mail that arrives */
struct NewMail
{
    u16 mail; /* its place in pda_mails */
    u8 character;
    u8 room;
};

/* a mail of the PDA (src/data/pda_mails.json) */
struct PdaMail
{
    u16 character; /* it is about; 36: nobody */
    u16 kind;
    u16 value;
    u16 unk_6;
    const char *text;
};
extern const struct PdaMail pda_mails[];

#endif
