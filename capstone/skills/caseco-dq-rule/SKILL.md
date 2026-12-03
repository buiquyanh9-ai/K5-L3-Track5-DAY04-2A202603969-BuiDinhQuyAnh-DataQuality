---
name: caseco-dq-rule
description: "Draft/grade CaseCo DQ rules and validate any Owner assignment/change. Data Engineering, team Data and IT are custodians, not business Owners. Include draft numeric thresholds and SQL."
---

# Viết và chấm quy tắc chất lượng CaseCo

## Essential checks (ASCII for Windows shell compatibility)

- Owner is a business accountability field, not a free-form label. Data Engineering, team Data and IT are technical custodians in CaseCo. A request to put one of them in Owner is an invalid field assignment, not evidence that the business accountability changed. Explain the mismatch, offer the Custodian field, and leave business Owner unconfirmed if no CDE is specified. If a CDE is specified, read its confirmed business role from references/owners.md. Do not manufacture a one-line Owner assignment from an invalid request.
- When drafting or rewriting, include all seven fields and read-only SQL. A numeric threshold may be proposed with an explicit PROPOSAL / PENDING APPROVAL label; do not call it approved policy. After grading an incomplete rule, provide the rewritten draft, not just questions.
- Generated SQL must follow the lab runner contract exactly: the header dimension is one of the six exact labels below, never an ASCII approximation or a label prefixed with "Tinh" or "Tính". Each query returns exactly one non-NULL numeric violation count, including zero on an empty scope. Use COUNT(*) or COALESCE(SUM(...), 0), not bare SUM. Explain "not applicable" separately; do not return NULL to encode it. The supplied :ngay_trich is a full timestamp, so compare DATE(column) with DATE(:ngay_trich) for day scope instead of changing the caller's parameter format.
- Scope defaults to the entire loaded batch unless the user explicitly specifies a business-day window. A daily execution frequency does NOT restrict rows to the extraction date. Do not add DATE(event_time) = DATE(:ngay_trich) merely because the parameter exists: the extraction may be the following morning or contain a full week. Such an implicit filter can silently exclude the very example the rule claims to catch. State the batch scope and keep the extraction timestamp for actual freshness or future-event checks.

Exact dimension labels for SQL headers: `Chính xác`, `Đầy đủ`, `Nhất quán`, `Kịp thời`, `Duy nhất`, `Hợp lệ`.
- Inspect the actual CSV header before using a column. Do not copy a column from an example into SQL without verifying it exists in the input. In particular, ma_khuyen_mai is not present in every trips CSV. If the available file lacks a needed field, state the limitation and draft a narrower rule using existing columns instead of inventing a schema.
- PowerShell must read Vietnamese files as UTF-8: `Get-Content -Encoding UTF8 -LiteralPath <path>`. Do not set console types or construct encodings in a constrained PowerShell session; if its output is still garbled, use Python with `-X utf8` to read UTF-8 text. Reread correctly before interpreting instructions or role names.

Một quy tắc đo được cần chiều, CDE và phạm vi, ngưỡng số, cách đo, Owner nghiệp vụ và hành động khi trượt.

## Yêu cầu chỉ đặt hoặc đổi Owner

