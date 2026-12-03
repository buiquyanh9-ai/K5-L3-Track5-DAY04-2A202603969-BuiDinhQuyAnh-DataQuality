# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế

> Bản nháp đối chiếu bốn file SQL trong `du-lieu/sql/`, chờ người học rà soát. Phân tích mã nguồn, không kết luận về dữ liệu tuần 48. Bảng ghi các cạnh trọng yếu, chưa phải toàn bộ đồ thị.

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.chuyen_id | chuyen_di.chuyen_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.ket_thuc_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_thanh_toan.chuyen_id | thanh_toan.chuyen_id | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.don_vi | thanh_toan.don_vi | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |

`so_chuyen` dùng `COUNT(*)` sau phép ghép nên số dòng đếm phụ thuộc số bản ghi mỗi phía. Không gán tùy ý một cột nguồn DIRECT cho `COUNT(*)` như thể SQL là `COUNT(cot)`. Bước 3 không dùng `don_vi` để quy đổi tiền.

## Phân tích tác động

**Thay đổi:** Kịch bản giả định: bên cung cấp đổi đơn vị `thanh_toan.so_tien`, bên dùng vẫn diễn giải là VND. Chưa khẳng định điều này đã xảy ra trong tuần 48.

**Cột hạ nguồn bị ảnh hưởng:** `thanh_toan.so_tien` → `stg_thanh_toan.so_tien` → `doanh_thu_theo_kenh.doanh_thu_vnd`. Tổng báo cáo lệch theo hệ số và phần dữ liệu đổi đơn vị nếu không quy đổi lại. Bước 4 đọc `chuyen_di`, không có đường truyền trực tiếp từ cột thanh toán này sang đặc trưng tài xế trong SQL hiện tại.

**Báo cho:** Chờ nhóm xác nhận người nhận theo RACI. Chú thích SQL bước 3 nêu Giám đốc Kinh doanh là bên dùng dashboard; Data Engineering là đầu mối kỹ thuật thực thi pipeline.

**Chặn, cảnh báo hay cách ly:** Chặn bước tổng hợp doanh thu theo DQ-R12 trong thiết kế bài lab khi chưa xác nhận hoặc quy đổi được đơn vị; giữ nguyên nguồn, lưu bằng chứng và chờ Owner quyết định. Đây là phương án dự thảo, chưa là hành động đã thực hiện.

**Vì sao:** Kiểu số nguyên không biểu diễn đơn vị. Bước 3 cộng trực tiếp `so_tien`; cần cam kết đơn vị và phép đối soát nghiệp vụ bên cạnh kiểm kiểu.

## Chất lượng cho mô hình

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** Chưa kết luận; người học cần bổ sung bằng chứng từ phòng thử. Không suy từ cấu trúc SQL ra lỗi thực có trong dữ liệu.

**Lệch giữa lúc huấn luyện và lúc chạy:** Bước 4 đọc bảng nguồn, không đi qua `stg_chuyen_di`. Nếu huấn luyện và chấm điểm dùng hai cách chuẩn hóa hoặc tập dòng khác nhau, cùng một sự kiện có thể tạo đặc trưng khác nhau. Cần giữ chung định nghĩa, phiên bản biến đổi, phạm vi thời gian và danh mục nghiệp vụ ở hai luồng; lưu phiên bản để so sánh. Đây là cơ chế có thể gây train-serve skew, chưa phải kết quả kiểm chứng trên tuần 48.

**Quy tắc nào của nhóm nên chạy trước bước 4:** DQ-R01 đến DQ-R09 và DQ-R14 kiểm các đầu vào, khóa hoặc thời điểm liên quan tới bước 4; chạy trên bảng gốc trước khi tính đặc trưng. Danh mục và phạm vi các thẻ còn chờ duyệt; bộ hiện tại chưa phủ mọi đầu vào/thời điểm và chưa chứng nhận mô hình sẵn sàng sử dụng.
