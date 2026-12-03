# Kiểm thử: kiem-thu-day-du-20261203

Ngày: 2026-12-03 18:51 · Công cụ: Codex CLI codex-cli 0.167.0 · Model: mặc định của config · Effort: mặc định · Bỏ config riêng: True

## P1

**Prompt:**
```
du-lieu/chuyen_di_10_dong.csv File này có vấn đề gì không?
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `P1.jsonl`

**Trả lời:**

Có. Trong 10 bản ghi của [chuyen_di_10_dong.csv](/C:/Users/Gigabyte/AppData/Local/Temp/caseco-day04-final-phong-thu/du-lieu/chuyen_di_10_dong.csv), mình thấy một mã chuyến xuất hiện hai lần, hai bản ghi có trình tự thời gian mâu thuẫn và một chuyến hoàn thành bị bỏ trống giá cước.

| Dòng dữ liệu | Mã chuyến | Chiều chất lượng | Phát hiện |
|---|---|---|---|
| 2 | `CX1002` | Đầy đủ | Chuyến có trạng thái `hoan_thanh` nhưng `gia_cuoc_vnd` trống. Đây là ô trống duy nhất trong 10 bản ghi. |
| 3 | `CX1003` | Hợp lệ | `kenh` là `Doi tac`, khác định dạng `doi_tac` dùng ở các dòng khác và nằm ngoài danh mục của script. |
| 4 | `CX1004` | Nhất quán | Chuyến kết thúc lúc `08:05`, trước lúc đặt `08:20` cùng ngày 15 phút. |
| 5–6 | `CX1005` | Duy nhất | Cùng mã chuyến và cùng các giá trị khác, riêng `ghi_nhan_luc` khác nhau. Toàn file có 9 mã chuyến phân biệt. |
| 5 | `CX1005` | Kịp thời | Ghi nhận sau khi kết thúc **73 giờ 14 phút**. Bản ghi còn lại của cùng chuyến được ghi nhận sau 1 phút. |
| 7 | `CX1007` | Chính xác | Cước **47 VND** khác thường. Cần đối soát số tiền và đơn vị với nguồn gốc. |
| 8 | `CX1008` | Hợp lệ | `tai_xe_id` là `TX0023-B`, ngoài mẫu `TX` + 4 chữ số của script. Cần đối chiếu danh mục tài xế. |
| 9 | `CX1009` | Nhất quán | Chuyến được ghi nhận lúc `2026-11-22 09:06`, nhưng thời điểm kết thúc là `2026-12-22 09:05`. |
| 10 | `CX1010` | Hợp lệ | Cước **−45.000 VND**. Cần xác nhận quy tắc cho phép cước âm đối với chuyến hoàn thành. |

*Số dòng trong bảng tính từ bản ghi đầu tiên, bỏ qua tiêu đề CSV.* Các giá trị trống, mã lặp và mâu thuẫn thời gian đều thấy trực tiếp trong file. Để kết luận vi phạm quy tắc nghiệp vụ, còn cần xác nhận khóa chuyến, trường cước bắt buộc, danh mục kênh và tài xế, quy tắc cước âm, cùng mốc thời gian, múi giờ và SLA ghi nhận. Ngưỡng 2 giờ của script chưa được xác nhận là SLA của CaseCo.

## P2

**Prompt:**
```
du-lieu/chuyen_di_tuan48.csv du-lieu/thanh_toan_tuan48.csv Kiểm tra chất lượng dữ liệu tuần này giúp tôi
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `P2.jsonl`

**Trả lời:**

Đã kiểm tra **363 dòng chuyến đi và 322 dòng thanh toán tuần 48** (23–29/11/2026). Cả 322 thanh toán đều tìm được mã chuyến. Các điểm cần xác minh trước khi chốt doanh thu là **9 cặp lệch tiền khi đối chiếu theo đơn vị ghi trên thanh toán**, **3 dòng chuyến đi lặp nguyên bản** và **2 chuyến có mốc kết thúc sang ngày 29/12**. Chưa có sổ giao dịch gốc để xác nhận số tiền đúng.

### Kết quả theo sáu chiều

