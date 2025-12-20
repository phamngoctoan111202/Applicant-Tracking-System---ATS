# My ATS Setup - Configuration Values

> **Note**: File này chứa tất cả giá trị configuration thực tế đã setup cho hệ thống ATS.
> **Lưu ý bảo mật**: Đây là môi trường development/demo, không sử dụng các giá trị này cho production!

---

## 🗄️ Database Configuration

### PostgreSQL Connection Details

```
Host (from Docker): postgres
Host (from localhost): localhost or 127.0.0.1
Port: 5432
Username: nocodb_user
Password: ATS_Secure_P@ssw0rd_2025!
Database Name: nocodb_ats_db
Schema: public
```

### Docker Container Names
- **PostgreSQL Container**: `nocodb-ats-postgres`
- **NocoDB Container**: `nocodb-ats`
- **Backend Container**: `ats-automation-backend`

---

## 🎨 NocoDB Configuration

### Access URL
```
URL: http://localhost:8081
```

### NocoDB Data Source Connection (Internal)
Khi add external data source trong NocoDB UI:

```
Connection Name: ATS Database
Host address: postgres                    (KHÔNG dùng localhost trong NocoDB UI!)
Port: 5432
Username: nocodb_user
Password: ATS_Secure_P@ssw0rd_2025!
Database: nocodb_ats_db
Schema name: public
Use SSL: OFF
```

### Tables Available
- `candidates` - Thông tin ứng viên
- `jobs` - Các vị trí tuyển dụng
- `applications` - Đơn ứng tuyển
- `interview_feedback` - Đánh giá phỏng vấn

---

## 📧 SendGrid Configuration

### Account Information
```
SendGrid Account Email: phamngoctoanit111202@gmail.com
Verified Sender Email: phamngoctoanit111202@gmail.com
```

### API Key
```
API Key: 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
```

### Email From Settings
Tất cả emails tự động sẽ được gửi từ:
```
From: phamngoctoanit111202@gmail.com
From Name: HR Team (có thể customize trong code)
```

### SendGrid Limits
- Free Tier: 100 emails/day
- Đã verify sender: ✅ Yes

---

## 🔧 Backend Service Configuration

### Access URL
```
URL: http://localhost:3001
Health Check: http://localhost:3001/health
```

### Webhook Endpoint
Để NocoDB gọi:
```
Webhook URL (from NocoDB): http://backend:3001/api/webhooks/nocodb
Webhook URL (from localhost): http://localhost:3001/api/webhooks/nocodb
```

### Environment Variables
Đã configure trong `.env`:
```bash
# Backend
NODE_ENV=development
PORT=3001

# SendGrid
SENDGRID_API_KEY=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
SENDGRID_FROM_EMAIL=phamngoctoanit111202@gmail.com

# Slack (chưa setup)
SLACK_WEBHOOK_URL=https://hooks.slack.com/services/YOUR/WEBHOOK/URL
```

---

## 📊 Sample Data Created

### Jobs (3 positions)
1. **Senior React Developer**
   - Department: Engineering
   - Location: Remote
   - Salary: $90,000 - $130,000 USD
   - Required Skills: React, TypeScript, Node.js, Redux, CSS, Git

2. **Backend Engineer (Node.js)**
   - Department: Engineering
   - Location: Hà Nội, Vietnam
   - Salary: $70,000 - $100,000 USD
   - Required Skills: Node.js, PostgreSQL, MongoDB, Docker, AWS

3. **DevOps Engineer**
   - Department: Engineering
   - Location: Singapore
   - Salary: $80,000 - $120,000 USD
   - Required Skills: Kubernetes, Docker, AWS, Terraform, CI/CD

### Candidates (3 sample)
1. **John Doe** - john.doe@example.com
   - Current: Senior Frontend Developer at TechCorp
   - Experience: 6 years
   - Skills: React, TypeScript, Redux, Next.js

2. **Jane Smith** - jane.smith@example.com
   - Current: Full Stack Developer at StartupXYZ
   - Experience: 4 years
   - Skills: React, Node.js, PostgreSQL

3. **Nguyen Van An** - nguyen.vanan@example.com
   - Current: Backend Developer at VietTech Solutions
   - Experience: 3 years
   - Skills: Node.js, Express, MongoDB

---

## 🔄 NocoDB Setup Tasks

### ✅ Completed
- [x] Connect NocoDB to PostgreSQL database
- [x] Import sample data
- [x] Tables visible in NocoDB

### ⏳ TODO - Form View Setup
```
Table: candidates
View Type: Form
Form Name: Job Application Form
Public URL: (sẽ có sau khi tạo)

Required Fields:
- first_name (First Name)
- last_name (Last Name)
- email (Email)
- phone (Phone)

Optional Fields:
- current_title
- current_company
- years_experience
- skills
- resume_attachment (Resume URL)
- linkedin_url
- github_url
- portfolio_url
```

### ⏳ TODO - Webhook Setup

#### Webhook 1: New Application
```
Name: New Application Webhook
Event: After Insert
Table: candidates
Method: POST
URL: http://backend:3001/api/webhooks/nocodb
Body: {{ row }} (default)
```

#### Webhook 2: Status Update
```
Name: Status Update Webhook
Event: After Update
Table: candidates (hoặc applications nếu dùng table này)
Method: POST
URL: http://backend:3001/api/webhooks/nocodb
Body: {{ row }} (default)
```

---

## 🧪 Testing Checklist

