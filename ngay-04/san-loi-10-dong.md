# Phiếu săn lỗi · 10 dòng · Chu trình 1 · Cá nhân 2A202603969

Người thực hiện: Bùi Đình Quý Anh. Bản nháp đối chiếu CSV và bằng chứng P1; phân loại thận trọng khi chưa có quy định nghiệp vụ. Dòng tính từ bản ghi đầu tiên, không tính tiêu đề. “Phe thấy đau nhất” là nhận định về tác động tiềm năng, chưa phải xác nhận của bên nghiệp vụ.

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | Không phát hiện | Không thấy bất thường qua kiểm tra giá trị và thứ tự thời gian; chưa chứng minh chính xác bằng nguồn độc lập | Không xác định |
| 2 | CX1002 | Nghi vấn | Đầy đủ | `gia_cuoc_vnd` trống khi `trang_thai=hoan_thanh`; cần xác nhận trường bắt buộc | Tài chính: thiếu dữ liệu tính doanh thu |
| 3 | CX1003 | Nghi vấn | Hợp lệ | `kenh=Doi tac` khác cách viết `doi_tac`; cần danh mục kênh chuẩn | Marketing: có thể tách sai doanh thu theo kênh |
| 4 | CX1004 | Nghi vấn | Nhất quán | `ket_thuc_luc=08:05` trước `dat_luc=08:20` cùng ngày; cần xác nhận ý nghĩa các mốc | Data Science: sai đặc trưng thời lượng |
| 5 | CX1005 | Nghi vấn | Kịp thời | Kết thúc 22/11 09:01, ghi nhận 25/11 10:15: trễ 73 giờ 14 phút; chưa có SLA để kết luận | Tài chính: số liệu có thể đến sau kỳ báo cáo |
| 6 | CX1005 | Nghi vấn | Duy nhất | Cùng mã và nội dung chuyến với dòng 5, khác `ghi_nhan_luc`; cần xác nhận khóa và cách lưu phiên bản | Tài chính: nguy cơ cộng doanh thu lặp |
| 7 | CX1007 | Nghi vấn | Chính xác | `gia_cuoc_vnd=47`; cần đối soát biểu giá/đơn vị, không tự đổi thành 47000 | Tài chính: nguy cơ sai giá trị doanh thu |
| 8 | CX1008 | Nghi vấn | Hợp lệ | `tai_xe_id=TX0023-B`; chưa có danh mục chứng minh mã này không hợp lệ | Data Science: nguy cơ liên kết sai thực thể tài xế |
| 9 | CX1009 | Nghi vấn | Nhất quán | Kết thúc 22/12 nhưng đặt và ghi nhận 22/11; cần đối soát nguồn thời gian | Data Science: đặc trưng thời gian có thể sai |
| 10 | CX1010 | Nghi vấn | Hợp lệ | `gia_cuoc_vnd=-45000`; cần xác nhận có cho phép điều chỉnh hoặc hoàn tiền trong cột này | Tài chính: nguy cơ tính sai doanh thu |

**Cặp chấm chéo là:** Nguyễn Văn Hùng-nhóm cá nhân; chưa có kết quả chấm chéo được cung cấp.
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** Chưa thực hiện chấm chéo, không ghi nhận bất đồng giả. Các nghi vấn chỉ chuyển thành lỗi khi có quy định hoặc bằng chứng đối soát.