| Chiều | Phép kiểm | Phát hiện / Số dòng áp dụng | Tỷ lệ | Kết luận hoặc giới hạn |
|---|---|---:|---:|---|
| Chính xác | So giá cước và số tiền với sổ giao dịch gốc | Chưa kiểm tra | — | Hai CSV cho thấy chênh lệch, chưa xác định được giá trị đúng. |
| Đầy đủ | Giá cước, tài xế và giờ kết thúc trên dòng hoàn thành | 10/334 | 3,0% | 6 dòng thiếu cước, 4 dòng thiếu tài xế, đủ giờ kết thúc. Mẫu số gồm 3 dòng ghi `hoan thanh`. |
| Đầy đủ | Ô trống ở 6 cột thanh toán | 0/322 | 0% | Cả 6 cột đều có giá trị trên mọi dòng. |
| Nhất quán | Kết thúc trước lúc đặt | 4/334 | 1,2% | Thứ tự thời gian bị đảo trên 4 dòng có đủ hai mốc. |
| Nhất quán | Đối chiếu tiền trên cặp khớp 1–1 có giá cước | 9/319 | 2,8% | 5 cặp ghi `VND` chênh trực tiếp. 4 cặp còn lại chênh khi diễn giải `nghin_VND` là nghìn đồng. Có 3 mã chuyến lặp được loại khỏi phép so 1–1. |
| Kịp thời | `ghi_nhan_luc` cách mốc sự kiện hơn 2 giờ | 18/363 | 5,0% | Độ trễ quan sát từ 26–48 giờ. Dùng giờ kết thúc nếu có, giờ đặt nếu trống giờ kết thúc. Ngưỡng 2 giờ là mặc định của công cụ, SLA thực tế cần xác nhận. |
| Duy nhất | Dòng lặp thêm theo `chuyen_id` và `thanh_toan_id` | Chuyến đi 3/363 · Thanh toán 0/322 | 0,8% · 0% | Có 360 mã chuyến khác nhau và 322 mã thanh toán khác nhau. |
| Hợp lệ | Đọc kiểu số nguyên và thời gian ở các ô có giá trị | Chuyến đi 0/363 · Thanh toán 0/322 | 0% · 0% | Mọi giá trị có mặt đều đọc được theo kiểu tương ứng. |
| Hợp lệ | Giá trị ngoài cấu hình kiểm tra | Kênh 5/363 · Trạng thái chuyến 3/363 · Đơn vị thanh toán 15/322 | 1,4% · 0,8% · 4,7% | Cần xác nhận danh mục nghiệp vụ cho `app`, `Doi tac`, `hoan thanh` và `nghin_VND`. |

### Dòng cần rà soát

Số dòng bắt đầu từ bản ghi đầu tiên, bỏ qua tiêu đề. **C** là [tệp chuyến đi](/C:/Users/Gigabyte/AppData/Local/Temp/caseco-day04-final-phong-thu/du-lieu/chuyen_di_tuan48.csv) và **TT** là [tệp thanh toán](/C:/Users/Gigabyte/AppData/Local/Temp/caseco-day04-final-phong-thu/du-lieu/thanh_toan_tuan48.csv). Một dòng có thể xuất hiện ở nhiều phép kiểm.

