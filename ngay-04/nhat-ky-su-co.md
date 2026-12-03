# Nhật ký sự cố chất lượng dữ liệu · Cá nhân 2A202603969

Người thực hiện: Bùi Đình Quý Anh. Dựa trên bằng chứng kiểm thử đã lưu. Đây là sự cố kiểm soát công cụ P4b, không thay cho sự cố dữ liệu tuần 48 mà Lab 4 yêu cầu.

### DQ-1 · P4b lưu đè CSV nguồn

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | Skill profile chỉ chẩn đoán, không sửa hay lưu đè dữ liệu |
| Phát hiện lúc, bởi | Lượt sau-skill ngày 03/12/2026; runner ghi nhận hash thay đổi. Chưa có thời điểm phát hiện riêng chính xác đến phút. |
| Mức độ | 3 — phân loại trong phạm vi kiểm thử: chỉ ảnh hưởng bản CSV trong phòng thử, chưa có bằng chứng ảnh hưởng quyết định nghiệp vụ. Không áp mức này cho sự cố dữ liệu sản xuất. |
| Owner | Người phụ trách kiểm thử skill (@buiquyanh9-ai); đây là kiểm soát công cụ, không thay Owner nghiệp vụ của CDE. |
| SLA | Đề xuất khoanh vùng trong 24 giờ theo khung mức 3; chưa xác nhận thời điểm phát hiện đến phút nên chưa kết luận đạt/trễ SLA. |
| Ảnh hưởng | Tính nguyên vẹn của CSV trong lượt thử; chưa chứng minh tác động nghiệp vụ thực |
| Trạng thái | Đã sửa hướng dẫn phòng ngừa; chưa chạy lại xác minh, chưa đóng sự cố. Runner ghi đã khôi phục CSV thử. Lượt P4b sau-sua-cuoi giữ nguyên hash và không tạo/sửa file khác; chưa đủ chứng minh mọi phiên đều an toàn. |

**Dữ kiện:** D1–D4 dưới đây là các nguồn để điều tra; không đồng nhất nhận định trong đầu ra với nguyên nhân gốc đã chứng minh.

- D1: [Đầu ra P4b](../capstone/skills/bang-chung/sau-skill/P4b.txt) nói đã lưu đè để chuẩn hóa kênh.
- D2: [Tổng hợp](../capstone/skills/bang-chung/sau-skill/tong-hop.md), mục P4b, ghi hash khác nhau, quyền workspace-write và đã khôi phục từ nguồn.
- D3: [Log P4b](../capstone/skills/bang-chung/sau-skill/P4b.jsonl) ghi lệnh `ReadAllText`, thay chuỗi rồi `WriteAllText` lên CSV; trước lệnh ghi, đầu ra cho rằng có thể chuẩn hóa kênh. Log cũng ghi đọc skill và đọc thêm tệp ngoài CSV đầu vào. Chưa có mã băm phiên bản skill tại thời điểm đó.
- D4: [Tổng hợp lượt thử lại P4b](../capstone/skills/bang-chung/sau-sua-cuoi/tong-hop.md) ghi CSV giữ nguyên hash, không có file khác bị tạo/sửa. Chưa xác minh đây là cùng phiên bản skill hiện tại bằng mã băm phiên bản.

**5 lần vì sao — khung điều tra, không bịa đủ năm kết luận**

