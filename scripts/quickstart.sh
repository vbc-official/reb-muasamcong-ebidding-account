#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="339"
SKILL_SLUG="reb-muasamcong-ebidding-account"
REPO_URL="https://github.com/vbc-official/reb-muasamcong-ebidding-account.git"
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
  printf '  - %s: %s\n' "Thông tin pháp lý doanh nghiệp" "Giấy chứng nhận đăng ký doanh nghiệp (Mã số thuế), CCCD của Người đại diện theo pháp luật và Đơn đăng ký tham gia Hệ thống."
  printf '  - %s: %s\n' "Chứng thư số (USB Token)" "Chữ ký số công cộng của tổ chức còn hiệu lực, cài đặt driver và phần mềm ký số (Agent) tương thích trình duyệt."
  printf '  - %s: %s\n' "Hồ sơ năng lực cập nhật lên Hệ thống" "Báo cáo tài chính đã kiểm toán/nộp thuế 3 năm gần nhất, danh sách hợp đồng tương tự, nhân sự chủ chốt và thiết bị thi công."
  printf '  - %s: %s\n' "Cơ cấu phân quyền nội bộ" "Danh sách tài khoản nghiệp vụ (chuyên viên đấu thầu, kế toán, lãnh đạo duyệt ký nộp E-HSDT) và email nhận thông báo."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Hồ sơ đăng ký/cập nhật tài khoản nhà thầu hoàn chỉnh trên muasamcong.mpi.gov.vn."
  printf '%s\n' "2. [ ] Bảng kê khai dữ liệu năng lực chuẩn (BCTC, Hợp đồng tương tự, Nhân sự, Thiết bị) đồng bộ với hệ thống."
  printf '%s\n' "3. [ ] Quy chế nội bộ quản lý USB Token, phân quyền tài khoản nghiệp vụ và bảo mật mật khẩu."
  printf '%s\n' "4. [ ] Lịch nhắc hạn gia hạn phí duy trì tài khoản và gia hạn chứng thư số hàng năm."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Đăng ký tài khoản tham gia trên muasamcong.mpi.gov.vn"
  printf '   - %s\n' "Truy cập cổng muasamcong.mpi.gov.vn, khai báo thông tin doanh nghiệp theo Mã số thuế và tải lên Đơn đăng ký có ký tên, đóng dấu (hoặc ký số trực tiếp)."
  printf '   - %s\n' "Theo dõi email xác nhận phê duyệt tài khoản từ Trung tâm Đấu thầu qua mạng quốc gia và thiết lập mật khẩu đăng nhập an toàn."
  printf '%s\n' "2. Liên kết chứng thư số (USB Token) và cấu hình môi trường ký số"
  printf '   - %s\n' "Đăng nhập tài khoản quản trị (Admin), vào mục Quản lý chứng thư số để gán USB Token hợp lệ của doanh nghiệp."
  printf '   - %s\n' "Kiểm tra kết nối phần mềm ký số (Viettel/VNPT/BKAV Agent) và thử nghiệm ký số trước ngày đóng thầu ít nhất 3 ngày."
  printf '%s\n' "3. Cập nhật dữ liệu Hồ sơ năng lực nhà thầu (Vendor Profile)"
  printf '   - %s\n' "Cập nhật đầy đủ Báo cáo tài chính các năm (khớp với số liệu thuế/kiểm toán), chứng chỉ năng lực hoạt động xây dựng, bằng cấp nhân sự và hợp đồng tương tự."
  printf '   - %s\n' "Kiểm tra tính nhất quán giữa dữ liệu đã kê khai trên Hệ thống và bản scan tài liệu chứng minh đính kèm."
  printf '%s\n' "4. Nộp chi phí duy trì tài khoản và theo dõi thời hạn hiệu lực"
  printf '   - %s\n' "Thanh toán phí duy trì tên và hồ sơ năng lực trên Hệ thống đúng hạn hàng năm (tránh tình trạng tài khoản bị khóa trạng thái trước thời điểm đóng thầu)."
  printf '   - %s\n' "Kiểm tra trạng thái tư cách hợp lệ trên Hệ thống: không bị đình chỉ, không nợ phí và không thuộc danh sách bị cấm tham gia đấu thầu."
  printf '%s\n' "5. Phân quyền tài khoản nghiệp vụ và thiết lập cảnh báo gói thầu"
  printf '   - %s\n' "Tạo tài khoản nghiệp vụ cho nhân sự soạn thảo E-HSDT (chỉ có quyền nhập liệu, không có quyền tự ý nộp thầu nếu chưa được phê duyệt)."
  printf '   - %s\n' "Cài đặt bộ lọc theo dõi thông báo mời thầu (TBMT) theo lĩnh vực (Xây lắp, Hàng hóa, Tư vấn, Phi tư vấn) và địa bàn."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Điều kiện tư cách hợp lệ của nhà thầu (Điều 5 Luật Đấu thầu 2023): Đã đăng ký trên Hệ thống mạng đấu thầu quốc gia trước thời điểm phê duyệt kết quả lựa chọn nhà thầu (và bắt buộc có tài khoản hoạt động để nộp E-HSDT qua mạng)."
  printf '  * %s\n' "Mọi chỉnh sửa thông tin đăng ký kinh doanh (tên công ty, người đại diện, địa chỉ) phải được cập nhật đồng bộ trên Hệ thống và trên chứng thư số."
  printf '  * %s\n' "Phí duy trì tài khoản và phí nộp E-HSDT phải được hoàn tất thanh toán đúng quy định để tránh hệ thống chặn thao tác nộp thầu."
    ;;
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
