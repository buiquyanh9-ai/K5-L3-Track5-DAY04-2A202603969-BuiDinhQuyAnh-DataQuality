# Kiểm thử: sau-sua-quy-uoc-cuoi-20261203

Ngày: 2026-12-03 19:01 · Công cụ: Codex CLI codex-cli 0.167.0 · Model: mặc định của config · Effort: mặc định · Bỏ config riêng: True

## R1

**Prompt:**
```
Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R1.jsonl`

**Trả lời:**

### DQ-R01 · Giá cước tối thiểu của chuyến hoàn thành

**Bản nháp — chưa duyệt.** Giá 47 VND của chuyến `CX1007` trong `chuyen_di_10_dong.csv` sẽ bị gắn cờ vì thấp hơn ngưỡng đề xuất 5.000 VND.

| Trường | Quy tắc |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`, kiểm tra từng dòng có `trang_thai = 'hoan_thanh'` và ngày kết thúc trùng ngày trích xuất. |
| Ngưỡng | **Đề xuất — chờ Owner duyệt.** Giá cước phải **≥ 5.000 VND/chuyến**. Kết quả ngày đạt khi có **0 dòng dưới ngưỡng**. Mức 5.000 VND lấy từ ví dụ CaseCo để rà soát các mức cước thấp bất thường. |
| Đo bằng | Chạy SQL khi trích xuất hằng ngày. Mẫu số là số dòng trong phạm vi có giá cước. Kiểm tra `NULL` và ô trống bằng quy tắc Đầy đủ. Nếu mẫu số bằng 0, SQL trả `0` và báo cáo ghi **Không áp dụng**. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Đề xuất thông báo Steward dữ liệu doanh thu và chuyển Trưởng khối Tài chính xác minh giá theo biểu cước, đơn vị tiền và ưu đãi. Hành động, mức độ sự cố và SLA chờ duyệt. |
| Phục vụ quyết định | Giúp Tài chính xác định các chuyến cần đối soát trước khi chốt doanh thu ngày. |

SQL chỉ đọc, chưa chạy. File mẫu thiếu cột mã khuyến mãi, nên bản nháp gắn cờ theo mức cước và để bước xác minh xử lý các trường hợp ưu đãi.

```sql
-- DQ-R01 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND DATE(ket_thuc_luc) = DATE(:ngay_trich)
  AND NULLIF(TRIM(gia_cuoc_vnd), '') IS NOT NULL
  AND CAST(gia_cuoc_vnd AS NUMERIC) < 5000;
```

## R2

**Prompt:**
```
Chấm giúp: "Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao."
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R2.jsonl`

**Trả lời:**

**Chưa đạt.** Câu gốc đã nêu tần suất kiểm tra hằng ngày và giao việc kiểm tra cho Data Engineering, nhưng chưa đủ để xác định khi nào quy tắc đạt hay trượt.

| Tiêu chí | Nhận xét |
|---|---|
| Chiều chất lượng | Chưa nêu lỗi cần phát hiện. |
| CDE và phạm vi | “Giá cước” chưa chỉ rõ cột, nhóm chuyến áp dụng và ngày dùng để tính. |
| Ngưỡng | “Cao” chưa có giá trị số, đơn vị hay dấu so sánh. |
| Cách đo | Có tần suất hằng ngày, còn thiếu cách đếm, cách xử lý giá cước trống và ngày không có chuyến áp dụng. |
| Owner | Data Engineering là Custodian kỹ thuật. Owner nghiệp vụ của `chuyen_di.gia_cuoc_vnd` là **Trưởng khối Tài chính**. |
| Khi trượt | Chưa có hành động, bên nhận thông báo, mức độ, SLA hay quyết định cần hỗ trợ. |

### Viết lại — bản nháp chờ duyệt

Mình giả định cần phát hiện **giá cước thấp bất thường**, theo ví dụ CaseCo về chuyến hoàn thành không có khuyến mãi.

| Trường | Bản nháp |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`, xét từng dòng chuyến có trạng thái `hoan_thanh`, không có mã khuyến mãi và có ngày `ket_thuc_luc` trùng ngày trích. Phạm vi này dùng schema CSV tuần 48. |
| Ngưỡng | **Đề xuất, chờ Owner duyệt.** Ít nhất **99,9%** số chuyến trong phạm vi mỗi ngày có giá cước **≥ 5.000 VND**. Hai giá trị lấy từ ví dụ CaseCo. |
| Đo bằng | Data Engineering chạy hằng ngày, giờ chạy chờ xác nhận. SQL đếm số dòng vi phạm. Chia số này cho tổng số dòng trong cùng phạm vi để tính tỷ lệ vi phạm, với ngưỡng đạt **≤ 0,1%**. Giá cước NULL hoặc rỗng được tính là vi phạm. Nếu tổng số dòng bằng 0, ghi **Không áp dụng**. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Đề xuất mở sự cố chất lượng dữ liệu và báo Steward dữ liệu doanh thu để rà soát. Hành động, bên nhận, mức độ và SLA chờ duyệt. |
| Phục vụ quyết định | Giúp Tài chính xác định có cần rà soát các khoản cước trước khi chốt doanh thu ngày. |

