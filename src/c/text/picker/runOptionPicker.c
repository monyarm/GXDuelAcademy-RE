#include "global.h"
#include "structs/OptionPicker.h"
#include "audio_ids.h"
#include "structs/SaveData.h"
#include "game/bg.h"
#include "structs/SysState.h"

void AnimateOptionPickerArrows(void);
void ClearOptionPicker(void);
void DrawOptionPicker(void);
u32 ChangePickerOption(u32 option);
void PlaySfx(enum Sound sound);

/* runs the option picker for a frame; returns the picked option + 1 (count + 1: canceled), 0 before that */
u32 RunOptionPicker(void) {
    struct OptionPicker *picker = SysState.option_picker;
    u32 picked = 0;

    if (picker == NULL) return;
    switch (picker->step) {
        case OPTION_PICKER_IDLE:
            if (SysState.keys_pressed & KEY_LEFT && picker->option != 0) {
                PlaySfx(SOUND_CURSOR);
                picker->option--;
                picker->moved_right = 0;
                picker->step = OPTION_PICKER_CHANGING;
            } else if (SysState.keys_pressed & KEY_RIGHT && picker->option < picker->count - 1) {
                PlaySfx(SOUND_CURSOR);
                picker->option++;
                picker->moved_right = 1;
                picker->step = OPTION_PICKER_CHANGING;
            } else if (SysState.keys_pressed & KEY_A) {
                PlaySfx(SOUND_CONFIRM);
                picker->step = OPTION_PICKER_PICKED;
            } else if (picker->flags & OPTION_PICKER_CANCEL && SysState.keys_pressed & KEY_B) {
                PlaySfx(SOUND_CANCEL);
                picker->option = picker->count;
                picker->step = OPTION_PICKER_PICKED;
            }
            break;
        case OPTION_PICKER_CHANGING:
            if (ChangePickerOption(picker->option) == 1) picker->step = OPTION_PICKER_IDLE;
            break;
        case OPTION_PICKER_PICKED:
            picker->step = OPTION_PICKER_CLOSED;
            break;
        case OPTION_PICKER_CLOSED:
            ClearOptionPicker();
            picked = picker->option + 1;
            break;
    }
    DrawOptionPicker();
    picker->arrow_frame += SAVE_ANIMATION_SPEED + 1;
    while (picker->arrow_frame > 35u) {
        picker->arrow_frame -= 36;
        AnimateOptionPickerArrows();
    }
    return picked;
}
