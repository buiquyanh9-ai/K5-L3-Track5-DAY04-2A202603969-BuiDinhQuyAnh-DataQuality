# Charter quản trị dữ liệu CaseCo · v0 · Cá nhân 2A202603969

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

- Ai sở hữu chương trình catalog (chức danh): …
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): …
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): …
- Quy tắc mô tả do AI viết: …
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): …
- Nhịp rà lại catalog và glossary: …
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: …

## Lineage và chất lượng dữ liệu

- **Owner chương trình chất lượng dữ liệu (chức danh):** Trưởng khối Tài chính theo phân công chương trình trong bài lab.
- **CDE trọng yếu và số quy tắc của mỗi CDE:** [15 thẻ](../chat-luong/quy-tac-cde.md) gồm giá cước 3; trạng thái 2; mã tài xế 2; mã chuyến 1; thời điểm ghi nhận 2; thời điểm kết thúc 1; kênh 1; đơn vị thanh toán 1; khóa chuyến trong thanh toán 1; khóa thanh toán 1. Mỗi mã có một SELECT và một dòng SLA. DQ-R10 chỉ đo accuracy theo giả định nguồn đối soát độc lập đã được nghiệp vụ chấp nhận; trước đó chỉ là phép phát hiện chênh lệch.
- **Mức sự cố 1/2/3 và SLA khoanh vùng:** Khung 2/8/24 giờ liên tục áp dụng trong bài lab theo [skill sự cố](../skills/caseco-dq-incident/SKILL.md). [sla.csv](../chat-luong/sla.csv) có 15 dòng tương ứng thẻ/SQL; mức, thời hạn và hành động của từng mã được ghi cụ thể trong bảng SLA. Khoanh vùng khác thời hạn sửa xong; không đặt lại mốc phát hiện khi đổi mức.
- **Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao:** Chặn DQ-R01/R03/R04/R05/R07/R09/R10/R12/R15 vì ảnh hưởng khóa, phân loại hoặc số tiền/đặc trưng được tổng hợp. Cảnh báo DQ-R02/R06/R08/R11/R13/R14 để Owner đánh giá giả định và phạm vi trước xử lý. Cảnh báo vẫn phải được ghi nhận, không đồng nghĩa chấp nhận giá trị đúng. Áp dụng trong phạm vi và theo các giả định của từng thẻ; thay đổi phạm vi phải được rà lại trước khi chạy.
- **Lineage cột và thay đổi nguồn nguy hiểm nhất:** [Lineage](../chat-luong/lineage-cot.md) ghi cạnh DIRECT/INDIRECT tới hai bảng cuối. Kịch bản đổi đơn vị thanh toán minh họa nguy cơ kiểm kiểu vẫn đạt nhưng tổng doanh thu sai; chưa xếp hạng thay đổi nguy hiểm nhất khi thiếu đánh giá tác động được nhóm duyệt.
- **Hợp đồng với bên cung cấp:** [Hợp đồng dự thảo](../chat-luong/hop-dong-chat-luong.md) ghi kiểu, đơn vị, miền và liên kết quy tắc cho sáu cột. Thiết kế yêu cầu báo trước 7 ngày; đây là nội dung hợp đồng của bài lab, không phải chứng nhận đã ký với bên cung cấp.
- **Chi phí một lỗi theo quy tắc 1-10-100:** Ví dụ giả định: phát hiện sai quy ước tiền ngay lúc nhận dữ liệu có chi phí cơ sở C; phát hiện sau khi tổng hợp phải sửa dữ liệu và tính lại có thể tốn 10C; phát hiện sau khi quyết định kinh doanh đã dùng báo cáo có thể tốn 100C. Đây là minh họa tỷ lệ, không phải chi phí CaseCo đã đo. Ước lượng minh họa C = 100.000 VND công kiểm tra tại nguồn; sửa sau tổng hợp 1.000.000 VND; để lọt tới quyết định 10.000.000 VND. Đây là giả định so sánh, không phải chi phí đã đo; phải kiểm chứng trước khi dùng ngân sách.
- **Kết quả do trợ lý AI nháp được duyệt thế nào:** Dự thảo phải ghi nguồn/công cụ, phiên bản và giả định. Người học đối chiếu thẻ với Owner đã xác nhận, SQL với phạm vi/ngưỡng, sự cố với dữ kiện và log. Chỉ ghi kiểm thử Đạt khi có đầu ra và dấu vết tương ứng; không tự biến giả thuyết thành nguyên nhân gốc. Kiểm thử skill ở phòng thử ngoài repo; kiểm tra hình thức bằng labkit không thay cho duyệt nội dung.
- **Nhịp rà quy tắc và ngưỡng:** Rà hàng tuần và ngay khi thay đổi nguồn trong kế hoạch bài lab. Bản nháp yêu cầu đánh giá lại khi nguồn đổi schema, đơn vị, danh mục hoặc định nghĩa đặc trưng; lưu phiên bản và kết quả trước/sau. Owner chương trình điều phối và lưu bằng chứng rà soát; lịch trong kế hoạch không được coi là bằng chứng đã vận hành.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
