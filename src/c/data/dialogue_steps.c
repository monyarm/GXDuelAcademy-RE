#include "global.h"
#include "game/steps.h"

u16 OpenDialogueBox(void);
u16 FormatTextProcessor(void);
u16 F_080BCB84(void);
u16 F_080BCCB4(void);
u16 ScrollDialogue(void);
u16 F_080BCF3C(void);
u16 CloseRoomTextBox(void);
u16 F_080BD19C(void);
u16 CloseDialogueBox(void);
u16 F_080BD358(void);

extern const u8 table_17D738C[];

const u8 *const D_097F0D94 = table_17D738C + 0xC;

/* DialogUpdateAndCheckBusy */
const StepFunc dialogue_steps[] = {
    OpenDialogueBox,  FormatTextProcessor, F_080BCB84,       F_080BCCB4, ScrollDialogue, F_080BCF3C,
    CloseRoomTextBox, F_080BD19C,          CloseDialogueBox, F_080BD358, NULL,
};

const u16 thresholds_17F0DC4[] = {112, 450, 1800, 16200};