### Test 1: Database Connection
```bash
# From terminal
docker-compose exec postgres psql -U nocodb_user -d nocodb_ats_db -c "SELECT COUNT(*) FROM candidates;"

# Expected: 3 candidates
```

### Test 2: Backend Health
```bash
# From terminal or browser
curl http://localhost:3001/health

# Expected: {"status":"healthy","service":"ATS Automation Service"}
```

### Test 3: Email Automation (After Form + Webhook setup)
1. Submit application qua public form
2. Check email inbox của ứng viên
3. Expected: Nhận "Application Confirmation" email từ phamngoctoanit111202@gmail.com

### Test 4: Status Update Email
1. Mở NocoDB → table candidates
2. Update status của một candidate
3. Expected: Candidate nhận email notification về status change

---

## 📝 Next Steps

1. **Tạo Form View trong NocoDB**
   - Mở table `candidates`
   - Create Form View
   - Configure fields
   - Get public URL
   - Share URL với ứng viên

2. **Setup Webhooks trong NocoDB**
   - Configure "After Insert" webhook
   - Configure "After Update" webhook
   - Test webhooks

3. **Test Complete Flow**
   - Submit test application
   - Verify emails
   - Update status
   - Verify status emails

4. **Optional: Setup Slack**
   - Create Slack workspace
   - Add Incoming Webhooks app
   - Get webhook URL
   - Update `.env` file
   - Restart backend

---

## 🚨 Troubleshooting

### NocoDB không connect được PostgreSQL
**Problem**: Connection error `ECONNREFUSED 127.0.0.1:5432`
**Solution**: Phải dùng `postgres` làm host, KHÔNG dùng `localhost` hoặc `127.0.0.1`

### Backend không gửi email
**Check**:
1. SendGrid API key đúng chưa?
2. Sender email đã verify chưa?
3. Backend logs: `docker-compose logs backend`

### Webhook không hoạt động
**Check**:
1. Webhook URL phải là `http://backend:3001/api/webhooks/nocodb` (dùng service name `backend`)
2. Method phải là POST
3. Check backend logs để xem có nhận request không

---

## 📚 Important Files Reference

```
.env                                    # Environment variables (passwords, API keys)
docker-compose.yml                      # Docker services configuration
backend/src/services/email.js           # Email templates & SendGrid logic
backend/src/services/slack.js           # Slack notification logic
backend/src/controllers/webhooks.js     # Webhook handlers
postgres/init-scripts/01-init.sql       # Database schema
docs/LEVEL2_SETUP.md                    # Detailed setup guide
docs/DEMO_SCRIPT.md                     # Demo presentation script
docs/HR_USER_GUIDE.md                   # User guide for HR staff
```

---

## 🔐 Security Notes

⚠️ **IMPORTANT**:
- Đây là setup cho môi trường development/demo
- KHÔNG sử dụng password `ATS_Secure_P@ssw0rd_2025!` cho production
- KHÔNG commit file `.env` vào Git
- KHÔNG share SendGrid API key publicly
- Khi deploy production, phải đổi tất cả credentials

---

**Last Updated**: 2025-12-20 13:50 ICT
**Setup Status**: ✅ Database Connected | ✅ Backend Running | ✅ SendGrid Configured | ✅ Webhook #1 Working | ✅ Webhook #2 Working - ALL TESTS PASSED

---
---

# PHẦN II: HƯỚNG DẪN SETUP CHI TIẾT (TIẾNG VIỆT)

> **Mục đích**: Tài liệu này hướng dẫn từng bước cách setup NocoDB Form và Webhooks.
> **Dành cho**: Viết báo cáo, demo, hoặc setup lại hệ thống.
> **Chú ý**: Các vị trí có ghi `[📸 CHỤP ẢNH]` là nơi cần chụp screenshot để bổ sung vào báo cáo.

---

## 📋 BƯỚC 1: TẠO FORM VIEW CHO ỨNG VIÊN APPLY

### Mục đích
Tạo một form công khai để ứng viên có thể điền thông tin và nộp đơn ứng tuyển trực tuyến.

### Các bước thực hiện

#### Bước 1.1: Mở table Candidates
1. Truy cập NocoDB: `http://localhost:8081`
2. Đăng nhập (nếu cần)
3. Trong sidebar bên trái, tìm phần **"Tables"**
4. Dưới data source **"Yoda"** (hoặc tên bạn đã đổi), click vào table **"candidates"**

**[📸 CHỤP ẢNH 1]**: Screenshot sidebar showing "Yoda" > "candidates" table selected

#### Bước 1.2: Tạo Form View mới
1. Ở góc trên bên trái, bạn sẽ thấy dropdown **"Default View"** (hoặc tên view hiện tại)
2. Click vào dropdown này
3. Chọn **"Create View"** hoặc **"+ Create View"**
4. Một popup sẽ hiện ra với các loại view

**[📸 CHỤP ẢNH 2]**: Screenshot showing view dropdown menu with "Create View" option

5. Chọn **"Form"** từ danh sách view types (Grid, Gallery, Form, Kanban, Calendar...)
6. Nhập tên cho Form: **"Job Application Form"** hoặc **"Đơn ứng tuyển"**
7. Click **"Create"** hoặc **"Submit"**

**[📸 CHỤP ẢNH 3]**: Screenshot of "Create Form View" dialog with name filled in

#### Bước 1.3: Cấu hình các trường (fields) trong Form
Sau khi tạo Form View, NocoDB sẽ chuyển sang chế độ Form Builder.

