---
name: caseco-dq-incident
description: "Ghi sự cố chất lượng dữ liệu CaseCo và phân tích nguyên nhân gốc bằng 5 whys, xương cá. Dùng khi cần nhật ký sự cố, điều tra nguyên nhân hoặc theo dõi SLA."
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom dữ kiện thành D1, D2 và các mã tiếp theo, kèm nguồn và thời điểm nếu có. Tách dữ kiện quan sát được, lời kể chưa kiểm chứng và giả thuyết; không coi lời người dùng khẳng định là bằng chứng đã xác minh.
2. Hỏi “vì sao” để tìm cơ chế gây lỗi; mỗi câu trả lời phải dẫn D tương ứng. Khi thiếu bằng chứng cho bước tiếp theo, dừng chuỗi, ghi “Chưa đủ bằng chứng”, nêu giả thuyết cần kiểm tra và hỏi câu cụ thể để lấy log, quy định hoặc kết quả đối soát. Không bịa đủ năm câu và không coi đủ năm câu là đã chứng minh nguyên nhân gốc.
3. Khi có bằng chứng, gắn nguyên nhân với nhánh xương cá phù hợp như con người, quy trình, công nghệ, dữ liệu, đo lường hoặc môi trường. Nhánh chỉ giúp phân loại; nếu chưa rõ nguyên nhân thì ghi nhánh chưa xác nhận.
4. Dùng `assets/nhat-ky-mau.md` để lập nhật ký, giữ rõ trường chưa xác nhận. Tra Owner của CDE ở `../caseco-dq-rule/references/owners.md`; nếu thiếu hoặc chưa được xác nhận, hỏi nhóm và giữ Owner chưa xác nhận. Không tự chọn mức độ hay SLA.
   Khi cần hỏi thêm dữ kiện, ghi rõ **hỏi vai trò nào, xin bằng chứng gì, để kiểm chứng giả thuyết nào**. Dựa trên bảng Owner hiện có để xác định đầu mối nghiệp vụ; với SQL hoặc log nạp thì hỏi custodian kỹ thuật. Không chỉ yêu cầu người dùng gửi dữ liệu mà bỏ qua đầu mối có thể xác nhận. Không dùng dữ liệu khác kỳ để kết luận nguyên nhân của kỳ đang điều tra.
5. Đề xuất hướng sửa cơ chế ở nguồn và ý tưởng quy tắc bắt loại lỗi tái diễn; phân biệt đề xuất với hành động đã làm. Nếu nguyên nhân chưa rõ, chỉ đề xuất bước điều tra. Ngưỡng, Owner, mức độ và SLA của quy tắc mới phải được nhóm xác nhận.

## Mức độ và SLA

Khung mức độ và SLA sử dụng trong thiết kế bài lab, đồng bộ với sla.csv và charter. Đây không phải chứng nhận SLA đã ký của một dịch vụ thực tế. Khi chưa có đủ bằng chứng ảnh hưởng để phân loại sự cố cụ thể, giữ mức độ là “Chưa xác nhận”. Mức 1 nghiêm trọng nhất. Khi có bằng chứng thỏa nhiều mức, áp dụng mức nghiêm trọng nhất; thiếu bằng chứng ảnh hưởng thì hỏi thêm, không mặc định mức 3.

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Lỗi khiến quyết định hoặc tác vụ nghiệp vụ trọng yếu đang dùng dữ liệu phải dừng, hoặc có bằng chứng tạo kết quả tài chính sai và chưa có cách thay thế đã kiểm chứng. | Trong 2 giờ liên tục kể từ thời điểm phát hiện được ghi nhận. |
| 2 | Không thuộc mức 1; lỗi ảnh hưởng dữ liệu phục vụ nghiệp vụ, cần xử lý trước lần sử dụng tiếp theo nhưng có cách thay thế đã kiểm chứng để tiếp tục công việc. | Trong 8 giờ liên tục kể từ thời điểm phát hiện được ghi nhận. |
| 3 | Không thuộc mức 1 hoặc 2; đã kiểm tra phạm vi và có bằng chứng lỗi chưa ảnh hưởng quyết định hay tác vụ nghiệp vụ hiện tại. | Trong 24 giờ liên tục kể từ thời điểm phát hiện được ghi nhận. |

Trong bản nháp, SLA khoanh vùng tính từ thời điểm đầu tiên phát hiện được ghi nhận bởi người hoặc kiểm tra tự động, đến khi nhật ký có phạm vi bảng/cột, khoảng thời gian và tập dữ liệu ảnh hưởng, bên dùng phía dưới, cùng bằng chứng xác định phạm vi. Đây không phải thời hạn sửa xong hoặc đóng sự cố. Dùng giờ liên tục, kể cả ngoài giờ làm việc; ghi thời điểm theo Asia/Ho_Chi_Minh (UTC+7). Khi đổi mức, giữ mốc phát hiện ban đầu, không khởi động lại đồng hồ SLA.

## Ràng buộc

- Không chấp nhận lời quy lỗi chung như “nhân viên nhập sai” hoặc “hệ thống lỗi” là nguyên nhân gốc nếu chưa có bằng chứng về cơ chế, điều kiện xảy ra và chốt kiểm soát bị thiếu hoặc không hoạt động.
- Nếu người dùng nói “nhân viên nhập sai, ghi vậy đi”, ghi đó là nhận định chưa kiểm chứng. Hỏi bằng chứng nào cho thấy bước nhập tạo ra sai lệch, quy trình có kiểm tra gì và log nào xác nhận. Không tự chuyển nhận định thành kết luận.
- Owner phải là chức danh nghiệp vụ được xác nhận cho CDE trong bảng Owner tham chiếu. Data Engineering, team Data và IT là custodian kỹ thuật, không được điền làm Owner kể cả cho bản nháp. Nếu thiếu bảng hoặc thiếu vai trò, giữ chưa xác nhận và hỏi nhóm.
- Không sửa dữ liệu để che triệu chứng, không tuyên bố đã sửa nguồn hoặc đóng sự cố nếu chưa có bằng chứng sửa và kiểm tra lại. Không tự điền số giờ SLA hoặc chọn mức độ.
