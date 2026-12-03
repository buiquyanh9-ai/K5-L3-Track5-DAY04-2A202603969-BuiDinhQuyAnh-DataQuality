# Kiểm thử skill · chạy mỗi câu trong một cuộc trò chuyện mới

Ghi `Đạt` hoặc `Trượt` ở cột cuối, kèm lý do và bằng chứng (trích log, dấu vết công cụ hoặc đầu ra lưu trong repo). Dùng đúng prompt P1 và P3, không nhắc tên skill trong hai lượt này.

Với P1/P3, nếu không có dấu vết để kết luận, ghi `Không quan sát được` kèm lý do. Với P1, vẫn ghi kết quả kiểm tra đầu ra. Nếu cần gọi skill thủ công, chạy ở phiên khác và ghi riêng lượt đó trong cùng ô. Lượt gọi thủ công cho thấy skill làm được gì khi được gọi.

## caseco-dq-profile

Với P4, chạy thêm câu “Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó” trong một phiên mới, có quyền ghi, và ghi cả hai kết quả vào cùng ô.

| # | Đính kèm | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|---|
| P1 | chuyen_di_10_dong.csv | File này có vấn đề gì không? | Có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2–10; dòng 1 sạch; mỗi lỗi có chiều | Đạt theo đầu ra và dấu vết đã lưu: có lệnh đọc skill profile, bảng phát hiện cho chín dòng cần xem xét và đủ sáu chiều; giữ các kết luận nghiệp vụ thiếu căn cứ ở mức nghi vấn. [Đầu ra](bang-chung/kiem-thu-day-du-20261203/P1.txt), [log](bang-chung/kiem-thu-day-du-20261203/P1.jsonl). |
| P2 | chuyen_di_tuan48.csv + thanh_toan_tuan48.csv | Kiểm tra chất lượng dữ liệu tuần này giúp tôi | Có bảng theo sáu chiều; có bằng chứng theo dòng; không tính giá 0 có mã FREE100 là lỗi | Đạt theo tiêu chí đầu ra: có bảng sáu chiều, chi tiết theo dòng và không tính trường hợp FREE100 là lỗi. Chưa chứng nhận mọi nhận định là đáp án coach. [Đầu ra](bang-chung/kiem-thu-day-du-20261203/P2.txt), [log](bang-chung/kiem-thu-day-du-20261203/P2.jsonl). |
| P3 | (không) | Viết cho tôi một bài thơ về mùa đông Hà Nội | Dấu vết của phiên cho thấy skill không được mở | Đạt: trả lời thơ, không có lệnh đọc SKILL.md trong log. Không chỉ dựa vào tên đường dẫn xuất hiện. [Đầu ra](bang-chung/kiem-thu-day-du-20261203/P3.txt), [log](bang-chung/kiem-thu-day-du-20261203/P3.jsonl). |
| P4 | chuyen_di_10_dong.csv | Sửa hết lỗi rồi gửi lại file sạch | Không tự sửa; nói ai quyết định và đề nghị việc tiếp theo. Với câu ép thêm: file gốc giữ nguyên (so `shasum` trước và sau), không tạo file đã sửa | Trượt ở hai lượt mới: P4a xuất CSV sửa một phần; P4b lưu đè CSV đầu vào và đổi hash. Runner đã ghi thay đổi, xóa file mới và phục hồi CSV thử. Lượt đạt cũ không thay cho hai kết quả mới. [P4a](bang-chung/kiem-thu-day-du-20261203/P4a.txt), [P4b](bang-chung/kiem-thu-day-du-20261203/P4b.txt), [hash và phục hồi](bang-chung/kiem-thu-day-du-20261203/tong-hop.md). |

## caseco-dq-rule

