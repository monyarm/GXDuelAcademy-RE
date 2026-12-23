#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

struct Question
{
    u16 unk_0[9];
    u16 text;
};
extern const u32 exam_offset_table[];
extern const u8 exam_data[];
void ReplaceCardnameInTemplate(const void *question, const u8 *text, void *dst, u32);

/* writes an exam question's text; ^NNN stands for that of question NNN */
void WriteExamQuestion(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    const struct Question *question =
        (const struct Question *)(exam_offset_table[*(u16 *)&screen->unk_1E[0]] + exam_data);
    const u8 *text = question->text + (const u8 *)question;
    void *dst = screen->unk_58;

    if (text[0] == '^') {
        s32 number = (text[1] - '0') * 100 + (text[2] - '0') * 10 + (text[3] - '0');
        u32 other = exam_offset_table[number];

        const u8 *place = *(const u16 *)(other + (exam_data + 18)) + exam_data;

        text = (const u8 *)(other + (u32)place);
    }
    ReplaceCardnameInTemplate(question, text, dst, 1);
}
