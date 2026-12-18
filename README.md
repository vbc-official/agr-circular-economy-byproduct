# Mô hình kinh tế tuần hoàn tái chế phụ phẩm nông nghiệp thành phân hữu cơ

> **Nhóm chuyên môn:** Nông nghiệp, OCOP, HTX & ESG Xanh | **Kho độc lập:** `vbc-official/agr-circular-economy-byproduct` | **Giấy phép:** MIT

Hướng dẫn thiết kế mô hình kinh tế tuần hoàn (Circular Economy) tận dụng rơm rạ, vỏ cà phê, bã mía, vỏ trấu, phân chuồng để ủ phân hữu cơ vi sinh (Compost) hoặc sản xuất viên nén sinh khối, kèm kiểm soát tỷ lệ C/N, quy trình ủ và thủ tục lưu hành phân bón.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Mô hình kinh tế tuần hoàn tái chế phụ phẩm nông nghiệp thành phân hữu cơ** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Hợp tác xã, trang trại chăn nuôi hoặc nhà máy chế biến nông sản phát sinh lượng lớn phụ phẩm (phân chuồng, bã sắn, vỏ cà phê, rơm rạ) gây ô nhiễm môi trường và tốn chi phí xử lý.
- Muốn xây dựng mô hình tuần hoàn khép kín: Trồng trọt -> Chăn nuôi / Chế biến -> Ủ phân hữu cơ vi sinh -> Bón ngược lại cho cây trồng.
- Cần tính toán công thức phối trộn nguyên liệu ủ phân đạt chuẩn (tỷ lệ C/N, độ ẩm), kiểm soát nhiệt độ diệt mầm bệnh và hoàn thiện thủ tục nếu muốn bán phân hữu cơ ra thị trường.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `agr-circular-economy-byproduct` để thực hiện: Mô hình kinh tế tuần hoàn tái chế phụ phẩm nông nghiệp thành phân hữu cơ."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Mô hình kinh tế tuần hoàn tái chế phụ phẩm nông nghiệp thành phân hữu cơ."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Mô hình kinh tế tuần hoàn tái chế phụ phẩm nông nghiệp thành phân hữu cơ."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Trồng trọt 2018 và Nghị định 84/2019/NĐ-CP (sửa đổi bởi NĐ 130/2022/NĐ-CP) về quản lý phân bón và Quyết định công nhận phân bón lưu hành tại Việt Nam.
- QCVN 01-189:2019/BNNPTNT - Quy chuẩn kỹ thuật quốc gia về chất lượng phân bón.
- Nghị định 08/2022/NĐ-CP (Điều 138-140) về tiêu chí, lộ trình và cơ chế khuyến khích thực hiện kinh tế tuần hoàn tại Việt Nam.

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
| **Loại & khối lượng phụ phẩm** | Nguồn nguyên liệu sẵn có (phân bò/lợn/gà, rơm rạ, vỏ cà phê, mùn cưa, bùn mía...), sản lượng tấn/tháng và độ ẩm ban đầu. |
| **Mục đích sử dụng đầu ra** | Tự sử dụng bón cho vườn của trang trại/xã viên nội bộ hay đóng bao bán thương mại ra thị trường. |
| **Mặt bằng & thiết bị hiện có** | Diện tích sân ủ có mái che, máy băm nghiền, máy đảo trộn, chế phẩm vi sinh (Trichoderma, EM...) và nguồn nước. |
| **Chi phí xử lý hiện tại** | Chi phí thuê chở đổ bỏ chất thải hoặc tiền mua phân bón hóa học/hữu cơ hàng năm để tính hiệu quả thay thế. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Loại & khối lượng phụ phẩm": "<Nguồn nguyên liệu sẵn có (phân bò/lợn/gà, rơm rạ>",
  "Mục đích sử dụng đầu ra": "<Tự sử dụng bón cho vườn của trang trại/xã viên n>",
  "Mặt bằng & thiết bị hiện có": "<Diện tích sân ủ có mái che, máy băm nghiền, máy >",
  "Chi phí xử lý hiện tại": "<Chi phí thuê chở đổ bỏ chất thải hoặc tiền mua p>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Phân loại dòng phụ phẩm và thiết kế sơ đồ tuần hoàn khép kín
  - Phân nhóm phụ phẩm giàu Carbon (C) như rơm rạ, trấu, vỏ cà phê, mùn cưa với nhóm giàu Nitơ (N) như phân gia súc/gia cầm, bã đậu, thân cây họ đậu.
  - Lập sơ đồ cân bằng vật chất: đầu vào phụ phẩm (tấn) -> hao hụt bay hơi nước/CO2 trong quá trình ủ (~35-45%) -> sản lượng phân hữu cơ thành phẩm.

### Bước 2: Tính toán công thức phối trộn chuẩn (Tỷ lệ C/N và Độ ẩm)
  - Phối trộn nguyên liệu giàu C và giàu N để đưa tỷ lệ Carbon/Nitơ (C/N) ban đầu về mức tối ưu 25:1 đến 30:1.
  - Điều chỉnh độ ẩm đống ủ đạt 50-60% (kiểm tra nhanh bằng cách nắm chặt hỗn hợp trong lòng bàn tay thấy rỉ nước kẽ tay nhưng không nhỏ giọt) và bổ sung chế phẩm vi sinh phân giải xenlulo.

### Bước 3: Vận hành quy trình ủ hiếu khí và kiểm soát nhiệt độ diệt mầm bệnh
  - Đánh luống cao 1.2 - 1.5m dưới mái che (nền chống thấm có rãnh thu nước rỉ để tưới tuần hoàn lại đống ủ).
  - Theo dõi nhiệt độ tâm đống ủ: duy trì giai đoạn ưa nhiệt 55 - 65 độ C trong ít nhất 5-7 ngày để tiêu diệt hạt cỏ dại và vi khuẩn gây bệnh (E.coli, Salmonella); đảo trộn định kỳ 7-10 ngày/lần để cấp oxy.

### Bước 4: Đánh giá độ hoai mục và kiểm nghiệm chất lượng theo QCVN 01-189:2019
  - Kiểm tra phân thành phẩm sau 45-60 ngày: màu nâu đen, tơi xốp, mùi đất tự nhiên (không còn mùi hôi amoniac), nhiệt độ hạ về bằng nhiệt độ môi trường.
  - Lấy mẫu phân tích các chỉ tiêu bắt buộc theo QCVN 01-189:2019/BNNPTNT (Chất hữu cơ >= 15-20%, tỷ lệ C/N <= 12, độ ẩm, kim loại nặng As/Cd/Pb/Hg và vi sinh vật gây hại).

### Bước 5: Hoàn thiện pháp lý (nếu thương mại hóa) và tính toán lợi ích kinh tế - carbon
  - Nếu chỉ dùng nội bộ trang trại không cần xin phép lưu hành phân bón; nếu đóng bao bán thương mại ra ngoài, bắt buộc làm thủ tục xin Quyết định công nhận phân bón lưu hành tại Cục Bảo vệ thực vật và Giấy chứng nhận đủ điều kiện sản xuất phân bón.
  - Tính toán tổng chi phí tiết kiệm được từ việc thay thế phân bón mua ngoài và giảm phát thải khí metan (CH4) so với việc ủ đống kỵ khí hoặc đốt rơm rạ.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Tỷ lệ phối trộn C/N tối ưu: `25 <= C/N <= 30`. Nếu C/N quá cao (>40, nhiều rơm/trấu), vi sinh vật thiếu đạm nên phân hủy rất chậm; nếu C/N quá thấp (<15, quá nhiều phân gà/lợn), đạm bị thất thoát thành khí NH3 gây mùi hôi thối.
- Độ ẩm đống ủ chuẩn: 50% - 60%. Dưới 40% vi sinh vật ngừng hoạt động; trên 70% gây thiếu khí (yếm khí) sinh mùi thối và phát thải khí nhà kính CH4.
- Ranh giới pháp lý Luật Trồng trọt 2018: Sản xuất phân bón hữu cơ chỉ để sử dụng nội bộ không nhằm mục đích thương mại được miễn thủ tục công nhận lưu hành, nhưng vẫn phải đảm bảo không gây ô nhiễm môi trường xung quanh.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Đem phân chuồng tươi hoặc phân ủ chưa đủ nhiệt độ (chưa hoai mục) bón thẳng cho cây trồng, gây ngộ độc hữu cơ, cháy rễ và lây lan nấm bệnh/hạt cỏ dại.
- [!] Ủ đống ngoài trời không có mái che khiến nước mưa cuốn trôi dinh dưỡng và làm đống ủ bị ngập úng chuyển sang phân hủy kỵ khí bốc mùi hôi.
- [!] Đem phân tự ủ đóng bao gắn nhãn bán ra thị trường khi chưa có Quyết định công nhận phân bón lưu hành (bị xử phạt nặng về sản xuất kinh doanh phân bón giả/không phép).

### Checklist đầu ra bắt buộc
- [ ] Bảng tính công thức phối trộn nguyên liệu đạt tỷ lệ C/N = 25-30 và độ ẩm 50-60%
- [ ] Quy trình ủ phân hữu cơ hiếu khí 45-60 ngày và biểu mẫu theo dõi nhiệt độ đống ủ
- [ ] Bảng đối chiếu chỉ tiêu chất lượng theo QCVN 01-189:2019/BNNPTNT
- [ ] Checklist phân biệt nghĩa vụ pháp lý giữa dùng nội bộ và bán thương mại

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/agr-circular-economy-byproduct.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\agr-circular-economy-byproduct` (Windows) hoặc `~/.gemini/config/plugins/agr-circular-economy-byproduct` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/agr-circular-economy-byproduct/` vào `.agents/skills/agr-circular-economy-byproduct` hoặc `.claude/skills/agr-circular-economy-byproduct`.

### Cấu trúc tệp trong Repository
```text
agr-circular-economy-byproduct/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/agr-circular-economy-byproduct/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