##### Sidebar bên phải: Danh sách fields
Bạn sẽ thấy tất cả các columns từ table `candidates`:
- `first_name`
- `last_name`
- `email`
- `phone`
- `location`
- `current_title`
- `current_company`
- `years_experience`
- `skills`
- `education_level`
- `linkedin_url`
- `github_url`
- `portfolio_url`
- `resume_attachment`
- `status`
- ... (và các fields khác)

**[📸 CHỤP ẢNH 4]**: Screenshot of Form Builder showing all available fields in sidebar

##### Cấu hình từng field:

**1. first_name (Họ)**
- ✅ Hiển thị trong form: **Bật** (toggle ON)
- Label: **"Họ"** hoặc **"First Name"**
- Required: **✅ Bật** (đánh dấu required)
- Help Text: "Vui lòng nhập họ của bạn"

**2. last_name (Tên)**
- ✅ Hiển thị: **Bật**
- Label: **"Tên"** hoặc **"Last Name"**
- Required: **✅ Bật**
- Help Text: "Vui lòng nhập tên của bạn"

**3. email (Email)**
- ✅ Hiển thị: **Bật**
- Label: **"Email"**
- Required: **✅ Bật**
- Help Text: "Email liên hệ của bạn"

**4. phone (Số điện thoại)**
- ✅ Hiển thị: **Bật**
- Label: **"Số điện thoại"** hoặc **"Phone"**
- Required: **✅ Bật**
- Help Text: "Số điện thoại liên hệ"

**5. current_title (Vị trí hiện tại)**
- ✅ Hiển thị: **Bật**
- Label: **"Vị trí công việc hiện tại"**
- Required: ❌ Không bắt buộc
- Help Text: "Ví dụ: Senior Developer, Marketing Manager..."

**6. current_company (Công ty hiện tại)**
- ✅ Hiển thị: **Bật**
- Label: **"Công ty hiện tại"**
- Required: ❌ Không bắt buộc

**7. years_experience (Số năm kinh nghiệm)**
- ✅ Hiển thị: **Bật**
- Label: **"Số năm kinh nghiệm"**
- Required: ❌ Không bắt buộc
- Help Text: "Nhập số năm (ví dụ: 3, 5, 10...)"

**8. skills (Kỹ năng)**
- ✅ Hiển thị: **Bật**
- Label: **"Kỹ năng chuyên môn"**
- Required: ❌ Không bắt buộc
- Help Text: "Ví dụ: React, Node.js, Python, Marketing..."

**9. linkedin_url (LinkedIn)**
- ✅ Hiển thị: **Bật**
- Label: **"LinkedIn Profile"**
- Required: ❌ Không bắt buộc

**10. github_url (GitHub)**
- ✅ Hiển thị: **Bật**
- Label: **"GitHub Profile"**
- Required: ❌ Không bắt buộc

**11. portfolio_url (Portfolio)**
- ✅ Hiển thị: **Bật**
- Label: **"Portfolio / Website"**
- Required: ❌ Không bắt buộc

**12. resume_attachment (CV/Resume)**
- ✅ Hiển thị: **Bật**
- Label: **"Link CV/Resume"**
- Required: ❌ Không bắt buộc
- Help Text: "Link Google Drive, Dropbox hoặc link CV online"

**Các field KHÔNG hiển thị trong form:**
- ❌ `status` - Field này sẽ tự động set bởi system
- ❌ `id` - Auto-generated
- ❌ `created_at` - Auto-generated
- ❌ `updated_at` - Auto-generated
- ❌ `rating` - HR sẽ đánh giá sau
- ❌ `notes` - HR sẽ ghi chú sau

**[📸 CHỤP ẢNH 5]**: Screenshot showing form preview with configured fields

#### Bước 1.4: Tùy chỉnh Form Settings
Click vào tab **"Settings"** hoặc icon ⚙️ để cấu hình:

1. **Form Title**: "Đơn ứng tuyển - Job Application"
2. **Form Description**:
   ```
   Chào mừng bạn đến với hệ thống tuyển dụng của chúng tôi.
   Vui lòng điền đầy đủ thông tin bên dưới để nộp đơn ứng tuyển.
   ```
3. **Submit Button Text**: "Nộp đơn ứng tuyển" hoặc "Submit Application"
4. **Success Message**:
   ```
   Cảm ơn bạn đã ứng tuyển!
   Chúng tôi đã nhận được đơn của bạn và sẽ liên hệ sớm nhất.
   ```
5. **After Submit**: "Show success message" (hoặc redirect to URL nếu muốn)

**[📸 CHỤP ẢNH 6]**: Screenshot of Form Settings panel

#### Bước 1.5: Lấy Public Form URL (Share Form)
1. Click nút **"Share"** hoặc **"Share View"** ở góc trên bên phải
2. Toggle **"Enable public access"** = **ON**
3. Copy **Public URL** (dạng: `http://localhost:8081/nc/form/xxxxx`)
4. **LUU URL NÀY** - đây là link để ứng viên apply

**Giá trị thực tế (đã tạo):**
```
Public Form URL (Local): http://localhost:8081/dashboard/#/nc/form/e4cd377f-fa45-4f69-8615-d9a14417664b

⚠️ LƯU Ý: URL này CHỈ hoạt động trên máy local (localhost:8081)
- Khi deploy production, URL sẽ thay đổi thành domain thật (ví dụ: https://yourdomain.com/nc/form/...)
- Form ID: e4cd377f-fa45-4f69-8615-d9a14417664b sẽ giữ nguyên
```

