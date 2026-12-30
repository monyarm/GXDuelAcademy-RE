#include "global.h"
#include "game/textbox.h"
#include "strings/system_string.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/TextBox.h"

extern struct TextBox PasswordTextBox;
extern u8 PasswordTextCanvas[];
void ReplaceNumberInTemplate(char *out, const char *template, u32 number);
void BeginPasswordCardReveal(void);
void DrawPasswordCardDetails(u16 card);
void AskToBuyPasswordCard(void);
void DrawPasswordBox(u16 frame, u16 frames);
void DrawWideFrameEdge(s32 y);

/* uncovers the card from top to bottom and asks whether to buy it, or tells how many points it takes */
void OfferPasswordCard(void) {
    char text[0x800];
    u32 line = 0;

    switch (PASSWORD_SCREEN->card_step) {
        case 0:
            if (PASSWORD_SCREEN->frames++ > 24) {
                if (PASSWORD_SCREEN->price <= SaveData.duel_points) {
                    PASSWORD_SCREEN->frames = 0;
                    BeginPasswordCardReveal();
                    DrawPasswordCardDetails(PASSWORD_SCREEN->card);
                    PASSWORD_SCREEN->card_step++;
                    break;
                }
                ReplaceNumberInTemplate(text, str_you_need_6_d_7_dp_to_acquire_this_card,
                                        PASSWORD_SCREEN->price);
                InitTextBox(&PasswordTextBox, PasswordTextCanvas, 0x2C0, 15, TEXT_BOX_LARGE_FONT);
                ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, text);
                PASSWORD_SCREEN->card_step = 0;
                PASSWORD_SCREEN->step = PASSWORD_ASK_TO_BUY;
                PASSWORD_SCREEN->box_shown = 1;
                PASSWORD_SCREEN->box = PASSWORD_BOX_MESSAGE;
            }
            DrawPasswordBox(PASSWORD_SCREEN->frames, 24);
            return;
        case 1:
            line = PASSWORD_SCREEN->frames / 4;
            if (line >= SCREEN_HEIGHT) {
                PASSWORD_SCREEN->card_step++;
                REG_DISPCNT &= ~DISPCNT_WIN0;
                PASSWORD_SCREEN->frames = 0;
            } else {
                REG_WIN0V = WINDOW_RANGE_BYTES(line, SCREEN_HEIGHT);
                PASSWORD_SCREEN->frames++;
            }
            if ((u16)(line - 8) <= SCREEN_HEIGHT - 16) DrawWideFrameEdge(line - 1);
            break;
        case 2:
            AskToBuyPasswordCard();
            PASSWORD_SCREEN->card_step = 0;
            PASSWORD_SCREEN->step = PASSWORD_ASK_TO_BUY;
            break;
    }
    DrawPasswordBox(0, 0);
}
