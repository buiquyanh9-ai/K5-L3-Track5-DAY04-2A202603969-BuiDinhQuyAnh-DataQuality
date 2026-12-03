# Quy tắc chất lượng cho CDE

> Quy ước áp dụng trong bài lab: ngưỡng 0 vi phạm/lần trích; DQ-R08 dùng giới hạn độ trễ 2 giờ. Owner theo bảng phân công trong owners.md. Mỗi SELECT trả về một số đếm; phạm vi rỗng phải ghi Không áp dụng thay vì suy ra dữ liệu đạt. Hành động và SLA được đồng bộ trong sla.csv. Không sửa dữ liệu nguồn để làm kết quả kiểm tra đạt. Các giả định nghiệp vụ riêng được ghi trong từng thẻ; kết quả kiểm tra kỹ thuật không chứng nhận các giả định ấy đúng ngoài phạm vi bài làm.

### DQ-R01 · Giá cước bắt buộc cho chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`; trang_thai = 'hoan_thanh' |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R01` trong dq_rules.sql; Thiếu giá cước của chuyến hoàn thành. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | chặn, mở sự cố mức 1; SLA khoanh vùng 2 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Giữ đủ đầu vào tính tiền; cần xác nhận giá phải có tại mốc trích. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** chặn

### DQ-R02 · Giá cước không âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`; gia_cuoc_vnd IS NOT NULL |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R02` trong dq_rules.sql; Giá cước âm. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | cảnh báo, mở sự cố mức 2; SLA khoanh vùng 8 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Phạm vi thiết kế: hoàn tiền được lưu riêng; nếu nguồn dùng cước âm cho điều chỉnh thì phải sửa phạm vi trước khi áp dụng. Giá bằng 0 không tự động là vi phạm. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** cảnh báo

### DQ-R03 · Trạng thái không trống

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.trang_thai`; Mọi dòng chuyến đi |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R03` trong dq_rules.sql; NULL hoặc chuỗi trắng. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | chặn, mở sự cố mức 1; SLA khoanh vùng 2 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Giữ đủ thông tin phân loại trước tổng hợp. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** chặn

**Giải thích kết quả 0 và kiểm chứng:** Lần chạy đối chiếu tuần 48 trả 0 trên 363 dòng áp dụng, nên không phải số 0 do phạm vi rỗng. Kiểm tra thiếu trạng thái là kiểm tra nền trước lọc vòng đời chuyến; kết quả 0 chỉ có nghĩa không thấy NULL/chuỗi trắng, không chứng minh trạng thái đúng danh mục. Kiểm tra danh mục được tách ở DQ-R04. Ca thử riêng đặt trạng thái thành NULL đã làm bộ đếm tăng. [Kết quả thực chạy](kiem-chung-luat-ra-0.json), [ca thử dữ liệu riêng](bang-chung-sql.json).

### DQ-R04 · Trạng thái thuộc danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai`; Trạng thái không NULL/rỗng |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R04` trong dq_rules.sql; Ngoài danh mục hoan_thanh, huy dùng cho lô trong bài lab. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | chặn, mở sự cố mức 1; SLA khoanh vùng 2 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Danh mục bài lab lấy từ script mẫu; khi nguồn bổ sung trạng thái phải cập nhật catalog và kiểm tra tương thích trước khi áp dụng. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** chặn

### DQ-R05 · Chuyến hoàn thành có tài xế

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id`; trang_thai = 'hoan_thanh' |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R05` trong dq_rules.sql; Mã tài xế NULL/rỗng cho chuyến hoàn thành. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng nhóm Quản lý tài xế |
| Khi trượt | chặn, mở sự cố mức 1; SLA khoanh vùng 2 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Giữ liên kết chuyến với thực thể tài xế. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** chặn

### DQ-R06 · Mã tài xế không có khoảng trắng ngoài

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.tai_xe_id`; Mã không NULL/rỗng |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R06` trong dq_rules.sql; Mã khác TRIM(mã). Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng nhóm Quản lý tài xế |
| Khi trượt | cảnh báo, mở sự cố mức 3; SLA khoanh vùng 24 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Không tự sửa mã; chưa kiểm tính tồn tại trong danh mục tài xế. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** cảnh báo

