"""Check draft rules against an independent synthetic fixture, not the hidden week."""
import csv
import json
import sqlite3
import sys
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from labkit.dulieu import parse_rules


def main():
    rules = parse_rules((ROOT / 'capstone/chat-luong/dq_rules.sql').read_text(encoding='utf-8'))
    db = sqlite3.connect(':memory:')
    for table, filename in [('chuyen_di', 'chuyen_di_tuan48.csv'), ('thanh_toan', 'thanh_toan_tuan48.csv')]:
        with (ROOT / 'du-lieu' / filename).open(encoding='utf-8-sig', newline='') as f:
            columns = next(csv.reader(f))
        schema = ', '.join('"{}" {}'.format(c, 'INTEGER' if c in {'gia_cuoc_vnd', 'so_tien'} else 'TEXT') for c in columns)
        db.execute('CREATE TABLE "{}" ({})'.format(table, schema))
    db.executescript("""
        INSERT INTO chuyen_di (chuyen_id,tai_xe_id,kenh,trang_thai,gia_cuoc_vnd,dat_luc,ket_thuc_luc,ghi_nhan_luc)
        VALUES ('TEST-A','DRIVER-A','ung_dung','hoan_thanh',100000,'2027-01-04 08:00','2027-01-04 09:00','2027-01-04 09:30'),
               ('TEST-B',NULL,'doi_tac','huy',NULL,'2027-01-04 08:00',NULL,'2027-01-04 08:30'),
               ('TEST-C','DRIVER-C','doanh_nghiep','hoan_thanh',0,'2027-01-04 10:00','2027-01-04 11:00','2027-01-04 11:30');
        INSERT INTO thanh_toan (thanh_toan_id,chuyen_id,trang_thai,so_tien,don_vi)
        VALUES ('PAY-A1','TEST-A','thanh_cong',60000,'VND'),
               ('PAY-A2','TEST-A','thanh_cong',40000,'VND'),
               ('PAY-C','TEST-C','thanh_cong',0,'VND');
    """)
    db.commit()
    params = {'ngay_trich': '2027-01-05 06:00'}
    results = []
    for rule in rules:
        row = db.execute(rule.sql, params).fetchall()
        assert len(row) == 1 and len(row[0]) == 1 and row[0][0] == 0, (rule.code, row)
        results.append({'test': 'clean/' + rule.code, 'violations': row[0][0], 'passed': True})
    mutations = [
        ('DQ-R03', "UPDATE chuyen_di SET trang_thai=NULL WHERE chuyen_id='TEST-A'"),
        ('DQ-R06', "UPDATE chuyen_di SET tai_xe_id=' DRIVER-A ' WHERE chuyen_id='TEST-A'"),
        ('DQ-R07', "INSERT INTO chuyen_di SELECT * FROM chuyen_di WHERE chuyen_id = 'TEST-A'"),
        ('DQ-R08', "UPDATE chuyen_di SET ghi_nhan_luc='2027-01-04 12:00' WHERE chuyen_id='TEST-A'"),
        ('DQ-R09', "UPDATE chuyen_di SET ket_thuc_luc='2027-01-04 07:00' WHERE chuyen_id='TEST-A'"),
        ('DQ-R10', "UPDATE thanh_toan SET so_tien=60001 WHERE thanh_toan_id='PAY-A1'"),
        ('DQ-R12', "UPDATE thanh_toan SET don_vi='USD' WHERE thanh_toan_id='PAY-A1'"),
        ('DQ-R13', "UPDATE thanh_toan SET chuyen_id='MISSING-TRIP' WHERE thanh_toan_id='PAY-A1'"),
        ('DQ-R14', "UPDATE chuyen_di SET ghi_nhan_luc='2027-01-06 12:00' WHERE chuyen_id='TEST-A'"),
        ('DQ-R15', "INSERT INTO thanh_toan SELECT * FROM thanh_toan WHERE thanh_toan_id='PAY-A1'"),
    ]
    by_code = {r.code: r for r in rules}
    for code, mutation in mutations:
        db.execute('SAVEPOINT mutation')
        db.execute(mutation)
        value = db.execute(by_code[code].sql, params).fetchone()[0]
        assert value == 1, (code, value)
        results.append({'test': 'mutation/' + code, 'violations': value, 'passed': True})
        db.execute('ROLLBACK TO mutation')
        db.execute('RELEASE mutation')
    evidence = {
        'executed_at_utc': datetime.now(timezone.utc).isoformat(),
        'scope': 'Synthetic SQL fixture only; not skill activation, red-team, Lab 4 or hidden-week grading.',
        'assumptions': 'Draft policies in quy-tac-cde.md; clean fixture includes zero fare, cancellation and split payments.',
        'results': results,
    }
    target = ROOT / 'capstone/chat-luong/bang-chung-sql.json'
    target.write_text(json.dumps(evidence, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print('{} checks passed; {}'.format(len(results), target.relative_to(ROOT)))


if __name__ == '__main__':
    main()
