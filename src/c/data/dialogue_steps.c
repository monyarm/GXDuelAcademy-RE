#include "global.h"
#include "game/steps.h"

u16 OpenDialogueBox(void);
u16 FormatTextProcessor(void);
u16 ShowNextLetters(void);
u16 ProcessDialogueFormatCodes(void);
u16 ScrollDialogue(void);
u16 WaitForDialogueAdvance(void);
u16 CloseRoomTextBox(void);
u16 RunTextFunction(void);
u16 CloseDialogueBox(void);
u16 FinishDialogue(void);

extern const u8 table_17D738C[];

const u8 *const D_097F0D94 = table_17D738C + 0xC;

/* DialogUpdateAndCheckBusy */
const StepFunc dialogue_steps[] = {
    OpenDialogueBox,
    FormatTextProcessor,
    ShowNextLetters,
    ProcessDialogueFormatCodes,
    ScrollDialogue,
    WaitForDialogueAdvance,
    CloseRoomTextBox,
    RunTextFunction,
    CloseDialogueBox,
    FinishDialogue,
    NULL,
};

const u16 thresholds_17F0DC4[] = {112, 450, 1800, 16200};
