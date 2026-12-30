#include "global.h"
#include "game/steps.h"
#include "strings/debug_strings.h"

u16 OpenDialogueBox(void);
u16 FormatTextProcessor(void);
u16 ShowNextLetters(void);
u16 ProcessDialogueFormatCodes(void);
u16 ScrollDialogue(void);
u16 WaitForDialogueAdvance(void);
u16 ScrollDialogueAway(void);
u16 RunTextFunction(void);
u16 CloseDialogueBox(void);
u16 FinishDialogue(void);

/* what the format code for a music note shows */
const char *const music_note_text = str_music_note;

/* DialogUpdateAndCheckBusy */
const StepFunc dialogue_steps[] = {
    OpenDialogueBox,
    FormatTextProcessor,
    ShowNextLetters,
    ProcessDialogueFormatCodes,
    ScrollDialogue,
    WaitForDialogueAdvance,
    ScrollDialogueAway,
    RunTextFunction,
    CloseDialogueBox,
    FinishDialogue,
    NULL,
};

const u16 thresholds_17F0DC4[] = {112, 450, 1800, 16200};
