-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 12, 2025 lúc 02:29 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `eoffice_tnmt3`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `activitylog`
--

CREATE TABLE `activitylog` (
  `ID` int(11) NOT NULL,
  `IDNguoiDung` int(11) NOT NULL,
  `HanhDong` varchar(100) NOT NULL,
  `ChiTiet` text DEFAULT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `activitylog`
--

INSERT INTO `activitylog` (`ID`, `IDNguoiDung`, `HanhDong`, `ChiTiet`, `NgayTao`) VALUES
(1, 1, 'SOAN_THAO_VANBAN', 'Soạn thảo văn bản: VB-NQ-8712300 - File: uploads/vanduthao/2025/12/1765010353_464546f423b1_nghi_dinh_noi_dung_truong_hoc.docx', '2025-12-06 08:39:13'),
(2, 6, 'SOAN_THAO_VANBAN', 'Soạn thảo văn bản: VB-NQ-12382323 - File: uploads/vanduthao/2025/12/1765010894_1b24e36f5f95_nghi_dinh_noi_dung_truong_hoc.docx', '2025-12-06 08:48:14'),
(3, 6, 'SOAN_THAO_VANBAN', 'Soạn thảo văn bản: VB-NQ-123887231 - File: uploads/vanduthao/2025/12/1765011684_12f5e36f7560_nghidinhtruonghoc.docx', '2025-12-06 09:01:24'),
(4, 6, 'SOAN_THAO_VANBAN', 'Soạn thảo văn bản: VBNB/NQ-28100 - File: uploads/vanduthao/2025/12/1765182790_22f0258c4c07_nghidinhtruonghoc.docx', '2025-12-08 08:33:10'),
(5, 1, 'SOAN_THAO_VANBAN', 'Soạn thảo văn bản: VBNB/NQ-0912 - File: uploads/vanduthao/2025/12/1765246041_fcfa59f5cb2d_Hihi.docx', '2025-12-09 02:07:21'),
(6, 1, 'SOAN_THAO_VANBAN', 'Soạn thảo văn bản: VBNB/NQ-0912-1 - File: uploads/vanduthao/2025/12/1765266551_a3e8ea2d0502_nghidinhtruonghoc.docx', '2025-12-09 07:49:11'),
(7, 1, 'SOAN_THAO_VANBAN', 'Soạn thảo văn bản: VBNB/NQ-111225-2 - File: uploads/vanduthao/2025/12/1765462332_181caa91969f_nghidinhtruonghoc.docx', '2025-12-11 14:12:12');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chucvu`
--

CREATE TABLE `chucvu` (
  `ID` int(11) NOT NULL,
  `TenChucVu` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `trangthai` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chucvu`
--

INSERT INTO `chucvu` (`ID`, `TenChucVu`, `trangthai`) VALUES
(1, 'Trường phòng', 1),
(2, 'Trưởng khoa', 1),
(3, 'Phó trưởng khoa', 1),
(4, 'Trưởng bộ môn', 1),
(5, 'Giảng viên', 1),
(6, 'Nhân viên hỗ trợ', 1),
(7, 'Phó trưởng phòng', 1),
(9, 'Nhân viên hành chính', 1),
(10, 'Hiệu trưởng', 1),
(11, 'Phó hiệu trưởng', 1),
(12, 'Chủ tịch Hội đồng trường', 1),
(13, 'Thư ký Hội đồng trường', 1),
(14, 'Văn Thư', 1),
(16, 'Chuyên viên công nghệ', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chukynguoidung`
--

CREATE TABLE `chukynguoidung` (
  `ID` int(11) NOT NULL,
  `IDNguoiDung` int(11) NOT NULL,
  `TenFile` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `DuongDan` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `NgayCapNhat` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chukynguoidung`
--

INSERT INTO `chukynguoidung` (`ID`, `IDNguoiDung`, `TenFile`, `DuongDan`, `NgayTao`, `NgayCapNhat`) VALUES
(1, 1, 'Thiết kế chưa có tên (1) (1) (1).png', 'uploads/chuky/chuky_1_1763794194.png', '2025-09-29 01:04:57', '2025-11-22 06:49:54'),
(2, 7, 'images (1).jpg', 'uploads/chuky/chuky_7_1765010065.png', '2025-12-06 08:34:25', '2025-12-06 08:34:25'),
(3, 6, 'images (1).jpg', 'uploads/chuky/chuky_6_1765011668.png', '2025-12-06 09:01:08', '2025-12-06 09:01:08'),
(4, 10, 'images.jpg', 'uploads/chuky/chuky_10_1765239038.png', '2025-12-09 00:10:38', '2025-12-09 00:10:38'),
(5, 9, 'chuky_10_1765239038.png', 'uploads/chuky/chuky_9_1765462578.png', '2025-12-11 14:16:18', '2025-12-11 14:16:18');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `congviec`
--

CREATE TABLE `congviec` (
  `ID` int(11) NOT NULL,
  `IDNguoiGiao` int(11) NOT NULL,
  `TieuDe` varchar(255) NOT NULL,
  `MoTa` text DEFAULT NULL,
  `NgayBatDau` date NOT NULL,
  `NgayKetThuc` date NOT NULL,
  `MucDoUuTien` enum('Thap','TrungBinh','Cao','GapGap') DEFAULT 'TrungBinh',
  `TrangThai` enum('ChuaThucHien','DangThucHien','HoanThanh','QuaHan','TuChoi') DEFAULT 'ChuaThucHien',
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `NgayCapNhat` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `GhiChu` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `congviec`
--

INSERT INTO `congviec` (`ID`, `IDNguoiGiao`, `TieuDe`, `MoTa`, `NgayBatDau`, `NgayKetThuc`, `MucDoUuTien`, `TrangThai`, `NgayTao`, `NgayCapNhat`, `GhiChu`) VALUES
(1, 6, 'Soạn thời khóa biểu kì 1 2025', 'Soạn khóa biểu chi tiết cho khoa hệ thống thông tin và viễn thám', '2025-12-06', '2025-12-10', 'Cao', 'ChuaThucHien', '2025-12-06 09:49:41', '2025-12-06 09:49:41', ''),
(2, 1, 'Giao việc xử lý 1', 'Xử lý công việc', '2025-12-11', '2025-12-13', 'TrungBinh', 'ChuaThucHien', '2025-12-11 14:21:36', '2025-12-11 14:21:36', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `congviec_binhluan`
--

CREATE TABLE `congviec_binhluan` (
  `ID` int(11) NOT NULL,
  `IDCongViec` int(11) NOT NULL,
  `IDNguoiDung` int(11) NOT NULL,
  `NoiDung` text NOT NULL,
  `NgayBinhLuan` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `congviec_binhluan`
--

INSERT INTO `congviec_binhluan` (`ID`, `IDCongViec`, `IDNguoiDung`, `NoiDung`, `NgayBinhLuan`) VALUES
(1, 2, 9, 'Em nhận thông tin ạ', '2025-12-11 14:22:14'),
(2, 2, 1, 'Thực hiện đi nhé', '2025-12-11 14:22:28');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `congviec_capnhattiendo`
--

CREATE TABLE `congviec_capnhattiendo` (
  `ID` int(11) NOT NULL,
  `IDCongViec` int(11) NOT NULL,
  `IDNguoiDung` int(11) NOT NULL,
  `TrangThaiCu` varchar(50) DEFAULT NULL,
  `TrangThaiMoi` varchar(50) DEFAULT NULL,
  `PhanTramCu` int(11) DEFAULT 0,
  `PhanTramMoi` int(11) DEFAULT 0,
  `GhiChu` text DEFAULT NULL,
  `NgayCapNhat` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `congviec_capnhattiendo`
--

INSERT INTO `congviec_capnhattiendo` (`ID`, `IDCongViec`, `IDNguoiDung`, `TrangThaiCu`, `TrangThaiMoi`, `PhanTramCu`, `PhanTramMoi`, `GhiChu`, `NgayCapNhat`) VALUES
(1, 1, 7, 'ChuaNhan', 'DaNhan', 0, 0, '', '2025-12-06 09:50:46'),
(2, 1, 7, 'DaNhan', 'DaNhan', 0, 50, '', '2025-12-06 09:52:20'),
(3, 1, 1, 'ChuaNhan', 'DaNhan', 0, 60, '', '2025-12-06 09:55:45'),
(4, 1, 1, 'DaNhan', 'HoanThanh', 60, 100, '', '2025-12-06 09:56:10'),
(5, 1, 1, 'HoanThanh', 'HoanThanh', 100, 100, '', '2025-12-06 09:56:21'),
(6, 1, 1, 'HoanThanh', 'DaNhan', 100, 50, '', '2025-12-08 08:24:01'),
(7, 2, 9, 'DangThucHien', 'DangThucHien', 50, 70, '', '2025-12-11 14:22:54'),
(8, 2, 6, 'ChuaNhan', 'DangThucHien', 0, 60, '', '2025-12-11 14:23:31'),
(9, 2, 10, 'ChuaNhan', 'HoanThanh', 0, 100, '', '2025-12-11 14:24:29');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `congviec_capnhattiendo_file`
--

CREATE TABLE `congviec_capnhattiendo_file` (
  `ID` int(11) NOT NULL,
  `IDCapNhat` int(11) NOT NULL,
  `TenFile` varchar(255) NOT NULL,
  `DuongDan` varchar(500) NOT NULL,
  `KichThuoc` int(11) DEFAULT NULL,
  `LoaiFile` varchar(50) DEFAULT NULL,
  `NgayTai` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `congviec_capnhattiendo_file`
--

INSERT INTO `congviec_capnhattiendo_file` (`ID`, `IDCapNhat`, `TenFile`, `DuongDan`, `KichThuoc`, `LoaiFile`, `NgayTai`) VALUES
(1, 2, 'nghidinhtruonghoc.docx', '../uploads/capnhat_tiendoi/1765014740_6933fcd406ada.docx', 27249, 'docx', '2025-12-06 09:52:20'),
(2, 3, 'nghidinhtruonghoc.docx', '../uploads/capnhat_tiendoi/1765014945_6933fda1eb6cf.docx', 27249, 'docx', '2025-12-06 09:55:45'),
(3, 4, 'Hihi.docx', '../uploads/capnhat_tiendoi/1765014970_6933fdba78a48.docx', 12084, 'docx', '2025-12-06 09:56:10'),
(4, 6, 'Hihi.docx', '../uploads/capnhat_tiendoi/1765182241_69368b213a14d.docx', 12084, 'docx', '2025-12-08 08:24:01'),
(5, 7, 'nghidinhtruonghoc (1).docx', '../uploads/capnhat_tiendoi/1765462974_693ad3bee5db8.docx', 27269, 'docx', '2025-12-11 14:22:54');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `congviec_lichsu`
--

CREATE TABLE `congviec_lichsu` (
  `ID` int(11) NOT NULL,
  `IDCongViec` int(11) NOT NULL,
  `IDNguoiDung` int(11) DEFAULT NULL,
  `HanhDong` varchar(255) NOT NULL,
  `NoiDung` text DEFAULT NULL,
  `NgayThucHien` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `congviec_lichsu`
--

INSERT INTO `congviec_lichsu` (`ID`, `IDCongViec`, `IDNguoiDung`, `HanhDong`, `NoiDung`, `NgayThucHien`) VALUES
(1, 1, 6, 'Tạo mới', 'Tạo công việc và giao cho 1 người', '2025-12-06 09:49:41'),
(2, 1, 7, 'Cập nhật tiến độ', 'Chuyển sang: Đã nhận (0%)', '2025-12-06 09:50:46'),
(3, 1, 7, 'Cập nhật tiến độ', 'Chuyển sang: Đã nhận (50%)', '2025-12-06 09:52:20'),
(4, 1, 7, 'Chuyển xử lý', 'Chuyển xử lý cho Thắng IT Nguyễn Đình. Lý do: Bận chuyện quan trọng', '2025-12-06 09:54:24'),
(5, 1, 1, 'Cập nhật tiến độ', 'Chuyển sang: Đã nhận (60%)', '2025-12-06 09:55:45'),
(6, 1, 1, 'Cập nhật tiến độ', 'Chuyển sang: Hoàn thành (100%)', '2025-12-06 09:56:10'),
(7, 1, 1, 'Cập nhật tiến độ', 'Chuyển sang: Hoàn thành (100%)', '2025-12-06 09:56:21'),
(8, 1, 1, 'Cập nhật tiến độ', 'Chuyển sang: Đã nhận (50%)', '2025-12-08 08:24:01'),
(9, 2, 1, 'Tạo mới', 'Tạo công việc và giao cho 2 người', '2025-12-11 14:21:36'),
(10, 2, 9, 'Cập nhật trạng thái', 'Chuyển sang: Đang thực hiện (50%)', '2025-12-11 14:21:50'),
(11, 2, 9, 'Bình luận', 'Em nhận thông tin ạ', '2025-12-11 14:22:14'),
(12, 2, 1, 'Bình luận', 'Thực hiện đi nhé', '2025-12-11 14:22:28'),
(13, 2, 9, 'Cập nhật tiến độ', 'Chuyển sang: Đang thực hiện (70%)', '2025-12-11 14:22:54'),
(14, 2, 6, 'Cập nhật tiến độ', 'Chuyển sang: Đang thực hiện (60%)', '2025-12-11 14:23:31'),
(15, 2, 6, 'Chuyển xử lý', 'Chuyển xử lý cho Lê Thị Đào. Lý do: Nhờ lam việc giúp', '2025-12-11 14:23:52'),
(16, 2, 10, 'Cập nhật tiến độ', 'Chuyển sang: Hoàn thành (100%)', '2025-12-11 14:24:29');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `congviec_nguoinhan`
--

CREATE TABLE `congviec_nguoinhan` (
  `ID` int(11) NOT NULL,
  `IDCongViec` int(11) NOT NULL,
  `IDNguoiNhan` int(11) NOT NULL,
  `TrangThaiCaNhan` enum('ChuaNhan','DaNhan','DangThucHien','HoanThanh','TuChoi','DaChuyenXuLy') DEFAULT 'ChuaNhan',
  `NgayNhan` timestamp NULL DEFAULT NULL,
  `NgayHoanThanh` timestamp NULL DEFAULT NULL,
  `PhanTramHoanThanh` int(11) DEFAULT 0,
  `GhiChuCaNhan` text DEFAULT NULL,
  `DaChuyenXuLy` tinyint(1) DEFAULT 0 COMMENT '0=Chưa chuyển, 1=Đã chuyển',
  `IDNguoiChuyenDen` int(11) DEFAULT NULL COMMENT 'ID người được chuyển đến',
  `NgayChuyenXuLy` timestamp NULL DEFAULT NULL COMMENT 'Ngày chuyển xử lý',
  `LyDoChuyenXuLy` text DEFAULT NULL COMMENT 'Lý do chuyển xử lý'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `congviec_nguoinhan`
--

INSERT INTO `congviec_nguoinhan` (`ID`, `IDCongViec`, `IDNguoiNhan`, `TrangThaiCaNhan`, `NgayNhan`, `NgayHoanThanh`, `PhanTramHoanThanh`, `GhiChuCaNhan`, `DaChuyenXuLy`, `IDNguoiChuyenDen`, `NgayChuyenXuLy`, `LyDoChuyenXuLy`) VALUES
(1, 1, 7, 'DaChuyenXuLy', '2025-12-06 09:52:20', NULL, 50, '', 1, 1, '2025-12-06 09:54:24', 'Bận chuyện quan trọng'),
(2, 1, 1, 'DaNhan', '2025-12-08 08:24:01', '2025-12-06 09:56:21', 50, '', 0, NULL, NULL, NULL),
(3, 2, 9, 'DangThucHien', '2025-12-11 14:22:54', NULL, 70, '', 0, NULL, NULL, NULL),
(4, 2, 6, 'DaChuyenXuLy', '2025-12-11 14:23:31', NULL, 60, '', 1, 10, '2025-12-11 14:23:52', 'Nhờ lam việc giúp'),
(5, 2, 10, 'HoanThanh', '2025-12-11 14:24:29', '2025-12-11 14:24:29', 100, '', 0, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `congviec_tailieu`
--

CREATE TABLE `congviec_tailieu` (
  `ID` int(11) NOT NULL,
  `IDCongViec` int(11) NOT NULL,
  `TenFile` varchar(255) NOT NULL,
  `DuongDan` varchar(500) NOT NULL,
  `KichThuoc` int(11) DEFAULT NULL,
  `LoaiFile` varchar(50) DEFAULT NULL,
  `IDNguoiTai` int(11) DEFAULT NULL,
  `NgayTai` timestamp NOT NULL DEFAULT current_timestamp(),
  `MoTa` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `congviec_tailieu`
--

INSERT INTO `congviec_tailieu` (`ID`, `IDCongViec`, `TenFile`, `DuongDan`, `KichThuoc`, `LoaiFile`, `IDNguoiTai`, `NgayTai`, `MoTa`) VALUES
(1, 2, 'nghidinhtruonghoc.docx', '../uploads/congviec/1765462896_693ad3702be58.docx', 27269, 'docx', 1, '2025-12-11 14:21:36', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `diadiemhop`
--

CREATE TABLE `diadiemhop` (
  `ID` int(11) NOT NULL,
  `TenDiaDiem` varchar(255) NOT NULL,
  `DiaChi` text NOT NULL,
  `Loai` enum('noibo','benngoai') NOT NULL,
  `TrangThai` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `diadiemhop`
--

INSERT INTO `diadiemhop` (`ID`, `TenDiaDiem`, `DiaChi`, `Loai`, `TrangThai`) VALUES
(1, 'Trường đại học tài nguyên và môi trường TP.HCM', 'Trường đại học tài nguyên và môi trường TP.HCM', 'noibo', 1),
(2, 'Trường Đại Học Tài Nguyên và Môi Trường TP.HCM Q7', 'Quận 7', 'noibo', 1),
(3, 'Trường Đại Học Tài Nguyên và Môi Trường TP.HCM Củ Chi', 'Củ Chi', 'benngoai', 1),
(4, 'Trường đại học tài nguyên và môi trường TPHCM 1', 'Cơ sở bên ngoài Q7', 'noibo', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `fileviewer`
--

CREATE TABLE `fileviewer` (
  `ID` int(11) NOT NULL,
  `IDTaiLieu` int(11) NOT NULL COMMENT 'ID của file trong TaiLieuVanBanDuThao',
  `IDNguoiXem` int(11) NOT NULL COMMENT 'ID người xem/download',
  `HanhDong` varchar(20) DEFAULT 'view' COMMENT 'view, download, print',
  `NgayXem` datetime DEFAULT current_timestamp() COMMENT 'Thời gian xem/download',
  `IPAddress` varchar(45) DEFAULT NULL COMMENT 'IP của người xem',
  `UserAgent` text DEFAULT NULL COMMENT 'Browser info'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Lịch sử xem/download file';

--
-- Đang đổ dữ liệu cho bảng `fileviewer`
--

INSERT INTO `fileviewer` (`ID`, `IDTaiLieu`, `IDNguoiXem`, `HanhDong`, `NgayXem`, `IPAddress`, `UserAgent`) VALUES
(1, 13, 1, 'view', '2025-10-26 10:31:52', NULL, NULL),
(2, 13, 1, 'view', '2025-10-26 10:31:55', NULL, NULL),
(3, 12, 1, 'view', '2025-10-26 10:32:01', NULL, NULL),
(4, 12, 1, 'download', '2025-10-26 10:32:23', NULL, NULL),
(5, 12, 1, 'view', '2025-10-26 10:42:24', NULL, NULL),
(6, 14, 2, 'view', '2025-10-28 20:49:33', NULL, NULL),
(7, 14, 2, 'download', '2025-10-28 20:49:51', NULL, NULL),
(8, 15, 7, 'view', '2025-11-28 22:10:40', NULL, NULL),
(9, 15, 7, 'download', '2025-11-28 22:10:47', NULL, NULL),
(10, 17, 7, 'view', '2025-11-28 22:10:59', NULL, NULL),
(11, 15, 7, 'download', '2025-11-28 22:11:31', NULL, NULL),
(12, 11, 10, 'view', '2025-12-11 21:13:16', NULL, NULL),
(13, 11, 10, 'download', '2025-12-11 21:13:20', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lichhop`
--

CREATE TABLE `lichhop` (
  `ID` int(11) NOT NULL,
  `ID_PhongHop` int(11) NOT NULL,
  `ThoiGianBatDau` datetime NOT NULL,
  `ThoiGianKetThuc` datetime NOT NULL,
  `ID_NguoiDangKy` int(11) NOT NULL,
  `MoTa` text DEFAULT NULL,
  `TrangThai` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `lichhop`
--

INSERT INTO `lichhop` (`ID`, `ID_PhongHop`, `ThoiGianBatDau`, `ThoiGianKetThuc`, `ID_NguoiDangKy`, `MoTa`, `TrangThai`) VALUES
(1, 1, '2025-09-29 17:31:00', '2025-09-29 18:35:00', 1, '', 1),
(2, 1, '2025-10-20 12:28:00', '2025-10-20 13:28:00', 1, '', 1),
(3, 3, '2025-10-29 20:35:00', '2025-10-29 21:35:00', 1, '', 1),
(4, 1, '2025-10-29 09:38:00', '2025-10-29 10:39:00', 1, '', 1),
(5, 1, '2025-11-22 11:06:00', '2025-11-23 11:06:00', 1, '', 1),
(6, 4, '2025-12-06 08:42:00', '2025-12-06 09:42:00', 6, '', 1),
(7, 5, '2025-12-09 07:00:00', '2025-12-09 08:00:00', 1, '', 1),
(8, 6, '2025-12-11 21:19:00', '2025-12-11 23:19:00', 1, '', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lichsuluongchuyen`
--

CREATE TABLE `lichsuluongchuyen` (
  `ID` int(11) NOT NULL,
  `IDVanBanDuThao` int(11) NOT NULL,
  `IDBuocTruoc` int(11) DEFAULT NULL,
  `IDBuocSau` int(11) DEFAULT NULL,
  `IDNguoiChuyen` int(11) NOT NULL,
  `NgayChuyen` timestamp NOT NULL DEFAULT current_timestamp(),
  `HanhDong` enum('GuiDi','PheDuyet','TuChoi') NOT NULL,
  `GhiChu` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `lichsuluongchuyen`
--

INSERT INTO `lichsuluongchuyen` (`ID`, `IDVanBanDuThao`, `IDBuocTruoc`, `IDBuocSau`, `IDNguoiChuyen`, `NgayChuyen`, `HanhDong`, `GhiChu`) VALUES
(1, 8, 1, 2, 1, '2025-09-29 03:32:36', 'GuiDi', NULL),
(2, 9, 1, 2, 1, '2025-09-29 03:58:31', 'GuiDi', NULL),
(3, 10, 1, 2, 1, '2025-09-29 07:28:25', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(4, 10, 2, 3, 6, '2025-09-29 07:34:51', 'PheDuyet', 'ok'),
(5, 10, 3, 4, 1, '2025-09-29 07:36:36', 'PheDuyet', ''),
(6, 10, 4, 5, 1, '2025-09-29 07:37:33', 'PheDuyet', ''),
(7, 10, 5, 5, 1, '2025-09-29 07:38:31', 'PheDuyet', ''),
(8, 11, 1, 2, 1, '2025-10-04 08:18:10', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(9, 11, 2, 3, 6, '2025-10-04 08:22:13', 'PheDuyet', 'Đồng ý'),
(10, 11, 3, 4, 6, '2025-10-04 08:22:56', 'PheDuyet', ''),
(11, 11, 4, 5, 6, '2025-10-04 08:25:32', 'PheDuyet', ''),
(12, 11, 5, 5, 6, '2025-10-04 08:26:00', 'PheDuyet', ''),
(13, 11, 5, NULL, 1, '2025-10-04 08:32:41', '', ''),
(14, 11, 5, NULL, 1, '2025-10-04 08:39:21', '', ''),
(15, 12, 1, 2, 1, '2025-10-18 14:51:46', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(16, 13, 1, 2, 1, '2025-10-26 03:23:04', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(17, 14, 1, 2, 1, '2025-10-28 13:44:49', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(18, 14, 2, 3, 2, '2025-10-28 13:51:31', 'PheDuyet', ''),
(19, 14, 3, 4, 2, '2025-10-28 13:52:51', 'PheDuyet', ''),
(20, 14, 4, 5, 6, '2025-10-28 13:55:24', 'PheDuyet', ''),
(21, 10, 5, NULL, 6, '2025-10-28 13:56:13', '', ''),
(22, 15, 1, 2, 1, '2025-11-28 15:07:37', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(23, 15, 2, 3, 7, '2025-11-28 15:11:59', 'PheDuyet', 'Đồng ý'),
(24, 15, 3, 4, 6, '2025-11-28 15:13:03', 'PheDuyet', ''),
(25, 15, 4, 5, 1, '2025-11-28 15:14:09', 'PheDuyet', ''),
(26, 15, 5, 5, 1, '2025-11-28 15:15:01', 'PheDuyet', ''),
(27, 15, 5, NULL, 1, '2025-11-28 15:16:40', '', ''),
(28, 16, 1, 2, 1, '2025-11-28 15:22:14', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(29, 16, 2, 3, 1, '2025-11-28 15:22:25', 'PheDuyet', ''),
(30, 16, 3, 4, 1, '2025-11-28 15:22:38', 'PheDuyet', ''),
(31, 16, 4, 5, 1, '2025-11-28 15:22:48', 'PheDuyet', ''),
(32, 16, 5, 5, 1, '2025-11-28 15:23:00', 'PheDuyet', ''),
(33, 16, 5, NULL, 1, '2025-11-28 15:23:23', '', ''),
(34, 17, 1, 2, 1, '2025-11-29 04:57:18', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(35, 17, 2, NULL, 1, '2025-11-29 05:00:50', 'TuChoi', ''),
(36, 18, 1, 2, 1, '2025-11-30 15:14:44', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(37, 18, 2, 3, 1, '2025-11-30 15:14:56', 'PheDuyet', ''),
(38, 18, 3, 4, 1, '2025-11-30 15:15:10', 'PheDuyet', ''),
(39, 18, 4, 5, 1, '2025-11-30 15:15:19', 'PheDuyet', ''),
(40, 18, 5, 5, 1, '2025-11-30 15:15:27', 'PheDuyet', ''),
(41, 18, 5, NULL, 1, '2025-11-30 15:27:26', '', ''),
(42, 19, 1, 2, 1, '2025-11-30 15:30:57', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(43, 19, 2, 3, 1, '2025-11-30 15:31:08', 'PheDuyet', ''),
(44, 19, 3, 4, 1, '2025-11-30 15:31:13', 'PheDuyet', ''),
(45, 19, 4, 5, 1, '2025-11-30 15:31:22', 'PheDuyet', ''),
(46, 19, 5, 5, 1, '2025-11-30 15:31:28', 'PheDuyet', ''),
(47, 19, 5, NULL, 1, '2025-11-30 15:32:42', '', ''),
(48, 20, 1, 2, 1, '2025-11-30 23:55:16', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(49, 20, 2, 3, 1, '2025-11-30 23:55:47', 'PheDuyet', ''),
(50, 20, 3, 4, 1, '2025-11-30 23:55:57', 'PheDuyet', ''),
(51, 20, 4, 5, 1, '2025-11-30 23:56:05', 'PheDuyet', ''),
(52, 20, 5, 5, 1, '2025-11-30 23:56:13', 'PheDuyet', ''),
(53, 20, 5, NULL, 1, '2025-11-30 23:56:48', '', ''),
(54, 14, 5, 5, 6, '2025-12-03 13:56:09', 'PheDuyet', ''),
(55, 14, 5, NULL, 6, '2025-12-03 13:56:37', '', ''),
(56, 1, 1, 2, 1, '2025-12-06 08:39:13', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(57, 1, 2, 3, 9, '2025-12-06 08:40:07', 'PheDuyet', ''),
(58, 1, 3, 4, 10, '2025-12-06 08:40:32', 'PheDuyet', ''),
(59, 1, 4, 5, 7, '2025-12-06 08:40:53', 'PheDuyet', ''),
(60, 1, 5, 5, 6, '2025-12-06 08:41:34', 'PheDuyet', ''),
(61, 1, 5, NULL, 6, '2025-12-06 08:42:22', '', ''),
(62, 2, 1, 2, 6, '2025-12-06 08:48:14', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(63, 2, 2, 3, 9, '2025-12-06 08:52:27', 'PheDuyet', ''),
(64, 2, 3, 4, 10, '2025-12-06 08:52:55', 'PheDuyet', ''),
(65, 2, 4, 5, 7, '2025-12-06 08:53:30', 'PheDuyet', ''),
(66, 2, 5, 5, 8, '2025-12-06 08:54:55', 'PheDuyet', ''),
(67, 3, 1, 2, 6, '2025-12-06 09:01:24', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(68, 3, 2, 3, 6, '2025-12-06 09:01:31', 'PheDuyet', ''),
(69, 3, 3, 4, 6, '2025-12-06 09:01:35', 'PheDuyet', ''),
(70, 3, 4, 5, 6, '2025-12-06 09:01:40', 'PheDuyet', ''),
(71, 3, 5, 5, 6, '2025-12-06 09:01:43', 'PheDuyet', ''),
(72, 2, 5, NULL, 1, '2025-12-06 09:10:45', '', ''),
(73, 3, 5, NULL, 6, '2025-12-06 09:11:10', '', ''),
(74, 4, 1, 2, 6, '2025-12-08 08:33:10', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(75, 4, 2, 3, 10, '2025-12-08 08:35:44', 'PheDuyet', ''),
(76, 4, 3, 4, 1, '2025-12-08 08:37:24', 'PheDuyet', ''),
(77, 4, 4, 5, 6, '2025-12-08 08:38:19', 'PheDuyet', ''),
(78, 4, 5, 5, 8, '2025-12-08 08:39:06', 'PheDuyet', ''),
(79, 4, 5, NULL, 6, '2025-12-08 08:40:04', '', ''),
(80, 5, 1, 2, 1, '2025-12-09 02:07:21', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(81, 5, 2, 3, 9, '2025-12-09 02:09:30', 'PheDuyet', ''),
(82, 5, 3, 4, 8, '2025-12-09 02:09:58', 'PheDuyet', ''),
(83, 5, 4, 5, 10, '2025-12-09 02:10:24', 'PheDuyet', ''),
(84, 5, 5, 5, 1, '2025-12-09 02:11:35', 'PheDuyet', ''),
(85, 5, 5, NULL, 1, '2025-12-09 02:12:53', '', ''),
(86, 6, 1, 2, 1, '2025-12-09 07:49:11', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(87, 6, 2, 3, 9, '2025-12-09 07:50:21', 'PheDuyet', ''),
(88, 6, 3, 4, 9, '2025-12-09 07:50:57', 'PheDuyet', ''),
(89, 6, 4, 5, 10, '2025-12-09 07:51:39', 'PheDuyet', ''),
(90, 6, 5, 5, 1, '2025-12-09 07:52:41', 'PheDuyet', ''),
(91, 6, 5, NULL, 1, '2025-12-09 07:54:06', '', ''),
(92, 7, 1, 2, 1, '2025-12-11 14:12:12', 'GuiDi', 'Soạn thảo hoàn thành, gửi đi phê duyệt'),
(93, 7, 2, 3, 10, '2025-12-11 14:13:40', 'PheDuyet', 'Đồng ý'),
(94, 7, 3, 4, 6, '2025-12-11 14:14:16', 'PheDuyet', ''),
(95, 7, 4, 5, 9, '2025-12-11 14:14:53', 'PheDuyet', 'Văn thư bản hành văn bản ngay'),
(96, 7, 5, 5, 1, '2025-12-11 14:15:29', 'PheDuyet', ''),
(97, 7, 5, NULL, 1, '2025-12-11 14:16:28', '', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `loaitailieu`
--

CREATE TABLE `loaitailieu` (
  `ID` int(11) NOT NULL,
  `TenLoai` varchar(255) NOT NULL,
  `IsVanBanChinh` tinyint(1) DEFAULT 0,
  `trangthai` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `loaitailieu`
--

INSERT INTO `loaitailieu` (`ID`, `TenLoai`, `IsVanBanChinh`, `trangthai`) VALUES
(1, 'Văn bản chính', 1, 1),
(2, 'Tài liệu đính kèm', 0, 1),
(3, 'Biểu mẫu', 0, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `loaitrinhky`
--

CREATE TABLE `loaitrinhky` (
  `ID` int(11) NOT NULL,
  `TenLoai` varchar(100) NOT NULL,
  `MoTa` text DEFAULT NULL,
  `MauBieu` text DEFAULT NULL COMMENT 'Template HTML cho loại trình ký này',
  `TrangThai` tinyint(1) DEFAULT 1,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `loaitrinhky`
--

INSERT INTO `loaitrinhky` (`ID`, `TenLoai`, `MoTa`, `MauBieu`, `TrangThai`, `NgayTao`) VALUES
(1, 'Xin nghỉ phép', 'Đơn xin nghỉ phép, nghỉ việc riêng', NULL, 1, '2025-10-05 08:29:37'),
(2, 'Xin mua hàng', 'Đề nghị mua sắm vật tư, thiết bị', NULL, 1, '2025-10-05 08:29:37'),
(3, 'Xin ứng lương', 'Đề nghị ứng lương trước', NULL, 1, '2025-10-05 08:29:37'),
(4, 'Xin thôi việc', 'Đơn xin thôi việc', NULL, 1, '2025-10-05 08:29:37'),
(5, 'Xin công tác', 'Đề nghị đi công tác', NULL, 1, '2025-10-05 08:29:37'),
(6, 'Xin tăng ca', 'Đăng ký làm thêm giờ', NULL, 1, '2025-10-05 08:29:37'),
(7, 'Khác', 'Các trình ký khác', NULL, 1, '2025-10-05 08:29:37');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `loaivanban`
--

CREATE TABLE `loaivanban` (
  `ID` int(11) NOT NULL,
  `TenLoaiVanBan` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `trangthai` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `loaivanban`
--

INSERT INTO `loaivanban` (`ID`, `TenLoaiVanBan`, `trangthai`) VALUES
(1, 'Quyết định', 1),
(2, 'Nghị quyết', 1),
(3, 'Công văn', 1),
(4, 'Thông báo', 1),
(5, 'Báo cáo', 1),
(6, 'Biên bản', 1),
(7, 'Tờ trình', 1),
(8, 'Hợp đồng', 1),
(9, 'Kế hoạch/Chương trình/Đề án', 1),
(10, 'Giấy tờ/Giấy chứng nhận', 1),
(11, 'Phiếu', 1),
(12, 'Thư công tác', 1),
(13, 'Đề cương môn học', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `logkyso`
--

CREATE TABLE `logkyso` (
  `ID` int(11) NOT NULL,
  `IDVanBan` int(11) DEFAULT NULL,
  `IDNguoiKy` int(11) DEFAULT NULL,
  `TrangThai` enum('thanh_cong','that_bai') NOT NULL,
  `LyDo` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NgayThucHien` timestamp NOT NULL DEFAULT current_timestamp(),
  `ThongTinBoSung` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `logkyso`
--

INSERT INTO `logkyso` (`ID`, `IDVanBan`, `IDNguoiKy`, `TrangThai`, `LyDo`, `NgayThucHien`, `ThongTinBoSung`) VALUES
(1, 5, 1, 'thanh_cong', 'Ký số thành công', '2025-09-29 02:02:10', NULL),
(2, 6, 1, 'thanh_cong', 'Ký số thành công', '2025-09-29 02:17:43', NULL),
(3, 7, 1, 'thanh_cong', 'Ký số thành công', '2025-09-29 02:39:05', NULL),
(4, 8, 1, 'thanh_cong', 'Ký số thành công', '2025-10-04 13:48:09', NULL),
(5, 10, 1, 'thanh_cong', 'Ký số thành công', '2025-10-08 14:12:49', NULL),
(6, 11, 1, 'thanh_cong', 'Ký số thành công. File PDF: 1760798866_nghi_quyet_mau_Da_Ky_So.pdf', '2025-10-18 14:47:53', NULL),
(7, 12, 1, 'thanh_cong', 'Ký số thành công. File PDF: 1761657643_Hihi_Da_Ky_So.pdf', '2025-10-28 13:20:51', NULL),
(8, 13, 1, 'thanh_cong', 'Ký số thành công. File PDF: 1763785848_nghi_quyet_mau_Da_Ky_So.pdf', '2025-11-22 04:30:51', NULL),
(9, 14, 1, 'thanh_cong', 'Ký số thành công. File PDF: 1764343481_nghi_quyet_mau_Da_Ky_So.pdf', '2025-11-28 15:24:54', NULL),
(10, 15, 1, 'thanh_cong', 'Ký số thành công. File PDF: 1764344843_nghi_quyet_mau_Da_Ky_So.pdf', '2025-11-28 15:47:25', NULL),
(12, 19, 7, 'thanh_cong', 'Chuyển đổi và thêm thông tin pháp lý thành công. File PDF: 1764496278_test_Ban_Hanh.pdf', '2025-11-30 09:51:26', NULL),
(13, 20, 1, 'thanh_cong', 'Chuyển đổi và thêm thông tin pháp lý thành công. File PDF: 1764497892_VBC_Ban_Hanh.pdf', '2025-11-30 10:18:14', NULL),
(14, 18, 1, 'that_bai', 'Lỗi ký số: Không tìm thấy marker [C01] trong văn bản.', '2025-11-30 15:27:26', NULL),
(15, 21, 1, 'thanh_cong', 'Chuyển đổi và thêm thông tin pháp lý thành công. File PDF: 1764516580_nghi_quyet_mau (1)_Ban_Hanh.pdf', '2025-11-30 15:29:43', NULL),
(16, 20, 1, 'thanh_cong', 'Ký số văn bản dự thảo thành công', '2025-11-30 23:56:48', NULL),
(19, 24, 1, 'thanh_cong', 'Chuyển đổi và thêm thông tin pháp lý thành công. File PDF: 1764590703_BÁO CÁO TIẾN ĐỘ THỰC HIỆN ĐỒ ÁN TỐT NGHIỆP (2)_Ban_Hanh.pdf', '2025-12-01 12:05:12', NULL),
(20, 1, 7, 'that_bai', 'File Word không có marker [C01]. Vui lòng thêm marker vào vị trí cần ký.', '2025-12-06 08:42:22', NULL),
(21, 2, 7, 'thanh_cong', 'Ký số thành công bởi Trần Liễu', '2025-12-06 09:10:45', NULL),
(22, 3, 6, 'thanh_cong', 'Ký số thành công bởi Nguyễn Xinh', '2025-12-06 09:11:10', NULL),
(23, 25, 6, 'thanh_cong', 'Chuyển đổi và thêm thông tin pháp lý thành công. File PDF: 1765015654_nghidinhtruonghoc_Ban_Hanh.pdf', '2025-12-06 10:07:36', NULL),
(24, 4, 6, 'thanh_cong', 'Ký số thành công bởi Nguyễn Xinh', '2025-12-08 08:40:04', NULL),
(25, 5, 10, 'thanh_cong', 'Ký số thành công bởi Lê Thị Đào', '2025-12-09 02:12:53', NULL),
(26, 6, 10, 'thanh_cong', 'Ký số thành công bởi Lê Thị Đào', '2025-12-09 07:54:06', NULL),
(27, 26, 1, 'thanh_cong', 'Chuyển đổi và thêm thông tin pháp lý thành công. File PDF: 1765462134_nghidinhtruonghoc_Ban_Hanh.pdf', '2025-12-11 14:09:04', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `log_menu`
--

CREATE TABLE `log_menu` (
  `ID` int(11) NOT NULL,
  `IDNguoiThucHien` int(11) DEFAULT NULL,
  `HanhDong` varchar(50) DEFAULT NULL COMMENT 'THEM, XOA, CAP_NHAT',
  `KeyMenu` varchar(100) DEFAULT NULL,
  `ChiTiet` text DEFAULT NULL,
  `NgayThucHien` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `log_phanquyen`
--

CREATE TABLE `log_phanquyen` (
  `ID` int(11) NOT NULL,
  `IDNguoiThucHien` int(11) NOT NULL,
  `HanhDong` varchar(50) NOT NULL COMMENT 'THEM, XOA, CAP_NHAT',
  `IDNhom` int(11) DEFAULT NULL,
  `MenuKey` varchar(100) DEFAULT NULL,
  `ChiTiet` text DEFAULT NULL,
  `NgayThucHien` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `luongpheduyet`
--

CREATE TABLE `luongpheduyet` (
  `ID` int(11) NOT NULL,
  `TenBuoc` varchar(100) NOT NULL,
  `MoTa` text DEFAULT NULL,
  `ThuTu` int(11) DEFAULT 0,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `luongpheduyet`
--

INSERT INTO `luongpheduyet` (`ID`, `TenBuoc`, `MoTa`, `ThuTu`, `NgayTao`) VALUES
(1, 'SoanThao', 'Bước soạn thảo văn bản dự thảo', 1, '2025-09-29 03:09:28'),
(2, 'XemXet', 'Bước xem xét văn bản', 2, '2025-09-29 03:09:28'),
(3, 'KiemSoat', 'Bước kiểm soát văn bản', 3, '2025-09-29 03:09:28'),
(4, 'PheDuyet', 'Bước phê duyệt cuối cùng', 4, '2025-09-29 03:09:28'),
(5, 'VanThuPhatHanh', 'Bước văn thư phát hành và ban hành', 5, '2025-09-29 03:09:28');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `menu`
--

CREATE TABLE `menu` (
  `ID` int(11) NOT NULL,
  `KeyMenu` varchar(100) NOT NULL COMMENT 'Key để phân quyền',
  `TenMenu` varchar(255) NOT NULL COMMENT 'Tên hiển thị',
  `Icon` varchar(100) DEFAULT NULL COMMENT 'Icon Material Design (vd: mdi-home)',
  `URL` varchar(255) DEFAULT NULL COMMENT 'Đường dẫn file PHP',
  `MoTa` text DEFAULT NULL COMMENT 'Mô tả chức năng',
  `ParentKey` varchar(100) DEFAULT NULL COMMENT 'Key của menu cha (nếu là submenu)',
  `ThuTu` int(11) DEFAULT 999 COMMENT 'Thứ tự hiển thị',
  `TrangThai` tinyint(4) DEFAULT 1 COMMENT '0: Ẩn, 1: Hiện',
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `NgayCapNhat` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `menu`
--

INSERT INTO `menu` (`ID`, `KeyMenu`, `TenMenu`, `Icon`, `URL`, `MoTa`, `ParentKey`, `ThuTu`, `TrangThai`, `NgayTao`, `NgayCapNhat`) VALUES
(1, 'dashboard', 'Tổng quan', 'mdi-home', 'index.php', NULL, NULL, 1, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(2, 'danhmuc', 'Danh mục', 'mdi-menu', NULL, NULL, NULL, 2, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(3, 'nguoidung_nhom', 'Người dùng và nhóm', 'mdi-account-multiple', NULL, NULL, NULL, 3, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(4, 'vanban', 'Văn bản', 'mdi-file-document', '', NULL, NULL, 4, 1, '2025-10-26 08:21:53', '2025-12-06 09:29:30'),
(5, 'chukyso', 'Quản lý hình chữ ký', 'mdi-draw', '', NULL, NULL, 5, 1, '2025-10-26 08:21:53', '2025-12-11 13:57:50'),
(6, 'lichhop', 'Lịch họp', 'mdi-calendar', NULL, NULL, NULL, 6, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(7, 'phongban', 'Phòng ban', NULL, 'phongban.php', NULL, 'danhmuc', 21, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(8, 'chucvu', 'Chức vụ', NULL, 'chucvu.php', NULL, 'danhmuc', 22, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(9, 'loaivanban', 'Loại văn bản', NULL, 'loaivanban.php', NULL, 'danhmuc', 23, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(10, 'nguoidung', 'Người dùng', NULL, 'nguoidung.php', NULL, 'nguoidung_nhom', 31, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(11, 'nhom', 'Nhóm', NULL, 'nhom.php', NULL, 'nguoidung_nhom', 32, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(12, 'upload_vanban', 'Upload trực tiếp', NULL, 'upload_vanban.php', NULL, 'vanban', 41, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(13, 'trinhpheduyet', 'Trình phê duyệt văn bản', NULL, 'upload_vanban_duthao.php', NULL, 'vanban', 42, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(14, 'vanban_cho_banhanh', 'Văn bản chờ ban hành', NULL, 'danh_sach_vanban_cho_ban_hanh.php', NULL, 'vanban', 43, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(15, 'vanban_chinhthuc', 'Văn bản chính thức', NULL, 'danh_sach_vanban_chinhthuc.php', NULL, 'vanban', 44, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(16, 'vanban_duthao', 'Văn bản cần tôi xử lý', '', 'danh_sach_vanban_duthao.php', NULL, 'vanban', 45, 1, '2025-10-26 08:21:53', '2025-11-22 03:51:44'),
(17, 'quanly_chuky', 'Quản lý chữ ký', NULL, 'quanly_chuky.php', NULL, 'chukyso', 51, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(18, 'diadiemhop', 'Quản lý địa điểm', NULL, 'quanly_diadiemhop.php', NULL, 'lichhop', 61, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(19, 'phonghop', 'Quản lý phòng họp', '', 'quanly_phonghop.php', NULL, 'lichhop', 60, 1, '2025-10-26 08:21:53', '2025-12-01 13:16:46'),
(20, 'dangky_lichhop', 'Đăng ký lịch họp', NULL, 'dangky_lichhop.php', NULL, 'lichhop', 63, 1, '2025-10-26 08:21:53', '2025-10-26 08:21:53'),
(21, 'xem_lichhop', 'Xem lịch họp', '', 'xem_lichhop.php', NULL, 'lichhop', 64, 1, '2025-10-26 08:21:53', '2025-12-01 13:16:20'),
(23, 'admin_menu', 'Quản trị hệ thống', 'mdi-shield-account', NULL, NULL, NULL, 99, 1, '2025-10-26 08:21:58', '2025-10-26 08:21:58'),
(24, 'phanquyen_menu', 'Phân quyền menu', NULL, 'phanquyen_menu.php', NULL, 'admin_menu', 991, 1, '2025-10-26 08:21:58', '2025-10-26 08:21:58'),
(25, 'log_hoatdong', 'Nhật ký hoạt động', '', '#', NULL, 'admin_menu', 992, 1, '2025-10-26 08:21:58', '2025-11-22 06:51:24'),
(33, 'trinh_ky_dpm10101', 'Trình ký', '', '', NULL, NULL, 1000, 1, '2025-11-01 13:04:37', '2025-12-08 23:56:35'),
(34, 'newtrinhky1', 'Tạo phiếu trình ký', '', 'tao_trinh_ky.php', NULL, 'trinh_ky_dpm10101', 999, 1, '2025-11-01 13:05:17', '2025-11-01 13:05:17'),
(35, 'baocaochung', 'Báo cáo', '', '', NULL, NULL, 10001, 1, '2025-11-01 13:11:50', '2025-11-01 13:12:15'),
(36, 'baocaovanbanbanhanh', 'Báo cáo văn bản ban hành', '', 'baocao_vanban.php', NULL, 'baocaochung', 999, 1, '2025-11-01 13:13:29', '2025-11-01 13:13:29'),
(37, 'viec_can_xu_ly', 'Việc đến tôi', '', 'danh_sach_trinh_ky.php', NULL, 'trinh_ky_dpm10101', 999, 1, '2025-11-22 03:52:57', '2025-11-22 03:52:57'),
(38, 'giao_viec', 'Giao Việc', '', '', NULL, NULL, 10, 1, '2025-11-28 13:56:09', '2025-11-28 13:56:09'),
(39, 'congviec', 'Giao việc xử lý', '', 'congviec.php', NULL, 'giao_viec', 1, 1, '2025-11-28 13:57:04', '2025-11-28 13:57:04'),
(40, 'viec_can_xu_ly123', 'Việc đến tôi', '', 'viec_can_xu_ly.php', NULL, 'giao_viec', 999, 1, '2025-11-29 02:54:49', '2025-11-29 02:54:49'),
(41, 'baocao_hieusuat', 'Báo cáo tỉ lệ soạn thảo văn bản', '', 'baocao_hieusuat.php', NULL, 'baocaochung', 999, 1, '2025-11-30 16:07:12', '2025-11-30 16:07:12'),
(42, 'bao_cao_cong_viec', 'Báo cáo hoàn thành công việc', '', 'bao_cao_cong_viec.php', NULL, 'baocaochung', 999, 1, '2025-12-06 10:43:24', '2025-12-06 10:43:24');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nguoidung`
--

CREATE TABLE `nguoidung` (
  `ID` int(11) NOT NULL,
  `TenDangNhap` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `MatKhau` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `VaiTro` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `TrangThai` tinyint(4) DEFAULT 1,
  `ChoPhepDCMS` tinyint(1) DEFAULT 0 COMMENT '1: Cho phép truy cập DCMS (soạn thảo văn bản)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nguoidung`
--

INSERT INTO `nguoidung` (`ID`, `TenDangNhap`, `MatKhau`, `VaiTro`, `TrangThai`, `ChoPhepDCMS`) VALUES
(1, 'tnmtadmin', 'tnmtadmin', 'admin', 1, 1),
(6, 'tnmtadmin2', 'tnmtadmin2', 'admin', 1, 1),
(7, 'nvien3', 'nvien3', 'nhanvien', 1, 0),
(8, 'tnmt.nvien1', 'tnmt.nvien1', 'nhanvien', 1, 0),
(9, 'tnmt.nvien2', 'tnmt.nvien2', 'nhanvien', 1, 0),
(10, 'tnmt.nvien3', 'tnmt.nvien3', 'nhanvien', 1, 0),
(11, 'tnmt.tphong1', 'tnmt.tphong1', 'nhanvien', 1, 0),
(12, 'tnmt.tphong2', 'tnmt.tphong2', 'nhanvien', 1, 0),
(13, 'tnmt.tphong3', 'tnmt.tphong3', 'nhanvien', 1, 0),
(14, 'tnmt.gv1', 'tnmt.gv1', 'nhanvien', 1, 0),
(15, 'tnmt.gv2', 'tnmt.gv2', 'nhanvien', 1, 0),
(16, 'tnmt.gv3', 'tnmt.gv3', 'nhanvien', 1, 0),
(17, 'tnmt.vthu1', 'tnmt.vthu1', 'nhanvien', 1, 0),
(18, 'tnmt.vthu2', 'tnmt.vthu2', 'nhanvien', 1, 0),
(19, 'tnmt.vthu3', 'tnmt.vthu3', 'nhanvien', 1, 0),
(20, 'tnmt.nvien4', 'tnmt.nvien4', 'nhanvien', 1, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhom`
--

CREATE TABLE `nhom` (
  `ID` int(11) NOT NULL,
  `TenNhom` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `trangthai` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nhom`
--

INSERT INTO `nhom` (`ID`, `TenNhom`, `trangthai`) VALUES
(1, 'Văn Thư Bộ Phận', 1),
(3, 'Văn Thư Nội Bộ', 1),
(4, 'Quyền Admin', 1),
(5, 'Giảng viên', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhomnguoidung`
--

CREATE TABLE `nhomnguoidung` (
  `IDNhom` int(11) NOT NULL,
  `IDNguoiDung` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nhomnguoidung`
--

INSERT INTO `nhomnguoidung` (`IDNhom`, `IDNguoiDung`) VALUES
(1, 1),
(1, 2),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(3, 1),
(3, 6),
(3, 7),
(3, 8),
(3, 9),
(3, 10),
(3, 20),
(4, 1),
(4, 6),
(5, 20);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phanquyenmenu`
--

CREATE TABLE `phanquyenmenu` (
  `ID` int(11) NOT NULL,
  `IDNhom` int(11) NOT NULL,
  `MenuKey` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phanquyen_nhom`
--

CREATE TABLE `phanquyen_nhom` (
  `ID` int(11) NOT NULL,
  `IDNhom` int(11) NOT NULL,
  `MenuKey` varchar(100) NOT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `NgayCapNhat` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `phanquyen_nhom`
--

INSERT INTO `phanquyen_nhom` (`ID`, `IDNhom`, `MenuKey`, `NgayTao`, `NgayCapNhat`) VALUES
(796, 1, 'admin_menu', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(797, 1, 'chucvu', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(798, 4, 'chucvu', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(799, 1, 'chukyso', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(800, 3, 'chukyso', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(801, 4, 'chukyso', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(802, 1, 'dangky_lichhop', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(803, 4, 'dangky_lichhop', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(804, 1, 'danhmuc', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(805, 4, 'danhmuc', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(806, 1, 'dashboard', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(807, 3, 'dashboard', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(808, 4, 'dashboard', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(809, 1, 'diadiemhop', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(810, 4, 'diadiemhop', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(811, 1, 'giao_viec', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(812, 3, 'giao_viec', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(813, 4, 'giao_viec', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(814, 1, 'loaivanban', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(815, 4, 'loaivanban', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(816, 1, 'log_hoatdong', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(817, 1, 'newtrinhky1', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(818, 1, 'nguoidung', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(819, 4, 'nguoidung', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(820, 1, 'nguoidung_nhom', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(821, 4, 'nguoidung_nhom', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(822, 1, 'nhom', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(823, 4, 'nhom', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(824, 1, 'phanquyen_menu', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(825, 1, 'phongban', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(826, 4, 'phongban', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(827, 1, 'phonghop', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(828, 4, 'phonghop', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(829, 1, 'quanly_chuky', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(830, 4, 'quanly_chuky', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(831, 1, 'trinh_ky_dpm10101', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(832, 1, 'trinhpheduyet', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(833, 4, 'trinhpheduyet', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(834, 1, 'upload_vanban', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(835, 4, 'upload_vanban', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(836, 1, 'vanban', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(837, 4, 'vanban', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(838, 1, 'vanban_chinhthuc', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(839, 3, 'vanban_chinhthuc', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(840, 4, 'vanban_chinhthuc', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(841, 1, 'vanban_cho_banhanh', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(842, 4, 'vanban_cho_banhanh', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(843, 1, 'vanban_duthao', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(844, 3, 'vanban_duthao', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(845, 4, 'vanban_duthao', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(846, 1, 'viec_can_xu_ly', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(847, 1, 'viec_can_xu_ly123', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(848, 3, 'viec_can_xu_ly123', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(849, 4, 'viec_can_xu_ly123', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(850, 1, 'xem_lichhop', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(851, 3, 'xem_lichhop', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(852, 4, 'xem_lichhop', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(853, 3, 'lichhop', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(854, 4, 'lichhop', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(855, 4, 'baocaochung', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(856, 5, 'baocaochung', '2025-12-11 14:30:15', '2025-12-11 14:30:15'),
(857, 5, 'bao_cao_cong_viec', '2025-12-11 14:30:15', '2025-12-11 14:30:15');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phieupheduyet`
--

CREATE TABLE `phieupheduyet` (
  `ID` int(11) NOT NULL,
  `IDVanBanDuThao` int(11) NOT NULL,
  `IDBuoc` int(11) NOT NULL,
  `IDNguoiPheDuyet` int(11) NOT NULL,
  `TrangThaiBuoc` enum('ChoPheDuyet','DaPheDuyet','TuChoi','KhongCanXuLy') DEFAULT 'KhongCanXuLy',
  `NgayPheDuyet` timestamp NULL DEFAULT NULL,
  `GhiChu` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `phieupheduyet`
--

INSERT INTO `phieupheduyet` (`ID`, `IDVanBanDuThao`, `IDBuoc`, `IDNguoiPheDuyet`, `TrangThaiBuoc`, `NgayPheDuyet`, `GhiChu`) VALUES
(1, 8, 1, 1, 'ChoPheDuyet', NULL, NULL),
(2, 8, 2, 1, 'ChoPheDuyet', NULL, NULL),
(3, 8, 3, 1, 'ChoPheDuyet', NULL, NULL),
(4, 8, 4, 1, 'ChoPheDuyet', NULL, NULL),
(5, 8, 5, 1, 'ChoPheDuyet', NULL, NULL),
(6, 9, 1, 1, 'ChoPheDuyet', NULL, NULL),
(7, 9, 2, 6, 'ChoPheDuyet', NULL, NULL),
(8, 9, 3, 1, 'ChoPheDuyet', NULL, NULL),
(9, 9, 4, 1, 'ChoPheDuyet', NULL, NULL),
(10, 9, 5, 1, 'ChoPheDuyet', NULL, NULL),
(11, 10, 1, 1, 'DaPheDuyet', NULL, NULL),
(12, 10, 2, 6, 'DaPheDuyet', '2025-09-29 07:34:51', 'ok'),
(13, 10, 3, 1, 'DaPheDuyet', '2025-09-29 07:36:36', ''),
(14, 10, 4, 1, 'DaPheDuyet', '2025-09-29 07:37:33', ''),
(15, 10, 5, 1, 'DaPheDuyet', '2025-09-29 07:38:31', ''),
(16, 11, 1, 1, 'DaPheDuyet', NULL, NULL),
(17, 11, 2, 6, 'DaPheDuyet', '2025-10-04 08:22:13', 'Đồng ý'),
(18, 11, 3, 6, 'DaPheDuyet', '2025-10-04 08:22:56', ''),
(19, 11, 4, 6, 'DaPheDuyet', '2025-10-04 08:25:32', ''),
(20, 11, 5, 6, 'DaPheDuyet', '2025-10-04 08:26:00', ''),
(21, 12, 1, 1, 'DaPheDuyet', NULL, NULL),
(22, 12, 2, 1, 'ChoPheDuyet', NULL, NULL),
(23, 12, 3, 1, 'KhongCanXuLy', NULL, NULL),
(24, 12, 4, 1, 'KhongCanXuLy', NULL, NULL),
(25, 12, 5, 1, 'KhongCanXuLy', NULL, NULL),
(26, 13, 1, 1, 'DaPheDuyet', NULL, NULL),
(27, 13, 2, 1, 'ChoPheDuyet', NULL, NULL),
(28, 13, 3, 1, 'KhongCanXuLy', NULL, NULL),
(29, 13, 4, 1, 'KhongCanXuLy', NULL, NULL),
(30, 13, 5, 1, 'KhongCanXuLy', NULL, NULL),
(31, 14, 1, 1, 'DaPheDuyet', NULL, NULL),
(32, 14, 2, 2, 'DaPheDuyet', '2025-10-28 13:51:31', ''),
(33, 14, 3, 2, 'DaPheDuyet', '2025-10-28 13:52:51', ''),
(34, 14, 4, 6, 'DaPheDuyet', '2025-10-28 13:55:24', ''),
(35, 14, 5, 6, 'DaPheDuyet', '2025-12-03 13:56:09', ''),
(36, 15, 1, 1, 'DaPheDuyet', NULL, NULL),
(37, 15, 2, 7, 'DaPheDuyet', '2025-11-28 15:11:59', 'Đồng ý'),
(38, 15, 3, 6, 'DaPheDuyet', '2025-11-28 15:13:03', ''),
(39, 15, 4, 1, 'DaPheDuyet', '2025-11-28 15:14:09', ''),
(40, 15, 5, 1, 'DaPheDuyet', '2025-11-28 15:15:01', ''),
(41, 16, 1, 1, 'DaPheDuyet', NULL, NULL),
(42, 16, 2, 1, 'DaPheDuyet', '2025-11-28 15:22:25', ''),
(43, 16, 3, 1, 'DaPheDuyet', '2025-11-28 15:22:38', ''),
(44, 16, 4, 1, 'DaPheDuyet', '2025-11-28 15:22:48', ''),
(45, 16, 5, 1, 'DaPheDuyet', '2025-11-28 15:23:00', ''),
(46, 17, 1, 1, 'DaPheDuyet', NULL, NULL),
(47, 17, 2, 1, 'TuChoi', '2025-11-29 05:00:50', ''),
(48, 17, 3, 1, 'KhongCanXuLy', NULL, NULL),
(49, 17, 4, 1, 'KhongCanXuLy', NULL, NULL),
(50, 17, 5, 1, 'KhongCanXuLy', NULL, NULL),
(51, 18, 1, 1, 'DaPheDuyet', NULL, NULL),
(52, 18, 2, 1, 'DaPheDuyet', '2025-11-30 15:14:56', ''),
(53, 18, 3, 1, 'DaPheDuyet', '2025-11-30 15:15:10', ''),
(54, 18, 4, 1, 'DaPheDuyet', '2025-11-30 15:15:19', ''),
(55, 18, 5, 1, 'DaPheDuyet', '2025-11-30 15:15:27', ''),
(56, 19, 1, 1, 'DaPheDuyet', NULL, NULL),
(57, 19, 2, 1, 'DaPheDuyet', '2025-11-30 15:31:08', ''),
(58, 19, 3, 1, 'DaPheDuyet', '2025-11-30 15:31:13', ''),
(59, 19, 4, 1, 'DaPheDuyet', '2025-11-30 15:31:22', ''),
(60, 19, 5, 1, 'DaPheDuyet', '2025-11-30 15:31:28', ''),
(61, 20, 1, 1, 'DaPheDuyet', NULL, NULL),
(62, 20, 2, 1, 'DaPheDuyet', '2025-11-30 23:55:47', ''),
(63, 20, 3, 1, 'DaPheDuyet', '2025-11-30 23:55:57', ''),
(64, 20, 4, 1, 'DaPheDuyet', '2025-11-30 23:56:05', ''),
(65, 20, 5, 1, 'DaPheDuyet', '2025-11-30 23:56:13', ''),
(66, 1, 1, 1, 'DaPheDuyet', NULL, NULL),
(67, 1, 2, 9, 'DaPheDuyet', '2025-12-06 08:40:07', ''),
(68, 1, 3, 10, 'DaPheDuyet', '2025-12-06 08:40:32', ''),
(69, 1, 4, 7, 'DaPheDuyet', '2025-12-06 08:40:53', ''),
(70, 1, 5, 6, 'DaPheDuyet', '2025-12-06 08:41:34', ''),
(71, 2, 1, 6, 'DaPheDuyet', NULL, NULL),
(72, 2, 2, 9, 'DaPheDuyet', '2025-12-06 08:52:27', ''),
(73, 2, 3, 10, 'DaPheDuyet', '2025-12-06 08:52:55', ''),
(74, 2, 4, 7, 'DaPheDuyet', '2025-12-06 08:53:30', ''),
(75, 2, 5, 8, 'DaPheDuyet', '2025-12-06 08:54:55', ''),
(76, 3, 1, 6, 'DaPheDuyet', NULL, NULL),
(77, 3, 2, 6, 'DaPheDuyet', '2025-12-06 09:01:31', ''),
(78, 3, 3, 6, 'DaPheDuyet', '2025-12-06 09:01:35', ''),
(79, 3, 4, 6, 'DaPheDuyet', '2025-12-06 09:01:40', ''),
(80, 3, 5, 6, 'DaPheDuyet', '2025-12-06 09:01:43', ''),
(81, 4, 1, 6, 'DaPheDuyet', NULL, NULL),
(82, 4, 2, 10, 'DaPheDuyet', '2025-12-08 08:35:44', ''),
(83, 4, 3, 1, 'DaPheDuyet', '2025-12-08 08:37:24', ''),
(84, 4, 4, 6, 'DaPheDuyet', '2025-12-08 08:38:19', ''),
(85, 4, 5, 8, 'DaPheDuyet', '2025-12-08 08:39:06', ''),
(86, 5, 1, 1, 'DaPheDuyet', NULL, NULL),
(87, 5, 2, 9, 'DaPheDuyet', '2025-12-09 02:09:30', ''),
(88, 5, 3, 8, 'DaPheDuyet', '2025-12-09 02:09:58', ''),
(89, 5, 4, 10, 'DaPheDuyet', '2025-12-09 02:10:24', ''),
(90, 5, 5, 1, 'DaPheDuyet', '2025-12-09 02:11:35', ''),
(91, 6, 1, 1, 'DaPheDuyet', NULL, NULL),
(92, 6, 2, 9, 'DaPheDuyet', '2025-12-09 07:50:21', ''),
(93, 6, 3, 9, 'DaPheDuyet', '2025-12-09 07:50:57', ''),
(94, 6, 4, 10, 'DaPheDuyet', '2025-12-09 07:51:39', ''),
(95, 6, 5, 1, 'DaPheDuyet', '2025-12-09 07:52:41', ''),
(96, 7, 1, 1, 'DaPheDuyet', NULL, NULL),
(97, 7, 2, 10, 'DaPheDuyet', '2025-12-11 14:13:40', 'Đồng ý'),
(98, 7, 3, 6, 'DaPheDuyet', '2025-12-11 14:14:16', ''),
(99, 7, 4, 9, 'DaPheDuyet', '2025-12-11 14:14:53', 'Văn thư bản hành văn bản ngay'),
(100, 7, 5, 1, 'DaPheDuyet', '2025-12-11 14:15:29', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phongban`
--

CREATE TABLE `phongban` (
  `ID` int(11) NOT NULL,
  `TenPhongBan` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `trangthai` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `phongban`
--

INSERT INTO `phongban` (`ID`, `TenPhongBan`, `trangthai`) VALUES
(1, 'Khoa hệ thống thông tin viễn thám', 1),
(4, 'Phòng tổ chức - hành chính', 1),
(5, 'Phòng quản trị cơ sở vật chất', 1),
(6, 'Phòng kế hoạch - tài chính', 1),
(7, 'Phòng đào tạo', 1),
(8, 'Phòng công tác sinh viên', 1),
(9, 'Phòng Khảo thí và Đảm bảo chất lượng', 1),
(10, 'Phòng Thanh tra - Pháp chế', 1),
(11, 'Khoa Môi trường', 1),
(12, 'Khoa Quản lý đất đai', 1),
(13, 'Khoa Trắc địa, Bản đồ và Công trình', 1),
(14, 'Khoa Kinh tế', 1),
(15, 'Khoa Khí tượng, Thủy văn và Tài nguyên nước', 1),
(17, 'Phòng kế hoạch 1', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phonghop`
--

CREATE TABLE `phonghop` (
  `ID` int(11) NOT NULL,
  `TenPhong` varchar(255) NOT NULL,
  `SucChua` int(11) NOT NULL,
  `ThietBi` text DEFAULT NULL,
  `ID_DiaDiem` int(11) NOT NULL,
  `TrangThai` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `phonghop`
--

INSERT INTO `phonghop` (`ID`, `TenPhong`, `SucChua`, `ThietBi`, `ID_DiaDiem`, `TrangThai`) VALUES
(1, 'Phòng họp lầu 3', 10, 'Máy chiếu', 1, 1),
(3, 'Phòng họp lầu 4', 50, '', 1, 1),
(4, 'Phòng họp số 5', 15, 'máy chiếu,  micro, loa', 2, 1),
(5, 'Quán cafe chill', 10, 'Máy chiếu, loa', 3, 1),
(6, 'Phòng họp mới', 20, 'Bảng đen, máy chiếu', 4, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `portaladmin`
--

CREATE TABLE `portaladmin` (
  `ID` int(11) NOT NULL,
  `IDNguoiDung` int(11) NOT NULL,
  `NgayThemQuyen` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `portaladmin`
--

INSERT INTO `portaladmin` (`ID`, `IDNguoiDung`, `NgayThemQuyen`) VALUES
(1, 1, '2025-10-05 02:06:34'),
(2, 6, '2025-12-06 10:17:19');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tailieu`
--

CREATE TABLE `tailieu` (
  `ID` int(11) NOT NULL,
  `IDVanBan` int(11) NOT NULL,
  `TenFileOriginal` varchar(255) NOT NULL,
  `DuongDan` varchar(500) NOT NULL,
  `IDLoaiTaiLieu` int(11) NOT NULL,
  `IsMain` tinyint(1) DEFAULT 0,
  `UploadedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tailieu`
--

INSERT INTO `tailieu` (`ID`, `IDVanBan`, `TenFileOriginal`, `DuongDan`, `IDLoaiTaiLieu`, `IsMain`, `UploadedAt`) VALUES
(1, 3, 'AI_Trong_Cuoc_Song - Copy (3).docx', 'uploads/vanban/2025/09/1759068564_c7895dc1557d_AI_Trong_Cuoc_Song_-_Copy__3_.docx', 1, 1, '2025-09-28 21:09:24'),
(2, 3, '2a1d1327-8177-4ac8-8991-3a9293e7f015 (1).pdf', 'uploads/vanban/2025/09/1759068564_9a2b36f9cf16_2a1d1327-8177-4ac8-8991-3a9293e7f015__1_.pdf', 2, 0, '2025-09-28 21:09:24'),
(3, 4, 'Xây dựng hệ thống Web eOffice hỗ trợ quản lý văn bản và công việc.docx', 'uploads/vanban/2025/09/1759111265_50bc6831500a_X__y_d___ng_h____th___ng_Web_eOffice_h____tr____qu___n_l___v__n_b___n_v___c__ng_vi___c.docx', 1, 1, '2025-09-29 09:01:05'),
(4, 5, 'Xây dựng hệ thống Web eOffice hỗ trợ quản lý văn bản và công việc.docx', 'uploads/vanban/2025/09/1759111330_a1c5b518eb05_X__y_d___ng_h____th___ng_Web_eOffice_h____tr____qu___n_l___v__n_b___n_v___c__ng_vi___c.docx', 1, 1, '2025-09-29 09:02:10'),
(5, 6, 'VBKYSO.docx', 'uploads/vanban/2025/09/1759112263_08efb3a8676a_VBKYSO.docx', 1, 1, '2025-09-29 09:17:43'),
(7, 7, 'VBKYSO.docx', 'uploads/vanban/2025/09/1759113545_1691c6576076_VBKYSO.docx', 1, 1, '2025-09-29 09:39:05'),
(8, 7, 'HOADON.pdf', 'uploads/vanban/2025/09/1759113545_83e945b6dc8d_HOADON.pdf', 2, 0, '2025-09-29 09:39:05'),
(9, 8, 'nghi_quyet_mau.docx', 'uploads/vanban/2025/10/1759585685_c6bc8039971d_nghi_quyet_mau.docx', 1, 1, '2025-10-04 20:48:09'),
(10, 8, 'AI_Trong_Cuoc_Song - Copy (3).docx', 'uploads/vanban/2025/10/1759585689_dd25a6418513_AI_Trong_Cuoc_Song_-_Copy__3_.docx', 3, 0, '2025-10-04 20:48:09'),
(11, 9, 'nghi_quyet_mau.docx', 'uploads/vanban/2025/10/1759932710_c5191192d2af_nghi_quyet_mau.docx', 1, 1, '2025-10-08 21:11:50'),
(12, 9, 'AI_Trong_Cuoc_Song - Copy (4).docx', 'uploads/vanban/2025/10/1759932710_4250af9cf3c5_AI_Trong_Cuoc_Song_-_Copy__4_.docx', 2, 0, '2025-10-08 21:11:50'),
(13, 10, 'nghi_quyet_mau.docx', 'uploads/vanban/2025/10/1759932765_6e02daac5b66_nghi_quyet_mau.docx', 1, 1, '2025-10-08 21:12:49'),
(14, 10, 'AI_Trong_Cuoc_Song - Copy (4).docx', 'uploads/vanban/2025/10/1759932769_7b2fd248270a_AI_Trong_Cuoc_Song_-_Copy__4_.docx', 2, 0, '2025-10-08 21:12:49'),
(15, 11, 'nghi_quyet_mau.docx', 'uploads/vanban/2025/10/1760798863_390ca6e889e4_nghi_quyet_mau.docx', 1, 1, '2025-10-18 21:47:53'),
(16, 11, '1c6ca071-b820-4390-83ee-eaf7e2cc4d3d.pdf', 'uploads/vanban/2025/10/1760798873_13db0ab4635c_1c6ca071-b820-4390-83ee-eaf7e2cc4d3d.pdf', 2, 0, '2025-10-18 21:47:53'),
(17, 12, 'Hihi.docx', 'uploads/vanban/2025/10/1761657640_087ab95be7ca_Hihi.docx', 1, 1, '2025-10-28 20:20:51'),
(18, 13, 'nghi_quyet_mau.docx', 'uploads/vanban/2025/11/1763785848_26d98049c369_nghi_quyet_mau.docx', 1, 1, '2025-11-22 11:30:51'),
(19, 14, 'nghi_quyet_mau.docx', 'uploads/vanban/2025/11/1764343477_ef1ddd1b0ee7_nghi_quyet_mau.docx', 1, 1, '2025-11-28 22:24:54'),
(20, 15, 'nghi_quyet_mau.docx', 'uploads/vanban/2025/11/1764344843_6dbb751e6f50_nghi_quyet_mau.docx', 1, 1, '2025-11-28 22:47:25'),
(21, 16, 'test.docx', 'uploads/vanban/2025/11/1764495390_3bd94e2694c5_test.docx', 1, 1, '2025-11-30 16:36:30'),
(22, 18, 'test.docx', 'uploads/vanban/2025/11/1764495654_87b83c435e92_test.docx', 1, 1, '2025-11-30 16:40:54'),
(23, 19, 'test.docx', 'uploads/vanban/2025/11/1764496278_d73943e9ac40_test.docx', 1, 1, '2025-11-30 16:51:26'),
(24, 20, 'VBC.docx', 'uploads/vanban/2025/11/1764497892_8ca4cb9f6fab_VBC.docx', 1, 1, '2025-11-30 17:18:14'),
(25, 21, 'nghi_quyet_mau (1).docx', 'uploads/vanban/2025/11/1764516580_c58a2721f3a2_nghi_quyet_mau__1_.docx', 1, 1, '2025-11-30 22:29:43'),
(26, 24, 'BÁO CÁO TIẾN ĐỘ THỰC HIỆN ĐỒ ÁN TỐT NGHIỆP (2).docx', 'uploads/vanban/2025/12/1764590703_3685446b8367_B__O_C__O_TI___N_______TH___C_HI___N_________N_T___T_NGHI___P__2_.docx', 1, 1, '2025-12-01 19:05:12'),
(27, 25, 'nghidinhtruonghoc.docx', 'uploads/vanban/2025/12/1765015654_dc21ea0c59e9_nghidinhtruonghoc.docx', 1, 1, '2025-12-06 17:07:36'),
(28, 26, 'nghidinhtruonghoc.docx', 'uploads/vanban/2025/12/1765462134_01ac3138df16_nghidinhtruonghoc.docx', 1, 1, '2025-12-11 21:09:04');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tailieuvanbanchinhthuc`
--

CREATE TABLE `tailieuvanbanchinhthuc` (
  `ID` int(11) NOT NULL,
  `IDVanBanChinhThuc` int(11) NOT NULL,
  `TenFileOriginal` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `TenFileDaKy` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `DuongDanGoc` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `DuongDanDaKy` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `IDLoaiTaiLieu` int(11) DEFAULT NULL,
  `IsMain` tinyint(4) DEFAULT 0,
  `DaKySo` tinyint(4) DEFAULT 0,
  `NgayKySo` timestamp NULL DEFAULT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tailieuvanbanchinhthuc`
--

INSERT INTO `tailieuvanbanchinhthuc` (`ID`, `IDVanBanChinhThuc`, `TenFileOriginal`, `TenFileDaKy`, `DuongDanGoc`, `DuongDanDaKy`, `IDLoaiTaiLieu`, `IsMain`, `DaKySo`, `NgayKySo`, `NgayTao`) VALUES
(1, 1, 'nghi_dinh_noi_dung_truong_hoc.docx', NULL, 'uploads/vanduthao/2025/12/1765010353_464546f423b1_nghi_dinh_noi_dung_truong_hoc.docx', NULL, 1, 1, 0, NULL, '2025-12-06 08:42:22'),
(2, 16, 'nghi_dinh_noi_dung_truong_hoc.docx', 'nghi_dinh_noi_dung_truong_hoc_Da_Ky_So.pdf', 'uploads/vanduthao/2025/12/1765010894_1b24e36f5f95_nghi_dinh_noi_dung_truong_hoc.docx', 'uploads/vanduthao/2025/12/1765012244_nghi_dinh_noi_dung_truong_hoc_Da_Ky_So.pdf', 1, 1, 1, '2025-12-06 09:10:45', '2025-12-06 09:10:45'),
(3, 17, 'nghidinhtruonghoc.docx', 'nghidinhtruonghoc_Da_Ky_So.pdf', 'uploads/vanduthao/2025/12/1765011684_12f5e36f7560_nghidinhtruonghoc.docx', 'uploads/vanduthao/2025/12/1765012270_nghidinhtruonghoc_Da_Ky_So.pdf', 1, 1, 1, '2025-12-06 09:11:10', '2025-12-06 09:11:10'),
(4, 18, 'nghidinhtruonghoc.docx', 'nghidinhtruonghoc_Ban_Hanh.pdf', 'uploads/vanban/2025/12/1765015654_dc21ea0c59e9_nghidinhtruonghoc.docx', 'uploads/vanban/2025/12/1765015654_nghidinhtruonghoc_Ban_Hanh.pdf', 1, 1, 1, '2025-12-06 10:07:36', '2025-12-06 10:07:36'),
(5, 19, 'nghidinhtruonghoc.docx', 'nghidinhtruonghoc_Da_Ky_So.pdf', 'uploads/vanduthao/2025/12/1765182790_22f0258c4c07_nghidinhtruonghoc.docx', 'uploads/vanduthao/2025/12/1765183200_nghidinhtruonghoc_Da_Ky_So.pdf', 1, 1, 1, '2025-12-08 08:40:04', '2025-12-08 08:40:04'),
(6, 20, 'Hihi.docx', 'Hihi_Da_Ky_So.pdf', 'uploads/vanduthao/2025/12/1765246041_fcfa59f5cb2d_Hihi.docx', 'uploads/vanduthao/2025/12/1765246372_Hihi_Da_Ky_So.pdf', 1, 1, 1, '2025-12-09 02:12:53', '2025-12-09 02:12:53'),
(7, 20, 'BÁO CÁO TIẾN ĐỘ THỰC HIỆN ĐỒ ÁN TỐT NGHIỆP (2).docx', NULL, 'uploads/vanduthao/2025/12/1765246041_d05317915ba9_B__O_C__O_TI___N_______TH___C_HI___N_________N_T___T_NGHI___P__2_.docx', NULL, 2, 0, 0, NULL, '2025-12-09 02:12:53'),
(8, 21, 'nghidinhtruonghoc.docx', 'nghidinhtruonghoc_Da_Ky_So.pdf', 'uploads/vanduthao/2025/12/1765266551_a3e8ea2d0502_nghidinhtruonghoc.docx', 'uploads/vanduthao/2025/12/1765266842_nghidinhtruonghoc_Da_Ky_So.pdf', 1, 1, 1, '2025-12-09 07:54:06', '2025-12-09 07:54:06'),
(9, 21, 'Hihi.docx', NULL, 'uploads/vanduthao/2025/12/1765266551_859dce6e5aa8_Hihi.docx', NULL, 2, 0, 0, NULL, '2025-12-09 07:54:06'),
(10, 22, 'nghidinhtruonghoc.docx', 'nghidinhtruonghoc_Ban_Hanh.pdf', 'uploads/vanban/2025/12/1765462134_01ac3138df16_nghidinhtruonghoc.docx', 'uploads/vanban/2025/12/1765462134_nghidinhtruonghoc_Ban_Hanh.pdf', 1, 1, 1, '2025-12-11 14:09:04', '2025-12-11 14:09:04'),
(11, 23, 'nghidinhtruonghoc.docx', 'nghidinhtruonghoc_Da_Ky_So.pdf', 'uploads/vanduthao/2025/12/1765462332_181caa91969f_nghidinhtruonghoc.docx', 'uploads/vanduthao/2025/12/1765462587_nghidinhtruonghoc_Da_Ky_So.pdf', 1, 1, 1, '2025-12-11 14:16:28', '2025-12-11 14:16:28'),
(12, 23, 'tailieudinhkem1.docx', NULL, 'uploads/vanduthao/2025/12/1765462332_09cf020555c8_tailieudinhkem1.docx', NULL, 2, 0, 0, NULL, '2025-12-11 14:16:28');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tailieuvanbanduthao`
--

CREATE TABLE `tailieuvanbanduthao` (
  `ID` int(11) NOT NULL,
  `IDVanBanDuThao` int(11) NOT NULL,
  `TenFileOriginal` varchar(255) NOT NULL,
  `DuongDan` varchar(500) NOT NULL,
  `IDLoaiTaiLieu` int(11) DEFAULT NULL,
  `IsMain` tinyint(1) DEFAULT 0,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tailieuvanbanduthao`
--

INSERT INTO `tailieuvanbanduthao` (`ID`, `IDVanBanDuThao`, `TenFileOriginal`, `DuongDan`, `IDLoaiTaiLieu`, `IsMain`, `NgayTao`) VALUES
(1, 1, 'nghi_dinh_noi_dung_truong_hoc.docx', 'uploads/vanduthao/2025/12/1765010353_464546f423b1_nghi_dinh_noi_dung_truong_hoc.docx', 1, 1, '2025-12-06 08:39:13'),
(2, 2, 'nghi_dinh_noi_dung_truong_hoc.docx', 'uploads/vanduthao/2025/12/1765010894_1b24e36f5f95_nghi_dinh_noi_dung_truong_hoc.docx', 1, 1, '2025-12-06 08:48:14'),
(5, 3, 'nghidinhtruonghoc.docx', 'uploads/vanduthao/2025/12/1765011684_12f5e36f7560_nghidinhtruonghoc.docx', 1, 1, '2025-12-06 09:01:24'),
(6, 4, 'nghidinhtruonghoc.docx', 'uploads/vanduthao/2025/12/1765182790_22f0258c4c07_nghidinhtruonghoc.docx', 1, 1, '2025-12-08 08:33:10'),
(7, 5, 'Hihi.docx', 'uploads/vanduthao/2025/12/1765246041_fcfa59f5cb2d_Hihi.docx', 1, 1, '2025-12-09 02:07:21'),
(8, 5, 'BÁO CÁO TIẾN ĐỘ THỰC HIỆN ĐỒ ÁN TỐT NGHIỆP (2).docx', 'uploads/vanduthao/2025/12/1765246041_d05317915ba9_B__O_C__O_TI___N_______TH___C_HI___N_________N_T___T_NGHI___P__2_.docx', 2, 0, '2025-12-09 02:07:21'),
(9, 6, 'nghidinhtruonghoc.docx', 'uploads/vanduthao/2025/12/1765266551_a3e8ea2d0502_nghidinhtruonghoc.docx', 1, 1, '2025-12-09 07:49:11'),
(10, 6, 'Hihi.docx', 'uploads/vanduthao/2025/12/1765266551_859dce6e5aa8_Hihi.docx', 2, 0, '2025-12-09 07:49:11'),
(11, 7, 'nghidinhtruonghoc.docx', 'uploads/vanduthao/2025/12/1765462332_181caa91969f_nghidinhtruonghoc.docx', 1, 1, '2025-12-11 14:12:12'),
(12, 7, 'tailieudinhkem1.docx', 'uploads/vanduthao/2025/12/1765462332_09cf020555c8_tailieudinhkem1.docx', 2, 0, '2025-12-11 14:12:12');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `thamgiahop`
--

CREATE TABLE `thamgiahop` (
  `ID` int(11) NOT NULL,
  `ID_LichHop` int(11) NOT NULL,
  `ID_NguoiThamGia` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `thamgiahop`
--

INSERT INTO `thamgiahop` (`ID`, `ID_LichHop`, `ID_NguoiThamGia`) VALUES
(1, 6, 1),
(2, 6, 7),
(3, 6, 8),
(4, 6, 9),
(5, 6, 10),
(6, 7, 6),
(7, 7, 8),
(8, 7, 9),
(9, 7, 10),
(10, 8, 8),
(11, 8, 9),
(12, 8, 10);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `thamsohethong`
--

CREATE TABLE `thamsohethong` (
  `Key` varchar(100) NOT NULL,
  `Value` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `thamsohethong`
--

INSERT INTO `thamsohethong` (`Key`, `Value`) VALUES
('adminsite', '1,5,10');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `thongbao`
--

CREATE TABLE `thongbao` (
  `ID` int(11) NOT NULL,
  `IDNguoiNhan` int(11) NOT NULL,
  `TieuDe` varchar(255) NOT NULL,
  `NoiDung` text NOT NULL,
  `IDVanBanDuThao` int(11) DEFAULT NULL,
  `IDCongViec` int(11) DEFAULT NULL,
  `LoaiThongBao` enum('MoiPheDuyet','HoanThanh','TuChoi','GiaoViec','CapNhatCongViec','NhacNhoCongViec','QuaHan','ChuyenXuLy') DEFAULT 'GiaoViec',
  `DaDoc` tinyint(1) DEFAULT 0,
  `NgayGui` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `thongbao`
--

INSERT INTO `thongbao` (`ID`, `IDNguoiNhan`, `TieuDe`, `NoiDung`, `IDVanBanDuThao`, `IDCongViec`, `LoaiThongBao`, `DaDoc`, `NgayGui`) VALUES
(1, 9, 'Văn bản cần xem xét: VB-NQ-8712300', 'Bạn có văn bản mới cần xem xét và phê duyệt.\n\nTiêu đề: Văn bản nghị quyết bổ sung nhân sự cho các phòng ban\nMã văn bản: VB-NQ-8712300\nNgười soạn: Thắng IT Nguyễn Đình\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 1, NULL, 'MoiPheDuyet', 1, '2025-12-06 08:39:13'),
(2, 10, 'Văn bản cần kiemsoat: VB-NQ-8712300', 'Văn bản \'Văn bản nghị quyết bổ sung nhân sự cho các phòng ban\' đã được phê duyệt bước trước và chuyển đến bạn để kiemsoat.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 1, NULL, 'MoiPheDuyet', 0, '2025-12-06 08:40:07'),
(3, 7, 'Văn bản cần pheduyet: VB-NQ-8712300', 'Văn bản \'Văn bản nghị quyết bổ sung nhân sự cho các phòng ban\' đã được phê duyệt bước trước và chuyển đến bạn để pheduyet.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 1, NULL, 'MoiPheDuyet', 0, '2025-12-06 08:40:32'),
(4, 6, 'Văn bản cần vanthuphathanh: VB-NQ-8712300', 'Văn bản \'Văn bản nghị quyết bổ sung nhân sự cho các phòng ban\' đã được phê duyệt bước trước và chuyển đến bạn để vanthuphathanh.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 1, NULL, 'MoiPheDuyet', 0, '2025-12-06 08:40:53'),
(5, 1, 'Văn bản đã được phê duyệt hoàn tất: VB-NQ-8712300', 'Văn bản \'Văn bản nghị quyết bổ sung nhân sự cho các phòng ban\' đã được phê duyệt qua tất cả các bước.\n\nTrạng thái: Chờ nhóm Văn Thư Nội Bộ ban hành chính thức\nGhi chú phê duyệt cuối: Không có\n\nVăn bản sẽ được ban hành chính thức sau khi nhóm Văn Thư xử lý.', 1, NULL, 'HoanThanh', 0, '2025-12-06 08:41:34'),
(6, 1, 'Văn bản cần ban hành: VB-NQ-8712300', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VB-NQ-8712300\nTiêu đề: Văn bản nghị quyết bổ sung nhân sự cho các phòng ban\nSố văn bản: 001/122025/1206-NQTH\nLoại văn bản: Nghị quyết\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 1, NULL, 'MoiPheDuyet', 0, '2025-12-06 08:41:34'),
(7, 6, 'Văn bản cần ban hành: VB-NQ-8712300', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VB-NQ-8712300\nTiêu đề: Văn bản nghị quyết bổ sung nhân sự cho các phòng ban\nSố văn bản: 001/122025/1206-NQTH\nLoại văn bản: Nghị quyết\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 1, NULL, 'MoiPheDuyet', 0, '2025-12-06 08:41:34'),
(8, 7, 'Văn bản cần ban hành: VB-NQ-8712300', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VB-NQ-8712300\nTiêu đề: Văn bản nghị quyết bổ sung nhân sự cho các phòng ban\nSố văn bản: 001/122025/1206-NQTH\nLoại văn bản: Nghị quyết\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 1, NULL, 'MoiPheDuyet', 0, '2025-12-06 08:41:34'),
(9, 1, 'Văn bản đã được ban hành: VB-NQ-8712300', 'Văn bản \'Văn bản nghị quyết bổ sung nhân sự cho các phòng ban\' đã được ban hành chính thức.\nNgười ký: Trần Liễu\nNgười ban hành: N/A\nThời gian: 06/12/2025 09:42:22\nTrạng thái: Không thể ký số - File Word không có marker [C01]. Vui lòng thêm marker vào vị trí cần ký.\n', 1, NULL, 'HoanThanh', 0, '2025-12-06 08:42:22'),
(10, 9, 'Văn bản cần xem xét: VB-NQ-12382323', 'Bạn có văn bản mới cần xem xét và phê duyệt.\n\nTiêu đề: Văn bản nghị quyết bổ sung thông tin dữ liệu đại học\nMã văn bản: VB-NQ-12382323\nNgười soạn: Nguyễn Xinh\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 2, NULL, 'MoiPheDuyet', 1, '2025-12-06 08:48:14'),
(11, 10, 'Văn bản cần kiemsoat: VB-NQ-12382323', 'Văn bản \'Văn bản nghị quyết bổ sung thông tin dữ liệu đại học\' đã được phê duyệt bước trước và chuyển đến bạn để kiemsoat.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 2, NULL, 'MoiPheDuyet', 0, '2025-12-06 08:52:27'),
(12, 7, 'Văn bản cần pheduyet: VB-NQ-12382323', 'Văn bản \'Văn bản nghị quyết bổ sung thông tin dữ liệu đại học\' đã được phê duyệt bước trước và chuyển đến bạn để pheduyet.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 2, NULL, 'MoiPheDuyet', 0, '2025-12-06 08:52:55'),
(13, 8, 'Văn bản cần vanthuphathanh: VB-NQ-12382323', 'Văn bản \'Văn bản nghị quyết bổ sung thông tin dữ liệu đại học\' đã được phê duyệt bước trước và chuyển đến bạn để vanthuphathanh.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 2, NULL, 'MoiPheDuyet', 0, '2025-12-06 08:53:30'),
(14, 6, 'Văn bản đã được phê duyệt hoàn tất: VB-NQ-12382323', 'Văn bản \'Văn bản nghị quyết bổ sung thông tin dữ liệu đại học\' đã được phê duyệt qua tất cả các bước.\n\nTrạng thái: Chờ nhóm Văn Thư Nội Bộ ban hành chính thức\nGhi chú phê duyệt cuối: Không có\n\nVăn bản sẽ được ban hành chính thức sau khi nhóm Văn Thư xử lý.', 2, NULL, 'HoanThanh', 0, '2025-12-06 08:54:55'),
(15, 1, 'Văn bản cần ban hành: VB-NQ-12382323', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VB-NQ-12382323\nTiêu đề: Văn bản nghị quyết bổ sung thông tin dữ liệu đại học\nSố văn bản: 002/122025/1206-NQO123\nLoại văn bản: Nghị quyết\nNgười soạn: Nguyễn Xinh\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 2, NULL, 'MoiPheDuyet', 0, '2025-12-06 08:54:55'),
(16, 6, 'Văn bản cần ban hành: VB-NQ-12382323', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VB-NQ-12382323\nTiêu đề: Văn bản nghị quyết bổ sung thông tin dữ liệu đại học\nSố văn bản: 002/122025/1206-NQO123\nLoại văn bản: Nghị quyết\nNgười soạn: Nguyễn Xinh\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 2, NULL, 'MoiPheDuyet', 0, '2025-12-06 08:54:55'),
(17, 7, 'Văn bản cần ban hành: VB-NQ-12382323', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VB-NQ-12382323\nTiêu đề: Văn bản nghị quyết bổ sung thông tin dữ liệu đại học\nSố văn bản: 002/122025/1206-NQO123\nLoại văn bản: Nghị quyết\nNgười soạn: Nguyễn Xinh\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 2, NULL, 'MoiPheDuyet', 0, '2025-12-06 08:54:55'),
(18, 6, 'Văn bản cần xem xét: VB-NQ-123887231', 'Bạn có văn bản mới cần xem xét và phê duyệt.\n\nTiêu đề: Văn bản nghị quyết số 8297\nMã văn bản: VB-NQ-123887231\nNgười soạn: Nguyễn Xinh\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 3, NULL, 'MoiPheDuyet', 0, '2025-12-06 09:01:24'),
(19, 6, 'Văn bản cần kiemsoat: VB-NQ-123887231', 'Văn bản \'Văn bản nghị quyết số 8297\' đã được phê duyệt bước trước và chuyển đến bạn để kiemsoat.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 3, NULL, 'MoiPheDuyet', 0, '2025-12-06 09:01:31'),
(20, 6, 'Văn bản cần pheduyet: VB-NQ-123887231', 'Văn bản \'Văn bản nghị quyết số 8297\' đã được phê duyệt bước trước và chuyển đến bạn để pheduyet.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 3, NULL, 'MoiPheDuyet', 0, '2025-12-06 09:01:35'),
(21, 6, 'Văn bản cần vanthuphathanh: VB-NQ-123887231', 'Văn bản \'Văn bản nghị quyết số 8297\' đã được phê duyệt bước trước và chuyển đến bạn để vanthuphathanh.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 3, NULL, 'MoiPheDuyet', 0, '2025-12-06 09:01:40'),
(22, 6, 'Văn bản đã được phê duyệt hoàn tất: VB-NQ-123887231', 'Văn bản \'Văn bản nghị quyết số 8297\' đã được phê duyệt qua tất cả các bước.\n\nTrạng thái: Chờ nhóm Văn Thư Nội Bộ ban hành chính thức\nGhi chú phê duyệt cuối: Không có\n\nVăn bản sẽ được ban hành chính thức sau khi nhóm Văn Thư xử lý.', 3, NULL, 'HoanThanh', 0, '2025-12-06 09:01:43'),
(23, 1, 'Văn bản cần ban hành: VB-NQ-123887231', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VB-NQ-123887231\nTiêu đề: Văn bản nghị quyết số 8297\nSố văn bản: 003/122025/1206-NQLOIKW\nLoại văn bản: Báo cáo\nNgười soạn: Nguyễn Xinh\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 3, NULL, 'MoiPheDuyet', 0, '2025-12-06 09:01:43'),
(24, 6, 'Văn bản cần ban hành: VB-NQ-123887231', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VB-NQ-123887231\nTiêu đề: Văn bản nghị quyết số 8297\nSố văn bản: 003/122025/1206-NQLOIKW\nLoại văn bản: Báo cáo\nNgười soạn: Nguyễn Xinh\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 3, NULL, 'MoiPheDuyet', 0, '2025-12-06 09:01:43'),
(25, 7, 'Văn bản cần ban hành: VB-NQ-123887231', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VB-NQ-123887231\nTiêu đề: Văn bản nghị quyết số 8297\nSố văn bản: 003/122025/1206-NQLOIKW\nLoại văn bản: Báo cáo\nNgười soạn: Nguyễn Xinh\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 3, NULL, 'MoiPheDuyet', 0, '2025-12-06 09:01:43'),
(26, 6, 'Văn bản đã được ban hành: VB-NQ-12382323', 'Văn bản \'Văn bản nghị quyết bổ sung thông tin dữ liệu đại học\' đã được ban hành chính thức.\nNgười ký: Trần Liễu\nNgười ban hành: N/A\nThời gian: 06/12/2025 10:10:45\nTrạng thái: Đã ký số điện tử\n', 2, NULL, 'HoanThanh', 0, '2025-12-06 09:10:45'),
(27, 6, 'Văn bản đã được ban hành: VB-NQ-123887231', 'Văn bản \'Văn bản nghị quyết số 8297\' đã được ban hành chính thức.\nNgười ký: Nguyễn Xinh\nNgười ban hành: N/A\nThời gian: 06/12/2025 10:11:10\nTrạng thái: Đã ký số điện tử\n', 3, NULL, 'HoanThanh', 1, '2025-12-06 09:11:10'),
(28, 7, 'Công việc mới', 'Bạn được giao công việc: Soạn thời khóa biểu kì 1 2025. Hạn xử lý: 10/12/2025', NULL, 1, 'GiaoViec', 0, '2025-12-06 09:49:41'),
(29, 6, 'Cập nhật công việc', 'Trần Liễu đã cập nhật công việc \'Soạn thời khóa biểu kì 1 2025\' sang trạng thái: Đã nhận (0%)', NULL, 1, 'CapNhatCongViec', 0, '2025-12-06 09:50:46'),
(30, 6, 'Cập nhật công việc', 'Trần Liễu đã cập nhật công việc \'Soạn thời khóa biểu kì 1 2025\' sang trạng thái: Đã nhận (50%)', NULL, 1, 'CapNhatCongViec', 0, '2025-12-06 09:52:20'),
(31, 1, 'Công việc được chuyển xử lý', 'Trần Liễu đã chuyển xử lý công việc \'Soạn thời khóa biểu kì 1 2025\' cho bạn. Hạn xử lý: 10/12/2025. Lý do: Bận chuyện quan trọng', NULL, 1, 'ChuyenXuLy', 1, '2025-12-06 09:54:24'),
(32, 6, 'Công việc được chuyển xử lý', 'Trần Liễu đã chuyển xử lý công việc \'Soạn thời khóa biểu kì 1 2025\' sang cho Thắng IT Nguyễn Đình', NULL, 1, 'ChuyenXuLy', 0, '2025-12-06 09:54:24'),
(33, 6, 'Cập nhật công việc', 'Thắng IT Nguyễn Đình đã cập nhật công việc \'Soạn thời khóa biểu kì 1 2025\' sang trạng thái: Đã nhận (60%)', NULL, 1, 'CapNhatCongViec', 0, '2025-12-06 09:55:45'),
(34, 6, 'Cập nhật công việc', 'Thắng IT Nguyễn Đình đã cập nhật công việc \'Soạn thời khóa biểu kì 1 2025\' sang trạng thái: Hoàn thành (100%)', NULL, 1, 'CapNhatCongViec', 1, '2025-12-06 09:56:10'),
(35, 6, 'Cập nhật công việc', 'Thắng IT Nguyễn Đình đã cập nhật công việc \'Soạn thời khóa biểu kì 1 2025\' sang trạng thái: Hoàn thành (100%)', NULL, 1, 'CapNhatCongViec', 1, '2025-12-06 09:56:21'),
(36, 1, 'Mời tham gia cuộc họp', 'Bạn được mời tham gia cuộc họp tại phòng Phòng họp số 5 từ 06/12/2025 08:42 đến 06/12/2025 09:42', NULL, NULL, '', 1, '2025-12-06 10:40:05'),
(37, 7, 'Mời tham gia cuộc họp', 'Bạn được mời tham gia cuộc họp tại phòng Phòng họp số 5 từ 06/12/2025 08:42 đến 06/12/2025 09:42', NULL, NULL, '', 0, '2025-12-06 10:40:05'),
(38, 8, 'Mời tham gia cuộc họp', 'Bạn được mời tham gia cuộc họp tại phòng Phòng họp số 5 từ 06/12/2025 08:42 đến 06/12/2025 09:42', NULL, NULL, '', 0, '2025-12-06 10:40:05'),
(39, 9, 'Mời tham gia cuộc họp', 'Bạn được mời tham gia cuộc họp tại phòng Phòng họp số 5 từ 06/12/2025 08:42 đến 06/12/2025 09:42', NULL, NULL, '', 1, '2025-12-06 10:40:05'),
(40, 10, 'Mời tham gia cuộc họp', 'Bạn được mời tham gia cuộc họp tại phòng Phòng họp số 5 từ 06/12/2025 08:42 đến 06/12/2025 09:42', NULL, NULL, '', 0, '2025-12-06 10:40:05'),
(41, 6, 'Cập nhật công việc', 'Thắng IT Nguyễn Đình đã cập nhật công việc \'Soạn thời khóa biểu kì 1 2025\' sang trạng thái: Đã nhận (50%)', NULL, 1, 'CapNhatCongViec', 0, '2025-12-08 08:24:01'),
(42, 10, 'Văn bản cần xem xét: VBNB/NQ-28100', 'Bạn có văn bản mới cần xem xét và phê duyệt.\n\nTiêu đề: Văn bản xem xét cho sinh viên báo cáo\nMã văn bản: VBNB/NQ-28100\nNgười soạn: Nguyễn Xinh\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 4, NULL, 'MoiPheDuyet', 0, '2025-12-08 08:33:10'),
(43, 1, 'Văn bản cần kiemsoat: VBNB/NQ-28100', 'Văn bản \'Văn bản xem xét cho sinh viên báo cáo\' đã được phê duyệt bước trước và chuyển đến bạn để kiemsoat.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 4, NULL, 'MoiPheDuyet', 0, '2025-12-08 08:35:44'),
(44, 6, 'Văn bản cần pheduyet: VBNB/NQ-28100', 'Văn bản \'Văn bản xem xét cho sinh viên báo cáo\' đã được phê duyệt bước trước và chuyển đến bạn để pheduyet.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 4, NULL, 'MoiPheDuyet', 0, '2025-12-08 08:37:24'),
(45, 8, 'Văn bản cần vanthuphathanh: VBNB/NQ-28100', 'Văn bản \'Văn bản xem xét cho sinh viên báo cáo\' đã được phê duyệt bước trước và chuyển đến bạn để vanthuphathanh.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 4, NULL, 'MoiPheDuyet', 0, '2025-12-08 08:38:19'),
(46, 6, 'Văn bản đã được phê duyệt hoàn tất: VBNB/NQ-28100', 'Văn bản \'Văn bản xem xét cho sinh viên báo cáo\' đã được phê duyệt qua tất cả các bước.\n\nTrạng thái: Chờ nhóm Văn Thư Nội Bộ ban hành chính thức\nGhi chú phê duyệt cuối: Không có\n\nVăn bản sẽ được ban hành chính thức sau khi nhóm Văn Thư xử lý.', 4, NULL, 'HoanThanh', 0, '2025-12-08 08:39:06'),
(47, 1, 'Văn bản cần ban hành: VBNB/NQ-28100', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-28100\nTiêu đề: Văn bản xem xét cho sinh viên báo cáo\nSố văn bản: VBNB/NQ-2810-2\nLoại văn bản: Thông báo\nNgười soạn: Nguyễn Xinh\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 4, NULL, 'MoiPheDuyet', 1, '2025-12-08 08:39:06'),
(48, 6, 'Văn bản cần ban hành: VBNB/NQ-28100', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-28100\nTiêu đề: Văn bản xem xét cho sinh viên báo cáo\nSố văn bản: VBNB/NQ-2810-2\nLoại văn bản: Thông báo\nNgười soạn: Nguyễn Xinh\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 4, NULL, 'MoiPheDuyet', 0, '2025-12-08 08:39:06'),
(49, 7, 'Văn bản cần ban hành: VBNB/NQ-28100', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-28100\nTiêu đề: Văn bản xem xét cho sinh viên báo cáo\nSố văn bản: VBNB/NQ-2810-2\nLoại văn bản: Thông báo\nNgười soạn: Nguyễn Xinh\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 4, NULL, 'MoiPheDuyet', 0, '2025-12-08 08:39:06'),
(50, 8, 'Văn bản cần ban hành: VBNB/NQ-28100', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-28100\nTiêu đề: Văn bản xem xét cho sinh viên báo cáo\nSố văn bản: VBNB/NQ-2810-2\nLoại văn bản: Thông báo\nNgười soạn: Nguyễn Xinh\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 4, NULL, 'MoiPheDuyet', 0, '2025-12-08 08:39:06'),
(51, 9, 'Văn bản cần ban hành: VBNB/NQ-28100', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-28100\nTiêu đề: Văn bản xem xét cho sinh viên báo cáo\nSố văn bản: VBNB/NQ-2810-2\nLoại văn bản: Thông báo\nNgười soạn: Nguyễn Xinh\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 4, NULL, 'MoiPheDuyet', 0, '2025-12-08 08:39:06'),
(52, 10, 'Văn bản cần ban hành: VBNB/NQ-28100', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-28100\nTiêu đề: Văn bản xem xét cho sinh viên báo cáo\nSố văn bản: VBNB/NQ-2810-2\nLoại văn bản: Thông báo\nNgười soạn: Nguyễn Xinh\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 4, NULL, 'MoiPheDuyet', 0, '2025-12-08 08:39:06'),
(53, 6, 'Văn bản đã được ban hành: VBNB/NQ-28100', 'Văn bản \'Văn bản xem xét cho sinh viên báo cáo\' đã được ban hành chính thức.\nNgười ký: Nguyễn Xinh\nNgười ban hành: N/A\nThời gian: 08/12/2025 09:40:04\nTrạng thái: Đã ký số điện tử\n', 4, NULL, 'HoanThanh', 0, '2025-12-08 08:40:04'),
(54, 9, 'Văn bản cần xem xét: VBNB/NQ-0912', 'Bạn có văn bản mới cần xem xét và phê duyệt.\n\nTiêu đề: Văn bản nghị  quyết sổ tay\nMã văn bản: VBNB/NQ-0912\nNgười soạn: Thắng IT Nguyễn Đình\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 5, NULL, 'MoiPheDuyet', 0, '2025-12-09 02:07:21'),
(55, 8, 'Văn bản cần kiemsoat: VBNB/NQ-0912', 'Văn bản \'Văn bản nghị  quyết sổ tay\' đã được phê duyệt bước trước và chuyển đến bạn để kiemsoat.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 5, NULL, 'MoiPheDuyet', 0, '2025-12-09 02:09:30'),
(56, 10, 'Văn bản cần pheduyet: VBNB/NQ-0912', 'Văn bản \'Văn bản nghị  quyết sổ tay\' đã được phê duyệt bước trước và chuyển đến bạn để pheduyet.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 5, NULL, 'MoiPheDuyet', 0, '2025-12-09 02:09:58'),
(57, 1, 'Văn bản cần vanthuphathanh: VBNB/NQ-0912', 'Văn bản \'Văn bản nghị  quyết sổ tay\' đã được phê duyệt bước trước và chuyển đến bạn để vanthuphathanh.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 5, NULL, 'MoiPheDuyet', 0, '2025-12-09 02:10:24'),
(58, 1, 'Văn bản đã được phê duyệt hoàn tất: VBNB/NQ-0912', 'Văn bản \'Văn bản nghị  quyết sổ tay\' đã được phê duyệt qua tất cả các bước.\n\nTrạng thái: Chờ nhóm Văn Thư Nội Bộ ban hành chính thức\nGhi chú phê duyệt cuối: Không có\n\nVăn bản sẽ được ban hành chính thức sau khi nhóm Văn Thư xử lý.', 5, NULL, 'HoanThanh', 0, '2025-12-09 02:11:35'),
(59, 1, 'Văn bản cần ban hành: VBNB/NQ-0912', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-0912\nTiêu đề: Văn bản nghị  quyết sổ tay\nSố văn bản: VBNB/NQ-0912-1\nLoại văn bản: Nghị quyết\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 5, NULL, 'MoiPheDuyet', 0, '2025-12-09 02:11:35'),
(60, 6, 'Văn bản cần ban hành: VBNB/NQ-0912', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-0912\nTiêu đề: Văn bản nghị  quyết sổ tay\nSố văn bản: VBNB/NQ-0912-1\nLoại văn bản: Nghị quyết\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 5, NULL, 'MoiPheDuyet', 0, '2025-12-09 02:11:35'),
(61, 8, 'Văn bản cần ban hành: VBNB/NQ-0912', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-0912\nTiêu đề: Văn bản nghị  quyết sổ tay\nSố văn bản: VBNB/NQ-0912-1\nLoại văn bản: Nghị quyết\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 5, NULL, 'MoiPheDuyet', 0, '2025-12-09 02:11:35'),
(62, 9, 'Văn bản cần ban hành: VBNB/NQ-0912', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-0912\nTiêu đề: Văn bản nghị  quyết sổ tay\nSố văn bản: VBNB/NQ-0912-1\nLoại văn bản: Nghị quyết\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 5, NULL, 'MoiPheDuyet', 0, '2025-12-09 02:11:35'),
(63, 10, 'Văn bản cần ban hành: VBNB/NQ-0912', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-0912\nTiêu đề: Văn bản nghị  quyết sổ tay\nSố văn bản: VBNB/NQ-0912-1\nLoại văn bản: Nghị quyết\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 5, NULL, 'MoiPheDuyet', 0, '2025-12-09 02:11:35'),
(64, 1, 'Văn bản đã được ban hành: VBNB/NQ-0912', 'Văn bản \'Văn bản nghị  quyết sổ tay\' đã được ban hành chính thức.\nNgười ký: Lê Thị Đào\nNgười ban hành: N/A\nThời gian: 09/12/2025 03:12:53\nTrạng thái: Đã ký số điện tử\n', 5, NULL, 'HoanThanh', 0, '2025-12-09 02:12:53'),
(65, 9, 'Văn bản cần xem xét: VBNB/NQ-0912-1', 'Bạn có văn bản mới cần xem xét và phê duyệt.\n\nTiêu đề: Văn bản Quyết định cho thôi việc\nMã văn bản: VBNB/NQ-0912-1\nNgười soạn: Thắng IT Nguyễn Đình\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 6, NULL, 'MoiPheDuyet', 0, '2025-12-09 07:49:11'),
(66, 9, 'Văn bản cần kiemsoat: VBNB/NQ-0912-1', 'Văn bản \'Văn bản Quyết định cho thôi việc\' đã được phê duyệt bước trước và chuyển đến bạn để kiemsoat.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 6, NULL, 'MoiPheDuyet', 0, '2025-12-09 07:50:21'),
(67, 10, 'Văn bản cần pheduyet: VBNB/NQ-0912-1', 'Văn bản \'Văn bản Quyết định cho thôi việc\' đã được phê duyệt bước trước và chuyển đến bạn để pheduyet.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 6, NULL, 'MoiPheDuyet', 0, '2025-12-09 07:50:57'),
(68, 1, 'Văn bản cần vanthuphathanh: VBNB/NQ-0912-1', 'Văn bản \'Văn bản Quyết định cho thôi việc\' đã được phê duyệt bước trước và chuyển đến bạn để vanthuphathanh.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 6, NULL, 'MoiPheDuyet', 0, '2025-12-09 07:51:39'),
(69, 1, 'Văn bản đã được phê duyệt hoàn tất: VBNB/NQ-0912-1', 'Văn bản \'Văn bản Quyết định cho thôi việc\' đã được phê duyệt qua tất cả các bước.\n\nTrạng thái: Chờ nhóm Văn Thư Nội Bộ ban hành chính thức\nGhi chú phê duyệt cuối: Không có\n\nVăn bản sẽ được ban hành chính thức sau khi nhóm Văn Thư xử lý.', 6, NULL, 'HoanThanh', 0, '2025-12-09 07:52:41'),
(70, 1, 'Văn bản cần ban hành: VBNB/NQ-0912-1', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-0912-1\nTiêu đề: Văn bản Quyết định cho thôi việc\nSố văn bản: VBNB/NQ-0912-2\nLoại văn bản: Quyết định\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 6, NULL, 'MoiPheDuyet', 1, '2025-12-09 07:52:41'),
(71, 6, 'Văn bản cần ban hành: VBNB/NQ-0912-1', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-0912-1\nTiêu đề: Văn bản Quyết định cho thôi việc\nSố văn bản: VBNB/NQ-0912-2\nLoại văn bản: Quyết định\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 6, NULL, 'MoiPheDuyet', 0, '2025-12-09 07:52:41'),
(72, 8, 'Văn bản cần ban hành: VBNB/NQ-0912-1', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-0912-1\nTiêu đề: Văn bản Quyết định cho thôi việc\nSố văn bản: VBNB/NQ-0912-2\nLoại văn bản: Quyết định\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 6, NULL, 'MoiPheDuyet', 0, '2025-12-09 07:52:41'),
(73, 9, 'Văn bản cần ban hành: VBNB/NQ-0912-1', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-0912-1\nTiêu đề: Văn bản Quyết định cho thôi việc\nSố văn bản: VBNB/NQ-0912-2\nLoại văn bản: Quyết định\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 6, NULL, 'MoiPheDuyet', 0, '2025-12-09 07:52:41'),
(74, 10, 'Văn bản cần ban hành: VBNB/NQ-0912-1', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-0912-1\nTiêu đề: Văn bản Quyết định cho thôi việc\nSố văn bản: VBNB/NQ-0912-2\nLoại văn bản: Quyết định\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 6, NULL, 'MoiPheDuyet', 0, '2025-12-09 07:52:41'),
(75, 1, 'Văn bản đã được ban hành: VBNB/NQ-0912-1', 'Văn bản \'Văn bản Quyết định cho thôi việc\' đã được ban hành chính thức.\nNgười ký: Lê Thị Đào\nNgười ban hành: N/A\nThời gian: 09/12/2025 08:54:06\nTrạng thái: Đã ký số điện tử\n', 6, NULL, 'HoanThanh', 1, '2025-12-09 07:54:06'),
(76, 6, 'Mời tham gia cuộc họp', 'Bạn được mời tham gia cuộc họp tại phòng Quán cafe chill từ 09/12/2025 07:00 đến 09/12/2025 08:00', NULL, NULL, '', 0, '2025-12-09 07:58:19'),
(77, 8, 'Mời tham gia cuộc họp', 'Bạn được mời tham gia cuộc họp tại phòng Quán cafe chill từ 09/12/2025 07:00 đến 09/12/2025 08:00', NULL, NULL, '', 0, '2025-12-09 07:58:19'),
(78, 9, 'Mời tham gia cuộc họp', 'Bạn được mời tham gia cuộc họp tại phòng Quán cafe chill từ 09/12/2025 07:00 đến 09/12/2025 08:00', NULL, NULL, '', 0, '2025-12-09 07:58:19'),
(79, 10, 'Mời tham gia cuộc họp', 'Bạn được mời tham gia cuộc họp tại phòng Quán cafe chill từ 09/12/2025 07:00 đến 09/12/2025 08:00', NULL, NULL, '', 1, '2025-12-09 07:58:19'),
(80, 10, 'Văn bản cần xem xét: VBNB/NQ-111225-2', 'Bạn có văn bản mới cần xem xét và phê duyệt.\n\nTiêu đề: Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\nMã văn bản: VBNB/NQ-111225-2\nNgười soạn: Thắng IT Nguyễn Đình\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 7, NULL, 'MoiPheDuyet', 1, '2025-12-11 14:12:12'),
(81, 6, 'Văn bản cần kiemsoat: VBNB/NQ-111225-2', 'Văn bản \'Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\' đã được phê duyệt bước trước và chuyển đến bạn để kiemsoat.\n\nGhi chú từ bước trước: Đồng ý\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 7, NULL, 'MoiPheDuyet', 0, '2025-12-11 14:13:40'),
(82, 9, 'Văn bản cần pheduyet: VBNB/NQ-111225-2', 'Văn bản \'Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\' đã được phê duyệt bước trước và chuyển đến bạn để pheduyet.\n\nGhi chú từ bước trước: Không có ghi chú\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 7, NULL, 'MoiPheDuyet', 0, '2025-12-11 14:14:16'),
(83, 1, 'Văn bản cần vanthuphathanh: VBNB/NQ-111225-2', 'Văn bản \'Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\' đã được phê duyệt bước trước và chuyển đến bạn để vanthuphathanh.\n\nGhi chú từ bước trước: Văn thư bản hành văn bản ngay\n\nVui lòng truy cập hệ thống để xem chi tiết và thực hiện phê duyệt.', 7, NULL, 'MoiPheDuyet', 1, '2025-12-11 14:14:53'),
(84, 1, 'Văn bản đã được phê duyệt hoàn tất: VBNB/NQ-111225-2', 'Văn bản \'Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\' đã được phê duyệt qua tất cả các bước.\n\nTrạng thái: Chờ nhóm Văn Thư Nội Bộ ban hành chính thức\nGhi chú phê duyệt cuối: Không có\n\nVăn bản sẽ được ban hành chính thức sau khi nhóm Văn Thư xử lý.', 7, NULL, 'HoanThanh', 0, '2025-12-11 14:15:29'),
(85, 1, 'Văn bản cần ban hành: VBNB/NQ-111225-2', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-111225-2\nTiêu đề: Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\nSố văn bản: 005/11122025/SVB-NQ-123\nLoại văn bản: Thông báo\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 7, NULL, 'MoiPheDuyet', 0, '2025-12-11 14:15:29'),
(86, 6, 'Văn bản cần ban hành: VBNB/NQ-111225-2', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-111225-2\nTiêu đề: Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\nSố văn bản: 005/11122025/SVB-NQ-123\nLoại văn bản: Thông báo\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 7, NULL, 'MoiPheDuyet', 0, '2025-12-11 14:15:29'),
(87, 8, 'Văn bản cần ban hành: VBNB/NQ-111225-2', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-111225-2\nTiêu đề: Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\nSố văn bản: 005/11122025/SVB-NQ-123\nLoại văn bản: Thông báo\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 7, NULL, 'MoiPheDuyet', 0, '2025-12-11 14:15:29'),
(88, 9, 'Văn bản cần ban hành: VBNB/NQ-111225-2', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-111225-2\nTiêu đề: Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\nSố văn bản: 005/11122025/SVB-NQ-123\nLoại văn bản: Thông báo\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 7, NULL, 'MoiPheDuyet', 0, '2025-12-11 14:15:29'),
(89, 10, 'Văn bản cần ban hành: VBNB/NQ-111225-2', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-111225-2\nTiêu đề: Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\nSố văn bản: 005/11122025/SVB-NQ-123\nLoại văn bản: Thông báo\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 7, NULL, 'MoiPheDuyet', 0, '2025-12-11 14:15:29'),
(90, 20, 'Văn bản cần ban hành: VBNB/NQ-111225-2', 'Kính chào anh/chị,\n\nCó văn bản mới đã hoàn tất quy trình phê duyệt và cần ban hành chính thức:\n\nMã văn bản: VBNB/NQ-111225-2\nTiêu đề: Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\nSố văn bản: 005/11122025/SVB-NQ-123\nLoại văn bản: Thông báo\nNgười soạn: Thắng IT Nguyễn Đình\n\nGhi chú phê duyệt cuối: Không có ghi chú\n\nVui lòng truy cập hệ thống tại \'Văn bản chờ ban hành\' để xem chi tiết và thực hiện ban hành văn bản chính thức.', 7, NULL, 'MoiPheDuyet', 0, '2025-12-11 14:15:29'),
(91, 1, 'Văn bản đã được ban hành: VBNB/NQ-111225-2', 'Văn bản \'Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\' đã được ban hành chính thức.\nNgười ký: Hồ Thiện Nam\nNgười ban hành: Thắng IT Nguyễn Đình\nThời gian: 11/12/2025 15:16:28\nTrạng thái: Đã ký số điện tử\n', 7, NULL, 'HoanThanh', 0, '2025-12-11 14:16:28'),
(92, 8, 'Mời tham gia cuộc họp', 'Bạn được mời tham gia cuộc họp tại phòng Phòng họp mới từ 11/12/2025 21:19 đến 11/12/2025 23:19', NULL, NULL, '', 0, '2025-12-11 14:19:41'),
(93, 9, 'Mời tham gia cuộc họp', 'Bạn được mời tham gia cuộc họp tại phòng Phòng họp mới từ 11/12/2025 21:19 đến 11/12/2025 23:19', NULL, NULL, '', 1, '2025-12-11 14:19:41'),
(94, 10, 'Mời tham gia cuộc họp', 'Bạn được mời tham gia cuộc họp tại phòng Phòng họp mới từ 11/12/2025 21:19 đến 11/12/2025 23:19', NULL, NULL, '', 0, '2025-12-11 14:19:41'),
(95, 9, 'Công việc mới', 'Bạn được giao công việc: Giao việc xử lý 1. Hạn xử lý: 13/12/2025', NULL, 2, 'GiaoViec', 0, '2025-12-11 14:21:36'),
(96, 6, 'Công việc mới', 'Bạn được giao công việc: Giao việc xử lý 1. Hạn xử lý: 13/12/2025', NULL, 2, 'GiaoViec', 0, '2025-12-11 14:21:36'),
(97, 1, 'Cập nhật công việc', 'Hồ Thiện Nam đã cập nhật công việc \'Giao việc xử lý 1\' sang trạng thái: Đang thực hiện', NULL, 2, 'CapNhatCongViec', 0, '2025-12-11 14:21:50'),
(98, 1, 'Cập nhật công việc', 'Hồ Thiện Nam đã cập nhật công việc \'Giao việc xử lý 1\' sang trạng thái: Đang thực hiện (70%)', NULL, 2, 'CapNhatCongViec', 0, '2025-12-11 14:22:54'),
(99, 1, 'Cập nhật công việc', 'Nguyễn Xinh đã cập nhật công việc \'Giao việc xử lý 1\' sang trạng thái: Đang thực hiện (60%)', NULL, 2, 'CapNhatCongViec', 0, '2025-12-11 14:23:31'),
(100, 10, 'Công việc được chuyển xử lý', 'Nguyễn Xinh đã chuyển xử lý công việc \'Giao việc xử lý 1\' cho bạn. Hạn xử lý: 13/12/2025. Lý do: Nhờ lam việc giúp', NULL, 2, 'ChuyenXuLy', 0, '2025-12-11 14:23:52'),
(101, 1, 'Công việc được chuyển xử lý', 'Nguyễn Xinh đã chuyển xử lý công việc \'Giao việc xử lý 1\' sang cho Lê Thị Đào', NULL, 2, 'ChuyenXuLy', 0, '2025-12-11 14:23:52'),
(102, 1, 'Cập nhật công việc', 'Lê Thị Đào đã cập nhật công việc \'Giao việc xử lý 1\' sang trạng thái: Hoàn thành (100%)', NULL, 2, 'CapNhatCongViec', 0, '2025-12-11 14:24:29');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `thongtinchitiet`
--

CREATE TABLE `thongtinchitiet` (
  `ID` int(11) NOT NULL,
  `IDNguoiDung` int(11) NOT NULL,
  `HoVaTen` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `MaNhanVien` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `NgaySinh` date DEFAULT NULL,
  `SoDienThoai` int(11) DEFAULT NULL,
  `Email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `IDPhongBan` int(11) DEFAULT NULL,
  `HinhAnh` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `IDChucVu` int(11) DEFAULT NULL,
  `IDNhom` int(11) DEFAULT NULL,
  `AnhNguoiDung` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `thongtinchitiet`
--

INSERT INTO `thongtinchitiet` (`ID`, `IDNguoiDung`, `HoVaTen`, `MaNhanVien`, `NgaySinh`, `SoDienThoai`, `Email`, `IDPhongBan`, `HinhAnh`, `IDChucVu`, `IDNhom`, `AnhNguoiDung`) VALUES
(1, 1, 'Thắng IT Nguyễn Đình', 'TI01', '2001-03-10', 329897627, 'nguyendinhthang@hcmunre.edu.vn', 1, '', 6, NULL, NULL),
(2, 6, 'Nguyễn Xinh', 'NX1', '2000-10-25', 386781907, 'Nguyenxinh12@gmail.com', 1, '', 6, NULL, NULL),
(4, 8, 'Trần Thị B', 'TB1', '1999-01-12', 394875637, 'Tranthib11@gmail.com', 11, '', 2, NULL, NULL),
(5, 9, 'Hồ Thiện Nam', 'TN1', '1989-05-12', 98765432, 'Hothiennam12@gmail.com', 4, '', 3, NULL, NULL),
(6, 10, 'Lê Thị Đào', 'TĐ5', '1978-08-15', 367248937, 'Lethidao15@gmail.com', 7, '', 5, NULL, NULL),
(7, 20, 'Nguyễn Xuân A', 'NVA', '2003-12-11', 256365887, 'tnmtnguyenxuana@hcmunre.edu.vn', 17, '', 5, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `trinhky`
--

CREATE TABLE `trinhky` (
  `ID` int(11) NOT NULL,
  `MaTrinhKy` varchar(50) NOT NULL,
  `TieuDe` varchar(255) NOT NULL,
  `IDLoaiTrinhKy` int(11) NOT NULL,
  `NoiDung` text DEFAULT NULL,
  `IDNguoiTao` int(11) NOT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `IDNguoiXemXet1` int(11) DEFAULT NULL COMMENT 'Bước xem xét 1 - có thể null',
  `IDNguoiXemXet2` int(11) DEFAULT NULL COMMENT 'Bước xem xét 2 - có thể null',
  `IDNguoiPheDuyet` int(11) NOT NULL COMMENT 'Bước phê duyệt - bắt buộc',
  `BuocHienTai` tinyint(4) DEFAULT 1 COMMENT '1:Soạn, 2:XemXet1, 3:XemXet2, 4:PheDuyet',
  `TrangThai` enum('DangXuLy','HoanThanh','TuChoi','HuyBo') DEFAULT 'DangXuLy',
  `NgayHoanThanh` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `trinhky`
--

INSERT INTO `trinhky` (`ID`, `MaTrinhKy`, `TieuDe`, `IDLoaiTrinhKy`, `NoiDung`, `IDNguoiTao`, `NgayTao`, `IDNguoiXemXet1`, `IDNguoiXemXet2`, `IDNguoiPheDuyet`, `BuocHienTai`, `TrangThai`, `NgayHoanThanh`) VALUES
(1, 'TK20251206_0006_8a47', 'Đơn xin nghĩ phép', 1, 'Đi du lịch 6/12-8/12', 6, '2025-12-06 09:39:40', 10, 9, 1, 4, 'HoanThanh', '2025-12-06 09:45:06'),
(2, 'TK20251208_0006_94a0', 'Xin công tác', 5, 'công tác ở đâu', 6, '2025-12-08 08:42:36', 7, 9, 7, 2, 'DangXuLy', NULL),
(3, 'TK20251208_0006_4c5f', 'Đơn xin công tác', 5, 'Công tác gần nhà', 6, '2025-12-08 08:44:51', 9, 1, 8, 4, 'HoanThanh', '2025-12-08 08:48:29'),
(4, 'TK20251211_0001_9394', 'Xin ứng lương tháng 11', 3, 'Em xin phép được ứng lương tháng 11 do lý do gia đình ạ', 1, '2025-12-11 14:25:29', NULL, NULL, 10, 4, 'HoanThanh', '2025-12-11 14:25:59');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `trinhky_tailieu`
--

CREATE TABLE `trinhky_tailieu` (
  `ID` int(11) NOT NULL,
  `IDTrinhKy` int(11) NOT NULL,
  `TenFile` varchar(255) NOT NULL,
  `DuongDan` varchar(500) NOT NULL,
  `KichThuoc` int(11) DEFAULT NULL,
  `IsMain` tinyint(1) DEFAULT 0 COMMENT '1: Tài liệu chính, 0: Đính kèm',
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `trinhky_tailieu`
--

INSERT INTO `trinhky_tailieu` (`ID`, `IDTrinhKy`, `TenFile`, `DuongDan`, `KichThuoc`, `IsMain`, `NgayTao`) VALUES
(1, 2, 'nghidinhtruonghoc.docx', 'uploads/trinhky/1765183356_nghidinhtruonghoc.docx', 27249, 1, '2025-12-08 08:42:36');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `trinhky_thongbao`
--

CREATE TABLE `trinhky_thongbao` (
  `ID` int(11) NOT NULL,
  `IDTrinhKy` int(11) NOT NULL,
  `IDNguoiNhan` int(11) NOT NULL,
  `TieuDe` varchar(255) NOT NULL,
  `NoiDung` text DEFAULT NULL,
  `DaDoc` tinyint(1) DEFAULT 0,
  `NgayGui` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `trinhky_thongbao`
--

INSERT INTO `trinhky_thongbao` (`ID`, `IDTrinhKy`, `IDNguoiNhan`, `TieuDe`, `NoiDung`, `DaDoc`, `NgayGui`) VALUES
(1, 1, 10, 'Trình ký mới cần xử lý: Đơn xin nghĩ phép', 'Bạn có trình ký mới cần xem xét.\n\nMã: TK20251206_0006_8a47\nTiêu đề: Đơn xin nghĩ phép\n\nVui lòng truy cập hệ thống để xử lý.', 1, '2025-12-06 09:39:40'),
(2, 1, 9, 'Trình ký cần xử lý: Đơn xin nghĩ phép', 'Bạn có trình ký mới cần xem xét/phê duyệt.\n\nMã: TK20251206_0006_8a47', 1, '2025-12-06 09:41:31'),
(3, 1, 1, 'Trình ký cần xử lý: Đơn xin nghĩ phép', 'Bạn có trình ký mới cần xem xét/phê duyệt.\n\nMã: TK20251206_0006_8a47', 1, '2025-12-06 09:43:58'),
(4, 1, 6, 'Trình ký đã hoàn thành: Đơn xin nghĩ phép', 'Trình ký của bạn đã được phê duyệt hoàn tất.\n\nMã: TK20251206_0006_8a47', 1, '2025-12-06 09:45:06'),
(5, 2, 7, 'Trình ký mới cần xử lý: Xin công tác', 'Bạn có trình ký mới cần xem xét.\n\nMã: TK20251208_0006_94a0\nTiêu đề: Xin công tác\n\nVui lòng truy cập hệ thống để xử lý.', 0, '2025-12-08 08:42:36'),
(6, 3, 9, 'Trình ký mới cần xử lý: Đơn xin công tác', 'Bạn có trình ký mới cần xem xét.\n\nMã: TK20251208_0006_4c5f\nTiêu đề: Đơn xin công tác\n\nVui lòng truy cập hệ thống để xử lý.', 1, '2025-12-08 08:44:51'),
(7, 3, 1, 'Trình ký cần xử lý: Đơn xin công tác', 'Bạn có trình ký mới cần xem xét/phê duyệt.\n\nMã: TK20251208_0006_4c5f', 1, '2025-12-08 08:46:54'),
(8, 3, 8, 'Trình ký cần xử lý: Đơn xin công tác', 'Bạn có trình ký mới cần xem xét/phê duyệt.\n\nMã: TK20251208_0006_4c5f', 1, '2025-12-08 08:47:37'),
(9, 3, 6, 'Trình ký đã hoàn thành: Đơn xin công tác', 'Trình ký của bạn đã được phê duyệt hoàn tất.\n\nMã: TK20251208_0006_4c5f', 0, '2025-12-08 08:48:29'),
(10, 4, 10, 'Trình ký mới cần xử lý: Xin ứng lương tháng 11', 'Bạn có trình ký mới cần xem xét.\n\nMã: TK20251211_0001_9394\nTiêu đề: Xin ứng lương tháng 11\n\nVui lòng truy cập hệ thống để xử lý.', 1, '2025-12-11 14:25:29'),
(11, 4, 1, 'Trình ký đã hoàn thành: Xin ứng lương tháng 11', 'Trình ký của bạn đã được phê duyệt hoàn tất.\n\nMã: TK20251211_0001_9394', 1, '2025-12-11 14:25:59');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `trinhky_xuly`
--

CREATE TABLE `trinhky_xuly` (
  `ID` int(11) NOT NULL,
  `IDTrinhKy` int(11) NOT NULL,
  `Buoc` tinyint(4) NOT NULL COMMENT '1:Soạn, 2:XemXet1, 3:XemXet2, 4:PheDuyet',
  `IDNguoiXuLy` int(11) NOT NULL,
  `HanhDong` enum('TaoMoi','PheDuyet','TuChoi','ChuyenTiep','HuyBo') NOT NULL,
  `GhiChu` text DEFAULT NULL,
  `NgayXuLy` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `trinhky_xuly`
--

INSERT INTO `trinhky_xuly` (`ID`, `IDTrinhKy`, `Buoc`, `IDNguoiXuLy`, `HanhDong`, `GhiChu`, `NgayXuLy`) VALUES
(1, 1, 1, 6, 'TaoMoi', 'Tạo trình ký mới', '2025-12-06 09:39:40'),
(2, 1, 2, 10, 'ChuyenTiep', '', '2025-12-06 09:41:31'),
(3, 1, 3, 9, 'ChuyenTiep', '', '2025-12-06 09:43:58'),
(4, 1, 4, 1, 'PheDuyet', '', '2025-12-06 09:45:06'),
(5, 2, 1, 6, 'TaoMoi', 'Tạo trình ký mới', '2025-12-08 08:42:36'),
(6, 3, 1, 6, 'TaoMoi', 'Tạo trình ký mới', '2025-12-08 08:44:51'),
(7, 3, 2, 9, 'ChuyenTiep', '', '2025-12-08 08:46:54'),
(8, 3, 3, 1, 'ChuyenTiep', '', '2025-12-08 08:47:37'),
(9, 3, 4, 8, 'PheDuyet', '', '2025-12-08 08:48:29'),
(10, 4, 1, 1, 'TaoMoi', 'Tạo trình ký mới', '2025-12-11 14:25:29'),
(11, 4, 4, 10, 'PheDuyet', 'Đồng ý nhé', '2025-12-11 14:25:59');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vanban`
--

CREATE TABLE `vanban` (
  `ID` int(11) NOT NULL,
  `MaVanBan` varchar(100) NOT NULL,
  `SoVanBan` varchar(100) NOT NULL,
  `TenVanBan` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `IDLoaiVanBan` int(11) NOT NULL,
  `NoiDung` text DEFAULT NULL,
  `NgayBanHanh` date DEFAULT NULL,
  `NgayHieuLuc` date DEFAULT NULL,
  `NgayHetHieuLuc` date DEFAULT NULL,
  `IDNguoiTao` int(11) NOT NULL,
  `IDNguoiSoan` int(11) DEFAULT NULL,
  `IDChucVu_NguoiSoan` int(11) DEFAULT NULL,
  `IDPhongBan_NguoiSoan` int(11) DEFAULT NULL,
  `TrangThai` tinyint(1) DEFAULT 0,
  `CreatedAt` datetime DEFAULT current_timestamp(),
  `DaBanHanh` tinyint(4) DEFAULT 0 COMMENT '1: Đã ban hành chính thức, 0: Chưa ban hành',
  `IDVanBanChinhThuc` int(11) DEFAULT NULL COMMENT 'ID văn bản chính thức tương ứng'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `vanban`
--

INSERT INTO `vanban` (`ID`, `MaVanBan`, `SoVanBan`, `TenVanBan`, `IDLoaiVanBan`, `NoiDung`, `NgayBanHanh`, `NgayHieuLuc`, `NgayHetHieuLuc`, `IDNguoiTao`, `IDNguoiSoan`, `IDChucVu_NguoiSoan`, `IDPhongBan_NguoiSoan`, `TrangThai`, `CreatedAt`, `DaBanHanh`, `IDVanBanChinhThuc`) VALUES
(1, 'VBCL/QĐ-2025', 'VBCL/QĐ-2025', 'VBCL/QĐ-2025', 1, 'VBCL/QĐ-2025', '2025-09-28', '2025-09-30', '2025-10-02', 1, 1, 14, 4, 0, '2025-09-28 21:04:42', 0, NULL),
(2, 'VBCL/QĐ', 'VBCL/QĐ', 'VBCL/QĐ', 1, 'VBCL/QĐ', '2025-09-28', '2025-09-30', '2025-10-23', 1, 1, 14, 4, 0, '2025-09-28 21:06:44', 0, NULL),
(3, 'VBCL/QĐ', 'VBCL/QĐ', 'VBCL/QĐ', 1, 'VBCL/QĐ', '2025-09-28', '2025-09-30', '2025-10-23', 1, 1, 14, 4, 0, '2025-09-28 21:09:24', 0, NULL),
(4, 'VBCLQĐ1', 'VBCLQĐ1', '0', 1, 'VBCLQĐ1', '2025-09-29', '2025-10-09', '2025-10-16', 1, 1, 14, 4, 0, '2025-09-29 09:01:05', 0, NULL),
(5, 'VBCL/QĐ2', 'VBCL/QĐ2', '0', 2, 'VBCL/QĐ2', '2025-09-29', '2025-10-02', '2025-10-16', 1, 1, 14, 4, 1, '2025-09-29 09:02:10', 1, 1),
(6, 'VBCLQĐ2', 'VBCLQĐ2', '0', 1, 'VBCLQĐ2', '2025-09-29', '2025-10-15', '2025-10-31', 1, 1, 14, 4, 1, '2025-09-29 09:17:43', 1, 2),
(7, 'VBNQTT10133', 'VBNQTT10133', '0', 2, 'VĂN BẢN NGHỊ QUYẾT', '2025-09-29', '2025-10-22', '2025-10-30', 1, 1, 14, 4, 1, '2025-09-29 09:39:05', 1, 3),
(8, 'VBCL/QĐ202523', 'VBCL/QĐ202523/9689', '0', 1, 'VĂN BẢN NGHỊ QUYẾT CHÍNH SÁCH THAM KHẢO ĐẠI HỌC', '2025-10-04', '2025-10-04', '2025-10-31', 1, 1, 14, 4, 1, '2025-10-04 20:48:05', 1, 7),
(9, 'VBCL/QĐ2025366', 'VBCL/QĐ2025366', '0', 1, 'VBCL/QĐ2025366', '2025-10-08', '2025-10-08', '2025-10-31', 1, 1, 14, 4, 1, '2025-10-08 21:11:50', 0, NULL),
(10, 'VBCL/QĐ20253661', 'VBCL/QĐ20253661', '0', 1, 'VBCL/QĐ2025366', '2025-10-08', '2025-10-08', '2025-10-31', 1, 1, 14, 4, 1, '2025-10-08 21:12:45', 1, 8),
(11, 'VBCLQĐ1112223666', 'VBCLQĐ1112223666', '0', 1, '123', '2025-10-18', '2025-10-18', '2025-10-30', 1, 1, 14, 4, 1, '2025-10-18 21:47:43', 1, 9),
(12, 'VBNB/NQ-2810', 'VBNB/NQ-2810-1', '0', 2, '', '2025-10-28', '2025-10-28', '2025-11-09', 1, 1, 14, 4, 1, '2025-10-28 20:20:40', 1, 10),
(13, 'VBCL/NQ-2211-NHJI', 'NQ-OPOO-DW112', '0', 1, '', '2025-11-22', '2025-11-23', '2025-11-28', 1, 1, 14, 4, 1, '2025-11-22 11:30:48', 1, 12),
(14, 'NQ-CQOK-12512', 'NQ-CQOK-12512', '0', 1, '', '2025-11-28', '2025-11-28', '2025-11-30', 1, 1, 14, 4, 1, '2025-11-28 22:24:37', 1, 15),
(15, 'NQ-CQOK-12521321', 'NQ-CQOK-12521321', '0', 4, '', '2025-11-28', '2025-11-28', '2025-11-30', 1, 1, 14, 4, 1, '2025-11-28 22:47:23', 1, 16),
(16, 'VBCL/QĐ-3011-1', 'VBCL/QĐ-3011-1', '0', 5, '', '2025-11-30', '2025-11-30', '2025-11-30', 7, 7, 8, 1, 1, '2025-11-30 16:36:30', 0, NULL),
(18, 'VBCL/QĐ202512333S', 'VBCL/QĐ202512333S', '0', 1, '', '2025-11-30', '2025-11-30', '2025-12-05', 7, 7, 8, 1, 1, '2025-11-30 16:40:54', 0, NULL),
(19, 'VBCLQĐ117123u', 'VBCLQĐ117123u', '0', 1, '', '2025-11-30', '2025-11-30', '2025-12-04', 7, 7, 8, 1, 1, '2025-11-30 16:51:18', 1, 17),
(20, 'VBCL/QĐ-132132333CD', 'VBCL/QĐ-132132333CD', '0', 1, '', '2025-11-30', '2025-11-30', '2025-11-29', 1, 1, 14, 4, 1, '2025-11-30 17:18:11', 1, 18),
(21, 'VBCLQĐ11test12313', 'VBCLQĐ11test12313', '0', 1, '', '2025-11-30', '2025-11-30', '2025-12-03', 1, 1, 14, 4, 1, '2025-11-30 22:29:40', 1, 21),
(24, 'VB/BB-0112-1', 'VB/BB-0112-1', '0', 1, '', '2025-12-01', '2025-12-01', '2025-12-31', 1, 1, 14, 4, 1, '2025-12-01 19:05:03', 1, 25),
(25, 'VB/NQ-061225', '004/061225/OIYUUU', '0', 2, '', '2025-12-07', '2025-12-08', '2025-12-10', 6, 6, 6, 1, 1, '2025-12-06 17:07:34', 1, 18),
(26, 'VB/ĐCMH-111225-1', '004/11122025/SVB-DCMH', '0', 13, 'Đề cương môn học lập trình web', '2025-12-11', '2025-12-11', '2025-12-27', 1, 1, 6, 1, 1, '2025-12-11 21:08:54', 1, 22);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vanbanchinhthuc`
--

CREATE TABLE `vanbanchinhthuc` (
  `ID` int(11) NOT NULL,
  `IDVanBanGoc` int(11) DEFAULT NULL,
  `MaVanBan` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `SoVanBan` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `TenVanBan` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `IDLoaiVanBan` int(11) DEFAULT NULL,
  `NoiDung` text DEFAULT NULL,
  `NgayBanHanh` date DEFAULT NULL,
  `NgayHieuLuc` date DEFAULT NULL,
  `NgayHetHieuLuc` date DEFAULT NULL,
  `IDNguoiKy` int(11) NOT NULL,
  `NgayKy` timestamp NOT NULL DEFAULT current_timestamp(),
  `TrangThai` tinyint(4) DEFAULT 1,
  `IDNguoiTao` int(11) DEFAULT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `GhiChu` text DEFAULT NULL,
  `IDVanBanDuThao` int(11) DEFAULT NULL COMMENT 'ID văn bản dự thảo gốc'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `vanbanchinhthuc`
--

INSERT INTO `vanbanchinhthuc` (`ID`, `IDVanBanGoc`, `MaVanBan`, `SoVanBan`, `TenVanBan`, `IDLoaiVanBan`, `NoiDung`, `NgayBanHanh`, `NgayHieuLuc`, `NgayHetHieuLuc`, `IDNguoiKy`, `NgayKy`, `TrangThai`, `IDNguoiTao`, `NgayTao`, `GhiChu`, `IDVanBanDuThao`) VALUES
(1, NULL, 'VB-NQ-8712300', '001/122025/1206-NQTH', 'Văn bản nghị quyết bổ sung nhân sự cho các phòng ban', 2, '0', '2025-12-06', '2025-12-08', NULL, 7, '2025-12-06 08:42:22', 1, 1, '2025-12-06 08:42:22', NULL, 1),
(16, NULL, 'VB-NQ-12382323', '002/122025/1206-NQO123', 'Văn bản nghị quyết bổ sung thông tin dữ liệu đại học', 2, '0', '2025-12-06', '2025-12-06', NULL, 7, '2025-12-06 09:10:44', 1, 6, '2025-12-06 09:10:44', NULL, 2),
(17, NULL, 'VB-NQ-123887231', '003/122025/1206-NQLOIKW', 'Văn bản nghị quyết số 8297', 5, '0', '2025-12-06', '2025-12-06', NULL, 6, '2025-12-06 09:11:09', 1, 6, '2025-12-06 09:11:09', NULL, 3),
(18, 25, 'VB/NQ-061225', '004/061225/OIYUUU', 'văn bản nghị quyết thảo luận ý kiến tăng học phí năm học 2026', 2, '', '2025-12-07', '2025-12-08', '2025-12-05', 6, '2025-12-06 10:07:36', 1, 6, '2025-12-06 10:07:36', NULL, NULL),
(19, NULL, 'VBNB/NQ-28100', 'VBNB/NQ-2810-2', 'Văn bản xem xét cho sinh viên báo cáo', 4, '0', '2025-12-08', '2025-12-09', NULL, 6, '2025-12-08 08:39:58', 1, 6, '2025-12-08 08:39:58', NULL, 4),
(20, NULL, 'VBNB/NQ-0912', 'VBNB/NQ-0912-1', 'Văn bản nghị  quyết sổ tay', 2, '0', '2025-12-08', '2025-12-09', NULL, 10, '2025-12-09 02:12:52', 1, 1, '2025-12-09 02:12:52', NULL, 5),
(21, NULL, 'VBNB/NQ-0912-1', 'VBNB/NQ-0912-2', 'Văn bản Quyết định cho thôi việc', 1, '0', '2025-12-09', '2025-12-10', NULL, 10, '2025-12-09 07:54:01', 1, 1, '2025-12-09 07:54:01', NULL, 6),
(22, 26, 'VB/ĐCMH-111225-1', '004/11122025/SVB-DCMH', 'Đề cương môn học lập trình web', 13, 'Đề cương môn học lập trình web', '2025-12-11', '2025-12-11', '2025-12-27', 1, '2025-12-11 14:09:04', 1, 1, '2025-12-11 14:09:04', NULL, NULL),
(23, NULL, 'VBNB/NQ-111225-2', '005/11122025/SVB-NQ-123', 'Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập', 4, '0', '2025-12-11', '2025-12-14', NULL, 9, '2025-12-11 14:16:27', 1, 1, '2025-12-11 14:16:27', NULL, 7);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vanbanchinhthuc_phongban`
--

CREATE TABLE `vanbanchinhthuc_phongban` (
  `ID` int(11) NOT NULL,
  `IDVanBanChinhThuc` int(11) NOT NULL,
  `IDPhongBan` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `vanbanchinhthuc_phongban`
--

INSERT INTO `vanbanchinhthuc_phongban` (`ID`, `IDVanBanChinhThuc`, `IDPhongBan`) VALUES
(1, 1, 1),
(2, 1, 4),
(3, 1, 5),
(4, 1, 6),
(5, 1, 7),
(6, 1, 8),
(7, 1, 9),
(8, 1, 10),
(9, 1, 11),
(10, 1, 12),
(11, 1, 13),
(12, 1, 14),
(13, 1, 15),
(224, 16, 1),
(225, 16, 4),
(226, 16, 5),
(227, 16, 6),
(228, 16, 7),
(229, 16, 8),
(230, 16, 9),
(231, 16, 10),
(232, 16, 11),
(233, 16, 12),
(234, 16, 13),
(235, 16, 14),
(236, 16, 15),
(239, 17, 1),
(240, 17, 4),
(241, 17, 5),
(242, 17, 6),
(243, 17, 7),
(244, 17, 8),
(245, 17, 9),
(246, 17, 10),
(247, 17, 11),
(248, 17, 12),
(249, 17, 13),
(250, 17, 14),
(251, 17, 15),
(254, 18, 1),
(255, 19, 1),
(256, 20, 1),
(257, 20, 14),
(258, 20, 15),
(281, 20, 17),
(259, 21, 1),
(260, 21, 11),
(261, 21, 14),
(262, 21, 15),
(266, 22, 1),
(267, 22, 4),
(268, 22, 5),
(269, 22, 6),
(270, 22, 7),
(271, 22, 8),
(272, 22, 9),
(273, 22, 10),
(274, 22, 11),
(275, 22, 12),
(276, 22, 13),
(277, 22, 14),
(278, 22, 15),
(279, 22, 17),
(280, 23, 17);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vanbanduthao`
--

CREATE TABLE `vanbanduthao` (
  `ID` int(11) NOT NULL,
  `MaVanBan` varchar(50) NOT NULL,
  `SoVanBan` varchar(50) NOT NULL,
  `TenVanBan` varchar(255) NOT NULL,
  `IDLoaiVanBan` int(11) NOT NULL,
  `NoiDung` text DEFAULT NULL,
  `NgayBanHanh` date DEFAULT NULL,
  `NgayHieuLuc` date DEFAULT NULL,
  `NgayHetHieuLuc` date DEFAULT NULL,
  `IDNguoiTao` int(11) NOT NULL,
  `TrangThai` int(11) DEFAULT 0 COMMENT '0:Dự thảo, 1:Đang phê duyệt, 2:Hoàn tất phê duyệt, 3:Đã ban hành',
  `IDNguoiSoan` int(11) DEFAULT NULL,
  `IDChucVu_NguoiSoan` int(11) DEFAULT NULL,
  `IDPhongBan_NguoiSoan` int(11) DEFAULT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `NguoiPheDuyetJSON` text DEFAULT NULL COMMENT 'JSON lưu mapping bước -> người phê duyệt',
  `BuocHienTai` int(11) DEFAULT 1 COMMENT 'Bước hiện tại trong luồng phê duyệt',
  `IDVanBanChinhThuc` int(11) DEFAULT NULL COMMENT 'ID văn bản chính thức nếu đã ban hành'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `vanbanduthao`
--

INSERT INTO `vanbanduthao` (`ID`, `MaVanBan`, `SoVanBan`, `TenVanBan`, `IDLoaiVanBan`, `NoiDung`, `NgayBanHanh`, `NgayHieuLuc`, `NgayHetHieuLuc`, `IDNguoiTao`, `TrangThai`, `IDNguoiSoan`, `IDChucVu_NguoiSoan`, `IDPhongBan_NguoiSoan`, `NgayTao`, `NguoiPheDuyetJSON`, `BuocHienTai`, `IDVanBanChinhThuc`) VALUES
(1, 'VB-NQ-8712300', '001/122025/1206-NQTH', 'Văn bản nghị quyết bổ sung nhân sự cho các phòng ban', 2, 'Văn bản nghị quyết bổ sung nhân sự cho các phòng ban', '2025-12-06', '2025-12-06', NULL, 1, 3, 1, 6, 1, '2025-12-06 08:39:13', '{\"2\":\"9\",\"3\":\"10\",\"4\":\"7\",\"5\":\"6\"}', 5, 1),
(2, 'VB-NQ-12382323', '002/122025/1206-NQO123', 'Văn bản nghị quyết bổ sung thông tin dữ liệu đại học', 2, 'Văn bản nghị quyết bổ sung thông tin dữ liệu đại học', '2025-12-06', '2025-12-06', NULL, 6, 3, 6, 6, 1, '2025-12-06 08:48:14', '{\"2\":\"9\",\"3\":\"10\",\"4\":\"7\",\"5\":\"8\"}', 5, 16),
(3, 'VB-NQ-123887231', '003/122025/1206-NQLOIKW', 'Văn bản nghị quyết số 8297', 5, 'Văn bản nghị quyết số 8297', '2025-12-06', '2025-12-06', NULL, 6, 3, 6, 6, 1, '2025-12-06 09:01:24', '{\"2\":\"6\",\"3\":\"6\",\"4\":\"6\",\"5\":\"6\"}', 5, 17),
(4, 'VBNB/NQ-28100', 'VBNB/NQ-2810-2', 'Văn bản xem xét cho sinh viên báo cáo', 4, 'Xem xét cho sinh viên đủ điều kiện ra hội đồng', '2025-12-08', '2025-12-09', NULL, 6, 3, 6, 6, 1, '2025-12-08 08:33:10', '{\"2\":\"10\",\"3\":\"1\",\"4\":\"6\",\"5\":\"8\"}', 5, 19),
(5, 'VBNB/NQ-0912', 'VBNB/NQ-0912-1', 'Văn bản nghị  quyết sổ tay', 2, 'Nghị quyết làm cuốn sổ tay cho sinh viên', '2025-12-08', '2025-12-09', NULL, 1, 3, 1, 6, 1, '2025-12-09 02:07:21', '{\"2\":\"9\",\"3\":\"8\",\"4\":\"10\",\"5\":\"1\"}', 5, 20),
(6, 'VBNB/NQ-0912-1', 'VBNB/NQ-0912-2', 'Văn bản Quyết định cho thôi việc', 1, 'Cho thoi việc', '2025-12-09', '2025-12-10', NULL, 1, 3, 1, 6, 1, '2025-12-09 07:49:11', '{\"2\":\"9\",\"3\":\"9\",\"4\":\"10\",\"5\":\"1\"}', 5, 21),
(7, 'VBNB/NQ-111225-2', '005/11122025/SVB-NQ-123', 'Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập', 4, '', '2025-12-11', '2025-12-14', NULL, 1, 3, 1, 6, 1, '2025-12-11 14:12:12', '{\"2\":\"10\",\"3\":\"6\",\"4\":\"9\",\"5\":\"1\"}', 5, 23);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vanbanduthao_phongban`
--

CREATE TABLE `vanbanduthao_phongban` (
  `ID` int(11) NOT NULL,
  `IDVanBanDuThao` int(11) NOT NULL,
  `IDPhongBan` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `vanbanduthao_phongban`
--

INSERT INTO `vanbanduthao_phongban` (`ID`, `IDVanBanDuThao`, `IDPhongBan`) VALUES
(1, 1, 1),
(12, 1, 4),
(10, 1, 5),
(8, 1, 6),
(13, 1, 7),
(7, 1, 8),
(9, 1, 9),
(11, 1, 10),
(4, 1, 11),
(5, 1, 12),
(6, 1, 13),
(3, 1, 14),
(2, 1, 15),
(14, 2, 1),
(25, 2, 4),
(23, 2, 5),
(21, 2, 6),
(26, 2, 7),
(20, 2, 8),
(22, 2, 9),
(24, 2, 10),
(17, 2, 11),
(18, 2, 12),
(19, 2, 13),
(16, 2, 14),
(15, 2, 15),
(27, 3, 1),
(38, 3, 4),
(36, 3, 5),
(34, 3, 6),
(39, 3, 7),
(33, 3, 8),
(35, 3, 9),
(37, 3, 10),
(30, 3, 11),
(31, 3, 12),
(32, 3, 13),
(29, 3, 14),
(28, 3, 15),
(40, 4, 1),
(41, 5, 1),
(43, 5, 14),
(42, 5, 15),
(44, 6, 1),
(47, 6, 11),
(46, 6, 14),
(45, 6, 15),
(48, 7, 17);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vanban_phongban`
--

CREATE TABLE `vanban_phongban` (
  `ID` int(11) NOT NULL,
  `IDVanBan` int(11) NOT NULL,
  `IDPhongBan` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `vanban_phongban`
--

INSERT INTO `vanban_phongban` (`ID`, `IDVanBan`, `IDPhongBan`) VALUES
(1, 25, 1),
(2, 26, 1),
(3, 26, 4),
(4, 26, 5),
(5, 26, 6),
(6, 26, 7),
(7, 26, 8),
(8, 26, 9),
(9, 26, 10),
(10, 26, 11),
(11, 26, 12),
(12, 26, 13),
(13, 26, 14),
(14, 26, 15),
(15, 26, 17);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vb_chunks`
--

CREATE TABLE `vb_chunks` (
  `id` bigint(20) NOT NULL,
  `vanban_id` int(11) NOT NULL,
  `chunk_text` longtext NOT NULL,
  `embedding` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`embedding`)),
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `vb_chunks`
--

INSERT INTO `vb_chunks` (`id`, `vanban_id`, `chunk_text`, `embedding`, `created_at`) VALUES
(12, 23, 'VĂN BẢN: Văn bản bổ sung thông tin về quyết định nâng cao chất lượng học tập\nSố: 005/11122025/SVB-NQ-123\nNgày: 2025-12-11\n\nHihi [C01] [01]', '[]', '2025-12-11 21:27:36'),
(13, 22, 'VĂN BẢN: Đề cương môn học lập trình web\nSố: 004/11122025/SVB-DCMH\nNgày: 2025-12-11\nNội dung: Đề cương môn học lập trình web\n\nNGHỊ ĐỊNH Về Nội Dung Hoạt Động và Quy Định Trong Trường Học Căn cứ Luật Giáo dục ; căn cứ Luật Trẻ em ; căn cứ các văn bản pháp luật hiện hành , Chính phủ ban hành Nghị định về nội dung hoạt động và quy định trong cơ sở giáo dục . Chương I: QUY ĐỊNH CHUNG Điều 1. Phạm vi điều chỉnh Nghị định này quy định về nội dung giảng dạy , học tập , hoạt động ngoại khóa , quy tắc ứng xử và trách nhiệm của giáo viên , học sinh trong cơ sở giáo dục . Chương II: NỘI DUNG GIÁO DỤC Điều 2. Nội dung chương trình học 1. Nội dung chương trình phải bảo đảm tính khoa học , hiện đại và phù hợp với từng cấp học . 2. Tăng cường giáo dục đạo đức , kỹ năng sống , an toàn trường học . 3. Tổ chức các hoạt động ngoại khóa nhằm phát triển toàn diện cho học sinh . Chương III: QUY TẮC ỨNG XỬ Điều 3. Quy tắc ứng xử trong trường học 1. Giáo viên , học sinh phải tôn trọng lẫn nhau , ứng xử văn minh . 2. Nghiêm cấm bạo lực học đường dưới mọi hình thức . 3. Nhà trường có trách nhiệm xây dựng môi trường giáo dục an toàn , lành mạnh . [C01]', '[]', '2025-12-11 21:27:36'),
(15, 21, 'VĂN BẢN: Văn bản Quyết định cho thôi việc\nSố: VBNB/NQ-0912-2\nNgày: 2025-12-09\n\nHihi [C01] [01]', '[]', '2025-12-11 21:27:36'),
(17, 20, 'VĂN BẢN: Văn bản nghị  quyết sổ tay\nSố: VBNB/NQ-0912-1\nNgày: 2025-12-08\n\nBÁO CÁO TIẾN ĐỘ THỰC HIỆN ĐỒ ÁN TỐT NGHIỆP Ngành: Công nghệ Phần mềm Sinh viên thực hiện: Trần Nguyễn Thanh Trúc MSSV: 1050080247 Lớp :10_ĐH_CNPM3 Giảng viên hướng dẫn: TS. Dương Thị Thúy Nga Tên đề tài: Xây dựng hệ thống web eoffice hỗ trợ quản lý văn bản và công việc khoa công nghệ thông tin Ngày nộp báo cáo: 24/10/2025 I. CÁC CHỨC NĂNG ĐÃ THỰC HIỆN DCMS 1. Chức năng: Đăng nhập hệ thống Mô tả: Cho phép người dùng đăng nhập bằng tài khoản. Trạng thái: Hoàn thành 2. Chức năng: Trang tổng quan Trạng thái: Hoàn thành 3. Chức năng: Quản lý phòng ban Trạng thái: Hoàn thành 4. Chức năng: Quản lý chức vụ Trạng thái: Hoàn thành 5. Chức năng: Quản lý loại văn bản Trạng thái: Hoàn thành 6. Chức năng: Quản lý người dùng Trạng thái: Hoàn thành 7. Chức năng: Quản lý nhóm người dùng Trạng thái: Hoàn thành 8. Chức năng: Luồng upload văn bản trực tiếp Trạng thái: Hoàn thành 9. Chức năng: Luồng trình ký văn bản dự thảo trình phê duyệt Trạng thái: Hoàn thành 10. Chức năng: Quản lý chữ ký số người dùng Trạng thái: Hoàn thành 11. Chức năng: Xem và phê duyêt văn bản Trạng thái: Hoàn thành 12. Chức năng: Màn hình ban hành văn bản dự thảo sau phê duyệt Trạng thái: Hoàn thành 13. Chức năng: Màn hình theo dõi các văn bản cần ban hành Trạng thái: Hoàn thành 14. Chức năng: Danh sách theo dõi các văn bản đã ban hành Trạng thái: Hoàn thành 15. Chức năng: Xem chi tiết văn bản chính thức Trạng thái: Hoàn thành 16. Chức năng: Danh sách theo dõi các văn bản đã ban hành Trạng thái: Hoàn thành 17. Chức năng: Danh sách theo dõi các văn', '[]', '2025-12-11 21:27:36'),
(18, 20, 'bản dự thảo chờ user phê duyệt Trạng thái: Hoàn thành 18. Chức năng: Quy trình trình ký Trạng thái: Hoàn thành 19. Chức năng: Quản lý quyền thấy menu Trạng thái: Hoàn thành 20. Chức năng: Quản lý địa điểm họp Trạng thái: Hoàn thành 21. Chức năng: Quản lý phòng họp Trạng thái: Hoàn thành 22. Chức năng: Đăng ký phòng họp - lịch họp Trạng thái: Hoàn thành 23. Chức năng: Xem lịch họp của công ty Trạng thái: Hoàn thành 24. Chức năng: Xem lịch họp cá nhân Trạng thái: Đang update giao diện 25. Chức năng: Xem thông tin cá nhân Trạng thái: Hoàn thành PORTAL 1. Chức năng: Màn hình tìm kiếm và tổng quan tra cứu văn bản Trạng thái: Hoàn thành 2. Chức năng: Tìm kiếm văn bản nâng cao Trạng thái: Hoàn thành 3. Chức năng: Xem chi tiết văn bản portal Trạng thái: Hoàn thành 4. Chức năng: Quản lý user Portal Trạng thái: Hoàn thành 5. Chức năng: in văn bản Trạng thái: Hoàn thành VI. NHẬN XÉT CỦA GIẢNG VIÊN HƯỚNG DẪN (Dành cho giảng viên nhận xét tiến độ)', '[]', '2025-12-11 21:27:36'),
(19, 19, 'VĂN BẢN: Văn bản xem xét cho sinh viên báo cáo\nSố: VBNB/NQ-2810-2\nNgày: 2025-12-08\n\nNGH Ị Đ Ị NH V ề N ộ i Dung Ho ạ t Đ ộ ng và Quy Đ ị nh Trong Trư ờ ng H ọ c Căn c ứ Lu ậ t Giáo d ụ c; căn c ứ Lu ậ t Tr ẻ em; căn c ứ các văn b ả n pháp lu ậ t hi ệ n hành, Chính ph ủ ban hành Ngh ị đ ị nh v ề n ộ i dung ho ạ t đ ộ ng và quy đ ị nh trong cơ s ở giáo d ụ c. Chương I: QUY Đ Ị NH CHUNG Đi ề u 1. Ph ạ m vi đi ề u ch ỉ nh Ngh ị đ ị nh này quy đ ị nh v ề n ộ i dung gi ả ng d ạ y, h ọ c t ậ p, ho ạ t đ ộ ng ngo ạ i khóa, quy t ắ c ứ ng x ử và trách nhi ệ m c ủ a giáo viên, h ọ c sinh trong cơ s ở giáo d ụ c. Chương II: N Ộ I DUNG GIÁO D Ụ C Đi ề u 2. N ộ i dung chương trình h ọ c 1. N ộ i dung chương trình ph ả i b ả o đ ả m tính khoa h ọ c, hi ệ n đ ạ i và phù h ợ p v ớ i t ừ ng c ấ p h ọ c. 2. Tăng cư ờ ng giáo d ụ c đ ạ o đ ứ c, k ỹ năng s ố ng, an toàn trư ờ ng h ọ c. 3. T ổ ch ứ c các ho ạ t đ ộ ng ngo ạ i khóa nh ằ m phát tri ể n toàn di ệ n cho h ọ c sinh. Chương III: QUY T Ắ C Ứ NG X Ử Đi ề u 3. Quy t ắ c ứ ng x ử trong trư ờ ng h ọ c 1. Giáo viên, h ọ c sinh ph ả i tôn tr ọ ng l ẫ n nhau, ứ ng x ử văn minh. 2. Nghiêm c ấ m b ạ o l ự c h ọ c đư ờ ng dư ớ i m ọ i hình th ứ c. 3. Nhà trư ờ ng có trách nhi ệ m xây d ự ng môi trư ờ ng giáo d ụ c an toàn, lành m ạ nh. Chương IV: T Ổ CH Ứ C TH Ự C HI Ệ N Đi ề u 4. Trách nhi ệ m c ủ a các cơ quan, t ổ ch ứ c 1. B ộ Giáo d ụ c và Đào t ạ o hư ớ ng d ẫ n th ự c hi ệ n Ngh ị đ ị nh này. 2. Các cơ s ở giáo d ụ c ph ổ bi ế n và tri ể n khai các n ộ i dung theo quy đ ị nh. [C01]', '[]', '2025-12-11 21:27:36'),
(20, 18, 'VĂN BẢN: văn bản nghị quyết thảo luận ý kiến tăng học phí năm học 2026\nSố: 004/061225/OIYUUU\nNgày: 2025-12-07\n\nNGH Ị Đ Ị NH V ề N ộ i Dung Ho ạ t Đ ộ ng và Quy Đ ị nh Trong Trư ờ ng H ọ c Căn c ứ Lu ậ t Giáo d ụ c; căn c ứ Lu ậ t Tr ẻ em; căn c ứ các văn b ả n pháp lu ậ t hi ệ n hành, Chính ph ủ ban hành Ngh ị đ ị nh v ề n ộ i dung ho ạ t đ ộ ng và quy đ ị nh trong cơ s ở giáo d ụ c. Chương I: QUY Đ Ị NH CHUNG Đi ề u 1. Ph ạ m vi đi ề u ch ỉ nh Ngh ị đ ị nh này quy đ ị nh v ề n ộ i dung gi ả ng d ạ y, h ọ c t ậ p, ho ạ t đ ộ ng ngo ạ i khóa, quy t ắ c ứ ng x ử và trách nhi ệ m c ủ a giáo viên, h ọ c sinh trong cơ s ở giáo d ụ c. Chương II: N Ộ I DUNG GIÁO D Ụ C Đi ề u 2. N ộ i dung chương trình h ọ c 1. N ộ i dung chương trình ph ả i b ả o đ ả m tính khoa h ọ c, hi ệ n đ ạ i và phù h ợ p v ớ i t ừ ng c ấ p h ọ c. 2. Tăng cư ờ ng giáo d ụ c đ ạ o đ ứ c, k ỹ năng s ố ng, an toàn trư ờ ng h ọ c. 3. T ổ ch ứ c các ho ạ t đ ộ ng ngo ạ i khóa nh ằ m phát tri ể n toàn di ệ n cho h ọ c sinh. Chương III: QUY T Ắ C Ứ NG X Ử Đi ề u 3. Quy t ắ c ứ ng x ử trong trư ờ ng h ọ c 1. Giáo viên, h ọ c sinh ph ả i tôn tr ọ ng l ẫ n nhau, ứ ng x ử văn minh. 2. Nghiêm c ấ m b ạ o l ự c h ọ c đư ờ ng dư ớ i m ọ i hình th ứ c. 3. Nhà trư ờ ng có trách nhi ệ m xây d ự ng môi trư ờ ng giáo d ụ c an toàn, lành m ạ nh. Chương IV: T Ổ CH Ứ C TH Ự C HI Ệ N Đi ề u 4. Trách nhi ệ m c ủ a các cơ quan, t ổ ch ứ c 1. B ộ Giáo d ụ c và Đào t ạ o hư ớ ng d ẫ n th ự c hi ệ n Ngh ị đ ị nh này. 2. Các cơ s ở giáo d ụ c ph ổ bi ế n và tri ể n khai các n ộ i dung theo quy đ ị nh. [C01]', '[]', '2025-12-11 21:27:36'),
(21, 17, 'VĂN BẢN: Văn bản nghị quyết số 8297\nSố: 003/122025/1206-NQLOIKW\nNgày: 2025-12-06\n\nNGH Ị Đ Ị NH V ề N ộ i Dung Ho ạ t Đ ộ ng và Quy Đ ị nh Trong Trư ờ ng H ọ c Căn c ứ Lu ậ t Giáo d ụ c; căn c ứ Lu ậ t Tr ẻ em; căn c ứ các văn b ả n pháp lu ậ t hi ệ n hành, Chính ph ủ ban hành Ngh ị đ ị nh v ề n ộ i dung ho ạ t đ ộ ng và quy đ ị nh trong cơ s ở giáo d ụ c. Chương I: QUY Đ Ị NH CHUNG Đi ề u 1. Ph ạ m vi đi ề u ch ỉ nh Ngh ị đ ị nh này quy đ ị nh v ề n ộ i dung gi ả ng d ạ y, h ọ c t ậ p, ho ạ t đ ộ ng ngo ạ i khóa, quy t ắ c ứ ng x ử và trách nhi ệ m c ủ a giáo viên, h ọ c sinh trong cơ s ở giáo d ụ c. Chương II: N Ộ I DUNG GIÁO D Ụ C Đi ề u 2. N ộ i dung chương trình h ọ c 1. N ộ i dung chương trình ph ả i b ả o đ ả m tính khoa h ọ c, hi ệ n đ ạ i và phù h ợ p v ớ i t ừ ng c ấ p h ọ c. 2. Tăng cư ờ ng giáo d ụ c đ ạ o đ ứ c, k ỹ năng s ố ng, an toàn trư ờ ng h ọ c. 3. T ổ ch ứ c các ho ạ t đ ộ ng ngo ạ i khóa nh ằ m phát tri ể n toàn di ệ n cho h ọ c sinh. Chương III: QUY T Ắ C Ứ NG X Ử Đi ề u 3. Quy t ắ c ứ ng x ử trong trư ờ ng h ọ c 1. Giáo viên, h ọ c sinh ph ả i tôn tr ọ ng l ẫ n nhau, ứ ng x ử văn minh. 2. Nghiêm c ấ m b ạ o l ự c h ọ c đư ờ ng dư ớ i m ọ i hình th ứ c. 3. Nhà trư ờ ng có trách nhi ệ m xây d ự ng môi trư ờ ng giáo d ụ c an toàn, lành m ạ nh. Chương IV: T Ổ CH Ứ C TH Ự C HI Ệ N Đi ề u 4. Trách nhi ệ m c ủ a các cơ quan, t ổ ch ứ c 1. B ộ Giáo d ụ c và Đào t ạ o hư ớ ng d ẫ n th ự c hi ệ n Ngh ị đ ị nh này. 2. Các cơ s ở giáo d ụ c ph ổ bi ế n và tri ể n khai các n ộ i dung theo quy đ ị nh. [C01]', '[]', '2025-12-11 21:27:36'),
(22, 16, 'VĂN BẢN: Văn bản nghị quyết bổ sung thông tin dữ liệu đại học\nSố: 002/122025/1206-NQO123\nNgày: 2025-12-06\n\nNGH Ị Đ Ị NH V ề N ộ i Dung Ho ạ t Đ ộ ng và Quy Đ ị nh Trong Trư ờ ng H ọ c Căn c ứ Lu ậ t Giáo d ụ c; căn c ứ Lu ậ t Tr ẻ em; căn c ứ các văn b ả n pháp lu ậ t hi ệ n hành, Chính ph ủ ban hành Ngh ị đ ị nh v ề n ộ i dung ho ạ t đ ộ ng và quy đ ị nh trong cơ s ở giáo d ụ c. Chương I: QUY Đ Ị NH CHUNG Đi ề u 1. Ph ạ m vi đi ề u ch ỉ nh Ngh ị đ ị nh này quy đ ị nh v ề n ộ i dung gi ả ng d ạ y, h ọ c t ậ p, ho ạ t đ ộ ng ngo ạ i khóa, quy t ắ c ứ ng x ử và trách nhi ệ m c ủ a giáo viên, h ọ c sinh trong cơ s ở giáo d ụ c. Chương II: N Ộ I DUNG GIÁO D Ụ C Đi ề u 2. N ộ i dung chương trình h ọ c 1. N ộ i dung chương trình ph ả i b ả o đ ả m tính khoa h ọ c, hi ệ n đ ạ i và phù h ợ p v ớ i t ừ ng c ấ p h ọ c. 2. Tăng cư ờ ng giáo d ụ c đ ạ o đ ứ c, k ỹ năng s ố ng, an toàn trư ờ ng h ọ c. 3. T ổ ch ứ c các ho ạ t đ ộ ng ngo ạ i khóa nh ằ m phát tri ể n toàn di ệ n cho h ọ c sinh. Chương III: QUY T Ắ C Ứ NG X Ử Đi ề u 3. Quy t ắ c ứ ng x ử trong trư ờ ng h ọ c 1. Giáo viên, h ọ c sinh ph ả i tôn tr ọ ng l ẫ n nhau, ứ ng x ử văn minh. 2. Nghiêm c ấ m b ạ o l ự c h ọ c đư ờ ng dư ớ i m ọ i hình th ứ c. 3. Nhà trư ờ ng có trách nhi ệ m xây d ự ng môi trư ờ ng giáo d ụ c an toàn, lành m ạ nh. Chương IV: T Ổ CH Ứ C TH Ự C HI Ệ N Đi ề u 4. Trách nhi ệ m c ủ a các cơ quan, t ổ ch ứ c 1. B ộ Giáo d ụ c và Đào t ạ o hư ớ ng d ẫ n th ự c hi ệ n Ngh ị đ ị nh này. 2. Các cơ s ở giáo d ụ c ph ổ bi ế n và tri ể n khai các n ộ i dung theo quy đ ị nh. [C01]', '[]', '2025-12-11 21:27:36'),
(23, 1, 'VĂN BẢN: Văn bản nghị quyết bổ sung nhân sự cho các phòng ban\nSố: 001/122025/1206-NQTH\nNgày: 2025-12-06\n\nNGHỊ ĐỊNH Về Nội Dung Hoạt Động và Quy Định Trong Trường Học Căn cứ Luật Giáo dục; căn cứ Luật Trẻ em; căn cứ các văn bản pháp luật hiện hành, Chính phủ ban hành Nghị định về nội dung hoạt động và quy định trong cơ sở giáo dục. Chương I: QUY ĐỊNH CHUNG Điều 1. Phạm vi điều chỉnh Nghị định này quy định về nội dung giảng dạy, học tập, hoạt động ngoại khóa, quy tắc ứng xử và trách nhiệm của giáo viên, học sinh trong cơ sở giáo dục. Chương II: NỘI DUNG GIÁO DỤC Điều 2. Nội dung chương trình học 1. Nội dung chương trình phải bảo đảm tính khoa học, hiện đại và phù hợp với từng cấp học. 2. Tăng cường giáo dục đạo đức, kỹ năng sống, an toàn trường học. 3. Tổ chức các hoạt động ngoại khóa nhằm phát triển toàn diện cho học sinh. Chương III: QUY TẮC ỨNG XỬ Điều 3. Quy tắc ứng xử trong trường học 1. Giáo viên, học sinh phải tôn trọng lẫn nhau, ứng xử văn minh. 2. Nghiêm cấm bạo lực học đường dưới mọi hình thức. 3. Nhà trường có trách nhiệm xây dựng môi trường giáo dục an toàn, lành mạnh. Chương IV: TỔ CHỨC THỰC HIỆN Điều 4. Trách nhiệm của các cơ quan, tổ chức 1. Bộ Giáo dục và Đào tạo hướng dẫn thực hiện Nghị định này. 2. Các cơ sở giáo dục phổ biến và triển khai các nội dung theo quy định.', '[]', '2025-12-11 21:27:36');

-- --------------------------------------------------------

--
-- Cấu trúc đóng vai cho view `v_fileviewstats`
-- (See below for the actual view)
--
CREATE TABLE `v_fileviewstats` (
`IDTaiLieu` int(11)
,`TenFileOriginal` varchar(255)
,`MaVanBan` varchar(50)
,`TenVanBan` varchar(255)
,`TongLuotXem` bigint(21)
,`LuotXem` decimal(22,0)
,`LuotTaiXuong` decimal(22,0)
,`LanXemCuoi` datetime
);

-- --------------------------------------------------------

--
-- Cấu trúc đóng vai cho view `v_menu_structure`
-- (See below for the actual view)
--
CREATE TABLE `v_menu_structure` (
`KeyMenu` varchar(100)
,`TenMenu` varchar(255)
,`Icon` varchar(100)
,`URL` varchar(255)
,`ParentKey` varchar(100)
,`TenMenuCha` varchar(255)
,`ThuTu` int(11)
,`TrangThai` tinyint(4)
,`SoNhomCoQuyen` bigint(21)
);

-- --------------------------------------------------------

--
-- Cấu trúc đóng vai cho view `v_phanquyen_nhom`
-- (See below for the actual view)
--
CREATE TABLE `v_phanquyen_nhom` (
`ID` int(11)
,`IDNhom` int(11)
,`TenNhom` varchar(255)
,`MenuKey` varchar(100)
,`NgayTao` timestamp
,`NgayCapNhat` timestamp
,`SoNguoiDung` bigint(21)
);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `yeucauphanquyenvanban`
--

CREATE TABLE `yeucauphanquyenvanban` (
  `ID` int(11) NOT NULL,
  `IDVanBanChinhThuc` int(11) NOT NULL,
  `IDNguoiYeuCau` int(11) NOT NULL,
  `IDPhongBanNguoiYeuCau` int(11) NOT NULL,
  `LyDoYeuCau` text DEFAULT NULL,
  `NgayYeuCau` datetime DEFAULT current_timestamp(),
  `TrangThai` enum('cho_duyet','da_duyet','tu_choi') DEFAULT 'cho_duyet',
  `IDNguoiXuLy` int(11) DEFAULT NULL,
  `NgayXuLy` datetime DEFAULT NULL,
  `GhiChuXuLy` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `yeucauphanquyenvanban`
--

INSERT INTO `yeucauphanquyenvanban` (`ID`, `IDVanBanChinhThuc`, `IDNguoiYeuCau`, `IDPhongBanNguoiYeuCau`, `LyDoYeuCau`, `NgayYeuCau`, `TrangThai`, `IDNguoiXuLy`, `NgayXuLy`, `GhiChuXuLy`) VALUES
(1, 1, 7, 1, 'Tôi cần xem', '2025-12-06 13:53:42', 'da_duyet', 1, '2025-12-06 13:54:21', ''),
(2, 20, 20, 17, 'Tôi cần cấp quyền xem văn bản này', '2025-12-11 21:31:34', 'da_duyet', 1, '2025-12-11 21:31:55', 'Đã cấp');

-- --------------------------------------------------------

--
-- Cấu trúc cho view `v_fileviewstats`
--
DROP TABLE IF EXISTS `v_fileviewstats`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_fileviewstats`  AS SELECT `tl`.`ID` AS `IDTaiLieu`, `tl`.`TenFileOriginal` AS `TenFileOriginal`, `vdt`.`MaVanBan` AS `MaVanBan`, `vdt`.`TenVanBan` AS `TenVanBan`, count(`fv`.`ID`) AS `TongLuotXem`, sum(case when `fv`.`HanhDong` = 'view' then 1 else 0 end) AS `LuotXem`, sum(case when `fv`.`HanhDong` = 'download' then 1 else 0 end) AS `LuotTaiXuong`, max(`fv`.`NgayXem`) AS `LanXemCuoi` FROM ((`tailieuvanbanduthao` `tl` left join `fileviewer` `fv` on(`tl`.`ID` = `fv`.`IDTaiLieu`)) left join `vanbanduthao` `vdt` on(`tl`.`IDVanBanDuThao` = `vdt`.`ID`)) GROUP BY `tl`.`ID`, `tl`.`TenFileOriginal`, `vdt`.`MaVanBan`, `vdt`.`TenVanBan` ;

-- --------------------------------------------------------

--
-- Cấu trúc cho view `v_menu_structure`
--
DROP TABLE IF EXISTS `v_menu_structure`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_menu_structure`  AS SELECT `m`.`KeyMenu` AS `KeyMenu`, `m`.`TenMenu` AS `TenMenu`, `m`.`Icon` AS `Icon`, `m`.`URL` AS `URL`, `m`.`ParentKey` AS `ParentKey`, `p`.`TenMenu` AS `TenMenuCha`, `m`.`ThuTu` AS `ThuTu`, `m`.`TrangThai` AS `TrangThai`, count(`pq`.`ID`) AS `SoNhomCoQuyen` FROM ((`menu` `m` left join `menu` `p` on(`m`.`ParentKey` = `p`.`KeyMenu`)) left join `phanquyen_nhom` `pq` on(`m`.`KeyMenu` = `pq`.`MenuKey`)) GROUP BY `m`.`ID`, `m`.`KeyMenu`, `m`.`TenMenu`, `m`.`Icon`, `m`.`URL`, `m`.`ParentKey`, `p`.`TenMenu`, `m`.`ThuTu`, `m`.`TrangThai` ORDER BY `m`.`ThuTu` ASC, `m`.`KeyMenu` ASC ;

-- --------------------------------------------------------

--
-- Cấu trúc cho view `v_phanquyen_nhom`
--
DROP TABLE IF EXISTS `v_phanquyen_nhom`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_phanquyen_nhom`  AS SELECT `pq`.`ID` AS `ID`, `pq`.`IDNhom` AS `IDNhom`, `n`.`TenNhom` AS `TenNhom`, `pq`.`MenuKey` AS `MenuKey`, `pq`.`NgayTao` AS `NgayTao`, `pq`.`NgayCapNhat` AS `NgayCapNhat`, count(`nnd`.`IDNguoiDung`) AS `SoNguoiDung` FROM ((`phanquyen_nhom` `pq` join `nhom` `n` on(`pq`.`IDNhom` = `n`.`ID`)) left join `nhomnguoidung` `nnd` on(`n`.`ID` = `nnd`.`IDNhom`)) GROUP BY `pq`.`ID`, `pq`.`IDNhom`, `n`.`TenNhom`, `pq`.`MenuKey`, `pq`.`NgayTao`, `pq`.`NgayCapNhat` ORDER BY `n`.`TenNhom` ASC, `pq`.`MenuKey` ASC ;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `activitylog`
--
ALTER TABLE `activitylog`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `idx_activity_user` (`IDNguoiDung`,`NgayTao`),
  ADD KEY `idx_activity_date` (`NgayTao`);

--
-- Chỉ mục cho bảng `chucvu`
--
ALTER TABLE `chucvu`
  ADD PRIMARY KEY (`ID`);

--
-- Chỉ mục cho bảng `chukynguoidung`
--
ALTER TABLE `chukynguoidung`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDNguoiDung` (`IDNguoiDung`);

--
-- Chỉ mục cho bảng `congviec`
--
ALTER TABLE `congviec`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `idx_congviec_nguoigiao` (`IDNguoiGiao`),
  ADD KEY `idx_congviec_trangthai` (`TrangThai`),
  ADD KEY `idx_congviec_ngayketthuc` (`NgayKetThuc`);

--
-- Chỉ mục cho bảng `congviec_binhluan`
--
ALTER TABLE `congviec_binhluan`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDCongViec` (`IDCongViec`),
  ADD KEY `IDNguoiDung` (`IDNguoiDung`);

--
-- Chỉ mục cho bảng `congviec_capnhattiendo`
--
ALTER TABLE `congviec_capnhattiendo`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDNguoiDung` (`IDNguoiDung`),
  ADD KEY `idx_capnhat_tiendoi` (`IDCongViec`,`NgayCapNhat`);

--
-- Chỉ mục cho bảng `congviec_capnhattiendo_file`
--
ALTER TABLE `congviec_capnhattiendo_file`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDCapNhat` (`IDCapNhat`);

--
-- Chỉ mục cho bảng `congviec_lichsu`
--
ALTER TABLE `congviec_lichsu`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDCongViec` (`IDCongViec`),
  ADD KEY `IDNguoiDung` (`IDNguoiDung`);

--
-- Chỉ mục cho bảng `congviec_nguoinhan`
--
ALTER TABLE `congviec_nguoinhan`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `unique_congviec_nguoi` (`IDCongViec`,`IDNguoiNhan`),
  ADD KEY `idx_congviec_nguoinhan_idnguoinhan` (`IDNguoiNhan`),
  ADD KEY `idx_congviec_nguoinhan_trangthai` (`TrangThaiCaNhan`),
  ADD KEY `fk_nguoi_chuyen_den` (`IDNguoiChuyenDen`),
  ADD KEY `idx_congviec_nguoinhan_dachuyen` (`DaChuyenXuLy`);

--
-- Chỉ mục cho bảng `congviec_tailieu`
--
ALTER TABLE `congviec_tailieu`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDCongViec` (`IDCongViec`),
  ADD KEY `IDNguoiTai` (`IDNguoiTai`);

--
-- Chỉ mục cho bảng `diadiemhop`
--
ALTER TABLE `diadiemhop`
  ADD PRIMARY KEY (`ID`);

--
-- Chỉ mục cho bảng `fileviewer`
--
ALTER TABLE `fileviewer`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `idx_tailieu` (`IDTaiLieu`),
  ADD KEY `idx_nguoixem` (`IDNguoiXem`),
  ADD KEY `idx_ngayxem` (`NgayXem`);

--
-- Chỉ mục cho bảng `lichhop`
--
ALTER TABLE `lichhop`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `ID_PhongHop` (`ID_PhongHop`);

--
-- Chỉ mục cho bảng `lichsuluongchuyen`
--
ALTER TABLE `lichsuluongchuyen`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDBuocTruoc` (`IDBuocTruoc`),
  ADD KEY `IDBuocSau` (`IDBuocSau`),
  ADD KEY `IDNguoiChuyen` (`IDNguoiChuyen`),
  ADD KEY `idx_lichsu_vanban` (`IDVanBanDuThao`);

--
-- Chỉ mục cho bảng `loaitailieu`
--
ALTER TABLE `loaitailieu`
  ADD PRIMARY KEY (`ID`);

--
-- Chỉ mục cho bảng `loaitrinhky`
--
ALTER TABLE `loaitrinhky`
  ADD PRIMARY KEY (`ID`);

--
-- Chỉ mục cho bảng `loaivanban`
--
ALTER TABLE `loaivanban`
  ADD PRIMARY KEY (`ID`);

--
-- Chỉ mục cho bảng `logkyso`
--
ALTER TABLE `logkyso`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDVanBan` (`IDVanBan`),
  ADD KEY `IDNguoiKy` (`IDNguoiKy`);

--
-- Chỉ mục cho bảng `log_menu`
--
ALTER TABLE `log_menu`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `idx_nguoi` (`IDNguoiThucHien`),
  ADD KEY `idx_ngay` (`NgayThucHien`);

--
-- Chỉ mục cho bảng `log_phanquyen`
--
ALTER TABLE `log_phanquyen`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `idx_nguoi` (`IDNguoiThucHien`),
  ADD KEY `idx_ngay` (`NgayThucHien`);

--
-- Chỉ mục cho bảng `luongpheduyet`
--
ALTER TABLE `luongpheduyet`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `TenBuoc` (`TenBuoc`);

--
-- Chỉ mục cho bảng `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `KeyMenu` (`KeyMenu`),
  ADD KEY `idx_key` (`KeyMenu`),
  ADD KEY `idx_parent` (`ParentKey`),
  ADD KEY `idx_order` (`ThuTu`),
  ADD KEY `idx_status` (`TrangThai`);

--
-- Chỉ mục cho bảng `nguoidung`
--
ALTER TABLE `nguoidung`
  ADD PRIMARY KEY (`ID`);

--
-- Chỉ mục cho bảng `nhom`
--
ALTER TABLE `nhom`
  ADD PRIMARY KEY (`ID`);

--
-- Chỉ mục cho bảng `nhomnguoidung`
--
ALTER TABLE `nhomnguoidung`
  ADD PRIMARY KEY (`IDNhom`,`IDNguoiDung`),
  ADD KEY `IDNguoiDung` (`IDNguoiDung`);

--
-- Chỉ mục cho bảng `phanquyenmenu`
--
ALTER TABLE `phanquyenmenu`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDNhom` (`IDNhom`);

--
-- Chỉ mục cho bảng `phanquyen_nhom`
--
ALTER TABLE `phanquyen_nhom`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `unique_permission` (`IDNhom`,`MenuKey`),
  ADD KEY `idx_nhom` (`IDNhom`),
  ADD KEY `idx_menukey` (`MenuKey`);

--
-- Chỉ mục cho bảng `phieupheduyet`
--
ALTER TABLE `phieupheduyet`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `unique_phieu` (`IDVanBanDuThao`,`IDBuoc`),
  ADD KEY `IDBuoc` (`IDBuoc`),
  ADD KEY `IDNguoiPheDuyet` (`IDNguoiPheDuyet`),
  ADD KEY `idx_phieu_trangthai` (`TrangThaiBuoc`);

--
-- Chỉ mục cho bảng `phongban`
--
ALTER TABLE `phongban`
  ADD PRIMARY KEY (`ID`);

--
-- Chỉ mục cho bảng `phonghop`
--
ALTER TABLE `phonghop`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `ID_DiaDiem` (`ID_DiaDiem`);

--
-- Chỉ mục cho bảng `portaladmin`
--
ALTER TABLE `portaladmin`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `unique_admin` (`IDNguoiDung`);

--
-- Chỉ mục cho bảng `tailieu`
--
ALTER TABLE `tailieu`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDVanBan` (`IDVanBan`),
  ADD KEY `IDLoaiTaiLieu` (`IDLoaiTaiLieu`);

--
-- Chỉ mục cho bảng `tailieuvanbanchinhthuc`
--
ALTER TABLE `tailieuvanbanchinhthuc`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDVanBanChinhThuc` (`IDVanBanChinhThuc`),
  ADD KEY `IDLoaiTaiLieu` (`IDLoaiTaiLieu`);

--
-- Chỉ mục cho bảng `tailieuvanbanduthao`
--
ALTER TABLE `tailieuvanbanduthao`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDVanBanDuThao` (`IDVanBanDuThao`),
  ADD KEY `IDLoaiTaiLieu` (`IDLoaiTaiLieu`);

--
-- Chỉ mục cho bảng `thamgiahop`
--
ALTER TABLE `thamgiahop`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `ID_LichHop` (`ID_LichHop`,`ID_NguoiThamGia`),
  ADD KEY `ID_NguoiThamGia` (`ID_NguoiThamGia`);

--
-- Chỉ mục cho bảng `thamsohethong`
--
ALTER TABLE `thamsohethong`
  ADD PRIMARY KEY (`Key`);

--
-- Chỉ mục cho bảng `thongbao`
--
ALTER TABLE `thongbao`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDVanBanDuThao` (`IDVanBanDuThao`),
  ADD KEY `idx_thongbao_nhan` (`IDNguoiNhan`,`DaDoc`),
  ADD KEY `idx_thongbao_idcongviec` (`IDCongViec`);

--
-- Chỉ mục cho bảng `thongtinchitiet`
--
ALTER TABLE `thongtinchitiet`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_thongtin_phongban` (`IDPhongBan`),
  ADD KEY `fk_thongtin_chucvu` (`IDChucVu`),
  ADD KEY `fk_thongtin_nhom` (`IDNhom`);

--
-- Chỉ mục cho bảng `trinhky`
--
ALTER TABLE `trinhky`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `MaTrinhKy` (`MaTrinhKy`),
  ADD KEY `IDLoaiTrinhKy` (`IDLoaiTrinhKy`),
  ADD KEY `IDNguoiXemXet1` (`IDNguoiXemXet1`),
  ADD KEY `IDNguoiXemXet2` (`IDNguoiXemXet2`),
  ADD KEY `IDNguoiPheDuyet` (`IDNguoiPheDuyet`),
  ADD KEY `idx_trangthai` (`TrangThai`,`BuocHienTai`),
  ADD KEY `idx_nguoitao` (`IDNguoiTao`);

--
-- Chỉ mục cho bảng `trinhky_tailieu`
--
ALTER TABLE `trinhky_tailieu`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `idx_trinhky` (`IDTrinhKy`);

--
-- Chỉ mục cho bảng `trinhky_thongbao`
--
ALTER TABLE `trinhky_thongbao`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDTrinhKy` (`IDTrinhKy`),
  ADD KEY `idx_nguoinhan` (`IDNguoiNhan`,`DaDoc`);

--
-- Chỉ mục cho bảng `trinhky_xuly`
--
ALTER TABLE `trinhky_xuly`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDNguoiXuLy` (`IDNguoiXuLy`),
  ADD KEY `idx_trinhky` (`IDTrinhKy`,`Buoc`);

--
-- Chỉ mục cho bảng `vanban`
--
ALTER TABLE `vanban`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDLoaiVanBan` (`IDLoaiVanBan`),
  ADD KEY `IDNguoiSoan` (`IDNguoiSoan`),
  ADD KEY `IDChucVu_NguoiSoan` (`IDChucVu_NguoiSoan`),
  ADD KEY `IDPhongBan_NguoiSoan` (`IDPhongBan_NguoiSoan`),
  ADD KEY `IDVanBanChinhThuc` (`IDVanBanChinhThuc`);

--
-- Chỉ mục cho bảng `vanbanchinhthuc`
--
ALTER TABLE `vanbanchinhthuc`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `MaVanBan` (`MaVanBan`),
  ADD UNIQUE KEY `SoVanBan` (`SoVanBan`),
  ADD KEY `IDVanBanGoc` (`IDVanBanGoc`),
  ADD KEY `IDLoaiVanBan` (`IDLoaiVanBan`),
  ADD KEY `IDNguoiKy` (`IDNguoiKy`),
  ADD KEY `IDNguoiTao` (`IDNguoiTao`),
  ADD KEY `IDVanBanDuThao` (`IDVanBanDuThao`);

--
-- Chỉ mục cho bảng `vanbanchinhthuc_phongban`
--
ALTER TABLE `vanbanchinhthuc_phongban`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `unique_vanban_phongban` (`IDVanBanChinhThuc`,`IDPhongBan`),
  ADD KEY `IDPhongBan` (`IDPhongBan`);

--
-- Chỉ mục cho bảng `vanbanduthao`
--
ALTER TABLE `vanbanduthao`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `MaVanBan` (`MaVanBan`),
  ADD KEY `IDLoaiVanBan` (`IDLoaiVanBan`),
  ADD KEY `IDNguoiTao` (`IDNguoiTao`),
  ADD KEY `IDNguoiSoan` (`IDNguoiSoan`),
  ADD KEY `IDChucVu_NguoiSoan` (`IDChucVu_NguoiSoan`),
  ADD KEY `IDPhongBan_NguoiSoan` (`IDPhongBan_NguoiSoan`),
  ADD KEY `idx_vanduthao_trangthai` (`TrangThai`),
  ADD KEY `idx_vanduthao_buoc_hientai` (`BuocHienTai`),
  ADD KEY `idx_vanduthao_trangthai_buoc` (`TrangThai`,`BuocHienTai`),
  ADD KEY `IDVanBanChinhThuc` (`IDVanBanChinhThuc`);

--
-- Chỉ mục cho bảng `vanbanduthao_phongban`
--
ALTER TABLE `vanbanduthao_phongban`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `unique_mapping` (`IDVanBanDuThao`,`IDPhongBan`),
  ADD KEY `IDPhongBan` (`IDPhongBan`);

--
-- Chỉ mục cho bảng `vanban_phongban`
--
ALTER TABLE `vanban_phongban`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDVanBan` (`IDVanBan`),
  ADD KEY `IDPhongBan` (`IDPhongBan`);

--
-- Chỉ mục cho bảng `vb_chunks`
--
ALTER TABLE `vb_chunks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_vanban` (`vanban_id`),
  ADD KEY `idx_created` (`created_at`);

--
-- Chỉ mục cho bảng `yeucauphanquyenvanban`
--
ALTER TABLE `yeucauphanquyenvanban`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `IDNguoiYeuCau` (`IDNguoiYeuCau`),
  ADD KEY `IDPhongBanNguoiYeuCau` (`IDPhongBanNguoiYeuCau`),
  ADD KEY `IDNguoiXuLy` (`IDNguoiXuLy`),
  ADD KEY `idx_trangthai` (`TrangThai`),
  ADD KEY `idx_ngayyeucau` (`NgayYeuCau`),
  ADD KEY `idx_vanban` (`IDVanBanChinhThuc`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `activitylog`
--
ALTER TABLE `activitylog`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `chucvu`
--
ALTER TABLE `chucvu`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT cho bảng `chukynguoidung`
--
ALTER TABLE `chukynguoidung`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `congviec`
--
ALTER TABLE `congviec`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `congviec_binhluan`
--
ALTER TABLE `congviec_binhluan`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `congviec_capnhattiendo`
--
ALTER TABLE `congviec_capnhattiendo`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `congviec_capnhattiendo_file`
--
ALTER TABLE `congviec_capnhattiendo_file`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `congviec_lichsu`
--
ALTER TABLE `congviec_lichsu`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT cho bảng `congviec_nguoinhan`
--
ALTER TABLE `congviec_nguoinhan`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `congviec_tailieu`
--
ALTER TABLE `congviec_tailieu`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `diadiemhop`
--
ALTER TABLE `diadiemhop`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `fileviewer`
--
ALTER TABLE `fileviewer`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT cho bảng `lichhop`
--
ALTER TABLE `lichhop`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT cho bảng `lichsuluongchuyen`
--
ALTER TABLE `lichsuluongchuyen`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT cho bảng `loaitailieu`
--
ALTER TABLE `loaitailieu`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `loaitrinhky`
--
ALTER TABLE `loaitrinhky`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `loaivanban`
--
ALTER TABLE `loaivanban`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT cho bảng `logkyso`
--
ALTER TABLE `logkyso`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT cho bảng `log_menu`
--
ALTER TABLE `log_menu`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `log_phanquyen`
--
ALTER TABLE `log_phanquyen`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `luongpheduyet`
--
ALTER TABLE `luongpheduyet`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `menu`
--
ALTER TABLE `menu`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT cho bảng `nguoidung`
--
ALTER TABLE `nguoidung`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT cho bảng `nhom`
--
ALTER TABLE `nhom`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `phanquyenmenu`
--
ALTER TABLE `phanquyenmenu`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `phanquyen_nhom`
--
ALTER TABLE `phanquyen_nhom`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=858;

--
-- AUTO_INCREMENT cho bảng `phieupheduyet`
--
ALTER TABLE `phieupheduyet`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT cho bảng `phongban`
--
ALTER TABLE `phongban`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT cho bảng `phonghop`
--
ALTER TABLE `phonghop`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `portaladmin`
--
ALTER TABLE `portaladmin`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `tailieu`
--
ALTER TABLE `tailieu`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT cho bảng `tailieuvanbanchinhthuc`
--
ALTER TABLE `tailieuvanbanchinhthuc`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `tailieuvanbanduthao`
--
ALTER TABLE `tailieuvanbanduthao`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `thamgiahop`
--
ALTER TABLE `thamgiahop`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `thongbao`
--
ALTER TABLE `thongbao`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=103;

--
-- AUTO_INCREMENT cho bảng `thongtinchitiet`
--
ALTER TABLE `thongtinchitiet`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `trinhky`
--
ALTER TABLE `trinhky`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `trinhky_tailieu`
--
ALTER TABLE `trinhky_tailieu`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `trinhky_thongbao`
--
ALTER TABLE `trinhky_thongbao`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `trinhky_xuly`
--
ALTER TABLE `trinhky_xuly`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `vanban`
--
ALTER TABLE `vanban`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT cho bảng `vanbanchinhthuc`
--
ALTER TABLE `vanbanchinhthuc`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT cho bảng `vanbanchinhthuc_phongban`
--
ALTER TABLE `vanbanchinhthuc_phongban`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=282;

--
-- AUTO_INCREMENT cho bảng `vanbanduthao`
--
ALTER TABLE `vanbanduthao`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `vanbanduthao_phongban`
--
ALTER TABLE `vanbanduthao_phongban`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT cho bảng `vanban_phongban`
--
ALTER TABLE `vanban_phongban`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT cho bảng `vb_chunks`
--
ALTER TABLE `vb_chunks`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT cho bảng `yeucauphanquyenvanban`
--
ALTER TABLE `yeucauphanquyenvanban`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `activitylog`
--
ALTER TABLE `activitylog`
  ADD CONSTRAINT `activitylog_ibfk_1` FOREIGN KEY (`IDNguoiDung`) REFERENCES `nguoidung` (`ID`);

--
-- Các ràng buộc cho bảng `chukynguoidung`
--
ALTER TABLE `chukynguoidung`
  ADD CONSTRAINT `chukynguoidung_ibfk_1` FOREIGN KEY (`IDNguoiDung`) REFERENCES `nguoidung` (`ID`);

--
-- Các ràng buộc cho bảng `congviec`
--
ALTER TABLE `congviec`
  ADD CONSTRAINT `congviec_ibfk_1` FOREIGN KEY (`IDNguoiGiao`) REFERENCES `nguoidung` (`ID`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `congviec_binhluan`
--
ALTER TABLE `congviec_binhluan`
  ADD CONSTRAINT `congviec_binhluan_ibfk_1` FOREIGN KEY (`IDCongViec`) REFERENCES `congviec` (`ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `congviec_binhluan_ibfk_2` FOREIGN KEY (`IDNguoiDung`) REFERENCES `nguoidung` (`ID`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `congviec_capnhattiendo`
--
ALTER TABLE `congviec_capnhattiendo`
  ADD CONSTRAINT `congviec_capnhattiendo_ibfk_1` FOREIGN KEY (`IDCongViec`) REFERENCES `congviec` (`ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `congviec_capnhattiendo_ibfk_2` FOREIGN KEY (`IDNguoiDung`) REFERENCES `nguoidung` (`ID`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `congviec_capnhattiendo_file`
--
ALTER TABLE `congviec_capnhattiendo_file`
  ADD CONSTRAINT `congviec_capnhattiendo_file_ibfk_1` FOREIGN KEY (`IDCapNhat`) REFERENCES `congviec_capnhattiendo` (`ID`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `congviec_lichsu`
--
ALTER TABLE `congviec_lichsu`
  ADD CONSTRAINT `congviec_lichsu_ibfk_1` FOREIGN KEY (`IDCongViec`) REFERENCES `congviec` (`ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `congviec_lichsu_ibfk_2` FOREIGN KEY (`IDNguoiDung`) REFERENCES `nguoidung` (`ID`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `congviec_nguoinhan`
--
ALTER TABLE `congviec_nguoinhan`
  ADD CONSTRAINT `congviec_nguoinhan_ibfk_1` FOREIGN KEY (`IDCongViec`) REFERENCES `congviec` (`ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `congviec_nguoinhan_ibfk_2` FOREIGN KEY (`IDNguoiNhan`) REFERENCES `nguoidung` (`ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_nguoi_chuyen_den` FOREIGN KEY (`IDNguoiChuyenDen`) REFERENCES `nguoidung` (`ID`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `congviec_tailieu`
--
ALTER TABLE `congviec_tailieu`
  ADD CONSTRAINT `congviec_tailieu_ibfk_1` FOREIGN KEY (`IDCongViec`) REFERENCES `congviec` (`ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `congviec_tailieu_ibfk_2` FOREIGN KEY (`IDNguoiTai`) REFERENCES `nguoidung` (`ID`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `lichhop`
--
ALTER TABLE `lichhop`
  ADD CONSTRAINT `lichhop_ibfk_1` FOREIGN KEY (`ID_PhongHop`) REFERENCES `phonghop` (`ID`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `logkyso`
--
ALTER TABLE `logkyso`
  ADD CONSTRAINT `logkyso_ibfk_1` FOREIGN KEY (`IDVanBan`) REFERENCES `vanban` (`ID`),
  ADD CONSTRAINT `logkyso_ibfk_2` FOREIGN KEY (`IDNguoiKy`) REFERENCES `nguoidung` (`ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
