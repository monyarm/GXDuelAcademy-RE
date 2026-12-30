#include "global.h"
#include "audio_ids.h"
#include "game/textbox.h"
#include "strings/system_string.h"
#include "structs/OptionPicker.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"
#include "structs/TextBox.h"

extern struct TextBox PasswordTextBox;
extern struct OptionPicker PasswordPicker;
extern u8 PasswordTextCanvas[];
void PlaySfx(enum Sound sound);
void InitOptionPicker(struct OptionPicker *picker, void *canvas, u32 tile, u32 palette, u32 width,
                      enum OptionPickerFlag flags);
void PickYesOrNo(u32 option, u32 x, u32 y);

/* up and down change the digit at the cursor, left and right move it; B asks whether to stop */
void EnterPassword(void) {
    if (SysState.keys_pressed & KEY_UP) {
        PASSWORD_SCREEN->digits[PASSWORD_SCREEN->cursor] += 9;
        PASSWORD_SCREEN->digits[PASSWORD_SCREEN->cursor] %= 10u;
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        PASSWORD_SCREEN->digits[PASSWORD_SCREEN->cursor]++;
        PASSWORD_SCREEN->digits[PASSWORD_SCREEN->cursor] %= 10u;
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_LEFT) {
        if (PASSWORD_SCREEN->cursor != 0) {
            PASSWORD_SCREEN->cursor--;
            PlaySfx(SOUND_CURSOR);
        } else PlaySfx(SOUND_ERROR);
    }
    if (SysState.keys_pressed & KEY_RIGHT) {
        if (PASSWORD_SCREEN->cursor < 7u) {
            PASSWORD_SCREEN->cursor++;
            if (PASSWORD_SCREEN->last < (u32)PASSWORD_SCREEN->cursor)
                PASSWORD_SCREEN->last = PASSWORD_SCREEN->cursor;
            if (PASSWORD_SCREEN->last == 7) PASSWORD_SCREEN->step = PASSWORD_ALL_DIGITS;
            PlaySfx(SOUND_CURSOR);
        } else PlaySfx(SOUND_ERROR);
    }
    if (SysState.keys_pressed & KEY_B) {
        InitTextBox(&PasswordTextBox, PasswordTextCanvas, 0x2C0, 15, 6);
        ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, str_stop_entering_password);
        InitOptionPicker(&PasswordPicker, PasswordTextCanvas, 0x280, 14, 22, OPTION_PICKER_CANCEL);
        PickYesOrNo(1, 120, 128);
        PASSWORD_SCREEN->picker_shown = 0;
        PASSWORD_SCREEN->box_shown = 1;
        PASSWORD_SCREEN->box = PASSWORD_BOX_STOP;
        PlaySfx(SOUND_CANCEL);
    }
}
