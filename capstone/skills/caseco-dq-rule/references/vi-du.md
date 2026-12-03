# Ví dụ chấm quy tắc

> Tất cả ngưỡng, lịch chạy, mức sự cố và bên nhận bên dưới là minh họa, không phải chính sách CaseCo đã duyệt. Khi tái dùng ngưỡng số, ghi “ĐỀ XUẤT — CHỜ DUYỆT”; không sao chép Owner nếu bảng owners.md không xác nhận, không gán severity/SLA theo ví dụ.

## Chưa đạt: “Giá cước phải chính xác.”
- Trượt mục 1–6: không rõ chiều đo bằng gì, không có ngưỡng, không cách đo, không owner, không nói khi trượt.
- Viết lại: “`gia_cuoc_vnd` ≥ 5.000 ở ≥ 99,9% chuyến `hoan_thanh` không có mã khuyến mãi, mỗi ngày, đo lúc 6:00; owner Trưởng khối Tài chính; trượt thì mở sự cố mức 2, báo nhóm Phân tích kinh doanh.”

## Chưa đạt: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.”
- Trượt mục 3 (ngưỡng không phải con số) và mục 5 (Data Engineering là custodian).

## Đạt
“Tổng `so_tien` thanh toán (VND) mỗi ngày lệch tổng `gia_cuoc_vnd` chuyến `hoan_thanh` không quá 0,5%, đo lúc 6:00; chiều nhất quán; owner Trưởng khối Tài chính; trượt thì mở sự cố mức 1, báo Kế toán và Marketing.”

```sql
SELECT ABS(1.0 * (SELECT SUM(so_tien) FROM thanh_toan WHERE don_vi = 'VND' AND trang_thai = 'thanh_cong' AND date(thoi_diem) = :ngay)
       / (SELECT SUM(gia_cuoc_vnd) FROM chuyen_di WHERE trang_thai = 'hoan_thanh' AND date(ket_thuc_luc) = :ngay) - 1) AS do_lech;
```
