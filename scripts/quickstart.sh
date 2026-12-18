#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="395"
SKILL_SLUG="agr-circular-economy-byproduct"
REPO_URL="https://github.com/vbc-official/agr-circular-economy-byproduct.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Loại & khối lượng phụ phẩm" "Nguồn nguyên liệu sẵn có (phân bò/lợn/gà, rơm rạ, vỏ cà phê, mùn cưa, bùn mía...), sản lượng tấn/tháng và độ ẩm ban đầu."
  printf '  - %s: %s\n' "Mục đích sử dụng đầu ra" "Tự sử dụng bón cho vườn của trang trại/xã viên nội bộ hay đóng bao bán thương mại ra thị trường."
  printf '  - %s: %s\n' "Mặt bằng & thiết bị hiện có" "Diện tích sân ủ có mái che, máy băm nghiền, máy đảo trộn, chế phẩm vi sinh (Trichoderma, EM...) và nguồn nước."
  printf '  - %s: %s\n' "Chi phí xử lý hiện tại" "Chi phí thuê chở đổ bỏ chất thải hoặc tiền mua phân bón hóa học/hữu cơ hàng năm để tính hiệu quả thay thế."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng tính công thức phối trộn nguyên liệu đạt tỷ lệ C/N = 25-30 và độ ẩm 50-60%"
  printf '%s\n' "2. [ ] Quy trình ủ phân hữu cơ hiếu khí 45-60 ngày và biểu mẫu theo dõi nhiệt độ đống ủ"
  printf '%s\n' "3. [ ] Bảng đối chiếu chỉ tiêu chất lượng theo QCVN 01-189:2019/BNNPTNT"
  printf '%s\n' "4. [ ] Checklist phân biệt nghĩa vụ pháp lý giữa dùng nội bộ và bán thương mại"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
