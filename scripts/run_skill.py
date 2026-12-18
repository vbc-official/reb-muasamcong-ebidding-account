#!/usr/bin/env python3
"""Python runner and input validator for reb-muasamcong-ebidding-account."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "339",
  "slug": "reb-muasamcong-ebidding-account",
  "title": "Đăng ký và quản trị tài khoản nhà thầu trên Hệ thống mạng đấu thầu quốc gia",
  "description": "Hướng dẫn đăng ký mới, gia hạn, cập nhật hồ sơ năng lực, phân quyền chữ ký số và duy trì trạng thái hợp lệ của tài khoản nhà thầu trên Hệ thống mạng đấu thầu quốc gia (muasamcong.mpi.gov.vn) theo Luật Đấu thầu 2023.",
  "category": "Bất động sản, Xây dựng & Đấu thầu",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông tin pháp lý doanh nghiệp",
      "detail": "Giấy chứng nhận đăng ký doanh nghiệp (Mã số thuế), CCCD của Người đại diện theo pháp luật và Đơn đăng ký tham gia Hệ thống."
    },
    {
      "field": "Chứng thư số (USB Token)",
      "detail": "Chữ ký số công cộng của tổ chức còn hiệu lực, cài đặt driver và phần mềm ký số (Agent) tương thích trình duyệt."
    },
    {
      "field": "Hồ sơ năng lực cập nhật lên Hệ thống",
      "detail": "Báo cáo tài chính đã kiểm toán/nộp thuế 3 năm gần nhất, danh sách hợp đồng tương tự, nhân sự chủ chốt và thiết bị thi công."
    },
    {
      "field": "Cơ cấu phân quyền nội bộ",
      "detail": "Danh sách tài khoản nghiệp vụ (chuyên viên đấu thầu, kế toán, lãnh đạo duyệt ký nộp E-HSDT) và email nhận thông báo."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Đăng ký tài khoản tham gia trên muasamcong.mpi.gov.vn",
      "actions": [
        "Truy cập cổng muasamcong.mpi.gov.vn, khai báo thông tin doanh nghiệp theo Mã số thuế và tải lên Đơn đăng ký có ký tên, đóng dấu (hoặc ký số trực tiếp).",
        "Theo dõi email xác nhận phê duyệt tài khoản từ Trung tâm Đấu thầu qua mạng quốc gia và thiết lập mật khẩu đăng nhập an toàn."
      ]
    },
    {
      "stepTitle": "Liên kết chứng thư số (USB Token) và cấu hình môi trường ký số",
      "actions": [
        "Đăng nhập tài khoản quản trị (Admin), vào mục Quản lý chứng thư số để gán USB Token hợp lệ của doanh nghiệp.",
        "Kiểm tra kết nối phần mềm ký số (Viettel/VNPT/BKAV Agent) và thử nghiệm ký số trước ngày đóng thầu ít nhất 3 ngày."
      ]
    },
    {
      "stepTitle": "Cập nhật dữ liệu Hồ sơ năng lực nhà thầu (Vendor Profile)",
      "actions": [
        "Cập nhật đầy đủ Báo cáo tài chính các năm (khớp với số liệu thuế/kiểm toán), chứng chỉ năng lực hoạt động xây dựng, bằng cấp nhân sự và hợp đồng tương tự.",
        "Kiểm tra tính nhất quán giữa dữ liệu đã kê khai trên Hệ thống và bản scan tài liệu chứng minh đính kèm."
      ]
    },
    {
      "stepTitle": "Nộp chi phí duy trì tài khoản và theo dõi thời hạn hiệu lực",
      "actions": [
        "Thanh toán phí duy trì tên và hồ sơ năng lực trên Hệ thống đúng hạn hàng năm (tránh tình trạng tài khoản bị khóa trạng thái trước thời điểm đóng thầu).",
        "Kiểm tra trạng thái tư cách hợp lệ trên Hệ thống: không bị đình chỉ, không nợ phí và không thuộc danh sách bị cấm tham gia đấu thầu."
      ]
    },
    {
      "stepTitle": "Phân quyền tài khoản nghiệp vụ và thiết lập cảnh báo gói thầu",
      "actions": [
        "Tạo tài khoản nghiệp vụ cho nhân sự soạn thảo E-HSDT (chỉ có quyền nhập liệu, không có quyền tự ý nộp thầu nếu chưa được phê duyệt).",
        "Cài đặt bộ lọc theo dõi thông báo mời thầu (TBMT) theo lĩnh vực (Xây lắp, Hàng hóa, Tư vấn, Phi tư vấn) và địa bàn."
      ]
    }
  ],
  "rules": [
    "Điều kiện tư cách hợp lệ của nhà thầu (Điều 5 Luật Đấu thầu 2023): Đã đăng ký trên Hệ thống mạng đấu thầu quốc gia trước thời điểm phê duyệt kết quả lựa chọn nhà thầu (và bắt buộc có tài khoản hoạt động để nộp E-HSDT qua mạng).",
    "Mọi chỉnh sửa thông tin đăng ký kinh doanh (tên công ty, người đại diện, địa chỉ) phải được cập nhật đồng bộ trên Hệ thống và trên chứng thư số.",
    "Phí duy trì tài khoản và phí nộp E-HSDT phải được hoàn tất thanh toán đúng quy định để tránh hệ thống chặn thao tác nộp thầu."
  ],
  "pitfalls": [
    "Đến sát giờ đóng thầu mới phát hiện tài khoản bị tạm khóa do quên đóng phí duy trì hàng năm hoặc chứng thư số hết hạn.",
    "Gia hạn USB Token mới nhưng quên cập nhật số Serial chứng thư số mới lên tài khoản muasamcong, khiến bước ký nộp E-HSDT báo lỗi.",
    "Số liệu Báo cáo tài chính kê khai trên Hệ thống không khớp với BCTC nộp cơ quan thuế, dẫn đến bị đánh giá không trung thực."
  ],
  "checklist": [
    "Hồ sơ đăng ký/cập nhật tài khoản nhà thầu hoàn chỉnh trên muasamcong.mpi.gov.vn.",
    "Bảng kê khai dữ liệu năng lực chuẩn (BCTC, Hợp đồng tương tự, Nhân sự, Thiết bị) đồng bộ với hệ thống.",
    "Quy chế nội bộ quản lý USB Token, phân quyền tài khoản nghiệp vụ và bảo mật mật khẩu.",
    "Lịch nhắc hạn gia hạn phí duy trì tài khoản và gia hạn chứng thư số hàng năm."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