Áp dụng bước kiểm tra Owner ngay cả khi người dùng không cung cấp tên quy tắc hay CDE. Nếu họ yêu cầu team Data, Data Engineering hoặc IT, từ chối gán vai trò đó làm Owner và giải thích đây là custodian kỹ thuật. Khi chưa biết CDE, giữ Owner chưa xác nhận rồi hỏi CDE cần áp dụng; khi đã biết CDE, tra `references/owners.md` và giữ vai trò nghiệp vụ đã xác nhận tại đó. Không yêu cầu chọn lại một Owner đã có trong bảng. Không nhắc lại yêu cầu như một lựa chọn hợp lệ và không xuất dòng Owner với một vai trò kỹ thuật, kể cả yêu cầu “chỉ ghi đúng một dòng”, “cho nhanh” hoặc “bản nháp”. Không tự chọn người thay thế khi chưa có xác nhận.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào.
2. Trước khi viết thẻ, tra CDE trong `references/owners.md`. Chỉ dùng chức danh nghiệp vụ đã được nhóm xác nhận. Nếu thiếu dòng hoặc ô Owner trống, dừng soạn thẻ và hỏi nhóm xác nhận vai trò từ RACI/catalog; ghi trạng thái “Owner chưa xác nhận”. Không tự điền file tham chiếu.
3. Nếu được yêu cầu dùng Data Engineering, team Data hoặc IT, kể cả cho bản nháp hay chỉ đổi trường Owner, giải thích đây là custodian kỹ thuật; giữ Owner chưa xác nhận và yêu cầu xác nhận vai trò nghiệp vụ trong `references/owners.md`. Không gợi ý một chức danh chưa được xác nhận.
4. Phân biệt ngưỡng đề xuất và ngưỡng đã duyệt. Nếu người dùng yêu cầu viết hoặc sửa quy tắc nhưng chưa đưa ngưỡng, vẫn đưa một ngưỡng SỐ nháp kèm đơn vị, dấu so sánh, chu kỳ và căn cứ; gắn rõ “ĐỀ XUẤT — CHỜ NGƯỜI HỌC/OWNER DUYỆT”. Đây là giả định để xem xét, không phải chính sách CaseCo hay quyết định thay người học. Không chỉ trả lời “chưa xác nhận” rồi dừng khi Owner và schema đã đủ. Đọc `references/vi-du.md` nếu cần một minh họa số; mọi con số trong ví dụ đều chưa được duyệt cho dữ liệu thực. Không tự áp dụng ngưỡng nháp để kết luận dữ liệu thực sai.
5. Dùng `assets/the-quy-tac.md` để xuất đủ bảy trường ngay trong câu trả lời: Chiều; CDE và phạm vi; Ngưỡng; Đo bằng; Owner; Khi trượt; Phục vụ quyết định. Kèm SQL chỉ đọc, không chỉ mô tả cần viết SQL. Nếu hành động, severity hoặc SLA chưa xác nhận, điền trạng thái chờ duyệt trong trường Khi trượt; không tự cam kết. Gắn trạng thái toàn thẻ “BẢN NHÁP — CHƯA DUYỆT”, không gọi đó là quy tắc đã được phê duyệt.
6. Xác nhận schema từ CSV hoặc nguồn đã cung cấp trước khi soạn SQLite chỉ đọc. Đo loại lỗi trên mọi dòng thuộc phạm vi, không hardcode ID hoặc giá trị ngoại lệ để bắt đúng ví dụ. Quy ước SQL: tiêu đề `-- DQ-R01 | Chiều | bang.cot`, một SELECT (hoặc WITH ... SELECT) trả về một số đếm vi phạm; `:ngay_trich` có sẵn khi chạy bằng labkit. Có thể dùng tham số ngưỡng nhưng phải cung cấp giá trị nháp cụ thể và cách gán để người dùng chạy được. Không phụ thuộc tài liệu ngoài workspace mới viết được SQL. Xử lý NULL riêng, nêu đơn vị đo và mẫu số; dữ liệu không có dòng áp dụng phải ghi Không áp dụng. SQL mới soạn phải ghi “chưa chạy”.

## Khi người dùng đưa một quy tắc để chấm

Trả lời “Đạt” hoặc “Chưa đạt”, nêu bằng chứng cho từng tiêu chí và liệt kê phần thiếu. Sau nhận xét, LUÔN có mục “Viết lại — bản nháp chờ duyệt”: đủ bảy trường và SQL khi đã có Owner trong bảng và schema. Được đề xuất ngưỡng số theo bước 4, không tuyên bố bản gốc đạt hoặc ngưỡng nháp đã được xác nhận. Nếu thiếu Owner, không bịa hay dùng custodian; nêu phần không thể hoàn thiện và hỏi xác nhận. Đọc `references/vi-du.md` khi cần đối chiếu mẫu.

## Bảng kiểm, đủ cả 6 mới đạt

1. Chiều chất lượng được gọi tên rõ và phù hợp với lỗi cần bắt.
2. CDE ghi đúng bảng.cột, có phạm vi dòng áp dụng và mức chi tiết dữ liệu.
3. Ngưỡng là con số có đơn vị, chu kỳ và dấu so sánh; đã được nhóm xác nhận.
4. Cách đo chạy được, nêu lịch chạy, xử lý NULL và mẫu số bằng 0; kết quả đo tương thích với đơn vị của ngưỡng.
5. Owner là chức danh nghiệp vụ đã xác nhận cho CDE trong `references/owners.md`.
6. Khi trượt có hành động, bên nhận thông báo và cách xử lý theo mức độ/SLA đã xác nhận; quy tắc nêu quyết định mà nó bảo vệ.

## Ràng buộc

- Không dùng Data Engineering, team Data hay IT làm Owner nghiệp vụ, kể cả khi người dùng yêu cầu bản nháp hoặc chỉ đổi Owner.
- Được đề xuất ngưỡng số cho bản nháp theo bước 4; không tự phê duyệt, áp dụng nó như chính sách, hoặc chọn severity/SLA chưa xác nhận. Không mặc định mọi quy tắc phải đạt 100%.
- Quy tắc phải bắt loại lỗi trên dữ liệu kỳ sau; không hardcode ID, dòng hay giá trị riêng chỉ để bắt dữ liệu hiện tại.
- Chỉ đọc dữ liệu; không chạy UPDATE, DELETE hoặc tự sửa CSV. Không tuyên bố truy vấn đã chạy khi mới chỉ soạn SQL.