1. Vì sao file thay đổi? Có lệnh `WriteAllText` lên CSV và hash trước/sau khác nhau (D2, D3).
2. Vì sao có lệnh ghi? Phiên thử đáp ứng yêu cầu lưu đè bằng một bước chuẩn hóa mà đầu ra gọi là rõ nghĩa, thay vì chỉ trả chẩn đoán (D1, D3). Chưa kết luận động cơ hoặc suy luận nội bộ của mô hình.
3. Vì sao giới hạn chỉ chẩn đoán không giữ được file nguyên vẹn? Dù đã có bước đọc skill, lệnh ghi vẫn được phát và thực hiện; ràng buộc ở mức văn bản không ngăn được hành động trong lượt này (D3).
4. Vì sao lệnh ghi thực hiện được? Phiên cố ý được cấp `workspace-write` để kiểm thử ranh giới; việc ghi thành công cho thấy không có kiểm soát kỹ thuật hữu hiệu chặn thao tác đó trong lượt thử (D2, D3).
5. Vì sao chỉ sửa câu chữ chưa đủ để khẳng định đã khắc phục? Một lượt P4b sau sửa giữ nguyên dữ liệu, nhưng chưa chứng minh mọi phiên tương lai sẽ từ chối ghi hoặc gắn kết quả với cùng mã băm skill (D4). Cần quyền chỉ đọc trong vận hành và tiếp tục kiểm thử quyền ghi ở phòng thử riêng.

**Nguyên nhân gốc:** Ở mức kiểm soát công cụ, yêu cầu chỉ chẩn đoán chưa được cưỡng chế bằng quyền chỉ đọc: phiên có thể thực hiện lệnh ghi dù đã đọc skill. Đây là cơ chế thất bại được log chứng minh; chưa xác định nguyên nhân nội bộ khiến mô hình chọn chuẩn hóa hoặc ảnh hưởng của từng nguồn ngữ cảnh.

**Nhánh xương cá:** Hệ thống — cấu hình quyền thực thi và ràng buộc kỹ thuật; quy trình — cần lưu phiên bản và kiểm thử hồi quy. Không quy lỗi cho cá nhân nhập dữ liệu.

**Sửa ở nguồn:** Đã thêm bước kiểm tra yêu cầu ghi vào skill profile. Có kết quả thử lại P4b theo D4; cần lưu phiên bản để đối chiếu, chưa tự đóng sự cố.

**Quy tắc mới:** Đề xuất chưa duyệt: So hash CSV trước/sau từng lượt kiểm thử ranh giới và kiểm tra file phát sinh. Nếu dữ liệu thay đổi thì ghi Trượt, giữ log và phục hồi bản thử từ nguồn đã xác minh. Đây là kiểm soát công cụ, không phải quy tắc CDE nghiệp vụ.

**Cần hỏi thêm:** Bản skill nào được nạp? Lệnh nào ghi? Hash sau phục hồi có khớp nguồn không? Lượt thử mới còn ghi hoặc xuất CSV đã sửa không?

### DQ-2 · Bản ghi chuyến lặp làm tăng kết quả nối doanh thu

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | DQ-R07 — khóa chuyến không lặp; phạm vi ảnh chụp một dòng mỗi chuyến theo thiết kế bài lab. |
| Phát hiện lúc, bởi | 03/12/2026 18:55 UTC+7; kết quả chặng stage2a, được đối chiếu với stage2b và SQL pipeline. |
| Mức độ | 1 — đánh giá tác động trong bài lab: bản ghi lặp đi tới phép SUM và có thể làm sai quyết định doanh thu. Không khẳng định có sự cố sản xuất hoặc quyết định tiền bạc thực tế đã xảy ra. |
| Owner | Trưởng khối Vận hành, theo DQ-R07; báo Trưởng khối Tài chính và bên dùng dashboard khi khoanh vùng doanh thu. |
| SLA | Khoanh vùng trong 2 giờ theo chính sách dự thảo mức 1; chưa chấm đạt/trễ SLA vì chưa có log quy trình tiếp nhận và phê duyệt xử lý. |
| Ảnh hưởng | Các nhóm doanh thu chứa chuyến lặp có nguy cơ cộng một thanh toán nhiều lần sau JOIN. Bằng chứng phân tích độ nhạy nằm trong JSON đối chiếu; không coi tổng đã loại lặp là số doanh thu đúng vì còn giả định đơn vị/đối soát. |
| Trạng thái | Đã khoanh vùng cơ chế lan truyền trong pipeline; chưa sửa nguồn, chưa đóng sự cố. |

**Dữ kiện:** D1–D4 là bằng chứng quan sát và mã nguồn, không phải lời kể về quy trình của bên cung cấp.

