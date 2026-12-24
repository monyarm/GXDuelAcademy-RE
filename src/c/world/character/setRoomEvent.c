#include "global.h"
#include "characters.h"
#include "structs/SaveData.h"

u32 GetJadenEvent(u32 room), GetSyrusEvent(u32 room), GetChumleyEvent(u32 room), GetBastionEvent(u32 room),
    GetAlexisEvent(u32 room), GetChazzEvent(u32 room), GetZaneEvent(u32 room), GetCrowlerEvent(u32 room),
    GetBannerEvent(u32 room), GetFontaineEvent(u32 room), GetSartyrEvent(u32 room), GetJasmineEvent(u32 room),
    GetMindyEvent(u32 room), GetBrierEvent(u32 room), GetBeauregardEvent(u32 room), GetDimitriEvent(u32 room),
    GetDamonEvent(u32 room), GetTorreyEvent(u32 room), GetBlairEvent(u32 room), GetBlair1Event(u32 room),
    GetGerardEvent(u32 room), GetCronyAEvent(u32 room), GetCronyBEvent(u32 room),
    GetShadowDuelistEvent(u32 room), GetMysteryDuelistEvent(u32 room), GetCharacter27Event(u32 room),
    GetSheppardEvent(u32 room), GetDorothyEvent(u32 room), GetSadieEvent(u32 room), GetProctorEvent(u32 room);

#define CASE(character, get) \
    case character:          \
        event = get(room);   \
        break

/* sets the event of talking to the character who is in a room */
void SetRoomEvent(s32 character, s32 room) {
    u32 event = 0;

    switch (character) {
        CASE(CHARACTER_JADEN, GetJadenEvent);
        CASE(CHARACTER_SYRUS, GetSyrusEvent);
        CASE(CHARACTER_CHUMLEY, GetChumleyEvent);
        CASE(CHARACTER_BASTION, GetBastionEvent);
        CASE(CHARACTER_ALEXIS, GetAlexisEvent);
        CASE(CHARACTER_CHAZZ, GetChazzEvent);
        CASE(CHARACTER_ZANE, GetZaneEvent);
        CASE(CHARACTER_CROWLER, GetCrowlerEvent);
        CASE(CHARACTER_BANNER, GetBannerEvent);
        CASE(CHARACTER_FONTAINE, GetFontaineEvent);
        CASE(CHARACTER_SARTYR, GetSartyrEvent);
        CASE(CHARACTER_JASMINE, GetJasmineEvent);
        CASE(CHARACTER_MINDY, GetMindyEvent);
        CASE(CHARACTER_BRIER, GetBrierEvent);
        CASE(CHARACTER_BEAUREGARD, GetBeauregardEvent);
        CASE(CHARACTER_DIMITRI, GetDimitriEvent);
        CASE(CHARACTER_DAMON, GetDamonEvent);
        CASE(CHARACTER_TORREY, GetTorreyEvent);
        CASE(CHARACTER_BLAIR, GetBlairEvent);
        CASE(CHARACTER_BLAIR_1, GetBlair1Event);
        CASE(CHARACTER_GERARD, GetGerardEvent);
        CASE(CHARACTER_CRONY_A, GetCronyAEvent);
        CASE(CHARACTER_CRONY_B, GetCronyBEvent);
        CASE(CHARACTER_SHADOW_DUELIST, GetShadowDuelistEvent);
        CASE(CHARACTER_MYSTERY_DUELIST, GetMysteryDuelistEvent);
        CASE(27, GetCharacter27Event);
        CASE(CHARACTER_SHEPPARD, GetSheppardEvent);
        CASE(CHARACTER_DOROTHY, GetDorothyEvent);
        CASE(CHARACTER_SADIE, GetSadieEvent);
        CASE(CHARACTER_PROCTOR, GetProctorEvent);
    }
    SaveData.rooms[room].event = event;
}
