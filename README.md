# Đăng ký và quản trị tài khoản nhà thầu trên Hệ thống mạng đấu thầu quốc gia

> **Nhóm chuyên môn:** Bất động sản, Xây dựng & Đấu thầu | **Kho độc lập:** `vbc-official/reb-muasamcong-ebidding-account` | **Giấy phép:** MIT

Hướng dẫn đăng ký mới, gia hạn, cập nhật hồ sơ năng lực, phân quyền chữ ký số và duy trì trạng thái hợp lệ của tài khoản nhà thầu trên Hệ thống mạng đấu thầu quốc gia (muasamcong.mpi.gov.vn) theo Luật Đấu thầu 2023.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Đăng ký và quản trị tài khoản nhà thầu trên Hệ thống mạng đấu thầu quốc gia** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi doanh nghiệp lần đầu tham gia đấu thầu qua mạng trên Hệ thống mạng đấu thầu quốc gia.
- Khi cần gia hạn phí duy trì tài khoản hàng năm, cập nhật báo cáo tài chính, hợp đồng tương tự, nhân sự chủ chốt lên Hệ thống.
- Khi thay đổi người đại diện theo pháp luật, đổi chứng thư số (USB Token) hoặc phân quyền cho cán bộ lập E-HSDT.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `reb-muasamcong-ebidding-account` để thực hiện: Đăng ký và quản trị tài khoản nhà thầu trên Hệ thống mạng đấu thầu quốc gia."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Đăng ký và quản trị tài khoản nhà thầu trên Hệ thống mạng đấu thầu quốc gia."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Đăng ký và quản trị tài khoản nhà thầu trên Hệ thống mạng đấu thầu quốc gia."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Đấu thầu số 22/2023/QH15 (hiệu lực từ 01/01/2024) và Nghị định 24/2024/NĐ-CP.
- Thông tư 06/2024/TT-BKHĐT hướng dẫn việc cung cấp, đăng tải thông tin về lựa chọn nhà thầu và mẫu hồ sơ đấu thầu trên Hệ thống mạng đấu thầu quốc gia.
- Quy chế quản lý và sử dụng chứng thư số công cộng trong giao dịch đấu thầu điện tử.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin pháp lý doanh nghiệp** | Giấy chứng nhận đăng ký doanh nghiệp (Mã số thuế), CCCD của Người đại diện theo pháp luật và Đơn đăng ký tham gia Hệ thống. |
| **Chứng thư số (USB Token)** | Chữ ký số công cộng của tổ chức còn hiệu lực, cài đặt driver và phần mềm ký số (Agent) tương thích trình duyệt. |
| **Hồ sơ năng lực cập nhật lên Hệ thống** | Báo cáo tài chính đã kiểm toán/nộp thuế 3 năm gần nhất, danh sách hợp đồng tương tự, nhân sự chủ chốt và thiết bị thi công. |
| **Cơ cấu phân quyền nội bộ** | Danh sách tài khoản nghiệp vụ (chuyên viên đấu thầu, kế toán, lãnh đạo duyệt ký nộp E-HSDT) và email nhận thông báo. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin pháp lý doanh nghiệp": "<Giấy chứng nhận đăng ký doanh nghiệp (Mã số thuế>",
  "Chứng thư số (USB Token)": "<Chữ ký số công cộng của tổ chức còn hiệu lực, cà>",
  "Hồ sơ năng lực cập nhật lên Hệ thống": "<Báo cáo tài chính đã kiểm toán/nộp thuế 3 năm gầ>",
  "Cơ cấu phân quyền nội bộ": "<Danh sách tài khoản nghiệp vụ (chuyên viên đấu t>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Đăng ký tài khoản tham gia trên muasamcong.mpi.gov.vn
  - Truy cập cổng muasamcong.mpi.gov.vn, khai báo thông tin doanh nghiệp theo Mã số thuế và tải lên Đơn đăng ký có ký tên, đóng dấu (hoặc ký số trực tiếp).
  - Theo dõi email xác nhận phê duyệt tài khoản từ Trung tâm Đấu thầu qua mạng quốc gia và thiết lập mật khẩu đăng nhập an toàn.

### Bước 2: Liên kết chứng thư số (USB Token) và cấu hình môi trường ký số
  - Đăng nhập tài khoản quản trị (Admin), vào mục Quản lý chứng thư số để gán USB Token hợp lệ của doanh nghiệp.
  - Kiểm tra kết nối phần mềm ký số (Viettel/VNPT/BKAV Agent) và thử nghiệm ký số trước ngày đóng thầu ít nhất 3 ngày.

### Bước 3: Cập nhật dữ liệu Hồ sơ năng lực nhà thầu (Vendor Profile)
  - Cập nhật đầy đủ Báo cáo tài chính các năm (khớp với số liệu thuế/kiểm toán), chứng chỉ năng lực hoạt động xây dựng, bằng cấp nhân sự và hợp đồng tương tự.
  - Kiểm tra tính nhất quán giữa dữ liệu đã kê khai trên Hệ thống và bản scan tài liệu chứng minh đính kèm.

### Bước 4: Nộp chi phí duy trì tài khoản và theo dõi thời hạn hiệu lực
  - Thanh toán phí duy trì tên và hồ sơ năng lực trên Hệ thống đúng hạn hàng năm (tránh tình trạng tài khoản bị khóa trạng thái trước thời điểm đóng thầu).
  - Kiểm tra trạng thái tư cách hợp lệ trên Hệ thống: không bị đình chỉ, không nợ phí và không thuộc danh sách bị cấm tham gia đấu thầu.

### Bước 5: Phân quyền tài khoản nghiệp vụ và thiết lập cảnh báo gói thầu
  - Tạo tài khoản nghiệp vụ cho nhân sự soạn thảo E-HSDT (chỉ có quyền nhập liệu, không có quyền tự ý nộp thầu nếu chưa được phê duyệt).
  - Cài đặt bộ lọc theo dõi thông báo mời thầu (TBMT) theo lĩnh vực (Xây lắp, Hàng hóa, Tư vấn, Phi tư vấn) và địa bàn.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Điều kiện tư cách hợp lệ của nhà thầu (Điều 5 Luật Đấu thầu 2023): Đã đăng ký trên Hệ thống mạng đấu thầu quốc gia trước thời điểm phê duyệt kết quả lựa chọn nhà thầu (và bắt buộc có tài khoản hoạt động để nộp E-HSDT qua mạng).
- Mọi chỉnh sửa thông tin đăng ký kinh doanh (tên công ty, người đại diện, địa chỉ) phải được cập nhật đồng bộ trên Hệ thống và trên chứng thư số.
- Phí duy trì tài khoản và phí nộp E-HSDT phải được hoàn tất thanh toán đúng quy định để tránh hệ thống chặn thao tác nộp thầu.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Đến sát giờ đóng thầu mới phát hiện tài khoản bị tạm khóa do quên đóng phí duy trì hàng năm hoặc chứng thư số hết hạn.
- [!] Gia hạn USB Token mới nhưng quên cập nhật số Serial chứng thư số mới lên tài khoản muasamcong, khiến bước ký nộp E-HSDT báo lỗi.
- [!] Số liệu Báo cáo tài chính kê khai trên Hệ thống không khớp với BCTC nộp cơ quan thuế, dẫn đến bị đánh giá không trung thực.

### Checklist đầu ra bắt buộc
- [ ] Hồ sơ đăng ký/cập nhật tài khoản nhà thầu hoàn chỉnh trên muasamcong.mpi.gov.vn.
- [ ] Bảng kê khai dữ liệu năng lực chuẩn (BCTC, Hợp đồng tương tự, Nhân sự, Thiết bị) đồng bộ với hệ thống.
- [ ] Quy chế nội bộ quản lý USB Token, phân quyền tài khoản nghiệp vụ và bảo mật mật khẩu.
- [ ] Lịch nhắc hạn gia hạn phí duy trì tài khoản và gia hạn chứng thư số hàng năm.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/reb-muasamcong-ebidding-account.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\reb-muasamcong-ebidding-account` (Windows) hoặc `~/.gemini/config/plugins/reb-muasamcong-ebidding-account` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/reb-muasamcong-ebidding-account/` vào `.agents/skills/reb-muasamcong-ebidding-account` hoặc `.claude/skills/reb-muasamcong-ebidding-account`.

### Cấu trúc tệp trong Repository
```text
reb-muasamcong-ebidding-account/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/reb-muasamcong-ebidding-account/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