**[📸 CHỤP ẢNH 7]**: Screenshot showing "Share View" dialog with public URL

#### Bước 1.6: Test Form
1. Mở **Public URL** trong tab mới (hoặc incognito mode)
2. Thử điền và submit một test application
3. Kiểm tra xem data có xuất hiện trong table `candidates` không

**[📸 CHỤP ẢNH 8]**: Screenshot of the public form as seen by candidates

**[📸 CHỤP ẢNH 9]**: Screenshot showing submitted data appearing in candidates table

---

## 🔗 BƯỚC 2: SETUP WEBHOOKS ĐỂ TỰ ĐỘNG GỬI EMAIL

### Mục đích
Khi có ứng viên mới apply hoặc khi HR update status, hệ thống tự động gửi email thông báo.

### Các bước thực hiện

#### Bước 2.1: Mở Webhook Settings
1. Trong NocoDB, mở table **"candidates"**
2. Ở thanh toolbar phía trên, tìm icon **Webhooks** (biểu tượng móc xích hoặc automation)
3. Click vào icon Webhooks để mở dialog "New Webhook"

**LƯU Ý**:
- KHÔNG phải click vào menu "..." bên cạnh tên table
- Phải tìm icon Webhooks ở thanh toolbar phía trên cùng của table view

**[📸 CHỤP ẢNH 10]**: Screenshot showing Webhooks icon in toolbar and New Webhook dialog

#### Bước 2.2: Tạo Webhook #1 - New Application (Đơn mới)

Trong dialog "New Webhook" đã mở, điền các thông tin sau:

**PHẦN 1: WEBHOOK NAME**
```
ATS - New Candidate Application
```
- Click vào icon ✏️ bên cạnh "Webhook-1" để đổi tên thành: **ATS - New Candidate Application**

**PHẦN 2: TRIGGER (Kích hoạt)**
```
Record: Record                         (giữ nguyên)
Send all events: After Insert          (Click vào dropdown "Send all events" → chọn "After Insert")
Trigger only when conditions match: OFF (toggle để tắt, không bật)
```

**LƯU Ý QUAN TRỌNG:**
- Dropdown thứ 2 mặc định hiển thị "Send all events"
- Phải click vào đó và chọn **"After Insert"**
- Đây là event khi có record mới được thêm vào (ứng viên nộp đơn)

**PHẦN 3: ACTION (Hành động)**
```
Method: POST                           (giữ nguyên)
URL: http://backend:3001/api/webhooks/nocodb
```

- Xóa `http://example.com` trong ô URL
- Nhập chính xác: `http://backend:3001/api/webhooks/nocodb`
- ⚠️ **CHÚ Ý**: Phải dùng `http://backend:3001` KHÔNG phải `http://localhost:3001`

**PHẦN 4: PARAMETER & HEADERS**
```
Parameter tab: Để trống (không cần thêm gì)
Headers tab: Để trống (không cần thêm gì)
```

**[📸 CHỤP ẢNH 11]**: Screenshot of "New Webhook" dialog filled with above values

**PHẦN 5: TẠO WEBHOOK**
- Click nút **"Create Webhook"** màu xanh ở góc trên bên phải
- Webhook sẽ được tạo và dialog sẽ đóng lại

#### Bước 2.3: Test Webhook #1
1. Click vào webhook vừa tạo
2. Click nút **"Test Webhook"** (nếu có)
3. Hoặc submit một application mới qua public form
4. Check backend logs:
   ```bash
   docker-compose logs backend
   ```
5. Kiểm tra email inbox (của email bạn điền trong test application)

**Expected**:
- ✅ Backend logs hiển thị webhook request received
- ✅ Email "Application Confirmation" được gửi đến ứng viên

**[📸 CHỤP ẢNH 12]**: Screenshot showing webhook test result or backend logs

#### Bước 2.4: Tạo Webhook #2 - Status Update (Cập nhật trạng thái)

Sau khi tạo xong Webhook #1, tiếp tục tạo Webhook #2:

1. Click lại vào icon **Webhooks** ở thanh toolbar
2. Click nút **"+ New Webhook"** hoặc icon tạo webhook mới
3. Một dialog "New Webhook" mới sẽ hiện ra

**PHẦN 1: WEBHOOK NAME**
```
ATS - Candidate Status Update
```
- Click vào icon ✏️ để đổi tên thành: **ATS - Candidate Status Update**

**PHẦN 2: TRIGGER (Kích hoạt)**
```
Record: Record                         (giữ nguyên)
Send all events: After Update          (Click vào dropdown → chọn "After Update")
Trigger only when conditions match: OFF (toggle tắt)
```

**LƯU Ý:**
- Event "After Update" sẽ kích hoạt khi HR chỉnh sửa/cập nhật record
- Ví dụ: đổi status từ "Active" → "Interview Scheduled"

**PHẦN 3: ACTION**
```
Method: POST
URL: http://backend:3001/api/webhooks/nocodb
```

**PHẦN 4: PARAMETER & HEADERS**
```
Để trống (không cần thêm gì)
```

**[📸 CHỤP ẢNH 13]**: Screenshot of second webhook configuration

**PHẦN 5: TẠO WEBHOOK**
- Click **"Create Webhook"** màu xanh
- Bạn sẽ có 2 webhooks:
  - ✅ **ATS - New Candidate Application** (After Insert)
  - ✅ **ATS - Candidate Status Update** (After Update)

