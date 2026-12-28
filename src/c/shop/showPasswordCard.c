#include "global.h"
#include "structs/ScreenWork.h"

extern u8 PasswordTextCanvas[];
extern struct SpriteList PasswordSprites;
u16 FadeOutPasswordScreen(void);
void OpenCardDetailScreen(u16 card, u16 frames_left, struct SpriteList *sprites, void *text_canvas);
u16 RunCardDetailScreen(void);
void LoadPasswordScreenGraphics(void);
void DrawPasswordCardDetails(u16 card);
u16 FadeInPasswordScreen(void);
void AskToBuyPasswordCard(void);

/* asks whether to buy it */
void ShowPasswordCard(void) {
    switch (PASSWORD_SCREEN->card_step) {
        case 0:
            if (FadeOutPasswordScreen()) {
                OpenCardDetailScreen(PASSWORD_SCREEN->card, 0, &PasswordSprites, PasswordTextCanvas);
                PASSWORD_SCREEN->card_step++;
            }
            break;
        case 1:
            if (RunCardDetailScreen()) {
                LoadPasswordScreenGraphics();
                DrawPasswordCardDetails(PASSWORD_SCREEN->card);
                REG_DISPCNT |= DISPCNT_BG2;
                PASSWORD_SCREEN->card_step++;
            }
            break;
        case 2:
            if (FadeInPasswordScreen()) {
                AskToBuyPasswordCard();
                PASSWORD_SCREEN->showing_card = 0;
                PASSWORD_SCREEN->card_step = 0;
            }
            break;
    }
}
