#include "global.h"
#include "strings/text_pool.h"
#include "game/steps.h"

u16 RoomUiInit(void);
u16 RoomScriptExecutor(void);
u16 RoomUiUpdate(void);
u16 FadeInRoom(void);
u16 RunEventScript(void);
u16 FadeOutRoom(void);
u16 LeaveRoomForNextDay(void);
u16 LoadRoomScreen(void);
u16 ShowBedtimeThought(void);
u16 EndRoomVisit(void);
u16 ShowYouHaveMail(void);
u16 OpenRoomMenu(void);
u16 ChooseRoomMenuOption(void);
u16 CloseLetterbox(void);
u16 RunRoomMenuOption(void);
u16 LeaveRoomForPda(void);
u16 RunPuzzleMenu(void);
u16 RunRoomTimedDuelSelect(void);
u16 LeaveRoomForWeekend(void);
u16 RunRoomStartAgain(void);
u16 AdvanceTimeInRoom(void);
u16 CreateRoomDateStep(void);
u16 ShowRoomDateStep(void);
u16 ShowMorningThought(void);
u16 EndDay(void);
u16 InitShopStep(void);
u16 RunShopStep(void);
u16 GoToNextPartOfDay(void);
u16 StartExam(void);
u16 LoadExamScreen(void);
u16 FadeInExam(void);
u16 WaitExamTimer(void);
u16 PickExamQuestions(void);
u16 LoadExamQuestion(void);
u16 ShowExamQuestionNumber(void);
u16 ShowExamQuestion(void);
u16 PrepareExamChoices(void);
u16 BlendInExamQuestion(void);
u16 ShowExamChoices(void);
u16 AnswerExamQuestion(void);
u16 ShowAnswerResult(void);
u16 CloseExamQuestion(void);
u16 NextExamQuestion(void);
u16 FadeOutExam(void);
u16 GradeExam(void);
u16 OpenNameEntry(void);
u16 FadeInNameEntry(void);
u16 UpdateNameEntry(void);
u16 FadeOutNameEntry(void);
u16 CloseNameEntry(void);

/* nothing reads this list */
const char *const month_names_unused[] = {
    str_month_january,   str_month_february, str_month_march,    str_month_april,
    str_month_may,       str_month_june,     str_month_july,     str_month_august,
    str_month_september, str_month_october,  str_month_november, str_month_december,
};

/* RunRoom */
const StepFunc room_steps[] = {
    RoomUiInit,     RoomScriptExecutor, RoomUiUpdate,        FadeInRoom,
    RunEventScript, FadeOutRoom,        LeaveRoomForNextDay, NULL,
};

/* RunRoomAtNight */
const StepFunc night_room_steps[] = {
    RoomUiInit,
    LoadRoomScreen,
    FadeInRoom,
    ShowBedtimeThought,
    EndRoomVisit,
    ShowYouHaveMail,
    OpenRoomMenu,
    ChooseRoomMenuOption,
    CloseLetterbox,
    RunRoomMenuOption,
    LeaveRoomForPda,
    RunPuzzleMenu,
    RunRoomTimedDuelSelect,
    LeaveRoomForWeekend,
    RunRoomStartAgain,
    AdvanceTimeInRoom,
    ShowBedtimeThought,
    CreateRoomDateStep,
    ShowRoomDateStep,
    LoadRoomScreen,
    FadeInRoom,
    ShowBedtimeThought,
    ShowMorningThought,
    EndDay,
    NULL,
};

/* RunShopVisit */
const StepFunc shop_visit_steps[] = {
    InitShopStep,
    RunShopStep,
    GoToNextPartOfDay,
    NULL,
};

/* the options of the room's menus, room_menu_lengths of each */
const char *const room_menu_texts[3][4] = {
    {str_go_to_sleep, str_look_at_tutorial, NULL, NULL},
    {str_use_pda, str_go_to_sleep, str_look_at_tutorial, NULL},
    {str_use_pda, str_go_to_sleep, str_look_at_tutorial, str_do_timed_duel},
};

/* RunExamSteps */
const StepFunc exam_steps[] = {
    StartExam,
    LoadExamScreen,
    FadeInExam,
    WaitExamTimer,
    PickExamQuestions,
    LoadExamQuestion,
    ShowExamQuestionNumber,
    ShowExamQuestion,
    PrepareExamChoices,
    BlendInExamQuestion,
    ShowExamChoices,
    AnswerExamQuestion,
    ShowAnswerResult,
    CloseExamQuestion,
    NextExamQuestion,
    FadeOutExam,
    GradeExam,
    NULL,
};

/* where each word lies behind unsuitable_words: the first is "$", the second an empty text amid other data */
const u32 unsuitable_word_offsets[] = {
    0,
#if REGION_EU
    0x376D48,
#elif !REGION_JP
    0x3768B0,
#endif
};

const StepFunc name_entry_steps[] = {
    OpenNameEntry, FadeInNameEntry, UpdateNameEntry, FadeOutNameEntry, CloseNameEntry, NULL,
};
