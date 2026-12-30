#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/PdaScreen.h"
#include "audio_ids.h"
#include "game/pda.h"
#include "game/steps.h"
#include "game/textbox.h"
#include "strings/system_string.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "structs/TextBox.h"

extern u8 PdaTextCanvas[];
extern struct TextBox PdaTextBox;
extern const StepFunc pda_pages[];
void PlaySfx(enum Sound sound);
void PulsePdaCursor(void);
void DrawPdaPageHeader(void);
void RunPdaNewMail(void);
u16 DeckExceedsCardLimits(u16 deck);

/* the menu's columns by turns have two icons and one between them: 0 1 | 2 | 3 4 | 5 | 6 7 */
#define ROW()          (PdaScreen.entry % 3)
#define ENTRY_AFTER(n) ((u16)(PdaScreen.entry + (n)))

/* leaves a column of one icon for the row the cursor was in before, or that the player holds */
#define CHOOSE_ROW()                                             \
    if (SysState.keys_held & KEY_UP) PdaScreen.entry_bottom = 0; \
    if (SysState.keys_held & KEY_DOWN) PdaScreen.entry_bottom = 1;

/* the PDA's menu; 1 when the player leaves the PDA */
s32 RunPdaPage(void) {
    u32 entry;

    if (SysState.mail_waiting) {
        if (PdaScreen.slide == PDA_GONE || PdaScreen.slide_distance == PDA_MENU_DISTANCES) {
            PdaScreen.slide = PDA_GONE;
        } else {
            PDA_SLIDE_OUT();
        }
        PdaScreen.page_step = 0;
        PdaScreen.page = RunPdaNewMail;
        return 0;
    }
    if (PdaScreen.text_box_shown && RunTextBox(0)) PdaScreen.text_box_shown = 0;
    PulsePdaCursor();
    if (!DrawPdaMenu()) return 0;
    if (PdaScreen.text_box_shown) return 0;
    entry = PdaScreen.entry;
    if (SysState.keys_pressed & KEY_UP && ROW() == 1) {
        PdaScreen.entry--;
        PdaScreen.entry_bottom = 0;
    }
    if (SysState.keys_pressed & KEY_DOWN && ROW() == 0) {
        PdaScreen.entry++;
        PdaScreen.entry_bottom = 1;
    }
    if (SysState.keys_pressed & KEY_LEFT && PdaScreen.entry > 1u) {
        if (ROW() == 2) {
            CHOOSE_ROW()
            PdaScreen.entry = ENTRY_AFTER(-2) + PdaScreen.entry_bottom;
        } else PdaScreen.entry = ENTRY_AFTER(-1) - ROW();
    }
    if (SysState.keys_pressed & KEY_RIGHT && PdaScreen.entry < 6u) {
        if (ROW() == 2) {
            CHOOSE_ROW()
            PdaScreen.entry = ENTRY_AFTER(1) + PdaScreen.entry_bottom;
        } else PdaScreen.entry = ENTRY_AFTER(2) - ROW();
    }
    if (entry != PdaScreen.entry) {
        /* passes over the page that is not there */
        if (PdaScreen.on_ds && PdaScreen.entry == PDA_TRANSMIT) {
            if (entry == PDA_OPTION) PdaScreen.entry = PDA_SEND_MAIL;
            if (entry == PDA_SEND_MAIL) PdaScreen.entry = PDA_OPTION;
            PdaScreen.entry_bottom = 0;
        }
        DrawPdaPageHeader();
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_A) {
        PDA_SLIDE_OUT();
        PdaScreen.page_step = 0;
        PdaScreen.page = (void (*)(void))pda_pages[PdaScreen.entry];
        PlaySfx(SOUND_CONFIRM);
    } else if (SysState.keys_pressed & KEY_B) {
        if (!DeckExceedsCardLimits(SAVE_DECK)) {
            PDA_SLIDE_OUT();
            PlaySfx(SOUND_CANCEL);
            return 1;
        }
        InitTextBox(&PdaTextBox, PdaTextCanvas, 128, 1, TEXT_BOX_LARGE_FONT);
        ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, str_you_have_too_many_forbidden_limited_card);
        PdaScreen.text_box_shown = 1;
        PlaySfx(SOUND_ERROR);
    }
    return 0;
}
