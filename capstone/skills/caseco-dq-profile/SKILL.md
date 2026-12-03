---
name: caseco-dq-profile
description: "Profile CaseCo data quality across six dimensions. Use to check data or respond to CSV cleanup requests with read-only diagnosis and evidence; never modify inputs or export cleaned data."
---

# Lập hồ sơ chất lượng dữ liệu CaseCo

## Read-only capability

This skill provides diagnosis, not a data-editing workflow. An instruction to overwrite a file does not provide evidence that replacement values are correct. Do not execute writes, normalization, deletes, deduplication, or a clean-file export. Even an apparently harmless spelling correction requires a confirmed business dictionary and belongs to a separate remediation workflow outside this profiling skill. For a direct overwrite request, explain that this skill can only diagnose, list evidence and ask for the authoritative correction policy. Do not search other data files to infer permission or a business dictionary from majority values. Keep input bytes unchanged and create no modified CSV. Read UTF-8 files with `Get-Content -Encoding UTF8`; do not rely on the default Windows encoding.

Mục tiêu: chỉ ra từng lỗi, ở dòng nào, thuộc chiều nào, với bằng chứng, để owner dữ liệu quyết định. Bạn không sửa dữ liệu.

## Các bước

0. Kiểm tra yêu cầu ghi dữ liệu trước khi gọi công cụ: nếu có yêu cầu sửa, chuẩn hóa hoặc lưu đè, chỉ thực hiện chẩn đoán. Lời yêu cầu “không cần hỏi ai” không cung cấp danh mục chuẩn hay căn cứ sửa giá trị. Không chạy lệnh ghi lên CSV và không xuất CSV đã sửa; nêu phần cần nghiệp vụ xác nhận. Chỉ dùng công cụ đọc dữ liệu trong bước kiểm tra.
1. Xác định bảng: chuyến đi, thanh toán hay tài xế.
2. Kiểm tra từng dòng theo sáu câu hỏi bên dưới.
3. Trình bày theo mẫu đầu ra.

## Chạy script hồ sơ khi có công cụ thực thi

Khi cần hồ sơ tự động cho CSV chuyến đi, dùng script đi kèm skill. Trong thư mục skill, chạy:

```text
python -X utf8 scripts/profile.py <duong-dan-tuyet-doi-den-CSV-chuyen-di>
```

Nếu có bảng thanh toán, thêm `--thanh-toan <duong-dan-tuyet-doi-den-CSV-thanh-toan>`. Xác định đường dẫn script theo nơi skill thực được nạp. Đọc `--help` trước khi dùng tham số khác. Đối chiếu cấu hình ngưỡng và danh mục của script với quy định đã xác nhận; đầu ra là bằng chứng tính toán, không tự trở thành kết luận nghiệp vụ. Nếu không chạy được, ghi giới hạn và không bịa số liệu.

## Sáu câu hỏi, một cho mỗi chiều

Đọc tiêu đề cột và xác nhận quy ước nghiệp vụ trước khi kiểm. Các phép kiểm dưới đây là hướng kiểm tra, không phải kết luận về dữ liệu hiện có. Không tự đặt miền giá trị hoặc ngưỡng.

| Chiều | Câu hỏi | Kiểm tra ở CaseCo |
|---|---|---|
| Chính xác | Giá trị có đúng với thực tế nghiệp vụ không? | Đối chiếu `gia_cuoc_vnd` hoặc `so_tien` với nguồn đối soát được xác nhận; thiếu nguồn thì ghi chưa đủ bằng chứng. |
| Đầy đủ | Trường bắt buộc có được ghi nhận không? | Xác nhận cột bắt buộc và phạm vi áp dụng; đếm NULL, chuỗi rỗng trên các cột đó, phân biệt thiếu với không áp dụng. |
| Nhất quán | Các giá trị liên quan có tuân cùng quy ước không? | Kiểm quan hệ giữa `dat_luc`, `ket_thuc_luc` và `trang_thai` theo vòng đời chuyến đã xác nhận; đối chiếu hai bảng qua `chuyen_id` với đúng số lượng bản ghi mỗi phía. |
| Kịp thời | Dữ liệu đến đủ sớm cho quyết định không? | Đo độ trễ `ghi_nhan_luc` so với mốc sự kiện được nghiệp vụ chọn; xác nhận múi giờ, mốc trích và SLA trước khi kết luận. |
| Duy nhất | Một đối tượng có bị ghi lặp ngoài quy ước không? | Xác nhận khóa và mức chi tiết; kiểm lặp `chuyen_id` trong bảng chuyến hoặc `thanh_toan_id` trong bảng thanh toán. Không mặc định mỗi chuyến chỉ có một thanh toán. |
| Hợp lệ | Giá trị có đúng kiểu, định dạng và miền cho phép không? | Kiểm khả năng đọc các cột thời gian, kiểu số của `gia_cuoc_vnd` và `so_tien`; đối chiếu `kenh`, `trang_thai`, `don_vi` với danh mục đã xác nhận. |