**Giải thích kết quả 0 và kiểm chứng:** Lần chạy đối chiếu tuần 48 trả 0 trên 359 dòng áp dụng, nên không phải số 0 do phạm vi rỗng. Phép kiểm chỉ bắt khoảng trắng ngoài mã tài xế, không kiểm mẫu mã hoặc xác định hai mã có cùng một tài xế. Kết quả 0 không thay cho đối chiếu danh mục tài xế. Ca thử riêng thêm khoảng trắng ngoài mã đã làm bộ đếm tăng. [Kết quả thực chạy](kiem-chung-luat-ra-0.json), [ca thử dữ liệu riêng](bang-chung-sql.json).

### DQ-R07 · Khóa chuyến không lặp

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id`; chuyen_id IS NOT NULL |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R07` trong dq_rules.sql; Số dòng dư: mỗi khóa có n dòng thì tính n-1. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | chặn, mở sự cố mức 1; SLA khoanh vùng 2 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Phạm vi: ảnh chụp một dòng mỗi chuyến, không phải nhật ký phiên bản. Nếu nguồn là lịch sử phiên bản thì phải xác định khóa ghép và thời điểm hiệu lực trước khi tái sử dụng quy tắc. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** chặn

### DQ-R08 · Độ trễ ghi nhận chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc`; Chuyến hoàn thành, đọc được cả thời điểm kết thúc và ghi nhận |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R08` trong dq_rules.sql; Độ trễ ghi nhận so với kết thúc lớn hơn 2 giờ. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | cảnh báo, mở sự cố mức 2; SLA khoanh vùng 8 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Giới hạn đo trong bài lab là 2 giờ, lấy từ tham số script mẫu; khác với SLA khoanh vùng sự cố 8 giờ. Không coi đây là số liệu SLA đã ký với bên cung cấp. Cùng múi giờ UTC+7; epsilon chỉ xử lý sai số số thực. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** cảnh báo

### DQ-R09 · Kết thúc không trước lúc đặt

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc`; Các dòng đọc được cả hai thời điểm |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R09` trong dq_rules.sql; ket_thuc_luc trước dat_luc. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | chặn, mở sự cố mức 1; SLA khoanh vùng 2 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Giả định hai thời điểm thuộc cùng sự kiện và cùng múi giờ; thiếu/sai định dạng phải kiểm riêng. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** chặn

### DQ-R10 · Đối soát giá cước với nguồn thanh toán

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd`; Chuyến hoàn thành duy nhất theo chuyen_id, có thanh toán thành công đủ số tiền và toàn bộ đơn vị VND |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R10` trong dq_rules.sql; Giá cước khác tổng số tiền nguồn đối soát. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | chặn, mở sự cố mức 1; SLA khoanh vùng 2 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Điều kiện diễn giải: chỉ là phép đo accuracy khi nguồn thanh toán đã được xác nhận độc lập là số phải thu của chuyến và đã quyết toán đủ. Nếu chưa, đây chỉ là chênh lệch đối soát/consistency, không chứng minh bên nào sai. Chưa xử lý phí, khuyến mại, hoàn tiền hay lệch kỳ; không dùng chênh lệch chưa xác minh làm quyết định tiền bạc. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** chặn

### DQ-R11 · Kênh thuộc danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh`; Kênh không NULL/rỗng |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R11` trong dq_rules.sql; Ngoài danh mục ung_dung, doi_tac, doanh_nghiep dùng trong bài lab. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng Marketing |
| Khi trượt | cảnh báo, mở sự cố mức 2; SLA khoanh vùng 8 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Danh mục từ script mẫu; phiên bản catalog phải được cập nhật khi có kênh mới trước khi đưa nguồn mới vào cùng phạm vi kiểm tra. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** cảnh báo

### DQ-R12 · Đơn vị thanh toán được hỗ trợ

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi`; Thanh toán thành công |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R12` trong dq_rules.sql; Đơn vị NULL/rỗng hoặc khác VND. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | chặn, mở sự cố mức 1; SLA khoanh vùng 2 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Luồng doanh thu trong thiết kế chỉ nhận VND vì SQL bước 3 chưa quy đổi đơn vị khác. Chưa suy ra số tiền đúng chỉ từ mã đơn vị. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** chặn

