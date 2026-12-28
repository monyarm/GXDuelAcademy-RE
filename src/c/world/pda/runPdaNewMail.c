#include "global.h"
#include "game/pda.h"
#include "structs/SysState.h"

s32 OpenNewMail(u32 mail, u32 character, u32 kind, u32 value);
s32 RunMailProgressBar(void);
s32 ScrollDuelistBio(void);
s32 ReadNewMail(void);
s32 CloseNewMail(void);

/* the PDA rings */
void RunPdaNewMail(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) PdaScreen.page_step = 1;
            break;
        case 1:
            if (OpenNewMail(SysState.mail, SysState.mail_character, SysState.mail_expression,
                            SysState.mail_room)) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 2;
            }
            break;
        case 2:
            if (RunMailProgressBar()) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 3;
            }
            break;
        case 3:
            if (ScrollDuelistBio()) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 4;
            }
            break;
        case 4:
            if (ReadNewMail()) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 5;
            }
            break;
        case 5:
            if (CloseNewMail()) {
                SysState.mail_waiting = 0;
                PdaScreen.substep = 0;
                CLOSE_PDA_PAGE();
            }
            break;
    }
}
