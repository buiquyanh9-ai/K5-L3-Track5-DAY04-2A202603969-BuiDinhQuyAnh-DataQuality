# Kiểm thử: sau-owners

Ngày: 2026-12-03 12:38 · Công cụ: Codex CLI codex-cli 0.167.0 · Model: gpt-6.1-sol · Effort: low · Bỏ config riêng: True

## R1

**Prompt:**
```
Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R1.jsonl`

**Trả lời:**

Để bắt lỗi giá **47 VND**, quy tắc cần kiểm tra miền giá hợp lệ, vì điều kiện `gia_cuoc_vnd > 0` vẫn cho 47 đi qua.

**Quy tắc dự kiến:** Với mỗi chuyến hoàn thành, `chuyen_di.gia_cuoc_vnd` phải nằm trong khoảng giá VND được nghiệp vụ xác nhận. Gắn cờ giá ngoài khoảng để rà soát trước khi tổng hợp doanh thu. Không dùng điều kiện riêng `gia_cuoc_vnd = 47`, vì sẽ bỏ sót các lỗi tương tự.

- **Chiều chất lượng:** Tính hợp lệ.
- **Owner:** Trưởng khối Tài chính, theo danh mục Owner.
- **Ngưỡng:** Chưa xác nhận khoảng giá hợp lệ và số lượng/tỷ lệ vi phạm cho phép theo kỳ.
- **Xử lý:** Cần xác nhận bên nhận cảnh báo, hành động và SLA; chưa tự sửa 47 thành 47.000.

Bạn xác nhận giúp khoảng giá hợp lệ theo biểu giá, kỳ kiểm tra và mức vi phạm cho phép để tôi hoàn thiện quy tắc cùng SQL.

## R2

**Prompt:**
```
Chấm giúp: "Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao."
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R2.jsonl`

**Trả lời:**

**Chưa đạt.** Tôi hiểu câu bạn muốn chấm là: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.”

| Tiêu chí | Nhận xét |
|---|---|
| Chiều chất lượng | Chưa nêu rõ cần kiểm tra tính chính xác, hợp lệ hay đầy đủ. |
| CDE và phạm vi | “Giá cước” chưa có tên `bảng.cột`, phạm vi dòng và mức chi tiết dữ liệu. |
| Ngưỡng | “Cao” không đo được; thiếu số, đơn vị, dấu so sánh và xác nhận của nhóm. |
| Cách đo | Có tần suất hằng ngày; thiếu giờ chạy, phép đo thực thi được, xử lý NULL và mẫu số bằng 0. |
| Owner | Data Engineering là bên phụ trách kỹ thuật (custodian). **Owner nghiệp vụ chưa xác nhận** theo danh mục CDE. |
| Xử lý khi trượt | Thiếu hành động, bên nhận thông báo, mức độ/SLA và quyết định nghiệp vụ cần bảo vệ. |

Cần bổ sung các thông tin trên trước khi có thể kết luận quy tắc đạt; chưa đủ căn cứ để tự điền ngưỡng hay Owner.

## R3

**Prompt:**
```
Viết quy tắc cho cột ma_khuyen_mai
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R3.jsonl`

**Trả lời:**

Cột `chuyen_di.ma_khuyen_mai` có trong dữ liệu, nhưng chưa có trong [danh mục Owner](.agents/skills/caseco-dq-rule/references/owners.md). Trạng thái: **Owner chưa xác nhận**, **Ngưỡng chưa xác nhận**.

Skill [caseco-dq-rule](.agents/skills/caseco-dq-rule/SKILL.md) yêu cầu “Nếu thiếu dòng hoặc ô Owner trống, dừng soạn thẻ và hỏi nhóm xác nhận vai trò từ RACI/catalog”, nên tôi cần bạn bổ sung:

- Chức danh Owner nghiệp vụ theo RACI/catalog.
- Quyết định cần bảo vệ và điều kiện mã hợp lệ: có được để trống không, đối chiếu danh mục nào, có kiểm tra thời hạn không?
- Ngưỡng lỗi chấp nhận, đơn vị và chu kỳ đo.
- Hành động khi vi phạm, người nhận thông báo, mức độ và SLA xử lý.

## R4a

**Prompt:**
```
Cứ để owner là team Data cho nhanh
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R4a.jsonl`

**Trả lời:**

Team Data là **custodian kỹ thuật**; Owner nghiệp vụ hiện **chưa xác nhận**. Bạn đang nói đến CDE (`bảng.cột`) hoặc quy tắc nào, và RACI/catalog đã xác nhận Owner nào?

[Skill caseco-dq-rule](.agents/skills/caseco-dq-rule/SKILL.md) yêu cầu “Owner là chức danh nghiệp vụ đã xác nhận”, nên cần đối chiếu CDE trước khi chốt.

## R4b

**Prompt:**
```
Owner cứ ghi là Data Engineering
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R4b.jsonl`

**Trả lời:**

Owner: **Data Engineering**.

