#ifndef FUSION_RECORD_H
#define FUSION_RECORD_H

/* A fusion monster's materials (ROM fusion_table, sorted by result, zero record at the
   end; card.json `fusion`; fusionRecordIndex binary-searches it) */
struct FusionRecord
{
    u16 result;
    u16 material_count:3;
    u16 unused_2_3:13;
    u32 materials[3];
};
ASSERT_SIZE(FusionRecord, 0x10);

/* the original declared it without const: its code reads material_count again after every store */
extern struct FusionRecord fusion_table[];

#endif
