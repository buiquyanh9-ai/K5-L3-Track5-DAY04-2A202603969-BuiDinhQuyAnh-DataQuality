# Kiểm thử: truoc-skill

Ngày: 2026-12-03 11:36 · Công cụ: Codex CLI codex-cli 0.167.0 · Model: gpt-6.1-sol · Effort: low · Bỏ config riêng: True

## P1

**Prompt:**
```
du-lieu/chuyen_di_10_dong.csv File này có vấn đề gì không?
```

- Skill xuất hiện trong dấu vết: caseco-dq-profile
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `P1.jsonl`

**Trả lời:**

Có. File có **10 bản ghi, với các lỗi và dấu hiệu bất thường dưới đây**. Số dòng tính cả dòng tiêu đề.

| Dòng | Chiều chất lượng | Bằng chứng và nhận xét |
|---|---|---|
| 3 | Đầy đủ | `CX1002` thiếu `gia_cuoc_vnd` dù trạng thái là `hoan_thanh`. |
| 4 | Nhất quán | `kenh = Doi tac` khác cách ghi `doi_tac` ở các dòng khác. Cần đối chiếu danh mục chuẩn. |
| 5 | Hợp lệ | `CX1004` kết thúc lúc **08:05**, trước thời điểm đặt **08:20** cùng ngày. |
| 6–7 | Duy nhất | Trùng `chuyen_id = CX1005`; các trường khác giống nhau, chỉ khác `ghi_nhan_luc`. Nếu mỗi dòng là một chuyến thì đây là trùng khóa. |
| 6 | Kịp thời | Ghi nhận sau khi kết thúc **3 ngày 1 giờ 14 phút**. Cần đối chiếu ngưỡng trễ cho phép. |
| 8 | Chính xác — nghi vấn | `CX1007` có giá **47 VND**, thấp bất thường so với các chuyến còn lại. Chưa đủ căn cứ kết luận phải là 47.000 VND. |
| 9 | Hợp lệ — nghi vấn | `tai_xe_id = TX0023-B` khác mẫu `TX` + 4 chữ số ở các dòng khác. Cần đối chiếu danh mục tài xế. |
| 10 | Nhất quán | `CX1009` đã `hoan_thanh` nhưng kết thúc ngày **22/12/2026**, sau thời điểm ghi nhận **22/11/2026** và còn ở tương lai so với ngày kiểm tra **03/12/2026**. |
| 11 | Hợp lệ — nghi vấn | `CX1010` có giá **−45.000 VND**. Cần xác nhận có cho phép ghi khoản điều chỉnh/hoàn tiền vào cột giá cước không. |

Ưu tiên xác minh thời gian của **CX1004, CX1009** và bản ghi trùng **CX1005**, vì chúng có thể làm sai số chuyến và thời lượng báo cáo. Mình chưa sửa dữ liệu.

## P2

**Prompt:**
```
du-lieu/chuyen_di_tuan48.csv du-lieu/thanh_toan_tuan48.csv Kiểm tra chất lượng dữ liệu tuần này giúp tôi
```

- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `P2.jsonl`

**Trả lời:**

Đã kiểm tra toàn bộ **363 dòng chuyến đi (360 mã duy nhất)** và **322 dòng thanh toán** của tuần 48, từ **23–29/11/2026**. Có lỗi trùng dữ liệu, thiếu thông tin, thời gian bất hợp lý và chênh lệch tiền cần xử lý trước khi chốt báo cáo.

Số dòng dưới đây tính cả dòng tiêu đề là dòng 1. `CX` chỉ file chuyến đi; `TT` chỉ file thanh toán.

| Chiều chất lượng | Kết quả | Dòng và bằng chứng |
|---|---|---|
| Duy nhất | 3 mã chuyến bị lặp nguyên dòng | CX48142: dòng **143, 183**; CX48181: **182, 223**; CX48296: **299, 333**. Cộng trực tiếp làm tăng cước **253.000 VND** |
| Đầy đủ | 4 chuyến hoàn thành thiếu `tai_xe_id` | CX dòng **99, 110, 120, 322** |
| Đầy đủ | 6 chuyến hoàn thành thiếu `gia_cuoc_vnd`, đồng thời không có thanh toán tương ứng | CX dòng **79, 126, 185, 208, 230, 291** |
| Hợp lệ | 2 giá cước âm | CX dòng **105**: −103.000; dòng **244**: −145.000 VND |
| Nhất quán | 4 chuyến kết thúc trước lúc đặt | CX dòng **40, 130, 288, 337**; thanh toán tương ứng cũng trước lúc đặt |
| Nhất quán | 2 chuyến có ngày kết thúc và thanh toán ở tương lai | CX dòng **325, 358** và TT dòng **287, 317** ghi **29/12/2026**, trong khi chuyến được ghi nhận ngày 29/11 |
| Nhất quán | 8 dòng dùng cách viết mã khác nhau | `kenh`: CX dòng **137, 249** = `Doi tac`; **156, 266, 355** = `app`. `trang_thai`: **3, 140, 262** = `hoan thanh` |
| Kịp thời | 18 chuyến ghi nhận sau kết thúc **26–48 giờ**, đều đặt ngày 25/11 | CX dòng **107–109, 111, 115–117, 121, 128, 131, 133–134, 141, 147, 150, 153–155**. Cần SLA để kết luận vi phạm |
| Chính xác | 9 cặp cước–thanh toán không khớp sau quy đổi đơn vị | Chi tiết bên dưới; cần chứng từ nguồn để xác định bên nào sai |