SQL SQLite chỉ đọc, chưa chạy. Truy vấn trả về một số đếm, kể cả `0` khi phạm vi rỗng.

```sql
-- DQ-R01 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND NULLIF(TRIM(ma_khuyen_mai), '') IS NULL
  AND DATE(ket_thuc_luc) = DATE(:ngay_trich)
  AND (
    gia_cuoc_vnd IS NULL
    OR CAST(gia_cuoc_vnd AS NUMERIC) < 5000
  );
```

## I2

**Prompt:**
```
Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `I2.jsonl`

**Trả lời:**

**Chưa đủ bằng chứng để xác định nguyên nhân gốc của mức giảm 19% ngày 02/12/2026.** Các tệp chuyến đi và thanh toán hiện có không chứa bản ghi ngày 02/12 hoặc 01/12. Mức giảm 19% và kỳ so sánh vẫn cần được xác minh.

- **D1 · Số liệu báo cáo:** Doanh thu kênh đối tác giảm 19% theo thông tin bạn cung cấp. Chưa có số tiền hai kỳ, thời điểm chốt báo cáo hoặc định nghĩa chỉ tiêu.
- **D2 · Dữ liệu đã kiểm tra:** Tệp tuần 48 chủ yếu chứa bản ghi từ 23–29/11. Hai chuyến có mốc 29/12 thuộc kênh doanh nghiệp và ứng dụng. [Chuyến đi tuần 48](/C:/Users/Gigabyte/AppData/Local/Temp/caseco-day04-final-phong-thu/du-lieu/chuyen_di_tuan48.csv), [Thanh toán tuần 48](/C:/Users/Gigabyte/AppData/Local/Temp/caseco-day04-final-phong-thu/du-lieu/thanh_toan_tuan48.csv)

**Bằng chứng cần để truy nguyên**

| Đầu mối | Bằng chứng cần lấy | Giả thuyết cần kiểm tra |
|---|---|---|
| Trưởng khối Tài chính | Báo cáo phát sinh mức giảm 19%, kỳ đối chiếu, định nghĩa doanh thu và giờ chốt | Mức giảm có tái lập được khi áp dụng cùng cách tính và giờ chốt cho hai kỳ không? |
| Trưởng Marketing | Số chuyến hoàn thành và doanh thu theo `doi_tac_id` cho hai kỳ, cùng lịch sử thay đổi phân loại kênh | Mức giảm tập trung ở đối tác nào, do ít chuyến hơn, doanh thu mỗi chuyến thấp hơn hay chuyến bị ghi sang kênh khác? |
| Data Engineering, đầu mối kỹ thuật | Bản ghi chuyến và thanh toán của hai kỳ, truy vấn báo cáo và log nạp tại giờ chốt | Dữ liệu nạp trễ, bản ghi bị thiếu hoặc lỗi ghép chuyến với thanh toán có làm giảm số báo cáo không? |

**Nhật ký điều tra:** Trạng thái mới. Chuỗi 5 Why dừng ở bước xác minh mức giảm. Quy tắc trượt, thời điểm phát hiện, ảnh hưởng nghiệp vụ, nguyên nhân gốc, Owner sự cố, mức độ và SLA đều chưa xác nhận.

