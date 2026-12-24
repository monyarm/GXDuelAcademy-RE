#include "global.h"
#include "characters.h"
#include "structs/PdaMail.h"

/* what a PDA mail is about; the sender of number 36 is nobody and leaves the values as they are */
void GetPdaMail(u16 mail, u16 *character, u16 *kind, u16 *number, u16 *value) {
    if (mail < 50) {
        switch (mail) {
            case 0:
            case 1:
                return;
            case 2:
                *number = mail;
        }
        if (pda_mails[mail].character != 36) {
            *character = pda_mails[mail].character;
            *value = pda_mails[mail].value;
            *kind = pda_mails[mail].kind;
        }
    }
}
