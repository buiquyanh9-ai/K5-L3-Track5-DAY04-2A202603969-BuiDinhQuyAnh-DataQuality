-- Chỉ đọc; quy tắc cho phạm vi bài lab, xem giả định và phạm vi trong quy-tac-cde.md.

-- DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai = 'hoan_thanh' AND gia_cuoc_vnd IS NULL;

-- DQ-R02 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di WHERE gia_cuoc_vnd IS NOT NULL AND gia_cuoc_vnd < 0;

-- DQ-R03 | Đầy đủ | chuyen_di.trang_thai
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai IS NULL OR TRIM(trang_thai) = '';

-- DQ-R04 | Hợp lệ | chuyen_di.trang_thai
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai IS NOT NULL AND TRIM(trang_thai) <> '' AND trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai = 'hoan_thanh' AND (tai_xe_id IS NULL OR TRIM(tai_xe_id) = '');

-- DQ-R06 | Hợp lệ | chuyen_di.tai_xe_id
SELECT COUNT(*) FROM chuyen_di WHERE tai_xe_id IS NOT NULL AND TRIM(tai_xe_id) <> '' AND tai_xe_id <> TRIM(tai_xe_id);

-- DQ-R07 | Duy nhất | chuyen_di.chuyen_id
SELECT COALESCE(SUM(n - 1), 0) FROM (SELECT COUNT(*) AS n FROM chuyen_di WHERE chuyen_id IS NOT NULL GROUP BY chuyen_id HAVING COUNT(*) > 1);

-- DQ-R08 | Kịp thời | chuyen_di.ghi_nhan_luc
SELECT COUNT(*) FROM chuyen_di WHERE trang_thai = 'hoan_thanh' AND julianday(ket_thuc_luc) IS NOT NULL AND julianday(ghi_nhan_luc) IS NOT NULL AND (julianday(ghi_nhan_luc) - julianday(ket_thuc_luc)) * 24 > 2.00000001;

-- DQ-R09 | Nhất quán | chuyen_di.ket_thuc_luc
SELECT COUNT(*) FROM chuyen_di WHERE julianday(dat_luc) IS NOT NULL AND julianday(ket_thuc_luc) IS NOT NULL AND julianday(ket_thuc_luc) < julianday(dat_luc);

-- DQ-R10 | Chính xác | chuyen_di.gia_cuoc_vnd
WITH unique_trip AS (SELECT chuyen_id FROM chuyen_di WHERE chuyen_id IS NOT NULL GROUP BY chuyen_id HAVING COUNT(*) = 1), paid AS (SELECT chuyen_id, SUM(so_tien) AS total FROM thanh_toan WHERE trang_thai = 'thanh_cong' GROUP BY chuyen_id HAVING COUNT(*) = COUNT(so_tien) AND SUM(CASE WHEN don_vi = 'VND' THEN 0 ELSE 1 END) = 0) SELECT COUNT(*) FROM chuyen_di AS c JOIN unique_trip AS u ON u.chuyen_id = c.chuyen_id JOIN paid AS p ON p.chuyen_id = c.chuyen_id WHERE c.trang_thai = 'hoan_thanh' AND c.gia_cuoc_vnd IS NOT NULL AND c.gia_cuoc_vnd <> p.total;

-- DQ-R11 | Hợp lệ | chuyen_di.kenh
SELECT COUNT(*) FROM chuyen_di WHERE kenh IS NOT NULL AND TRIM(kenh) <> '' AND kenh NOT IN ('ung_dung','doi_tac','doanh_nghiep');

-- DQ-R12 | Hợp lệ | thanh_toan.don_vi
SELECT COUNT(*) FROM thanh_toan WHERE trang_thai = 'thanh_cong' AND (don_vi IS NULL OR don_vi <> 'VND');

-- DQ-R13 | Nhất quán | thanh_toan.chuyen_id
SELECT COUNT(*) FROM thanh_toan AS t WHERE NOT EXISTS (SELECT 1 FROM chuyen_di AS c WHERE c.chuyen_id = t.chuyen_id);

-- DQ-R14 | Kịp thời | chuyen_di.ghi_nhan_luc
SELECT COUNT(*) FROM chuyen_di WHERE julianday(ghi_nhan_luc) IS NOT NULL AND julianday(ghi_nhan_luc) > julianday(:ngay_trich);

-- DQ-R15 | Duy nhất | thanh_toan.thanh_toan_id
SELECT COALESCE(SUM(n - 1), 0) FROM (SELECT COUNT(*) AS n FROM thanh_toan WHERE thanh_toan_id IS NOT NULL GROUP BY thanh_toan_id HAVING COUNT(*) > 1);