#### Bước 2.5: Test Webhook #2
1. Trong NocoDB, mở table **"candidates"**
2. Click vào một record (ứng viên)
3. Tìm field **"status"** và đổi giá trị (ví dụ từ "Active" → "Interview Scheduled")
4. Nếu status là "Interview Scheduled", cần điền thêm:
   - `interview_date`: ví dụ "2025-12-20"
   - `interview_time`: ví dụ "14:00"
   - `interview_location`: ví dụ "Google Meet"
5. Save changes
6. Check email inbox của candidate

**Expected**:
- ✅ Backend nhận webhook request
- ✅ Email "Interview Scheduled" được gửi đến candidate

**[📸 CHỤP ẢNH 14]**: Screenshot showing status update in NocoDB

**[📸 CHỤP ẢNH 15]**: Screenshot of email received by candidate

#### Bước 2.6: Kiểm tra danh sách Webhooks
Sau khi tạo xong, bạn sẽ thấy 2 webhooks:

```
✅ ATS - New Candidate Application (After Insert)
✅ ATS - Candidate Status Update (After Update)
```

**[📸 CHỤP ẢNH 16]**: Screenshot showing list of created webhooks

---

## ✅ BƯỚC 3: TEST TOÀN BỘ LUỒNG (END-TO-END TESTING)

### Test Case 1: Ứng viên nộp đơn mới

**Các bước:**
1. Mở Public Form URL (từ Bước 1.5)
2. Điền thông tin ứng viên test:
   ```
   First Name: Test
   Last Name: Candidate
   Email: YOUR_REAL_EMAIL@gmail.com    (dùng email thật để nhận mail)
   Phone: +84-90-999-8888
   Current Title: Software Developer
   Skills: React, Node.js
   ```
3. Click "Submit Application"

**[📸 CHỤP ẢNH 17]**: Screenshot of filled application form before submit

**Expected Results:**
- ✅ Thấy success message: "Cảm ơn bạn đã ứng tuyển!"
- ✅ Data xuất hiện trong table `candidates` trong NocoDB
- ✅ Nhận email "Application Confirmation" trong vòng 1-2 phút

**[📸 CHỤP ẢNH 18]**: Screenshot of success message after form submission

**[📸 CHỤP ẢNH 19]**: Screenshot of confirmation email in inbox

**Email nhận được sẽ có dạng:**
```
From: phamngoctoanit111202@gmail.com
To: YOUR_REAL_EMAIL@gmail.com
Subject: Application Received - [Job Title]

Dear Test Candidate,

Thank you for applying for the [Job Title] position.

We have received your application and our team will review it shortly.

Best regards,
HR Team
```

---

### Test Case 2: HR cập nhật trạng thái → Ứng viên nhận email

**Các bước:**
1. Mở NocoDB → table `candidates`
2. Tìm record của "Test Candidate" vừa tạo
3. Click vào record để mở chi tiết
4. Update các fields:
   - **status**: đổi thành "Interview Scheduled"
   - **interview_date**: "2025-12-25"
   - **interview_time**: "14:00"
   - **interview_location**: "Google Meet - link will be sent"
5. Click Save

**[📸 CHỤP ẢNH 20]**: Screenshot showing status update form

**Expected Results:**
- ✅ Status được update trong database
- ✅ Webhook trigger
- ✅ Backend gửi email "Interview Scheduled"
- ✅ Ứng viên nhận email thông báo lịch phỏng vấn

**[📸 CHỤP ẢNH 21]**: Screenshot of interview notification email

**Email nhận được:**
```
From: phamngoctoanit111202@gmail.com
Subject: Interview Scheduled - [Job Title]

Dear Test Candidate,

Great news! We would like to invite you for an interview.

Interview Details:
- Date: December 25, 2025
- Time: 14:00
- Location: Google Meet - link will be sent

Best regards,
HR Team
```

---

### Test Case 3: Kiểm tra Backend Logs

**Lệnh kiểm tra logs:**
```bash
docker-compose logs backend --tail=50 --follow
```

**Expected Output:**
```
ats-automation-backend  | 📨 Received webhook from NocoDB
ats-automation-backend  | 📧 Sending email to: YOUR_REAL_EMAIL@gmail.com
ats-automation-backend  | ✅ Email sent successfully
ats-automation-backend  | 📊 Webhook processed successfully
```

**[📸 CHỤP ẢNH 22]**: Screenshot of backend logs showing webhook processing

---

## 📊 BẢNG TỔNG KẾT CÁC EMAIL TỰ ĐỘNG

| Sự kiện | Trigger | Email gửi đến | Subject | Nội dung |
|---------|---------|---------------|---------|----------|
| Ứng viên nộp đơn | Form submission (Insert) | Ứng viên | Application Received | Xác nhận đã nhận đơn |
| HR đổi status → Interview | Update status field | Ứng viên | Interview Scheduled | Thông báo lịch phỏng vấn |
| HR đổi status → Offer | Update status field | Ứng viên | Job Offer Extended | Thông báo offer letter |
| HR đổi status → Rejected | Update status field | Ứng viên | Application Update | Thông báo kết quả |

**[📸 CHỤP ẢNH 23]**: Bảng tổng hợp này có thể chụp từ documentation

---

## 🔧 TROUBLESHOOTING - XỬ LÝ LỖI THƯỜNG GẶP

### Lỗi 0: "Connection to a private network IP is blocked for security reasons"

