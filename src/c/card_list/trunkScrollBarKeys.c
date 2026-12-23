#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/SysState.h"

extern struct
{
    u8 unk_0[3];
    u8 unk_3_0:4;
    u16 unk_3_4:8 __attribute__((packed));
} UnkRam_02019DA8;

DEFINE_SCROLL_BAR_KEYS(TrunkScrollBarKeys, UnkRam_02019DA8.unk_3_4 = 0)