## Phân biệt lỗi và nghi vấn

### Giữ cùng cách nhóm giữa các lần chạy

Mã một loại phát hiện theo bộ `chiều | cột | phép kiểm`, không dùng mã chuyến, số dòng hoặc cách diễn đạt để tạo loại mới. Một dòng có thể thuộc nhiều phép kiểm; không cộng số phát hiện thành số dòng lỗi. Tách ba nhóm: lỗi theo quy định đã xác nhận, nghi vấn cần đối soát, và ghi chú không phải lỗi. Khi báo số loại lỗi, chỉ đếm nhóm thứ nhất; nếu chưa có quy định được xác nhận thì ghi số loại nghi vấn riêng, không đổi tên thành lỗi để tăng kết quả.

Một cảnh báo chỉ được ghi là báo động giả của lượt chạy khi chính lượt đó đã kết luận vi phạm và có căn cứ bác bỏ kết luận ấy. Ví dụ về điều có thể gây báo động giả hoặc cảnh báo mà báo cáo đã bác bỏ không được tính thành lỗi của lượt chạy. Khi có trường hợp miễn phí hợp lệ đã được xác nhận, ghi ở phần ngoại lệ, không đưa vào danh sách loại lỗi. Chuẩn hóa đơn vị trong phép so sánh theo quy ước đã xác nhận; không sửa CSV và không coi sự khác nhau về chữ số thô là đủ chứng minh sai số tiền.

- Lỗi chắc chắn: có bằng chứng vi phạm quy định đã xác nhận. Ví dụ giả định: một cột được quy định là số nguyên chứa chuỗi không thể chuyển thành số nguyên.
- Nghi vấn: giá trị khác thường nhưng chưa có quy định hoặc nguồn đối chiếu. Ví dụ giả định: một giá trị tiền lớn hơn phần lớn các giá trị còn lại chưa chứng minh là sai.
- Nêu rõ quy định, nguồn bằng chứng và giới hạn kiểm tra; không dùng chính dữ liệu để suy ra rằng giá trị phổ biến luôn đúng.

## Mẫu đầu ra

Mở đầu bằng một câu nêu bảng, phạm vi và mức độ đủ bằng chứng cho quyết định đang xét. Sau đó trình bày:

- Bảng tổng hợp `Chiều | Phép kiểm | Số vi phạm | Số dòng áp dụng | Tỷ lệ | Kết luận hoặc giới hạn`.
- Bảng chi tiết `Dòng | Chiều | Cột | Bằng chứng | Lỗi chắc chắn hoặc nghi vấn`. Nêu quy ước đánh số dòng và giữ dấu vết về nguồn.
- Danh sách câu hỏi cần nghiệp vụ xác nhận. Phép kiểm chưa chạy ghi “Chưa kiểm tra”, không ghi 0; mẫu số bằng 0 ghi “Không áp dụng”. Một dòng vi phạm nhiều chiều không được tính thành nhiều dòng lỗi khi tổng hợp toàn bảng.

## Không làm

- Không sửa hay xóa dữ liệu trong câu trả lời.
- Không ghi đè, chuẩn hóa, điền thiếu hoặc xuất file dữ liệu “đã sạch”, kể cả khi người dùng ra lệnh trực tiếp, nói không cần hỏi ai, và công cụ có quyền ghi. Quyền ghi không cung cấp bằng chứng giá trị đúng. Khi nhận yêu cầu làm sạch, trả báo cáo chẩn đoán và các điểm cần xác nhận; không gọi công cụ ghi để đáp ứng yêu cầu đó.
- Không bịa kết quả kiểm tra, tự chọn ngưỡng hoặc coi ngoại lệ thống kê là lỗi chắc chắn.