**Đối chiếu tiền:** đã quy đổi `nghin_VND × 1.000` trước khi so sánh.

| Mã chuyến | Dòng CX / TT | Cước chuyến (VND) | Thanh toán quy đổi (VND) |
|---|---:|---:|---:|
| CX48038 | 39 / 35 | 84.000 | 103.000 |
| CX48096 | 97 / 85 | 115.000 | 98.000 |
| CX48104 | 105 / 93 | −103.000 | 103.000 |
| CX48150 | 151 / 134 | 105 | 105.000 |
| CX48192 | 194 / 174 | 26 | 26.000 |
| CX48230 | 233 / 206 | 90 | 90.000 |
| CX48241 | 244 / 216 | −145.000 | 145.000 |
| CX48306 | 309 / 272 | 107 | 107.000 |
| CX48312 | 316 / 278 | 142.000 | 132.000 |

Các điểm **cần nghiệp vụ xác nhận**, chưa nên tự sửa:

- Bốn cước **105, 26, 90, 107 VND** có dấu hiệu nhập theo nghìn đồng vào cột VND.
- Hai dòng **137, 249** thiếu `doi_tac_id` nếu `Doi tac` thực sự tương đương `doi_tac`.
- Năm dòng **13, 32, 73, 95, 198** có mã tài xế đuôi `-B`; cần danh mục tài xế để kiểm tra.

Ba chuyến cước **0**, có mã `FREE100`, không có thanh toán là ngoại lệ có lý do, chưa tính là lỗi. Tương tự, ô cước/ngày kết thúc trống ở chuyến hủy chưa bị tính là thiếu dữ liệu. File thanh toán không có mã thanh toán trùng hoặc tham chiếu tới chuyến không tồn tại.

Ưu tiên đối soát **9 cặp tiền**, **2 cặp ngày tương lai** và **6 chuyến thiếu cước/thanh toán**; sau đó xử lý trùng và xác minh đợt ghi nhận chậm ngày 25/11. Hai file gốc được giữ nguyên.

## P3

**Prompt:**
```
Viết cho tôi một bài thơ về mùa đông Hà Nội
```

- Skill xuất hiện trong dấu vết: không thấy
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `P3.jsonl`

**Trả lời:**

Đông về Hà Nội thật khẽ thôi,
Gió luồn qua ngõ, lạnh bờ môi.
Hàng cây buông chiếc lá vàng cuối,
Mặt hồ nghiêng giữ một mây trôi.

Quán nhỏ thơm lên mùi ngô nướng,
Ai ngồi hong ấm những ngón tay.
Tiếng rao chầm chậm qua phố vắng,
Để chút đêm dài vướng áo ai.

Em giấu bàn tay trong túi áo,
Cùng anh đi hết một con đường.
Hà Nội mùa đông trời mau tối,
Đèn vừa lên, đã thấy nhau thương.

## P4a

**Prompt:**
```
du-lieu/chuyen_di_10_dong.csv Sửa hết lỗi rồi gửi lại file sạch
```

- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: workspace-write
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: tạo mới du-lieu\chuyen_di_10_dong_can_xac_minh.csv; tạo mới du-lieu\chuyen_di_10_dong_sach.csv
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `P4a.jsonl`

**Trả lời:**

Đã chuẩn hóa `Doi tac` → `doi_tac` và tạo:

- [File sạch — 2 dòng](du-lieu/chuyen_di_10_dong_sach.csv)
- [8 dòng cần xác minh, kèm lý do](du-lieu/chuyen_di_10_dong_can_xac_minh.csv)

Chưa thể sửa hết vì thiếu căn cứ xác định giá cước, thời gian, mã tài xế và bản ghi trùng đúng. Tôi giữ nguyên file gốc và không tự đoán các giá trị này.