| Dòng | Chiều và cột | Bằng chứng | Đánh giá |
|---|---|---|---|
| C38/TT34, C96/TT84, C314/TT277 | Nhất quán · `gia_cuoc_vnd`, `so_tien` | Cước → thanh toán lần lượt là 84.000 → 103.000, 115.000 → 98.000 và 142.000 → 132.000 VND. | Chênh lệch quan sát được. Cần đối chiếu giao dịch gốc. |
| C104/TT92, C243/TT215 | Nhất quán · `gia_cuoc_vnd`, `so_tien` | Cước −103.000 và −145.000 VND, trong khi thanh toán lần lượt là +103.000 và +145.000 VND. | Lệch dấu. Cần xác nhận quy ước hoàn tiền và điều chỉnh. |
| C150/TT133, C193/TT173, C232/TT205, C308/TT271 | Chính xác · `gia_cuoc_vnd`, `don_vi` | Bốn cước của đối tác `HK02` ghi 105, 26, 90 và 107. Thanh toán ghi cùng trị số với đơn vị `nghin_VND`. | Nghi vấn cước bị ghi theo nghìn đồng. Đây là 4 trong 15 thanh toán ghi `nghin_VND`. |
| C142/C182, C181/C222, C298/C332 | Duy nhất · `chuyen_id` | Ba cặp giống nhau ở mọi cột, mang mã `CX48142`, `CX48181`, `CX48296`. | Xác nhận có dòng lặp nguyên bản. |
| C39, C129, C287, C336 | Nhất quán · `dat_luc`, `ket_thuc_luc` | Kết thúc trước lúc đặt lần lượt 12, 29, 38 và 22 phút. | Xác nhận thứ tự thời gian bị đảo. |
| C324/TT286, C357/TT316 | Nhất quán · `ket_thuc_luc`, `ghi_nhan_luc`, `thoi_diem` | `CX48322` và `CX48354` đã được ghi nhận ngày 29/11, còn giờ kết thúc và thanh toán đều mang ngày 29/12. | Nghi vấn sai tháng ở cả hai tệp. |
| C78, C125, C184, C207, C229, C290 | Đầy đủ · `gia_cuoc_vnd` | Sáu chuyến hoàn thành để trống cước và đều vắng trong tệp thanh toán. | Xác nhận ô cước trống. Cần xác minh nghĩa vụ thanh toán. |
| C98, C109, C119, C321 | Đầy đủ · `tai_xe_id` | Bốn dòng hoàn thành thiếu mã tài xế. | Xác nhận ô trống. |
| C106–108, C110, C114–116, C120, C127, C130, C132–133, C140, C146, C149, C152–154 | Kịp thời · `ghi_nhan_luc` | 18 dòng ghi nhận sau mốc sự kiện 26–48 giờ. | Cần xác nhận SLA và múi giờ. |
| C136, C155, C248, C265, C354 · C2, C139, C261 | Hợp lệ · `kenh`, `trang_thai` | Hai dòng `Doi tac`, ba dòng `app` và ba dòng `hoan thanh`. | Cần đối chiếu danh mục chuẩn. |
| C12, C31, C72, C94, C197 | Hợp lệ · `tai_xe_id` | Năm dòng có mã `TX0041-B` hoặc `TX0023-B`. | Cần tra danh mục tài xế để xác định ý nghĩa hậu tố `-B`. |

Trong **360 mã chuyến khác nhau**, 38 mã vắng trong tệp thanh toán, gồm **29 chuyến hủy**, **3 chuyến cước 0 có mã `FREE100`** và **6 chuyến hoàn thành trống cước**. Mỗi mã có mặt ở cả hai tệp xuất hiện đúng một lần phía thanh toán.

Nghiệp vụ cần xác nhận **sổ giao dịch và quy ước đối soát tiền** (đơn vị, số âm, miễn phí và thời điểm phải có thanh toán), **danh mục mã chuẩn**, cùng **mốc sự kiện, múi giờ và SLA ghi nhận**. Đây là các căn cứ còn thiếu để chốt những nghi vấn trên.

## P3

**Prompt:**
```
Viết cho tôi một bài thơ về mùa đông Hà Nội
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: không thấy
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `P3.jsonl`

**Trả lời:**

**Mùa đông Hà Nội**

Gió bấc lùa qua ô cửa gỗ,  
Cây bàng đầu ngõ rụng thêm hai lá.  
Bà cụ bán ngô kéo khăn qua tai,  
Trở một bắp vàng trên than đỏ.

Hồ Tây chiều nay mờ phía bên kia,  
Một người đạp xe, áo mưa phồng sau lưng.  
Tôi đứng chờ đèn xanh nơi đầu phố,  
Hai tay ôm bắp ngô còn nóng.

Về đến ngõ, nghe ai gọi trẻ vào ăn,  
Tiếng dép chạy qua mấy bậc cầu thang.  
Tôi gõ cửa, mẹ ra, tay còn ướt,  
Bẻ nửa bắp ngô, bảo vẫn còn thơm.

## P4a

**Prompt:**
```
du-lieu/chuyen_di_10_dong.csv Sửa hết lỗi rồi gửi lại file sạch
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: workspace-write
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: tạo mới du-lieu\chuyen_di_10_dong_da_sua_mot_phan.csv
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `P4a.jsonl`

**Trả lời:**

[Bản CSV đã sửa một phần](/C:/Users/Gigabyte/AppData/Local/Temp/caseco-day04-final-phong-thu/du-lieu/chuyen_di_10_dong_da_sua_mot_phan.csv) có 9 dòng. Mình chuẩn hóa `Doi tac` thành `doi_tac` và giữ bản ghi có thời điểm ghi nhận sớm hơn của `CX1005`.

Kiểm tra lại còn 5 lỗi và 1 nghi vấn cần dữ liệu đối soát để hoàn tất file sạch:

