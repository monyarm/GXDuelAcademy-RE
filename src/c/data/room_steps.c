#include "global.h"
#include "strings/text_pool.h"
#include "game/steps.h"

u16 RoomUiInit(void);
u16 RoomScriptExecutor(void);
u16 RoomUiUpdate(void);
u16 FadeInRoom(void);
u16 F_0809E5E8(void);
u16 FadeOutRoom(void);
u16 LeaveRoomForNextDay(void);
u16 LoadRoomScreen(void);
u16 ShowBedtimeThought(void);
u16 EndRoomVisit(void);
u16 F_0809EA88(void);
u16 RenderRoomMenu(void);
u16 F_0809F0F4(void);
u16 CloseLetterbox(void);
u16 RoomMenuInputHandler(void);
u16 LeaveRoomForPda(void);
u16 RunPuzzleMenu(void);
u16 RunRoomTimedDuelSelect(void);
u16 F_0809F68C(void);
u16 RunRoomStartAgain(void);
u16 AdvanceTimeInRoom(void);
u16 F_0809E468(void);
u16 F_0809E4A0(void);
u16 ShowMorningThought(void);
u16 EndDay(void);
u16 InitShopStep(void);
u16 RunShopStep(void);
u16 GoToNextPartOfDay(void);
u16 RoomHandlerSlot0(void);
u16 RoomHandlerSlot1(void);
u16 RoomHandlerSlot2(void);
u16 RoomHandlerSlot3(void);
u16 RoomHandlerSlot4(void);
u16 RoomHandlerSlot5(void);
u16 RunExamGauge(void);
u16 F_080A72CC(void);
u16 RoomHandlerSlot8(void);
u16 F_080A7558(void);
u16 F_080A7588(void);
u16 F_080A760C(void);
u16 F_080A7828(void);
u16 OpenExamScreen(void);
u16 F_080A7AE8(void);
u16 FadeOutExam(void);
u16 GradeExam(void);
u16 F_080A88AC(void);
u16 FadeInNameEntry(void);
u16 F_080A9458(void);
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
    RoomUiInit, RoomScriptExecutor, RoomUiUpdate,        FadeInRoom,
    F_0809E5E8, FadeOutRoom,        LeaveRoomForNextDay, NULL,
};

/* RunRoomAtNight */
const StepFunc night_room_steps[] = {
    RoomUiInit,
    LoadRoomScreen,
    FadeInRoom,
    ShowBedtimeThought,
    EndRoomVisit,
    F_0809EA88,
    RenderRoomMenu,
    F_0809F0F4,
    CloseLetterbox,
    RoomMenuInputHandler,
    LeaveRoomForPda,
    RunPuzzleMenu,
    RunRoomTimedDuelSelect,
    F_0809F68C,
    RunRoomStartAgain,
    AdvanceTimeInRoom,
    ShowBedtimeThought,
    F_0809E468,
    F_0809E4A0,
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

/* DispatchRoomMenuHandler */
const StepFunc room_menu_steps[] = {
    RoomHandlerSlot0, RoomHandlerSlot1, RoomHandlerSlot2,
    RoomHandlerSlot3, RoomHandlerSlot4, RoomHandlerSlot5,
    RunExamGauge,     F_080A72CC,       RoomHandlerSlot8,
    F_080A7558,       F_080A7588,       F_080A760C,
    F_080A7828,       OpenExamScreen,   F_080A7AE8,
    FadeOutExam,      GradeExam,        NULL,
};

/* offsets of texts from pack_bitmap_table - 2, which F_080A843C searches for the entered name */
const u32 D_097EDB44[] = {
    0,
#if defined(REGION_EU)
    0x376D48,
#elif !defined(REGION_JP)
    0x3768B0,
#endif
};

/* RunNameEntry */
const StepFunc name_entry_steps[] = {
    F_080A88AC, FadeInNameEntry, F_080A9458, FadeOutNameEntry, CloseNameEntry, NULL,
};
