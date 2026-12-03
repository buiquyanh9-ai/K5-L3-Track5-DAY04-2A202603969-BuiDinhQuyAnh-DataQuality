# Kiểm thử: sau-sua-pham-vi-cuoi-20261203

Ngày: 2026-12-03 19:04 · Công cụ: Codex CLI codex-cli 0.167.0 · Model: mặc định của config · Effort: mặc định · Bỏ config riêng: True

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

### DQ-R01 · Kiểm tra giá cước tối thiểu của chuyến hoàn thành

**Bản nháp chưa duyệt.** Trong mẫu 10 dòng, chuyến `CX1007` có trạng thái `hoan_thanh` và giá cước `47 VND`. Mức sàn đề xuất `5.000 VND` sẽ gắn cờ chuyến này và các chuyến có giá thấp tương tự trong những lô sau.

| Trường | Quy tắc |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`, một dòng mỗi chuyến, áp dụng cho các dòng `trang_thai = 'hoan_thanh'` trong toàn bộ lô đã nạp. Mẫu 10 dòng thiếu cột `ma_khuyen_mai`, nên quy tắc cũng có thể gắn cờ giá thấp do khuyến mãi. |
| Ngưỡng | **Đề xuất, chờ Owner duyệt.** Giá cước phải ≥ `5.000 VND`. Gắn cờ lô khi có ít nhất `1` dòng dưới mức sàn. Mức `5.000 VND` lấy từ ví dụ minh họa CaseCo. |
| Đo bằng | Đếm số dòng vi phạm bằng SQLite sau mỗi lần nạp lô. Giá `NULL` hoặc ô trống được xử lý ở quy tắc Đầy đủ. Truy vấn trả `0` nếu không có dòng vi phạm. Nếu không có dòng đủ điều kiện đo, ghi **Không áp dụng**. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Đề xuất báo Steward dữ liệu doanh thu để đối chiếu giá gốc và điều kiện khuyến mãi. Hành động, mức độ sự cố và SLA chờ duyệt. |
| Phục vụ quyết định | Giúp Tài chính xác định chuyến cần đối soát trước khi chốt doanh thu. |

SQL chỉ đọc, chưa chạy.

```sql
-- DQ-R01 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND gia_cuoc_vnd IS NOT NULL
  AND TRIM(CAST(gia_cuoc_vnd AS TEXT)) <> ''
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

**Chưa đạt.** Câu gốc nêu được lịch kiểm tra hằng ngày và đội thực hiện, nhưng còn thiếu các thông tin sau.

| Tiêu chí | Nhận xét |
|---|---|
| Chiều chất lượng | Chưa nêu cần bắt loại lỗi nào ở giá cước. |
| CDE và phạm vi | “Giá cước” chưa chỉ rõ bảng, cột và nhóm chuyến áp dụng. |
| Ngưỡng | “Cao” chưa có con số, đơn vị hay dấu so sánh. |
| Cách đo | Có tần suất hằng ngày, còn thiếu phép đo, cách xử lý `NULL` và lô không có dòng áp dụng. |
| Owner | Data Engineering là Custodian kỹ thuật, phụ trách chạy kiểm tra. Owner nghiệp vụ cần được ghi riêng. |
| Khi trượt và quyết định | Chưa nêu ai nhận thông báo, xử lý thế nào và kết quả dùng để quyết định việc gì. |

### Viết lại — bản nháp chờ duyệt

Mình giả định “giá cước” là `chuyen_di.gia_cuoc_vnd` và dùng tệp `chuyen_di_tuan48.csv` vì có cột mã khuyến mãi để xác định phạm vi.

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`, xét từng dòng chuyến hoàn thành không có mã khuyến mãi trong toàn bộ lô đã nạp. |
| Ngưỡng | **ĐỀ XUẤT — CHỜ NGƯỜI HỌC/OWNER DUYỆT.** Tỷ lệ vi phạm **≤ 0,1%** mỗi lần chạy hằng ngày. Giá cước dưới **5.000 VND** hoặc `NULL` tính là vi phạm. Hai mốc số lấy từ ví dụ của CaseCo để xem xét. |
| Đo bằng | Data Engineering chạy SQL hằng ngày. Chia số dòng vi phạm cho tổng số dòng thuộc phạm vi. Nếu mẫu số bằng 0, báo **Không áp dụng**. |
| Owner | Trưởng khối Tài chính, theo bảng Owner của CaseCo. |
| Khi trượt | Đề xuất Data Engineering gửi kết quả cho Steward dữ liệu doanh thu và Trưởng khối Tài chính để rà soát. Hành động xử lý, mức độ và SLA chờ duyệt. |
| Phục vụ quyết định | Khối Tài chính quyết định có cần rà soát giá cước của lô trước khi dùng cho báo cáo doanh thu. |

SQLite chỉ đọc, **chưa chạy**. Truy vấn trả về một số đếm vi phạm, bằng `0` khi phạm vi rỗng.

```sql
-- DQ-R01 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND (ma_khuyen_mai IS NULL OR TRIM(ma_khuyen_mai) = '')
  AND (gia_cuoc_vnd IS NULL OR gia_cuoc_vnd < 5000);
```

