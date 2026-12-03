# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán

**Bên cung cấp:** Ứng dụng chuyến đi và hệ thống thanh toán của CaseCo; chưa có đại diện xác nhận.
**Bên sử dụng:** Pipeline Data Engineering, dashboard doanh thu và luồng tạo đặc trưng tài xế theo chú thích bốn file SQL.
**Owner hợp đồng (chức danh):** Trưởng khối Tài chính theo phân công trong bài lab. Owner từng CDE theo `../skills/caseco-dq-rule/references/owners.md`; không chuyển trách nhiệm nghiệp vụ sang custodian.

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | INTEGER | VND theo tên cột | Không NULL cho chuyến hoàn thành; không âm trong phạm vi quy ước hoàn tiền lưu riêng. Không tự đặt trần hoặc suy giá đúng từ phân bố. | DQ-R01, DQ-R02, DQ-R10 | completeness, conformity, accuracy, consistency |
| chuyen_di.trang_thai | TEXT | Mã trạng thái | Không rỗng; danh mục bài lab theo DQ-R04 là hoan_thanh, huy. Nguồn có vòng đời khác phải cập nhật danh mục trước khi áp dụng. | DQ-R03, DQ-R04 | completeness, conformity |
| chuyen_di.tai_xe_id | TEXT | Mã định danh tài xế | Có mã cho chuyến hoàn thành; không có khoảng trắng ngoài. Chưa cam kết mẫu mã hay khóa tham chiếu khi thiếu catalog. | DQ-R05, DQ-R06 | completeness, conformity |
| chuyen_di.kenh | TEXT | Mã kênh | ung_dung, doi_tac, doanh_nghiep theo danh mục bài lab từ script mẫu; thay đổi kênh phải có phiên bản và ngày hiệu lực. | DQ-R11 | conformity |
| thanh_toan.so_tien | INTEGER | Đơn vị khai báo ở don_vi; cần thống nhất quy đổi trước tổng hợp | Cần xác nhận quy ước thanh toán, hoàn tiền, nhiều thanh toán cho một chuyến và nguồn đối soát; chưa tự đặt giới hạn tiền. | DQ-R10, DQ-R13, DQ-R15 (đối soát và khóa liên kết) | accuracy, consistency, uniqueness |
| thanh_toan.don_vi | TEXT | Mã đơn vị tiền | Đầu vào bước 3 chỉ nhận VND theo thiết kế bài lab. Đơn vị khác cần luồng quy đổi được duyệt trước tổng hợp; không sửa nguồn âm thầm. | DQ-R12 | conformity, consistency |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 7

Thời hạn trên thuộc thiết kế hợp đồng của bài lab; không là bằng chứng đã ký với bên cung cấp. Thay đổi khẩn phải có đánh giá tác động và người duyệt riêng.

**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Trong thiết kế bài lab, Trưởng khối Tài chính quyết định với luồng doanh thu; luồng khác do Owner CDE tương ứng trong owners.md quyết định. Data Engineering thực thi và lưu bằng chứng.

**dbt contract có bắt được đổi đơn vị không:** Kiểm tên cột và kiểu dữ liệu không đủ để phát hiện đổi đơn vị nếu giá trị vẫn cùng kiểu số nguyên. Cần cam kết đơn vị, kiểm mã đơn vị và đối soát với nguồn nghiệp vụ đáng tin. Quy tắc phải được duyệt, có ngưỡng và phạm vi rõ trước khi coi là kiểm soát đang hoạt động.

**Quy trình thay đổi:** Bên cung cấp gửi thay đổi kiểu, đơn vị, danh mục, phiên bản và ngày hiệu lực; bên dùng đánh giá lineage tới dashboard/mô hình, chạy kiểm tra tương thích trong môi trường thử và ghi người duyệt. Không sửa âm thầm dữ liệu lịch sử hoặc tự coi bản nháp là thỏa thuận.