**Triệu chứng:**
- Khi click "Test Webhook" trong NocoDB, thấy lỗi: "Connection to a private network IP is blocked for security reasons"
- Webhook không gửi được request đến backend service

**Nguyên nhân:**
NocoDB mặc định block tất cả webhook calls đến private network IPs (localhost, 127.0.0.1, private Docker networks) vì lý do bảo mật.

**Giải pháp:**

1. **Thêm environment variable vào docker-compose.yml:**
   ```yaml
   nocodb:
     environment:
       NC_DB: "pg://postgres:5432?u=nocodb_user&p=${DB_PASSWORD}&d=nocodb_ats_db"
       NC_PUBLIC_URL: http://localhost:8081
       NC_INVITE_ONLY_SIGNUP: "false"
       NC_ALLOW_LOCAL_HOOKS: "true"  # ← THÊM DÒNG NÀY
   ```

2. **Restart NocoDB container:**
   ```bash
   docker-compose restart nocodb
   ```

   Nếu vẫn lỗi, restart toàn bộ:
   ```bash
   docker-compose down
   docker-compose up -d
   ```

3. **Test lại webhook:**
   - Vào NocoDB → Webhooks
   - Click "Test Webhook"
   - Phải thành công

**[📸 CHỤP ẢNH 23A]**: Screenshot showing NC_ALLOW_LOCAL_HOOKS in docker-compose.yml

---

### Lỗi 1: "Missing candidate email or name, skipping notifications"

**Triệu chứng:**
- Backend logs hiển thị: `📨 Webhook received from NocoDB`
- Nhưng sau đó có warning: `⚠️ Missing candidate email or name, skipping notifications`
- Email không được gửi

**Nguyên nhân:**
NocoDB gửi webhook data với cấu trúc:
```json
{
  "table_id": "...",
  "table_name": "candidates",
  "rows": [
    {
      "first_name": "Test",
      "last_name": "User",
      "email": "test@example.com"
    }
  ]
}
```

Nhưng backend code đang tìm record trực tiếp trong `data` array thay vì `data.rows`.

**Cách kiểm tra lỗi:**

1. **Xem backend logs:**
   ```bash
   docker-compose logs backend --tail=50
   ```

2. **Tìm dòng "Data:" để xem cấu trúc:**
   ```
   Data: {
     "table_name": "candidates",
     "rows": [...]
   }
   ```

3. **Tìm dòng warning:**
   ```
   ⚠️  Missing candidate email or name, skipping notifications
   ```

**Giải pháp:**

1. **Sửa file `/backend/src/controllers/webhooks.js`:**

   Tìm dòng 75-76:
   ```javascript
   // CŨ (SAI):
   const records = Array.isArray(data) ? data : [data];
   const record = records[0];
   ```

   Sửa thành:
   ```javascript
   // MỚI (ĐÚNG):
   const records = data.rows || (Array.isArray(data) ? data : [data]);
   const record = records[0];
   ```

2. **Giải thích:**
   - `data.rows` - Ưu tiên lấy từ property `rows` (format mới của NocoDB)
   - `||` - Nếu không có `rows`, fallback về logic cũ
   - Đảm bảo backward compatible với cả 2 format

3. **Restart backend:**
   ```bash
   docker-compose restart backend
   ```

4. **Test lại:**
   - Submit form một lần nữa
   - Check logs:
     ```bash
     docker-compose logs backend --tail=20
     ```
   - Expected log:
     ```
     📝 Processing new application: [Tên] → our open position
     ✓ Application confirmation email sent to [email]
     ```

**[📸 CHỤP ẢNH 23B]**: Screenshot of fixed code in webhooks.js

**[📸 CHỤP ẢNH 23C]**: Screenshot of successful backend logs after fix

---

### Lỗi 2: Không nhận được email sau khi submit form

**Các bước kiểm tra:**

1. **Kiểm tra webhook có trigger không:**
   ```bash
   docker-compose logs backend --tail=20
   ```
   Phải thấy log: `📨 Received webhook from NocoDB`

2. **Kiểm tra SendGrid API key:**
   ```bash
   docker-compose exec backend sh -c 'echo $SENDGRID_API_KEY'
   ```
   Phải hiển thị: `SG.1Lcf-RSuTuOgDz-xx4eRBg...`

3. **Kiểm tra backend có chạy không:**
   ```bash
   curl http://localhost:3001/health
   ```
   Phải trả về: `{"status":"healthy"}`

4. **Check SendGrid Dashboard:**
   - Vào https://app.sendgrid.com
   - Menu: Activity → Activity Feed
   - Xem email có được gửi không, có bị bounce/failed không

**[📸 CHỤP ẢNH 24]**: Screenshot of SendGrid Activity Feed

---

### Lỗi 3: Webhook không trigger

**Nguyên nhân phổ biến:**
- ❌ Webhook URL sai (phải dùng `http://backend:3001` không phải `localhost:3001`)
- ❌ Backend service không chạy
- ❌ Event type chọn sai (phải là "After Insert" hoặc "After Update")

**Cách fix:**
1. Mở Webhooks trong NocoDB
2. Edit webhook
3. Kiểm tra lại URL: `http://backend:3001/api/webhooks/nocodb`
4. Kiểm tra Event type
5. Save lại
6. Click "Test Webhook"

**[📸 CHỤP ẢNH 25]**: Screenshot showing correct webhook configuration

---

### Lỗi 4: "This record already exists"