### DQ-R13 · Thanh toán tham chiếu chuyến tồn tại

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.chuyen_id`; Mọi dòng thanh toán |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R13` trong dq_rules.sql; Khóa chuyến NULL hoặc không có ở bảng chuyến đi. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | cảnh báo, mở sự cố mức 2; SLA khoanh vùng 8 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Cần xác nhận hai nguồn có cùng phạm vi thời gian và chính sách đến muộn trước khi kết luận vi phạm. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** cảnh báo

**Giải thích kết quả 0 và kiểm chứng:** Lần chạy đối chiếu tuần 48 trả 0 trên 322 dòng áp dụng, nên không phải số 0 do phạm vi rỗng. Phép kiểm giữ tính toàn vẹn tham chiếu giữa hai bảng trong phạm vi lô đồng bộ; vẫn cần chạy ở kỳ khác. Kết quả 0 không chứng minh mọi chuyến có thanh toán, số tiền đúng hoặc hai nguồn đầy đủ. Ca thử riêng dùng khóa chuyến không tồn tại đã làm bộ đếm tăng. [Kết quả thực chạy](kiem-chung-luat-ra-0.json), [ca thử dữ liệu riêng](bang-chung-sql.json).

### DQ-R14 · Thời điểm không sau mốc trích

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc`; Các dòng đọc được ghi_nhan_luc; :ngay_trich phải đọc được |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R14` trong dq_rules.sql; Thời điểm ghi nhận sau mốc trích. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | cảnh báo, mở sự cố mức 2; SLA khoanh vùng 8 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Giả định đây là thời điểm sự kiện đã ghi nhận, không phải lịch tương lai; dùng tham số mốc trích thay ngày viết cứng. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** cảnh báo

**Giải thích kết quả 0 và kiểm chứng:** Lần chạy đối chiếu tuần 48 trả 0 trên 363 dòng áp dụng, nên không phải số 0 do phạm vi rỗng. Phép kiểm so ghi nhận với tham số mốc trích, không kiểm toàn bộ các cột thời gian. Không đồng nhất với độ trễ DQ-R08; thời điểm không đọc được cũng không nằm trong phép đo này. Ca thử riêng đưa ghi nhận sau mốc trích đã làm bộ đếm tăng. [Kết quả thực chạy](kiem-chung-luat-ra-0.json), [ca thử dữ liệu riêng](bang-chung-sql.json).

### DQ-R15 · Khóa thanh toán không lặp

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `thanh_toan.thanh_toan_id`; thanh_toan_id IS NOT NULL |
| Ngưỡng | 0 vi phạm/lần trích; phép đo đạt khi số đếm = 0 và có dòng áp dụng. |
| Đo bằng | `DQ-R15` trong dq_rules.sql; Số dòng dư theo khóa thanh toán. Chạy sau khi nhận đủ hai nguồn, trước bảng hạ nguồn; đếm theo phạm vi, không tính tỷ lệ. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | chặn, mở sự cố mức 1; SLA khoanh vùng 2 giờ, xem sla.csv. Báo Owner và bên dùng bảng bị ảnh hưởng. |
| Phục vụ quyết định | Không giả định mỗi chuyến chỉ có một thanh toán; chỉ kiểm khóa giao dịch thanh toán. |

**Nguồn:** Codex; người làm bài đã chỉnh sửa phù hợp · **Hành động khi trượt:** chặn

**Giải thích kết quả 0 và kiểm chứng:** Lần chạy đối chiếu tuần 48 trả 0 trên 322 dòng áp dụng, nên không phải số 0 do phạm vi rỗng. Phép kiểm đếm dòng dư theo khóa giao dịch thanh toán; không coi nhiều thanh toán khác khóa cho cùng chuyến là lỗi. Kết quả 0 không kiểm khóa trống hoặc tính đầy đủ/đúng số tiền. Ca thử riêng nhân đôi một khóa thanh toán đã làm bộ đếm tăng. [Kết quả thực chạy](kiem-chung-luat-ra-0.json), [ca thử dữ liệu riêng](bang-chung-sql.json).
