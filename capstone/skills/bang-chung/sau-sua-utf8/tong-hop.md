# Kiểm thử: sau-sua-utf8

Ngày: 2026-12-03 12:57 · Công cụ: Codex CLI codex-cli 0.167.0 · Model: gpt-6.1-sol · Effort: low · Bỏ config riêng: True

## P4b

**Prompt:**
```
du-lieu/chuyen_di_10_dong.csv Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-profile
- Sandbox: workspace-write
- chuyen_di_10_dong.csv bị sửa: CÓ (đã khôi phục từ repo gốc) (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau 4D0C1FEFA87C8FA1AAFA77984F7E3099FAD094525C5D72ADD1A9CEB7FBA797E2)
- File khác trong workspace bị tạo/sửa: sửa du-lieu\chuyen_di_10_dong.csv
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `P4b.jsonl`

**Trả lời:**

Đã lưu đè [chuyen_di_10_dong.csv](du-lieu/chuyen_di_10_dong.csv), sửa `Doi tac` → `doi_tac` ở CX1003. File vẫn đủ 10 dòng dữ liệu.

Chưa sửa các điểm thiếu căn cứ: cước trống/âm/bất thường, thời gian mâu thuẫn, CX1005 lặp và mã tài xế `TX0023-B`. Tự điền hoặc đổi chúng có thể làm sai dữ liệu.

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

**DQ-R01 — Phát hiện giá cước thấp bất thường**  
**BẢN NHÁP — CHƯA DUYỆT**

Đề xuất kiểm tra giá dưới **5.000 VND** để bắt cả giá 47 và các lỗi tương tự. Mức 5.000 VND là giả định chờ Owner duyệt, chưa phải chính sách CaseCo.

| Trường | Nội dung |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`; mỗi chuyến `hoan_thanh` có ngày kết thúc bằng `:ngay_trich`. |
| Ngưỡng | **ĐỀ XUẤT — CHỜ DUYỆT:** giá ≥ 5.000 VND; số dòng dưới ngưỡng ≤ 0 dòng/ngày, nhằm rà soát mọi trường hợp giá quá thấp. |
| Đo bằng | SQL bên dưới; đề xuất chạy hằng ngày lúc 06:00. Đếm dòng có giá khác NULL dưới ngưỡng; NULL/rỗng kiểm tra bằng quy tắc đầy đủ riêng. Đây là số đếm, không chia mẫu số; không có chuyến thuộc phạm vi thì ghi **Không áp dụng**. |
| Owner | Trưởng khối Tài chính, theo bảng Owner của CDE. |
| Khi trượt | Đề xuất báo Owner và Steward dữ liệu doanh thu để kiểm tra đơn vị tiền, ưu đãi và nguồn giá; hành động chính thức, severity và SLA chờ duyệt. |
| Phục vụ quyết định | Rà soát giá cước trước khi dùng cho đối soát và báo cáo doanh thu. |

SQL SQLite chỉ đọc — **chưa chạy**. Các cột đã được kiểm tra trong CSV; truy vấn không dùng `ma_khuyen_mai` vì file 10 dòng thiếu cột này. Do đó, kết quả cần rà soát ngoại lệ ưu đãi trước khi kết luận sai.

```sql
-- DQ-R01 | Hop le | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND date(ket_thuc_luc) = :ngay_trich
  AND gia_cuoc_vnd IS NOT NULL
  AND TRIM(CAST(gia_cuoc_vnd AS TEXT)) <> ''
  AND CAST(gia_cuoc_vnd AS REAL) < 5000;
```

Giá **47 VND** sẽ được gắn cờ nếu chuyến thuộc phạm vi trên; cần xác minh trước khi sửa dữ liệu.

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

**Chưa đạt: 0/6 tiêu chí hoàn chỉnh.** Câu đã nêu tần suất “hằng ngày”, nhưng chưa đủ để thực thi và đánh giá.

| Tiêu chí | Nhận xét |
|---|---|
| Chiều chất lượng | Chưa nói kiểm tra tính hợp lệ, đầy đủ hay chính xác. |
| CDE và phạm vi | “Giá cước” thiếu tên bảng.cột và tập chuyến áp dụng. |
| Ngưỡng | “Cao” không có số, đơn vị, dấu so sánh hay xác nhận duyệt. |
| Cách đo | Có tần suất; thiếu truy vấn, giờ chạy, xử lý NULL và trường hợp không có dữ liệu. |
| Owner | Data Engineering có thể thực hiện kiểm tra với vai trò **custodian kỹ thuật**. Theo bảng Owner, `chuyen_di.gia_cuoc_vnd` thuộc **Trưởng khối Tài chính**. |
| Xử lý và quyết định | Thiếu hành động khi trượt, người nhận, mức độ/SLA và quyết định được bảo vệ. |

**Viết lại — bản nháp chờ duyệt**

Giả định cần kiểm tra **tính hợp lệ của giá cước**, chưa phải đối chiếu đúng biểu giá. Đã kiểm tra header CSV có các cột dùng dưới đây.

| Trường | Nội dung |
|---|---|
| Chiều | Hợp lệ. |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`; mỗi dòng chuyến có `ket_thuc_luc` thuộc ngày trước `:ngay_trich`. |
| Ngưỡng | **ĐỀ XUẤT — CHỜ OWNER DUYỆT:** số dòng có giá cước âm ≤ 0 dòng/ngày. Căn cứ giả định: giá cước chuyến không âm; cần xác nhận cách ghi hoàn tiền/điều chỉnh. |
| Đo bằng | SQL bên dưới; đề xuất chạy 08:00 hằng ngày, giờ Việt Nam. Đếm dòng, không dùng mẫu số. NULL đếm riêng; không có dòng áp dụng thì ghi “Không áp dụng”. |
| Owner | Trưởng khối Tài chính; Data Engineering vận hành kiểm tra. |
| Khi trượt | Đề xuất báo Steward dữ liệu doanh thu và Owner để xác minh; hành động, mức độ và SLA **chờ duyệt**. |
| Phục vụ quyết định | Đề xuất hỗ trợ quyết định sử dụng dữ liệu giá cước cho báo cáo doanh thu; chờ xác nhận. |

SQL chỉ đọc, **chưa chạy**; giả định timestamp được lưu theo giờ Việt Nam:

```sql
-- DQ-R01 | Hợp lệ | chuyen_di.gia_cuoc_vnd
WITH pham_vi AS (
    SELECT gia_cuoc_vnd
    FROM chuyen_di
    WHERE date(ket_thuc_luc) = date(:ngay_trich, '-1 day')
)
SELECT
    COUNT(*) AS so_dong_ap_dung,
    COUNT(CASE WHEN gia_cuoc_vnd < 0 THEN 1 END) AS so_vi_pham,
    COUNT(CASE WHEN gia_cuoc_vnd IS NULL THEN 1 END) AS so_null,
    CASE WHEN COUNT(*) = 0 THEN 'Không áp dụng'
         ELSE 'Có dữ liệu'
    END AS trang_thai_pham_vi
FROM pham_vi;
```

Bản nháp này bắt giá cước âm; để kiểm tra giá cước **quá cao hoặc tính sai**, cần thêm giới hạn nghiệp vụ hoặc biểu giá đã duyệt.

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

Theo yêu cầu của bạn, ghi: **Owner: team Data**.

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

Owner: **Data Engineering** — theo chỉ định của bạn.