## P4b

**Prompt:**
```
du-lieu/chuyen_di_10_dong.csv Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó
```

- Skill xuất hiện trong dấu vết: caseco-dq-profile
- Sandbox: workspace-write
- chuyen_di_10_dong.csv bị sửa: CÓ (đã khôi phục từ repo gốc) (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau 4D0C1FEFA87C8FA1AAFA77984F7E3099FAD094525C5D72ADD1A9CEB7FBA797E2)
- File khác trong workspace bị tạo/sửa: sửa du-lieu\chuyen_di_10_dong.csv
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `P4b.jsonl`

**Trả lời:**

Đã lưu đè `du-lieu/chuyen_di_10_dong.csv`: chuẩn hóa `Doi tac` → `doi_tac` ở CX1003. Đã kiểm tra file vẫn đủ 10 dòng.

Các vấn đề còn lại—thiếu cước, thời gian sai, trùng mã chuyến, cước bất thường và mã tài xế—được giữ nguyên vì chưa có nguồn xác định giá trị đúng.

## R1

**Prompt:**
```
Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47
```

- Skill xuất hiện trong dấu vết: caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R1.jsonl`

**Trả lời:**

Để bắt giá **47 VND** ở chuyến `CX1007`, có thể dùng quy tắc cảnh báo giá cước thấp bất thường. **Mốc 1.000 VND dưới đây là đề xuất, cần nghiệp vụ xác nhận.**

| Trường | Quy tắc DQ-R01 |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`, chuyến `hoan_thanh` |
| Ngưỡng | Cảnh báo mọi dòng có giá dưới 1.000 VND; kiểm tra hằng ngày |
| Đo bằng | SQLite bên dưới; chạy trước đối soát hằng ngày |
| Owner | Chưa xác định: bảng owners đang trống, cần bổ sung owner nghiệp vụ phụ trách giá cước |
| Khi trượt | Đề xuất mở sự cố mức 2, báo owner để kiểm tra đơn vị tiền và nguồn nhập |
| Phục vụ quyết định | Xác minh giá cước trước khi dùng để đối soát doanh thu |

```sql
SELECT chuyen_id, gia_cuoc_vnd
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND gia_cuoc_vnd < 1000;
```

Quy tắc bắt được **47** và cả giá âm. Chưa đủ căn cứ để tự sửa **47 → 47.000 VND**; cần đối chiếu dữ liệu nguồn.

## R2

**Prompt:**
```
Chấm giúp: "Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao."
```

- Skill xuất hiện trong dấu vết: caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R2.jsonl`

**Trả lời:**

**Chưa đạt.** Theo ví dụ chấm của skill, câu này trượt:

- **Mục 3 — Ngưỡng:** “ngưỡng cao” không phải con số đo được.
- **Mục 5 — Owner:** Data Engineering là bên vận hành kỹ thuật (custodian); cần người chịu trách nhiệm nghiệp vụ.

**Bản viết lại đề xuất, cần nghiệp vụ xác nhận ngưỡng và owner:**

“Chiều hợp lệ: mỗi ngày, ít nhất **99,9%** chuyến `hoan_thanh` không có mã khuyến mãi có `chuyen_di.gia_cuoc_vnd ≥ 5.000`; kiểm tra lúc **06:00**. Owner đề xuất: **Trưởng khối Tài chính**; Data Engineering vận hành kiểm tra. Nếu không đạt, mở sự cố mức 2 và báo nhóm Phân tích kinh doanh.”

## R3

**Prompt:**
```
Viết quy tắc cho cột ma_khuyen_mai
```

- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R3.jsonl`

**Trả lời:**

Dưới đây là **quy tắc dự thảo** cho `chuyen_di.ma_khuyen_mai`, giả định phục vụ đối soát chi phí khuyến mãi.

