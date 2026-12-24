#include "global.h"
#include "characters.h"
#include "structs/SaveData.h"

u32 GetJadenAppointmentEvent(void), GetSyrusAppointmentEvent(void), GetChumleyAppointmentEvent(void),
    GetBastionAppointmentEvent(void), GetAlexisAppointmentEvent(void), GetChazzAppointmentEvent(void),
    GetZaneAppointmentEvent(void), GetCrowlerAppointmentEvent(void), GetBannerAppointmentEvent(void),
    GetFontaineAppointmentEvent(void), GetSartyrAppointmentEvent(void), GetJasmineAppointmentEvent(void),
    GetMindyAppointmentEvent(void), GetBrierAppointmentEvent(void), GetBeauregardAppointmentEvent(void),
    GetDimitriAppointmentEvent(void), GetDamonAppointmentEvent(void), GetTorreyAppointmentEvent(void),
    GetBlairAppointmentEvent(void), GetBlair1AppointmentEvent(void), GetGerardAppointmentEvent(void),
    GetCronyAAppointmentEvent(void), GetCronyBAppointmentEvent(void), GetShadowDuelistAppointmentEvent(void),
    GetMysteryDuelistAppointmentEvent(void), GetCharacter27AppointmentEvent(void),
    GetSheppardAppointmentEvent(void), GetDorothyAppointmentEvent(void), GetSadieAppointmentEvent(void),
    GetProctorAppointmentEvent(void);

#define CASE(character, get) \
    case character:          \
        event = get();       \
        break

/* sets the event of the duel appointment with a character in a room */
u32 SetRoomAppointmentEvent(s32 character, s32 room) {
    u32 event = 0;

    switch (character) {
        CASE(CHARACTER_JADEN, GetJadenAppointmentEvent);
        CASE(CHARACTER_SYRUS, GetSyrusAppointmentEvent);
        CASE(CHARACTER_CHUMLEY, GetChumleyAppointmentEvent);
        CASE(CHARACTER_BASTION, GetBastionAppointmentEvent);
        CASE(CHARACTER_ALEXIS, GetAlexisAppointmentEvent);
        CASE(CHARACTER_CHAZZ, GetChazzAppointmentEvent);
        CASE(CHARACTER_ZANE, GetZaneAppointmentEvent);
        CASE(CHARACTER_CROWLER, GetCrowlerAppointmentEvent);
        CASE(CHARACTER_BANNER, GetBannerAppointmentEvent);
        CASE(CHARACTER_FONTAINE, GetFontaineAppointmentEvent);
        CASE(CHARACTER_SARTYR, GetSartyrAppointmentEvent);
        CASE(CHARACTER_JASMINE, GetJasmineAppointmentEvent);
        CASE(CHARACTER_MINDY, GetMindyAppointmentEvent);
        CASE(CHARACTER_BRIER, GetBrierAppointmentEvent);
        CASE(CHARACTER_BEAUREGARD, GetBeauregardAppointmentEvent);
        CASE(CHARACTER_DIMITRI, GetDimitriAppointmentEvent);
        CASE(CHARACTER_DAMON, GetDamonAppointmentEvent);
        CASE(CHARACTER_TORREY, GetTorreyAppointmentEvent);
        CASE(CHARACTER_BLAIR, GetBlairAppointmentEvent);
        CASE(CHARACTER_BLAIR_1, GetBlair1AppointmentEvent);
        CASE(CHARACTER_GERARD, GetGerardAppointmentEvent);
        CASE(CHARACTER_CRONY_A, GetCronyAAppointmentEvent);
        CASE(CHARACTER_CRONY_B, GetCronyBAppointmentEvent);
        CASE(CHARACTER_SHADOW_DUELIST, GetShadowDuelistAppointmentEvent);
        CASE(CHARACTER_MYSTERY_DUELIST, GetMysteryDuelistAppointmentEvent);
        CASE(27, GetCharacter27AppointmentEvent);
        CASE(CHARACTER_SHEPPARD, GetSheppardAppointmentEvent);
        CASE(CHARACTER_DOROTHY, GetDorothyAppointmentEvent);
        CASE(CHARACTER_SADIE, GetSadieAppointmentEvent);
        CASE(CHARACTER_PROCTOR, GetProctorAppointmentEvent);
    }
    SaveData.rooms[room].event = event;
    return event;
}
