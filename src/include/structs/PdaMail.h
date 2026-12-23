#ifndef PDA_MAIL_H
#define PDA_MAIL_H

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
