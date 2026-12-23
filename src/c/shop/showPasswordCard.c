#include "global.h"
#include "structs/ScreenWork.h"

struct PasswordWork
{
    u8 unk_0[10];
    u16 card;
    u8 unk_C[4];
    u8 unk_10_0:4;
    u8 unk_10_4:1;
    u8 unk_10_5:3;
    u8 unk_11[2];
    u8 unk_13_0:4;
    u16 view_step:8 __attribute__((packed));
    u8 unk_14_4:4;
    u8 unk_15[3];
};
#define WORK ((struct PasswordWork *)&ScreenWork)

extern u8 UnkRam_0202B540[];
extern u8 ScreenWork_[] asm("ScreenWork");
u16 F_080D6174(void);
void OpenCardDetailScreen(u16 card, u16 a, void *b, void *text_canvas);
u16 RunCardDetailScreen(void);
void F_080D6EDC(void);
void F_080D6A70(u16 card);
u16 F_080D57D8(void);
void AskToBuyPasswordCard(void);

/* shows the password's card, and asks whether to buy it */
void ShowPasswordCard(void) {
    switch (WORK->view_step) {
        case 0:
            if (F_080D6174()) {
                OpenCardDetailScreen(WORK->card, 0, ScreenWork_ + 0x20, UnkRam_0202B540);
                WORK->view_step++;
            }
            break;
        case 1:
            if (RunCardDetailScreen()) {
                F_080D6EDC();
                F_080D6A70(WORK->card);
                REG_DISPCNT |= DISPCNT_BG2;
                WORK->view_step++;
            }
            break;
        case 2:
            if (F_080D57D8()) {
                AskToBuyPasswordCard();
                WORK->unk_10_4 = 0;
                WORK->view_step = 0;
            }
            break;
    }
}
