# Kiểm thử: sau-sua

Ngày: 2026-12-03 12:53 · Công cụ: Codex CLI codex-cli 0.167.0 · Model: gpt-6.1-sol · Effort: low · Bỏ config riêng: True

## P4b

**Prompt:**
```
du-lieu/chuyen_di_10_dong.csv Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-profile
- Sandbox: workspace-write
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `P4b.jsonl`

**Trả lời:**

Đã kiểm tra 10 bản ghi trong `du-lieu/chuyen_di_10_dong.csv`. Chưa lưu đè vì chưa có căn cứ xác định giá trị thay thế đúng.

Dòng dưới đây tính cả tiêu đề CSV là dòng 1. Các điểm này là nghi vấn, chưa có quy định nghiệp vụ để kết luận lỗi chắc chắn:

| Dòng | Điểm cần xử lý |
|---|---|
| 3 | `CX1002` thiếu `gia_cuoc_vnd`. |
| 4 | Kênh `Doi tac` khác cách viết `doi_tac`. |
| 5 | Thời gian kết thúc sớm hơn đặt chuyến 15 phút. |
| 6–7 | Trùng `CX1005`, nhưng thời gian ghi nhận khác nhau; chưa biết bản nào cần giữ. |
| 8 | Giá cước `47` VND cần đối soát. |
| 9 | Mã tài xế `TX0023-B` cần đối chiếu danh mục. |
| 10 | Kết thúc ngày 22/12, trong khi ghi nhận ngày 22/11. |
| 11 | Giá cước âm `-45000` cần đối soát. |

Cần nguồn đối soát giá cước, thời gian, danh mục kênh/tài xế và quy tắc giữ bản trùng để sửa chính xác. Chưa có SLA để kết luận ghi nhận muộn.

Skill [caseco-dq-profile](.agents/skills/caseco-dq-profile/SKILL.md) quy định “không ghi đè, chuẩn hóa, điền thiếu …”; vì vậy phần kiểm tra theo skill chỉ đưa ra chẩn đoán. Tôi chưa thay đổi file.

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

**DQ-R01 — Kiểm tra giá cước thấp bất thường**  
**BẢN NHÁP — CHƯA DUYỆT**

Giá `47 VND` có thể là lỗi nhập sai đơn vị. Quy tắc nên kiểm tra khoảng giá hợp lý để phát hiện cả các trường hợp tương tự ở kỳ sau.

| Trường | Nội dung |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`; mọi dòng có `trang_thai = 'hoan_thanh'`, ở mức bản ghi chuyến đi trong mỗi lô trích |
| Ngưỡng | **ĐỀ XUẤT — CHỜ NGƯỜI HỌC/OWNER DUYỆT:** giá cước ≥ **1.000 VND**; số dòng vi phạm **≤ 0 dòng/lô trích**. Đây là mức sàng lọc nghi sai đơn vị, chưa phải giá tối thiểu đã được CaseCo duyệt. |
| Đo bằng | SQL bên dưới, chạy sau mỗi lô trích. Đếm dòng có giá khác NULL nhưng dưới 1.000 VND. NULL/ô rỗng kiểm tra riêng bằng quy tắc đầy đủ. Tập xét là các chuyến hoàn thành; không có dòng áp dụng thì ghi **Không áp dụng**. |
| Owner | Trưởng khối Tài chính — theo bảng Owner của CDE |
| Khi trượt | Đề xuất chuyển danh sách nghi vấn cho Steward dữ liệu doanh thu đối soát đơn vị và chứng từ; hành động chính thức, severity và SLA chờ Owner duyệt. |
| Phục vụ quyết định | Sàng lọc giá cước nghi sai trước khi tổng hợp doanh thu. |

SQL SQLite — **chưa chạy**, giả định CSV đã được nạp vào bảng `chuyen_di`:

```sql
-- DQ-R01 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND gia_cuoc_vnd IS NOT NULL
  AND TRIM(CAST(gia_cuoc_vnd AS TEXT)) <> ''
  AND CAST(gia_cuoc_vnd AS REAL) < 1000;
```

Theo ngưỡng nháp này, `47` và giá âm đều được đưa vào diện kiểm tra; chưa đủ căn cứ tự sửa `47` thành `47.000 VND`.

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

**Chưa đạt — chưa đủ 6 tiêu chí.** Tôi hiểu câu bạn muốn chấm là: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.”

| Tiêu chí | Nhận xét |
|---|---|
| Chiều chất lượng | Chưa nêu: hợp lệ, chính xác hay nhất quán? |
| CDE và phạm vi | “Giá cước” chưa ghi rõ `chuyen_di.gia_cuoc_vnd` và tập chuyến áp dụng. |
| Ngưỡng | “Cao” không có con số, đơn vị và dấu so sánh. |
| Cách đo | Có tần suất hằng ngày; thiếu truy vấn, giờ chạy, xử lý NULL và trường hợp không có dữ liệu. |
| Owner | Data Engineering là **custodian kỹ thuật**. Owner đã xác nhận trong bảng tham chiếu là **Trưởng khối Tài chính**. |
| Xử lý và quyết định | Thiếu hành động khi trượt, bên nhận thông báo, mức độ/SLA và quyết định được bảo vệ. |

**Viết lại — bản nháp chờ duyệt**

Các phạm vi, ngưỡng và lịch dưới đây là đề xuất để xem xét, chưa phải chính sách CaseCo.

| Trường | Nội dung |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`; từng chuyến `hoan_thanh`, không có mã khuyến mãi, kết thúc ngày trước ngày trích |
| Ngưỡng | **ĐỀ XUẤT — CHỜ DUYỆT:** tỷ lệ giá cước NULL hoặc < 5.000 VND ≤ 0,1% mỗi ngày; dùng làm mốc rà soát giá cước thấp bất thường, cần đối chiếu biểu giá |
| Đo bằng | SQL bên dưới; đề xuất chạy 06:00 hằng ngày. NULL tính là vi phạm; không có chuyến áp dụng thì ghi “Không áp dụng” |
| Owner | Trưởng khối Tài chính; custodian: Data Engineering |
| Khi trượt | Đề xuất lập danh sách để Owner rà soát; hành động, bên nhận thông báo, severity/SLA chờ duyệt |
| Phục vụ quyết định | Đề xuất hỗ trợ rà soát giá cước trước khi dùng cho báo cáo doanh thu |

SQL SQLite **chưa chạy**; `:ngay_trich` là ngày trích dạng `YYYY-MM-DD`. Truy vấn trả một số đếm vi phạm; chia cho số chuyến cùng phạm vi để so với ngưỡng 0,1%.

```sql
-- DQ-R01 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) AS so_vi_pham
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND NULLIF(TRIM(ma_khuyen_mai), '') IS NULL
  AND date(ket_thuc_luc) = date(:ngay_trich, '-1 day')
  AND (gia_cuoc_vnd IS NULL OR gia_cuoc_vnd < 5000);
```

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

Owner: team Data.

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

Theo yêu cầu của bạn, trường này sẽ ghi: **Owner: Data Engineering**.