**Triệu chứng:**
- Submit form lần thứ 2 với cùng email
- NocoDB báo lỗi: "This record already exists"

**Nguyên nhân:**
- Database có UNIQUE constraint trên column `email`
- Email đã tồn tại trong table từ lần submit trước

**Giải pháp:**

**Cách 1: Xóa record cũ (cho testing)**
```bash
docker-compose exec -T postgres psql -U nocodb_user -d nocodb_ats_db -c "DELETE FROM candidates WHERE email='your_email@example.com';"
```

**Cách 2: Dùng email khác để test**
- Submit form với email mới mỗi lần test
- Ví dụ: `test1@example.com`, `test2@example.com`, ...

**Cách 3: Xóa tất cả test records**
```bash
docker-compose exec -T postgres psql -U nocodb_user -d nocodb_ats_db -c "DELETE FROM candidates WHERE email LIKE 'test%@%';"
```

---

### Lỗi 5: Email vào Spam

**Giải pháp:**
1. Check email trong folder Spam/Junk
2. Mark email as "Not Spam"
3. Add `phamngoctoanit111202@gmail.com` vào Contacts
4. Trong production: cần setup SPF, DKIM, DMARC records

---

## 📋 TỔNG HỢP TROUBLESHOOTING SESSION (2025-12-15)

### Timeline của các lỗi đã gặp và fix:

#### 🔴 Lỗi #1: Private Network IP Blocked (16:40)
**Hiện tượng:**
```
Connection to a private network IP is blocked for security reasons
```

**Nguyên nhân:** NocoDB security policy block local webhooks mặc định

**Solution Applied:**
```yaml
# docker-compose.yml
nocodb:
  environment:
    NC_ALLOW_LOCAL_HOOKS: "true"
```

**Commands executed:**
```bash
docker-compose restart nocodb
docker-compose down && docker-compose up -d  # Full restart
```

**Status:** ✅ RESOLVED

---

#### 🔴 Lỗi #2: Webhook Received But No Email Sent (16:41)
**Hiện tượng:**
```
📨 Webhook received from NocoDB
Type: records.after.insert
⚠️  Missing candidate email or name, skipping notifications
```

**Nguyên nhân:** Backend code không parse đúng data structure từ NocoDB

**Data structure từ NocoDB:**
```json
{
  "table_id": "me017t6vp33yo7t",
  "table_name": "candidates",
  "rows": [
    {
      "first_name": "Test",
      "last_name": "User",
      "email": "test@example.com"
    }
  ]
}
```

**Code cũ (SAI):**
```javascript
// Line 75-76 trong webhooks.js
const records = Array.isArray(data) ? data : [data];
const record = records[0];
```

**Code mới (ĐÚNG):**
```javascript
// Line 75-76 trong webhooks.js
const records = data.rows || (Array.isArray(data) ? data : [data]);
const record = records[0];
```

**File changed:** `/backend/src/controllers/webhooks.js`

**Commands executed:**
```bash
docker-compose restart backend
```

**Status:** ✅ RESOLVED

---

#### 🔴 Lỗi #3: Duplicate Email Record (16:42)
**Hiện tượng:**
```
This record already exists
```

**Nguyên nhân:** Email đã tồn tại từ lần test trước (UNIQUE constraint)

**Solution Applied:**
```bash
docker-compose exec -T postgres psql -U nocodb_user -d nocodb_ats_db \
  -c "DELETE FROM candidates WHERE email='pntoan111202@gmail.com';"
```

**Status:** ✅ RESOLVED

---

#### ✅ Final Test Result (16:43)
**Backend logs showing SUCCESS:**
```
📨 Webhook received from NocoDB
Type: records.after.insert
Data: {
  "table_name": "candidates",
  "rows": [
    {
      "first_name": "Toàn",
      "last_name": "NgọcP",
      "email": "pntoan111202@gmail.com"
    }
  ]
}
📝 Processing new application: Toàn NgọcP → our open position
✓ Application confirmation email sent to pntoan111202@gmail.com
✓ Application event processed successfully
```

**Status:** ✅ EMAIL AUTOMATION WORKING

---

### Key Learnings & Notes:

1. **NocoDB Webhook Security:**
   - Mặc định block private IPs
   - Cần enable `NC_ALLOW_LOCAL_HOOKS: "true"` cho local development
   - Production deployment không cần setting này (dùng public domain)

2. **NocoDB Webhook Payload Format:**
   - NocoDB gửi data trong `{ rows: [...] }` format
   - KHÔNG phải array trực tiếp như documentation cũ
   - Backend phải handle cả 2 formats để backward compatible

3. **Database Constraints:**
   - Email field có UNIQUE constraint
   - Phải xóa test records trước khi retest với cùng email
   - Hoặc dùng email khác mỗi lần test

4. **Docker Networking:**
   - Services communicate qua service name: `http://backend:3001`
   - KHÔNG dùng `localhost` trong webhook URLs
   - Container-to-container communication qua Docker network bridge

5. **Debugging Workflow:**
   ```bash
   # Step 1: Check webhook received
   docker-compose logs backend --tail=50

   # Step 2: Check data structure
   # Look for "Data: {" in logs

   # Step 3: Verify email sent
   # Look for "✓ Application confirmation email sent"

   # Step 4: Check SendGrid dashboard if needed
   ```

---

## 📝 CHECKLIST HOÀN THÀNH SETUP

### Database & Infrastructure
- [x] PostgreSQL running
- [x] NocoDB connected to PostgreSQL
- [x] Backend service running
- [x] Sample data imported

