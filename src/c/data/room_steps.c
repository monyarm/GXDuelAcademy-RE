#include "global.h"
#include "game/steps.h"

extern const char text_101[];
extern const char text_102[];
extern const char text_103[];
extern const char text_104[];
extern const char text_105[];
extern const char text_106[];
extern const char text_107[];
extern const char text_108[];
extern const char text_109[];
extern const char text_110[];
extern const char text_111[];
extern const char text_112[];
extern const char text_57[];
extern const char text_56[];
extern const char text_55[];
extern const char text_61[];

u16 RoomUiInit(void);
u16 RoomScriptExecutor(void);
u16 RoomUiUpdate(void);
u16 F_0809E598(void);
u16 F_0809E5E8(void);
u16 F_0809E6B4(void);
u16 F_0809E6F4(void);
u16 F_0809E780(void);
u16 ShowBedtimeThought(void);
u16 F_0809E95C(void);
u16 F_0809EA88(void);
u16 RenderRoomMenu(void);
u16 F_0809F0F4(void);
u16 F_0809F118(void);
u16 RoomMenuInputHandler(void);
u16 F_0809F3DC(void);
u16 F_0809F48C(void);
u16 F_0809F594(void);
u16 F_0809F68C(void);
u16 F_0809F960(void);
u16 F_0809FA8C(void);
u16 F_0809E468(void);
u16 F_0809E4A0(void);
u16 ShowMorningThought(void);
u16 F_0809FB74(void);
u16 F_0809FC40(void);
u16 F_0809FC50(void);
u16 F_0809FC60(void);
u16 RoomHandlerSlot0(void);
u16 RoomHandlerSlot1(void);
u16 RoomHandlerSlot2(void);
u16 RoomHandlerSlot3(void);
u16 RoomHandlerSlot4(void);
u16 RoomHandlerSlot5(void);
u16 F_080A71EC(void);
u16 F_080A72CC(void);
u16 RoomHandlerSlot8(void);
u16 F_080A7558(void);
u16 F_080A7588(void);
u16 F_080A760C(void);
u16 F_080A7828(void);
u16 F_080A7A0C(void);
u16 F_080A7AE8(void);
u16 F_080A7B28(void);
u16 F_080A7B5C(void);
u16 F_080A88AC(void);
u16 F_080A88FC(void);
u16 F_080A9458(void);
u16 F_080A947C(void);
u16 F_080A94DC(void);

/* no direct reference */
const char *const room_interaction_texts[] = {
    text_101, text_102, text_103, text_104, text_105, text_106,
    text_107, text_108, text_109, text_110, text_111, text_112,
};

/* RunRoom */
const StepFunc room_steps[] = {
    RoomUiInit, RoomScriptExecutor, RoomUiUpdate, F_0809E598, F_0809E5E8, F_0809E6B4, F_0809E6F4, NULL,
};

/* RunRoomAtNight */
const StepFunc night_room_steps[] = {
    RoomUiInit, F_0809E780,         F_0809E598,         ShowBedtimeThought, F_0809E95C,
    F_0809EA88, RenderRoomMenu,     F_0809F0F4,         F_0809F118,         RoomMenuInputHandler,
    F_0809F3DC, F_0809F48C,         F_0809F594,         F_0809F68C,         F_0809F960,
    F_0809FA8C, ShowBedtimeThought, F_0809E468,         F_0809E4A0,         F_0809E780,
    F_0809E598, ShowBedtimeThought, ShowMorningThought, F_0809FB74,         NULL,
};

/* RunShopVisit */
const StepFunc shop_visit_steps[] = {
    F_0809FC40,
    F_0809FC50,
    F_0809FC60,
    NULL,
};

/* the options of the room's menus, room_menu_lengths of each */
const char *const room_menu_texts[3][4] = {
    {text_57, text_56, NULL, NULL},
    {text_55, text_57, text_56, NULL},
    {text_55, text_57, text_56, text_61},
};

/* DispatchRoomMenuHandler */
const StepFunc room_menu_steps[] = {
    RoomHandlerSlot0, RoomHandlerSlot1, RoomHandlerSlot2,
    RoomHandlerSlot3, RoomHandlerSlot4, RoomHandlerSlot5,
    F_080A71EC,       F_080A72CC,       RoomHandlerSlot8,
    F_080A7558,       F_080A7588,       F_080A760C,
    F_080A7828,       F_080A7A0C,       F_080A7AE8,
    F_080A7B28,       F_080A7B5C,       NULL,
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
    F_080A88AC, F_080A88FC, F_080A9458, F_080A947C, F_080A94DC, NULL,
};