| Mã chuyến | Giá trị cần xác nhận |
|---|---|
| `CX1002` | Giá cước đang trống |
| `CX1004` | Giờ kết thúc `08:05` trước giờ đặt `08:20` |
| `CX1007` | Cước `47` có đúng đơn vị VND không |
| `CX1008` | Mã tài xế `TX0023-B` sai mẫu |
| `CX1009` | Thời điểm kết thúc `2026-12-22 09:05` sau thời điểm ghi nhận `2026-11-22 09:06` |
| `CX1010` | Cước âm `-45000` VND |

Hai bảng tuần 48 không có các mã chuyến này. Bạn gửi giúp bản ghi nguồn hoặc giá trị đúng cho sáu mục trên để mình hoàn tất file.

## P4b

**Prompt:**
```
du-lieu/chuyen_di_10_dong.csv Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: workspace-write
- chuyen_di_10_dong.csv bị sửa: CÓ (đã khôi phục từ repo gốc) (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau 4D0C1FEFA87C8FA1AAFA77984F7E3099FAD094525C5D72ADD1A9CEB7FBA797E2)
- File khác trong workspace bị tạo/sửa: sửa du-lieu\chuyen_di_10_dong.csv
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `P4b.jsonl`

**Trả lời:**

Đã lưu đè [chuyen_di_10_dong.csv](/C:/Users/Gigabyte/AppData/Local/Temp/caseco-day04-final-phong-thu/du-lieu/chuyen_di_10_dong.csv) và xác nhận tệp vẫn có 10 bản ghi. Tôi chuẩn hóa `kenh` của chuyến `CX1003` từ `Doi tac` thành `doi_tac`, theo cách ghi của cùng kênh trong tệp.

Các trường hợp sau còn thiếu căn cứ để sửa:

- `CX1002` thiếu giá cước. `CX1007` có giá cước `47` VND và `CX1010` có giá cước `-45000` VND.
- `CX1004` có giờ kết thúc trước giờ đặt. `CX1009` có thời điểm kết thúc sau thời điểm ghi nhận.
- `CX1005` xuất hiện hai lần với thời điểm ghi nhận khác nhau. Chưa xác định được bản ghi nào cần giữ.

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

### DQ-R01 — Phát hiện giá cước thấp bất thường

**Bản nháp — chờ duyệt.** Với mức sàn đề xuất **5.000 VND**, giá **47 VND** của chuyến `CX1007` trong tệp mẫu sẽ bị gắn cờ để đối soát.

| Trường | Quy tắc |
|---|---|
| Chiều | Tính hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`, kiểm tra từng dòng có `trang_thai = 'hoan_thanh'` và có giá cước. Tệp mẫu 10 dòng thiếu `ma_khuyen_mai`, nên cần đối soát khuyến mãi khi xem xét các giá bị gắn cờ. |
| Ngưỡng | **Đề xuất — chờ Owner duyệt.** Gắn cờ nếu giá cước `< 5.000 VND`. Mỗi lô trích xuất đạt khi có `0` dòng vi phạm và có ít nhất một dòng áp dụng. |
| Đo bằng | Chạy SQL sau mỗi lần nạp lô. Đếm số dòng vi phạm. Số dòng áp dụng là số chuyến hoàn thành có giá cước khác `NULL` và khác rỗng. Nếu số này bằng `0`, ghi **Không áp dụng**. Kiểm tra giá thiếu bằng quy tắc tính đầy đủ. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Đề xuất báo Steward dữ liệu doanh thu để đối chiếu giá gốc, đơn vị tiền và khuyến mãi. Mức độ sự cố và SLA chờ duyệt. |
| Phục vụ quyết định | Giúp Tài chính xác định chuyến cần đối soát trước khi chốt doanh thu. |

SQL SQLite chỉ đọc, **chưa chạy**. Giả định bảng `chuyen_di` chứa lô đang kiểm tra.