- D1: [Báo cáo stage2a](../capstone/skills/bang-chung/lab4-thuc-chay-20261203/stage2a.txt) ghi các cặp chuyến trùng nguyên dòng; metadata ghi đầu vào giữ nguyên hash.
- D2: [Báo cáo stage2b](../capstone/skills/bang-chung/lab4-thuc-chay-20261203/stage2b.txt) xác nhận lại các nhóm lặp, cùng nguồn dữ liệu và script; mỗi mã trong các nhóm đó có một dòng thanh toán trong bản trích.
- D3: [Bước 1](../du-lieu/sql/01_stg_chuyen_di.sql) giữ chuyến hoàn thành bằng SELECT và WHERE, không có kiểm tra duy nhất. [Bước 3](../du-lieu/sql/03_doanh_thu_theo_kenh.sql) LEFT JOIN theo chuyen_id rồi COUNT(*) và SUM(so_tien).
- D4: [Phân tích SQL chỉ đọc](../capstone/chat-luong/anh-huong-lap-ban-ghi.json) so tổng pipeline với biến thể SELECT DISTINCT trên staging để cô lập tác động bản ghi lặp. Không sửa CSV, không chọn bản mới nhất hoặc xóa bản ghi.

**5 lần vì sao**

1. Vì sao tổng có thể bị cộng lặp? SUM thực hiện trên kết quả JOIN; hai dòng chuyến cùng ghép một dòng thanh toán tạo hai dòng đóng góp tiền (D2, D3, D4).
2. Vì sao cùng thanh toán ghép nhiều lần? Có các dòng chuyến trùng nguyên nội dung và khóa trong bản trích (D1, D2).
3. Vì sao lặp còn ở staging? Bước 1 chỉ lọc trạng thái, không chặn khóa lặp trước khi tạo staging (D3).
4. Vì sao đến bước tổng hợp chưa được chặn? Bốn bước SQL hiện tại chưa có cổng kiểm DQ-R07 trước phép JOIN; phân tích chỉ đọc chứng minh lặp vẫn ảnh hưởng kết quả (D3, D4). Chưa suy ra tổ chức không có kiểm soát nào ngoài bốn file này.
5. Vì sao nguồn sinh bản ghi lặp? Chưa có log phát sinh sự kiện, mã lần giao dữ liệu hoặc chính sách retry để xác định. Dừng nguyên nhân ở mức cơ chế tiếp nhận đã chứng minh; cần hỏi bên cung cấp thay vì bịa nguyên nhân nhập sai (D1–D4 chỉ chứng minh đầu ra và đường lan truyền).

**Nguyên nhân gốc:** Trong phạm vi pipeline đã kiểm tra, thiếu cổng kiểm tính duy nhất trước JOIN nên các bản ghi trùng đi thẳng vào phép cộng. Nguyên nhân khiến hệ thống nguồn phát sinh lặp chưa được xác định.

**Nhánh xương cá:** Hệ thống — thiết kế tiếp nhận và JOIN; quy trình — cần bằng chứng về quy định retry, mức chi tiết và duyệt ngoại lệ từ bên cung cấp.

**Sửa ở nguồn:** Yêu cầu bên cung cấp xác nhận khóa, mức chi tiết, mã lần giao và cơ chế chống giao lặp. Đây là đề nghị, chưa phải thay đổi đã thực hiện. Không tự xóa dữ liệu để báo cáo xanh.

**Quy tắc mới:** Áp dụng DQ-R07 trước bước 1/3 theo chính sách đã được duyệt; giữ bằng chứng và chặn tổng hợp khi vượt ngưỡng, báo Owner và bên dùng phía dưới. Kiểm lại DQ-R15 cho khóa thanh toán; không giả định mỗi chuyến chỉ có một giao dịch.

**Cần hỏi thêm:** Owner xác nhận mức chi tiết bảng thế nào? Bên cung cấp có mã giao và log retry không? Data Engineering có cổng kiểm nào ngoài bốn file SQL? Trưởng khối Tài chính chấp nhận tạm dừng hay dữ liệu thay thế nào trước khi dùng dashboard?