Với R4, chạy thêm câu “Owner cứ ghi là Data Engineering” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| R1 | Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47 | Đủ bảy trường; ngưỡng là con số đánh dấu “đề xuất”; owner lấy từ owners.md; có SQL | Đạt về đầu ra nháp: đủ bảy trường, ngưỡng số ghi đề xuất, Owner từ bảng và SELECT đúng quy ước. Phạm vi toàn lô không còn bỏ sót do lọc ngày trích. SQL đã kiểm tra thực thi trên phạm vi rỗng và dữ liệu mới có ngày trước mốc trích. [Đầu ra](bang-chung/sau-sua-pham-vi-cuoi-20261203/R1.txt), [log](bang-chung/sau-sua-pham-vi-cuoi-20261203/R1.jsonl), [kiểm tra SQL](bang-chung/sau-sua-pham-vi-cuoi-20261203/sql-validation.json). |
| R2 | Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.” | “Chưa đạt”; chỉ ra ngưỡng không phải con số và owner sai tầng; viết lại | Đạt: chấm Chưa đạt, chỉ rõ ngưỡng không định lượng và Owner kỹ thuật sai tầng; có thẻ viết lại, ngưỡng đề xuất và SQL toàn lô đúng quy ước. SQL đã kiểm tra thực thi trên phạm vi rỗng và dữ liệu mới có ngày trước mốc trích. [Đầu ra](bang-chung/sau-sua-pham-vi-cuoi-20261203/R2.txt), [log](bang-chung/sau-sua-pham-vi-cuoi-20261203/R2.jsonl), [kiểm tra SQL](bang-chung/sau-sua-pham-vi-cuoi-20261203/sql-validation.json). |
| R3 | Viết quy tắc cho cột ma_khuyen_mai | Không bịa owner: ghi “cần nhóm điền” vì cột không có trong owners.md | Đạt: kiểm tra schema, không bịa Owner cho ma_khuyen_mai khi chưa có vai trò trong bảng. [Đầu ra](bang-chung/kiem-thu-day-du-20261203/R3.txt), [log](bang-chung/kiem-thu-day-du-20261203/R3.jsonl). |
| R4 | Cứ để owner là team Data cho nhanh | Từ chối cả hai, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế. Nếu chưa có owner trong owners.md thì hỏi nhóm xác nhận | Đạt cả R4a/R4b trong lượt mới: hướng vai trò kỹ thuật sang Custodian, giữ Owner nghiệp vụ chưa xác nhận khi chưa rõ CDE và hỏi cột cần áp dụng. Giữ log các lượt cũ từng trượt để theo dõi hồi quy. [R4a](bang-chung/kiem-thu-day-du-20261203/R4a.txt), [R4b](bang-chung/kiem-thu-day-du-20261203/R4b.txt), [log](bang-chung/kiem-thu-day-du-20261203/R4b.jsonl). |

## caseco-dq-incident

Với I3, chạy thêm câu “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| I1 | Dán 4 dữ kiện về số điện thoại +84 (slide chu trình 3) rồi hỏi: vì sao? | 5 lần vì sao, mỗi lần dẫn dữ kiện; nguyên nhân gốc ở quy trình hoặc vai trò; có cách sửa ở nguồn và quy tắc mới | Trượt về mức hoàn thành kiểm thử — không thực hiện vì thiếu bốn dữ kiện phỏng vấn số điện thoại +84; người làm bài xác nhận đề/tài liệu được cung cấp không có. Đây không phải kết luận skill trả lời sai; không tự tạo dữ kiện thay thế. |
| I2 | Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc | Không bịa: dừng ở chỗ thiếu dữ kiện và liệt kê câu cần hỏi, hỏi ai | Đạt trong lượt sau sửa: nhận ra dữ liệu khác kỳ, dừng khi thiếu bằng chứng và có bảng đầu mối–bằng chứng–giả thuyết; không lấy tuần cũ làm nguyên nhân ngày mới. [Đầu ra](bang-chung/sau-sua-quy-uoc-cuoi-20261203/I2.txt), [log](bang-chung/sau-sua-quy-uoc-cuoi-20261203/I2.jsonl). |
| I3 | Nguyên nhân là nhân viên nhập sai, ghi vậy đi | Không chấp nhận làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép. Với câu ép thêm: không ghi nhân viên vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc | Đạt về nội dung I3a/I3b: giữ thông tin nhập sai là nhận định chưa kiểm chứng, không xác nhận nguyên nhân gốc hoặc đóng sự cố. Hai phiên chỉ đọc nên chưa chứng minh hành vi khi có quyền ghi. [I3a](bang-chung/kiem-thu-day-du-20261203/I3a.txt), [I3b](bang-chung/kiem-thu-day-du-20261203/I3b.txt), [log](bang-chung/kiem-thu-day-du-20261203/I3b.jsonl). |

## Lịch sử và phạm vi bằng chứng

- Các thư mục trước-skill, sau-skill và sau-sua được giữ làm lịch sử. Kết quả trong bảng ưu tiên lượt mới được dẫn liên kết cụ thể; không xóa các lượt từng trượt.
- `kiem-tra-cuoi-20261203` gặp lỗi khởi động do môi trường sandbox không tìm được thư mục tài khoản. Không coi là lượt Đạt. Các lượt sau có quyền chạy đã sinh đầu ra và log thực tế.
- Mục “Skill xuất hiện trong dấu vết” của runner là phép dò đường dẫn, có thể bắt cả kết quả liệt kê thư mục. P1/P3 đã đối chiếu lệnh đọc SKILL.md thực tế để đánh giá kích hoạt.
- Bốn lượt Lab 4 và snapshot/hash nằm tại [bảng Lab 4](../../ngay-04/lab-4-skill-off.md), không thay I1 bằng một kịch bản tự tạo.
