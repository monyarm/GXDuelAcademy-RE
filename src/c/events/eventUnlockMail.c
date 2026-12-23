#include "global.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "strings/text_pool.h"

extern char MessageText[];
const char *LoadDuelistFullName(u32 character);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *name);
void StartMessage(const char *text, u32 a);
s32 RunMessage(void);
void UpdateHeadChecksum(void);

/* mail can now be sent to a character; says so when it is new */
s32 EventUnlockMail(const u16 *args) {
    s32 done = 0;
    s32 character = args[0];
    char *text = MessageText;

    if (!RoomState.command_started) {
        if (SaveData.characters[character].mail_unlocked) return 1;
        SaveData.characters[character].mail_unlocked = 1;
        ReplaceStringInTemplate2(text, str_can_now_send_mail_to, LoadDuelistFullName(character));
        StartMessage(text, 12);
        RoomState.command_started = 1;
    }
    if (RunMessage() == 5) {
        UpdateHeadChecksum();
        done = 1;
    }
    return done;
}