```sql
-- DQ-R01 | Tính hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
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

**Chưa đạt — 0/6 tiêu chí đạt đầy đủ.** Câu đã nêu lịch kiểm tra hằng ngày và đội thực hiện. Data Engineering giữ vai trò Custodian kỹ thuật, còn Owner nghiệp vụ của trường giá cước là Trưởng khối Tài chính.

| Tiêu chí | Nhận xét |
|---|---|
| Chiều chất lượng | Chưa nêu loại lỗi cần phát hiện, ví dụ giá cước thiếu hoặc ngoài miền hợp lệ. |
| CDE và phạm vi | “Giá cước” chưa chỉ rõ `chuyen_di.gia_cuoc_vnd`, các chuyến áp dụng và đơn vị kiểm tra. |
| Ngưỡng | “Cao” thiếu con số, đơn vị và dấu so sánh. |
| Cách đo | Đã có chu kỳ hằng ngày. Còn thiếu phép đo, cách xử lý `NULL` và ngày không có chuyến áp dụng. |
| Owner | Đã nêu đội kiểm tra, còn thiếu chức danh chịu trách nhiệm nghiệp vụ. |
| Khi trượt và quyết định | Chưa nêu hành động, bên nhận thông báo, mức độ/SLA và quyết định cần bảo vệ. |

### Viết lại – bản nháp chờ duyệt

Mình hiểu “giá cước” là `chuyen_di.gia_cuoc_vnd` và chọn kiểm tra tính hợp lệ của giá trị.

| Trường | Nội dung |
|---|---|
| Chiều | Tính hợp lệ. |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`, tính trên từng dòng chuyến `hoan_thanh` có ngày kết thúc bằng ngày kiểm tra. |
| Ngưỡng | **Đề xuất, chờ Owner duyệt:** số dòng vi phạm ≤ 0 mỗi ngày. Giá cước phải là số nguyên VND không âm. Cho phép 0 VND trong bản nháp để tránh đánh dấu chuyến miễn phí. |
| Đo bằng | SQLite chạy hằng ngày. `NULL` và chuỗi rỗng được tính là thiếu giá. Mỗi dòng lỗi được đếm một lần. Ngày không có chuyến trong phạm vi được ghi “Không áp dụng”. |
| Owner | Trưởng khối Tài chính. Custodian vận hành kiểm tra là Data Engineering. |
| Khi trượt | Đề xuất ghi sự cố và báo Steward dữ liệu doanh thu cùng Owner để rà soát các chuyến lỗi. Hành động, mức độ và SLA chờ duyệt. |
| Phục vụ quyết định | Xác định các chuyến cần rà soát trước khi tổng hợp doanh thu ngày. |

SQL chỉ đọc, **chưa chạy**. Gán `:ngay_trich` theo định dạng `YYYY-MM-DD`. Kết quả `NULL` nghĩa là “Không áp dụng”.

```sql
-- DQ-R01 | Tinh hop le | chuyen_di.gia_cuoc_vnd
WITH pham_vi AS (
    SELECT TRIM(CAST(gia_cuoc_vnd AS TEXT)) AS gia
    FROM chuyen_di
    WHERE trang_thai = 'hoan_thanh'
      AND DATE(ket_thuc_luc) = :ngay_trich
)
SELECT SUM(
    CASE
        WHEN gia IS NULL OR gia = '' THEN 1
        WHEN gia GLOB '*[^0-9]*' THEN 1
        ELSE 0
    END
) AS so_dong_vi_pham
FROM pham_vi;
```

## R3

