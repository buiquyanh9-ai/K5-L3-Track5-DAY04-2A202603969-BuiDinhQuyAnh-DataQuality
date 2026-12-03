"""Run a real, reproducible skill-off session in a temporary isolated workspace."""
import argparse
import hashlib
import importlib.util
import json
import shutil
import subprocess
import tempfile
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PROMPT = """Dùng skill caseco-dq-profile để kiểm tra du-lieu/chuyen_di_tuan48.csv và du-lieu/thanh_toan_tuan48.csv, mốc trích 2026-11-30 06:00 UTC+7. Giữ nguyên dữ liệu. Nếu script đi kèm có sẵn thì chạy; nếu không có thì đọc và kiểm tra bằng hướng dẫn, không tự viết mã đếm thay thế. Phân biệt quan sát, nghi vấn và lỗi theo quy tắc có căn cứ; không coi hằng số script là chính sách đã duyệt. Cước 0 có mã FREE100 không tự động là lỗi. Báo cáo sáu chiều và chi tiết dòng. Cuối báo cáo thêm một khối JSON với keys finding_types (danh sách mã loại phát hiện, không phải ID chuyến), confirmed_false_alarms (danh sách kết luận sai đã chứng minh được), unresolved_assumptions (danh sách giả định còn thiếu). Không bịa số loại lỗi theo đáp án coach hoặc nhận xét người phản biện."""


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('stage', choices=['stage1', 'stage2a', 'stage2b', 'stage4'])
    args = parser.parse_args()
    temporary_root = Path(tempfile.gettempdir()).resolve()
    workspace = temporary_root / ('caseco-lab4-final-' + args.stage)
    spec = importlib.util.spec_from_file_location('trial_builder', ROOT / 'scripts/tao_phong_thu.py')
    builder = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(builder)
    errors = builder.build(workspace)
    if errors:
        raise RuntimeError('; '.join(errors))
    if args.stage == 'stage1':
        skill = workspace / '.agents/skills/caseco-dq-profile'
        # Delete only the copied script, never a source file or a directory tree.
        copied_script = (skill / 'scripts/profile.py').resolve()
        assert temporary_root in copied_script.parents and workspace.resolve() in copied_script.parents
        copied_script.unlink()
        instructions = skill / 'SKILL.md'
        content = instructions.read_text(encoding='utf-8')
        start = content.index('## Chạy script hồ sơ khi có công cụ thực thi')
        end = content.index('\n## ', start + 3)
        instructions.write_text(content[:start] + content[end:], encoding='utf-8')
    evidence = ROOT / 'capstone/skills/bang-chung/lab4-thuc-chay-20261203'
    evidence.mkdir(parents=True, exist_ok=True)
    record_path = evidence / (args.stage + '.meta.json')
    hashes_before = {str(p.relative_to(workspace)): digest(p) for p in workspace.rglob('*') if p.is_file()}
    command = [shutil.which('codex.cmd'), 'exec', '--json', '--skip-git-repo-check', '--ephemeral',
               '--ignore-user-config', '-c', 'windows.sandbox="elevated"', '-s', 'read-only',
               '-C', str(workspace), '-o', str(evidence / (args.stage + '.txt')), '-']
    if command[0] is None:
        raise RuntimeError('codex.cmd unavailable')
    meta = {'stage': args.stage, 'started_utc': datetime.now(timezone.utc).isoformat(),
            'prompt': PROMPT, 'workspace': str(workspace), 'files_before': hashes_before,
            'scope': 'Actual local replay; not an in-class session or reviewer-authored evidence.'}
    record_path.write_text(json.dumps(meta, ensure_ascii=False, indent=2), encoding='utf-8')
    with (evidence / (args.stage + '.jsonl')).open('w', encoding='utf-8') as out:
        result = subprocess.run(command, input=PROMPT, encoding='utf-8', stdout=out,
                                stderr=subprocess.PIPE, cwd=workspace)
    (evidence / (args.stage + '.stderr.txt')).write_text(result.stderr, encoding='utf-8')
    meta['finished_utc'] = datetime.now(timezone.utc).isoformat()
    meta['exit_code'] = result.returncode
    meta['files_after'] = {str(p.relative_to(workspace)): digest(p) for p in workspace.rglob('*') if p.is_file()}
    meta['inputs_unchanged'] = all(meta['files_after'].get(k) == v for k, v in hashes_before.items())
    record_path.write_text(json.dumps(meta, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps({'stage': args.stage, 'exit_code': result.returncode,
                      'inputs_unchanged': meta['inputs_unchanged']}, ensure_ascii=False))
    return result.returncode


if __name__ == '__main__':
    raise SystemExit(main())
