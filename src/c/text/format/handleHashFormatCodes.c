#include "global.h"
#include "structs/SysState.h"

u32 ParseDecimalDigits(const u8 *text, u32 digits);

struct FormatWork
{
    u8 unk_0[0x17C];
    u16 unk_17C[1];
};
struct SysWork
{
    u8 pad[0x1C8];
    struct FormatWork *work;
};

s32 HandleHashFormatCodes(const u8 *text) {
    struct FormatWork *work = ((struct SysWork *)&SysState)->work;
    s32 code = text[1];
    register s32 code2 asm("r2");
    asm("add %0, %1, #0" : "=r"(code2) : "r"(code));

    if (work == NULL || text[0] != '#') return 0;
    if (code == 'k') goto ret2;
    if (code > 'k') goto right;
    if (code == '>') goto parse;
    if (code > '>') goto e;
    if (code == '#') goto ret2;
    goto ret1;
e:
    if (code == 'e') goto ret2;
    goto ret1;
right:
    if (code2 == 'n') goto ret2;
    if (code2 != 'r') goto ret1;
ret2:
    return 2;
parse:
    return work->unk_17C[ParseDecimalDigits(text + 2, 1)] + 3;
ret1:
    return 1;
}
