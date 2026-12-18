import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
