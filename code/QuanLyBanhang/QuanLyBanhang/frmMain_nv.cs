using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace QuanLyBanhang
{
    public partial class frmMain_nv : Form
    {
        public frmMain_nv()
        {
            InitializeComponent();
        }

        private void frmMain_nv_Load(object sender, EventArgs e)
        {

        }
        private void UpdateWorkingTime(int thoiGianLamViecPhut)
        {
            string selectSql = $"SELECT COUNT(*) FROM luong WHERE ma_nv = '{Function.TaiKhoanInfo.Manv}'";
            int count = Convert.ToInt32(Function.ExecuteScalar(selectSql));

            if (count > 0)
            {
                string updateSql = $"UPDATE luong SET so_gio = so_gio + {thoiGianLamViecPhut} WHERE ma_nv = '{Function.TaiKhoanInfo.Manv}'";
                Function.ExecuteNonQuery(updateSql);
            }
            else
            {
                string insertSql = $"INSERT INTO luong (ma_nv, so_gio) VALUES ('{Function.TaiKhoanInfo.Manv}', {thoiGianLamViecPhut})";
                Function.ExecuteNonQuery(insertSql);
            }
        }

        private void frmMain_nv_FormClosing_1(object sender, FormClosingEventArgs e)
        {
            // Xác nhận Đăng Xuất
            DialogResult traloi;
            traloi = MessageBox.Show("Bạn có muốn thoát tài khoản ?", "Thông báo", MessageBoxButtons.OKCancel, MessageBoxIcon.Question);
            if (traloi == DialogResult.OK)
            {
                DateTime thoiDiemDangNhap;
                if (Function.TaiKhoanInfo.ThoiDiemDangNhapDict.TryGetValue(Function.TaiKhoanInfo.TenTaiKhoan, out thoiDiemDangNhap))
                {
                    // Tính thời gian làm việc
                    TimeSpan thoiGianLamViec = DateTime.Now - thoiDiemDangNhap;
                    int thoiGianLamViecPhut = (int)thoiGianLamViec.TotalMinutes; // Chuyển đổi thành phút
                    UpdateWorkingTime(thoiGianLamViecPhut);

                    DangNhap frmdangnhap = new DangNhap();
                    frmdangnhap.Show();
                    this.Hide();
                }
            }
            else
            {
                e.Cancel = true;
            }
        }

        private void mnuDanhmuc_Click(object sender, EventArgs e)
        {

        }

        private void mnuKhachhang_Click_1(object sender, EventArgs e)
        {
            this.Hide();
            KhachHangcs kh = new KhachHangcs();
            kh.ShowDialog();
            this.Show();
        }

        private void hóaĐơnToolStripMenuItem_Click_1(object sender, EventArgs e)
        {
            this.Hide();
            HoaDoncs hd = new HoaDoncs("Nhan Vien");
            hd.ShowDialog();
            this.Show();
        }

        private void mnuThoat_Click(object sender, EventArgs e)
        {
            this.Hide();
            TaoTaiKhoan tk = new TaoTaiKhoan("Menu_NV");
            tk.ShowDialog();
            this.Show();
        }

        private void frmMain_nv_Load_1(object sender, EventArgs e)
        {

        }

        private void lậpPhiếuKhoToolStripMenuItem_Click(object sender, EventArgs e)
        {
           
        }

        private void MnuPhieuNhapKho_Click(object sender, EventArgs e)
        {
            this.Hide();
            PhieuNhap pn = new PhieuNhap();
            pn.ShowDialog();
            this.Show();
        }

        private void mnuHDXuatKho_Click(object sender, EventArgs e)
        {
            this.Hide();
            HoaDoncs hd = new HoaDoncs("");
            hd.ShowDialog();
            this.Show();
        }

        private void tìmKiếmSảnPhẩmToolStripMenuItem1_Click(object sender, EventArgs e)
        {
            this.Hide();
            SanPham sanPham = new SanPham();
            sanPham.ShowDialog();
            this.Show();
        }

        private void hướngDẫnToolStripMenuItem_Click(object sender, EventArgs e)
        {
            string huongDan = "- Lập phiếu nhập kho: nhập sản phẩm mới, số lượng, đơn giá.\n"
                    + "- Lập hóa đơn xuất kho: xuất sản phẩm bán cho khách.\n"
                    + "- Tìm kiếm sản phẩm: nhập tên hoặc mã để tra cứu.\n"
                    + "- Quản lý khách hàng: thêm, sửa, xóa thông tin khách hàng.\n\n"
                    + "👉 Mọi thắc mắc vui lòng xem mục 'Liên hệ quản trị'.";
            MessageBox.Show(huongDan, "Hướng dẫn sử dụng", MessageBoxButtons.OK, MessageBoxIcon.Information);

        }

        private void liênHệQuảnTrịViênToolStripMenuItem_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection("Data Source=DESKTOP-0G59A8O\\SQLEXPRESS;Initial Catalog=QTBH;Integrated Security=True"))

            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT ten_qtv, email, sdt FROM QuanTriVienLienHe", conn);
                SqlDataReader reader = cmd.ExecuteReader();

                string thongTin = "Danh sách quản trị viên:\n\n";
                while (reader.Read())
                {
                    thongTin += "- " + reader["ten_qtv"].ToString() + "\n"
                              + "   Email: " + reader["email"].ToString() + "\n"
                              + "   SĐT: " + reader["sdt"].ToString() + "\n\n";
                }

                MessageBox.Show(thongTin, "Liên hệ quản trị", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }


        }

        private void menuStrip1_ItemClicked(object sender, ToolStripItemClickedEventArgs e)
        {

        }

        private void pictureBox1_Click(object sender, EventArgs e)
        {
            pictureBox1.SendToBack();
        }

        private void tìmKiếmSảnPhẩmToolStripMenuItem_Click(object sender, EventArgs e)
        {

        }
    }
}