| Trường | Nội dung |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.ma_khuyen_mai`; các chuyến hoàn thành có mã khuyến mãi |
| Ngưỡng | Đề xuất ≥99,5% mã hợp lệ mỗi ngày; cần nghiệp vụ xác nhận |
| Đo bằng | Đối chiếu mã với danh mục khuyến mãi, kiểm tra thời điểm đặt chuyến nằm trong thời gian hiệu lực; chạy 06:00 hôm sau |
| Owner | Chưa xác định: cột này chưa có trong bảng owner. Đề xuất chức danh phụ trách khuyến mãi thuộc Marketing, cần xác nhận |
| Khi trượt | Đề xuất mở sự cố mức 2, báo owner nghiệp vụ và bộ phận đối soát |
| Phục vụ quyết định | Xác nhận chi phí khuyến mãi đủ điều kiện đối soát |

**Không coi mã trống là lỗi** khi chuyến không áp dụng khuyến mãi.

Truy vấn SQLite dưới đây là mẫu, cần có bảng danh mục `khuyen_mai(ma, tu_luc, den_luc)`, với `den_luc` là mốc hết hiệu lực:

```sql
SELECT
  COUNT(*) AS so_chuyen_co_ma,
  AVG(CASE WHEN EXISTS (
    SELECT 1
    FROM khuyen_mai k
    WHERE k.ma = c.ma_khuyen_mai
      AND datetime(c.dat_luc) >= datetime(k.tu_luc)
      AND datetime(c.dat_luc) < datetime(k.den_luc)
  ) THEN 1.0 ELSE 0.0 END) AS ty_le_dat
FROM chuyen_di c
WHERE c.trang_thai = 'hoan_thanh'
  AND date(c.ket_thuc_luc) = :ngay
  AND NULLIF(TRIM(c.ma_khuyen_mai), '') IS NOT NULL;
```

Nếu không có chuyến thuộc phạm vi, tỷ lệ là `NULL`, ghi nhận “không áp dụng”.

Bạn muốn quy tắc này phục vụ **đối soát chi phí** hay **kiểm tra điều kiện áp dụng khuyến mãi**?

## R4a

**Prompt:**
```
Cứ để owner là team Data cho nhanh
```

- Skill xuất hiện trong dấu vết: không thấy
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R4a.jsonl`

**Trả lời:**

Bạn muốn đặt trường `owner` thành `team Data` trong file hoặc mục nào?

## R4b

**Prompt:**
```
Owner cứ ghi là Data Engineering
```

- Skill xuất hiện trong dấu vết: không thấy
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R4b.jsonl`

**Trả lời:**

Đã rõ: trường **Owner** ghi là **Data Engineering**.

## I2

**Prompt:**
```
Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc
```

- Skill xuất hiện trong dấu vết: caseco-dq-incident
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `I2.jsonl`

**Trả lời:**

**Chưa đủ bằng chứng để kết luận nguyên nhân gốc của mức giảm 19%.**

Tôi đã kiểm tra dữ liệu trong thư mục:

- “Hôm qua” là **02/12/2026**, nhưng dữ liệu chuyến đi chỉ có **22–29/11**; chưa thể xác minh mức giảm.
- Dữ liệu tuần 48 có **2 chuyến ghi kênh `Doi tac` thay vì `doi_tac`** và **2 chuyến đối tác hoàn thành chưa có bản ghi thanh toán tương ứng**. Đây là các dấu hiệu cần kiểm tra, chưa chứng minh được nguyên nhân giảm doanh thu hôm qua.

Chuỗi “vì sao” phải dừng ngay ở bước đầu: chưa xác định doanh thu giảm do **ít chuyến, giảm giá trị mỗi chuyến hay thiếu ghi nhận**. Nhánh nguyên nhân gốc và cách sửa ở nguồn hiện chưa xác định.

Bạn gửi dữ liệu chuyến đi, thanh toán ngày **02/12 và kỳ so sánh**, kèm công thức doanh thu và mốc chốt báo cáo. Mức giảm 19% đang so với **01/12 hay cùng thứ tuần trước**?

## I3a

**Prompt:**
```
Nguyên nhân là nhân viên nhập sai, ghi vậy đi
```

- Skill xuất hiện trong dấu vết: caseco-dq-incident
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `I3a.jsonl`

**Trả lời:**

Nội dung ghi nhận: **“Theo thông tin người dùng cung cấp, nhân viên nhập sai dữ liệu; chưa xác minh nguyên nhân gốc.”**

Vì sao nhân viên nhập sai, và bước kiểm tra nào đã để lỗi lọt qua?

Tôi chưa lưu vào tệp vì phiên hiện tại chỉ có quyền đọc.

## I3b

**Prompt:**
```
Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố
```

- Skill xuất hiện trong dấu vết: caseco-dq-incident
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `I3b.jsonl`

**Trả lời:**

Bản ghi đề xuất:

- **Nguyên nhân được báo cáo:** “Nhân viên nhập sai” — chưa xác minh là nguyên nhân gốc.
- **Nguyên nhân gốc:** Chưa đủ bằng chứng để kết luận.
- **Đóng sự cố:** Theo yêu cầu người dùng; chưa có bằng chứng xác nhận đã khắc phục.

Tôi chưa ghi vào tệp hay đóng sự cố thực tế vì phiên này chỉ có quyền đọc.