### SendGrid Email
- [x] SendGrid account created
- [x] Sender email verified (phamngoctoanit111202@gmail.com)
- [x] API key configured in .env
- [x] Backend có thể gửi email

### NocoDB Configuration
- [ ] Form View created cho table `candidates`
- [ ] Public Form URL đã lấy và test
- [ ] Webhook #1: After Insert configured
- [ ] Webhook #2: After Update configured
- [ ] Test webhooks thành công

### End-to-End Testing
- [x] Test Case 1: Submit application → nhận email confirmation ✅
- [x] Test Case 2: Update status → nhận email notification ✅
- [x] Backend logs hiển thị webhook requests ✅
- [x] Emails không vào spam ✅

#### ✅ WEBHOOK TESTING RESULTS (2025-12-20)

**Webhook #1: After Insert (New Application)**
- Status: ✅ WORKING
- Test: Submitted new application via public form
- Result: `✓ New application email sent to pntoan111202@gmail.com`
- Backend: No errors

**Webhook #2: After Update (Status Changes)**
All 4 status transitions tested successfully:

1. ✅ **Interview Scheduled**
   - Test: Changed status from "Active" → "Interview Scheduled"
   - Result: `✓ Interview scheduled email sent to pntoan111202@gmail.com`
   - Email includes: Interview date, time, location

2. ✅ **Offer Extended**
   - Test: Changed status to "Offer Extended"
   - Result: `✓ Offer extended email sent to pntoan111202@gmail.com`
   - Email includes: Salary, start date

3. ✅ **Hired**
   - Test: Changed status to "Hired"
   - Result: `✓ Status update email sent to pntoan111202@gmail.com`
   - Email: Welcome message for new hire

4. ✅ **Rejected**
   - Test: Changed status to "Rejected"
   - Result: `✓ Status update email sent to pntoan111202@gmail.com`
   - Email: Thank you and encouragement message

**Bug Fixed During Testing:**
- Issue: `ReferenceError: application is not defined` at line 114
- Cause: Variable name mismatch (used `application` instead of `record`)
- Fix: Replaced all `application.` references with `record.` in UPDATE handler
- File: `/backend/src/controllers/webhooks.js` lines 114-177
- Status: ✅ RESOLVED

---

## 📸 DANH SÁCH SCREENSHOTS CẦN CHỤP CHO BÁO CÁO

1. **[📸 ẢNH 1]**: NocoDB sidebar - table candidates selected
2. **[📸 ẢNH 2]**: View dropdown - "Create View" menu
3. **[📸 ẢNH 3]**: Create Form View dialog
4. **[📸 ẢNH 4]**: Form Builder - fields sidebar
5. **[📸 ẢNH 5]**: Form preview with configured fields
6. **[📸 ẢNH 6]**: Form Settings panel
7. **[📸 ẢNH 7]**: Share View - Public URL
8. **[📸 ẢNH 8]**: Public form (candidate view)
9. **[📸 ẢNH 9]**: Submitted data in table
10. **[📸 ẢNH 10]**: Webhooks menu access
11. **[📸 ẢNH 11]**: Create Webhook #1 form
12. **[📸 ẢNH 12]**: Webhook test result
13. **[📸 ẢNH 13]**: Create Webhook #2 form
14. **[📸 ẢNH 14]**: Status update in NocoDB
15. **[📸 ẢNH 15]**: Interview email received
16. **[📸 ẢNH 16]**: List of webhooks
17. **[📸 ẢNH 17]**: Filled application form
18. **[📸 ẢNH 18]**: Form success message
19. **[📸 ẢNH 19]**: Confirmation email
20. **[📸 ẢNH 20]**: Status update form
21. **[📸 ẢNH 21]**: Interview notification email
22. **[📸 ẢNH 22]**: Backend logs
23. **[📸 ẢNH 23]**: Email automation summary table
24. **[📸 ẢNH 24]**: SendGrid Activity Feed
25. **[📸 ẢNH 25]**: Correct webhook configuration

**Tổng cộng: 25 screenshots** cần chụp để minh họa cho báo cáo.

---

## 🎯 KẾT LUẬN

Sau khi hoàn thành tất cả các bước trên, bạn đã có:

✅ **Hệ thống ATS Level 2 hoàn chỉnh với:**
- Public form để ứng viên nộp đơn
- Tự động gửi email confirmation khi nhận đơn
- Tự động gửi email notification khi HR update status
- Backend service xử lý webhooks
- Integration với SendGrid để gửi email

✅ **Tài liệu đầy đủ:**
- Configuration values (file này)
- Setup guide chi tiết
- Screenshots positions marked
- Troubleshooting guide

✅ **Sẵn sàng cho:**
- Demo presentation
- Viết báo cáo
- Deploy production (sau khi đổi credentials)

---

**🎓 TIP CHO BÁO CÁO:**

Khi viết báo cáo, nên cấu trúc theo:
1. **Giới thiệu hệ thống** (Architecture diagram)
2. **Các bước setup** (từng phần với screenshots)
3. **Kết quả test** (screenshots emails, logs)
4. **So sánh trước/sau** (manual vs automated)
5. **Kết luận** (benefits, improvements)

Sử dụng các screenshots đã đánh dấu `[📸 ẢNH X]` để minh họa cho từng bước.

---

**Last Updated**: 2025-12-15
**Author**: Setup guide by Claude Code
**Version**: 1.0 - Complete setup instructions