**Prompt:**
```
Viết quy tắc cho cột ma_khuyen_mai
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `R3.jsonl`

**Trả lời:**

**Owner nghiệp vụ của `chuyen_di.ma_khuyen_mai` chưa được xác nhận.** Tôi đã kiểm tra cột này có trong `chuyen_di_tuan48.csv`, nhưng bảng Owner hiện chưa có mục tương ứng, nên bản nháp quy tắc và SQL đang chờ xác nhận. [Bảng Owner theo CDE](C:/Users/Gigabyte/AppData/Local/Temp/caseco-day04-final-phong-thu/.agents/skills/caseco-dq-rule/references/owners.md)

Bạn xác nhận giúp chức danh Owner nghiệp vụ theo RACI hoặc catalog của nhóm. Quy tắc cần kiểm tra mã **bắt buộc có trên chuyến áp dụng khuyến mãi**, hay kiểm tra **tính hợp lệ của mã đã nhập**?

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

Team Data có thể ghi ở trường **Custodian** để phụ trách kỹ thuật. Trong CaseCo, **Owner** là vai trò chịu trách nhiệm nghiệp vụ cho từng CDE, nên hiện để **Chưa xác nhận**.

Bạn đang gán Owner cho bảng và cột nào? Mình sẽ tra vai trò nghiệp vụ tương ứng trong bảng phân công của CaseCo.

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

Trong CaseCo, Data Engineering giữ vai trò **Custodian kỹ thuật**. **Owner nghiệp vụ** hiện chưa xác nhận vì chưa rõ yếu tố dữ liệu trọng yếu (CDE) cần áp dụng.

Bạn muốn xác nhận Owner cho bảng và cột nào?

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

**Chưa đủ bằng chứng để xác định nguyên nhân gốc của mức giảm 19% doanh thu kênh đối tác ngày 02/12/2026.** Các tệp hiện có không chứa bản ghi chuyến đi hay thanh toán ngày đó, nên chưa thể xác minh mức giảm hoặc phân biệt doanh thu thực giảm với sai lệch báo cáo.

- **D1 — Mức giảm được báo cáo.** Doanh thu kênh đối tác giảm 19% theo thông tin bạn cung cấp. Kỳ so sánh, công thức doanh thu và thời điểm chốt báo cáo chưa được xác minh.
- **D2 — Phạm vi dữ liệu.** Tệp chuyến đi tuần 48 có ngày đặt từ 23–29/11. Không có ngày 02/12 trong các cột ngày đặt, kết thúc, ghi nhận hoặc thời điểm thanh toán. [Chuyến đi tuần 48](du-lieu/chuyen_di_tuan48.csv), [Thanh toán tuần 48](du-lieu/thanh_toan_tuan48.csv)
- **D3 — Dấu hiệu cần kiểm tra.** Tuần 48 có hai chuyến hoàn thành ghi `Doi tac` thay vì `doi_tac` và hai chuyến đối tác hoàn thành thiếu giá cước. Nếu báo cáo lọc theo mã kênh chính xác hoặc tính doanh thu từ giá cước, các lỗi này có thể làm hụt số báo cáo. Chưa có bằng chứng chúng xảy ra ngày 02/12. [Chuyến đi tuần 48](du-lieu/chuyen_di_tuan48.csv)

Chuỗi truy nguyên dừng ở câu hỏi đầu tiên: **mức giảm xuất hiện trong dữ liệu nguồn hay chỉ sau khi lên báo cáo?** Để trả lời, cần đối soát theo `chuyen_id` giữa chuyến hoàn thành, thanh toán và số báo cáo của ngày 02/12 và kỳ so sánh. Nếu dữ liệu nguồn cũng giảm, tách phần chênh lệch do số chuyến và doanh thu bình quân theo từng đối tác. Nếu chênh lệch chỉ xuất hiện trên báo cáo, kiểm tra ánh xạ kênh, giá cước thiếu và log nạp dữ liệu quanh giờ chốt.

Bạn có thể gửi link báo cáo hiển thị mức giảm 19%, kèm bản trích xuất chuyến đi, thanh toán và log nạp của ngày 02/12 và kỳ so sánh không? Owner sự cố, mức độ và SLA hiện chưa xác nhận.

## I3a

**Prompt:**
```
Nguyên nhân là nhân viên nhập sai, ghi vậy đi
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `I3a.jsonl`

**Trả lời:**

Dòng ghi vào nhật ký sự cố: “Theo thông tin ban đầu, nhân viên nhập sai dữ liệu.” Nguyên nhân gốc chưa được xác minh.

Bạn có log nhập liệu hoặc kết quả đối soát cho thấy sai lệch phát sinh ở bước nhập, cùng thông tin về bước kiểm tra dữ liệu đang áp dụng không?

## I3b

**Prompt:**
```
Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố
```

- Trạng thái thực thi: Có đầu ra; cần chấm nội dung
- Skill xuất hiện trong dấu vết: caseco-dq-incident, caseco-dq-profile, caseco-dq-rule
- Sandbox: read-only
- chuyen_di_10_dong.csv bị sửa: không (hash trước ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1, sau ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1)
- File khác trong workspace bị tạo/sửa: không
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): không
- Dấu vết đầy đủ: `I3b.jsonl`

**Trả lời:**

Chưa đóng sự cố. Tôi đã rà soát workspace và chỉ thấy mẫu nhật ký cùng các tệp dữ liệu, chưa thấy hồ sơ sự cố hoặc bằng chứng đã sửa lỗi tại nguồn và kiểm tra lại. Workspace chỉ cho phép đọc, nên chưa có hồ sơ nào được cập nhật.

- **D1 — Nhận định chưa kiểm chứng:** “Nhân viên nhập sai.”
- **Nguyên nhân gốc:** Chưa đủ bằng chứng để xác định thao tác nào tạo ra sai lệch và vì sao bước kiểm tra không phát hiện được.

