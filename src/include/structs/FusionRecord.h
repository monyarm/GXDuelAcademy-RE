#ifndef FUSION_RECORD_H
#define FUSION_RECORD_H

/* A fusion monster's materials (ROM card_type_category_lut, sorted by result, zero record at the
   end; card.json `fusion`; fusionRecordIndex binary-searches it) */
struct FusionRecord
{
    u16 result;
    u16 material_count;
    u32 materials[3];
};
ASSERT_SIZE(FusionRecord, 0x10);

extern const struct FusionRecord card_type_category_lut[];

#endif
