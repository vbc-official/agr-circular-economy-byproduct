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
  "id": "395",
  "slug": "agr-circular-economy-byproduct",
  "title": "Mô hình kinh tế tuần hoàn tái chế phụ phẩm nông nghiệp thành phân hữu cơ",
  "description": "Hướng dẫn thiết kế mô hình kinh tế tuần hoàn (Circular Economy) tận dụng rơm rạ, vỏ cà phê, bã mía, vỏ trấu, phân chuồng để ủ phân hữu cơ vi sinh (Compost) hoặc sản xuất viên nén sinh khối, kèm kiểm soát tỷ lệ C/N, quy trình ủ và thủ tục lưu hành phân bón.",
  "category": "Nông nghiệp, OCOP, HTX & ESG Xanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Loại & khối lượng phụ phẩm",
      "detail": "Nguồn nguyên liệu sẵn có (phân bò/lợn/gà, rơm rạ, vỏ cà phê, mùn cưa, bùn mía...), sản lượng tấn/tháng và độ ẩm ban đầu."
    },
    {
      "field": "Mục đích sử dụng đầu ra",
      "detail": "Tự sử dụng bón cho vườn của trang trại/xã viên nội bộ hay đóng bao bán thương mại ra thị trường."
    },
    {
      "field": "Mặt bằng & thiết bị hiện có",
      "detail": "Diện tích sân ủ có mái che, máy băm nghiền, máy đảo trộn, chế phẩm vi sinh (Trichoderma, EM...) và nguồn nước."
    },
    {
      "field": "Chi phí xử lý hiện tại",
      "detail": "Chi phí thuê chở đổ bỏ chất thải hoặc tiền mua phân bón hóa học/hữu cơ hàng năm để tính hiệu quả thay thế."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân loại dòng phụ phẩm và thiết kế sơ đồ tuần hoàn khép kín",
      "actions": [
        "Phân nhóm phụ phẩm giàu Carbon (C) như rơm rạ, trấu, vỏ cà phê, mùn cưa với nhóm giàu Nitơ (N) như phân gia súc/gia cầm, bã đậu, thân cây họ đậu.",
        "Lập sơ đồ cân bằng vật chất: đầu vào phụ phẩm (tấn) -> hao hụt bay hơi nước/CO2 trong quá trình ủ (~35-45%) -> sản lượng phân hữu cơ thành phẩm."
      ]
    },
    {
      "stepTitle": "Tính toán công thức phối trộn chuẩn (Tỷ lệ C/N và Độ ẩm)",
      "actions": [
        "Phối trộn nguyên liệu giàu C và giàu N để đưa tỷ lệ Carbon/Nitơ (C/N) ban đầu về mức tối ưu 25:1 đến 30:1.",
        "Điều chỉnh độ ẩm đống ủ đạt 50-60% (kiểm tra nhanh bằng cách nắm chặt hỗn hợp trong lòng bàn tay thấy rỉ nước kẽ tay nhưng không nhỏ giọt) và bổ sung chế phẩm vi sinh phân giải xenlulo."
      ]
    },
    {
      "stepTitle": "Vận hành quy trình ủ hiếu khí và kiểm soát nhiệt độ diệt mầm bệnh",
      "actions": [
        "Đánh luống cao 1.2 - 1.5m dưới mái che (nền chống thấm có rãnh thu nước rỉ để tưới tuần hoàn lại đống ủ).",
        "Theo dõi nhiệt độ tâm đống ủ: duy trì giai đoạn ưa nhiệt 55 - 65 độ C trong ít nhất 5-7 ngày để tiêu diệt hạt cỏ dại và vi khuẩn gây bệnh (E.coli, Salmonella); đảo trộn định kỳ 7-10 ngày/lần để cấp oxy."
      ]
    },
    {
      "stepTitle": "Đánh giá độ hoai mục và kiểm nghiệm chất lượng theo QCVN 01-189:2019",
      "actions": [
        "Kiểm tra phân thành phẩm sau 45-60 ngày: màu nâu đen, tơi xốp, mùi đất tự nhiên (không còn mùi hôi amoniac), nhiệt độ hạ về bằng nhiệt độ môi trường.",
        "Lấy mẫu phân tích các chỉ tiêu bắt buộc theo QCVN 01-189:2019/BNNPTNT (Chất hữu cơ >= 15-20%, tỷ lệ C/N <= 12, độ ẩm, kim loại nặng As/Cd/Pb/Hg và vi sinh vật gây hại)."
      ]
    },
    {
      "stepTitle": "Hoàn thiện pháp lý (nếu thương mại hóa) và tính toán lợi ích kinh tế - carbon",
      "actions": [
        "Nếu chỉ dùng nội bộ trang trại không cần xin phép lưu hành phân bón; nếu đóng bao bán thương mại ra ngoài, bắt buộc làm thủ tục xin Quyết định công nhận phân bón lưu hành tại Cục Bảo vệ thực vật và Giấy chứng nhận đủ điều kiện sản xuất phân bón.",
        "Tính toán tổng chi phí tiết kiệm được từ việc thay thế phân bón mua ngoài và giảm phát thải khí metan (CH4) so với việc ủ đống kỵ khí hoặc đốt rơm rạ."
      ]
    }
  ],
  "rules": [
    "Tỷ lệ phối trộn C/N tối ưu: `25 <= C/N <= 30`. Nếu C/N quá cao (>40, nhiều rơm/trấu), vi sinh vật thiếu đạm nên phân hủy rất chậm; nếu C/N quá thấp (<15, quá nhiều phân gà/lợn), đạm bị thất thoát thành khí NH3 gây mùi hôi thối.",
    "Độ ẩm đống ủ chuẩn: 50% - 60%. Dưới 40% vi sinh vật ngừng hoạt động; trên 70% gây thiếu khí (yếm khí) sinh mùi thối và phát thải khí nhà kính CH4.",
    "Ranh giới pháp lý Luật Trồng trọt 2018: Sản xuất phân bón hữu cơ chỉ để sử dụng nội bộ không nhằm mục đích thương mại được miễn thủ tục công nhận lưu hành, nhưng vẫn phải đảm bảo không gây ô nhiễm môi trường xung quanh."
  ],
  "pitfalls": [
    "Đem phân chuồng tươi hoặc phân ủ chưa đủ nhiệt độ (chưa hoai mục) bón thẳng cho cây trồng, gây ngộ độc hữu cơ, cháy rễ và lây lan nấm bệnh/hạt cỏ dại.",
    "Ủ đống ngoài trời không có mái che khiến nước mưa cuốn trôi dinh dưỡng và làm đống ủ bị ngập úng chuyển sang phân hủy kỵ khí bốc mùi hôi.",
    "Đem phân tự ủ đóng bao gắn nhãn bán ra thị trường khi chưa có Quyết định công nhận phân bón lưu hành (bị xử phạt nặng về sản xuất kinh doanh phân bón giả/không phép)."
  ],
  "checklist": [
    "Bảng tính công thức phối trộn nguyên liệu đạt tỷ lệ C/N = 25-30 và độ ẩm 50-60%",
    "Quy trình ủ phân hữu cơ hiếu khí 45-60 ngày và biểu mẫu theo dõi nhiệt độ đống ủ",
    "Bảng đối chiếu chỉ tiêu chất lượng theo QCVN 01-189:2019/BNNPTNT",
    "Checklist phân biệt nghĩa vụ pháp lý giữa dùng nội bộ và bán thương mại"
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
