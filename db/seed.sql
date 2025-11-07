ALTER TABLE users DROP COLUMN created_at;
ALTER TABLE users DROP COLUMN updated_at;

-- Bảng Users
INSERT INTO Users (hoTen, gioiTinh, soDT, matKhau, role)
VALUES
('Phạm Gia Hào', true, '0903947198', '1234', 'admin'),
('Phạm Phú Trọng', true, '0909090921', 'trong2+1', 'user');

-- Bảng NhaSi
INSERT INTO NhaSi (tenNhaSi, gioiTinh, moTa, soDT, eMail)
VALUES
('Nguyễn Hữu Lộc', true, 'Bác sĩ chuyên khoa răng hàm mặt', '0912345678', 'locbl98@gmail.com'),
('Vương Chiêu Quân', false, 'Bác sĩ chuyên điều trị sâu răng', '0987654321', 'vcquan2k@gmail.com');

-- Bảng DichVu
-- INSERT INTO DichVu (tenDichVu, moTa, gia) VALUES
-- ('Răng Bọc Sứ', 'Bọc sứ cho răng giúp khôi phục tính thẩm mỹ, bảo vệ răng bị sâu, mẻ hoặc đổi màu, đem lại nụ cười tự nhiên.', 1500000),
-- ('Cạo Vôi Răng', 'Loại bỏ mảng bám, cao răng giúp phòng ngừa viêm nướu, hôi miệng và tăng cường sức khỏe răng miệng tổng thể.', 300000),
-- ('Tẩy Trắng Răng', 'Tẩy trắng răng an toàn bằng công nghệ hiện đại, lấy lại hàm răng trắng sáng, tự tin giao tiếp trong cuộc sống.', 1200000),
-- ('Khám Răng', 'Khám tổng quát định kỳ giúp kiểm tra, phát hiện và tư vấn phòng tránh các vấn đề răng miệng sớm, bảo vệ sức khỏe lâu dài.', 200000),
-- ('Nhổ Răng', 'Nhổ bỏ răng sâu, hư tổn hoặc mọc lệch nhanh chóng, an toàn, giảm thiểu đau nhức và bảo vệ các răng còn lại.', 500000),
-- ('Niềng Răng', 'Niềng răng chỉnh nha chuyên sâu giúp sắp xếp lại răng lệch, hô, móm tăng độ đều đặn, thẩm mỹ tối ưu cho khuôn mặt.', 8000000),
-- ('Trám Răng', 'Trám răng bằng vật liệu chất lượng cao để phục hồi, bảo vệ các răng bị sâu, mẻ và phòng ngừa xâm nhập của vi khuẩn.', 500000),
-- ('Trồng Răng', 'Trồng răng giả cố định hoặc implant tái tạo răng đã mất, nâng cao chức năng nhai và thẩm mỹ khuôn mặt.', 7000000);

-- Bảng GoiCombo
-- INSERT INTO GoiCombo (tenGoi, moTa, gia) VALUES
-- ('Combo Bọc Sứ Cao Cấp', 'Bọc sứ cho nhiều răng với kiểm tra tổng quát, duy trì thẩm mỹ và bảo vệ men răng. Định kỳ 2 năm kiểm tra lại.', 5200000),
-- ('Combo Cạo Vôi + Khám Răng', 'Cạo sạch vôi, kiểm tra sức khỏe răng miệng, phù hợp duy trì 6 tháng/lần để phòng ngừa viêm nướu.', 450000),
-- ('Combo Tẩy Trắng + Đánh Bóng Răng', 'Tẩy trắng răng ưu đãi kết hợp đánh bóng, bảo vệ men răng sáng khỏe. Định kỳ mỗi năm 1 lần.', 1350000),
-- ('Combo Khám + Trám Răng', 'Khám tổng quát, trám các vị trí sâu nhẹ với vật liệu cao cấp. Khuyến nghị 6 tháng kiểm tra định kỳ.', 900000),
-- ('Combo Nhổ Răng + Tư Vấn Chăm Sóc', 'Nhổ răng chuyên sâu, tư vấn chăm sóc hậu phẫu và lịch kiểm tra lại cụ thể sau 1 tháng.', 650000),
-- ('Combo Niềng Răng Linh Hoạt', 'Niềng răng chỉnh nha cơ bản, theo dõi hàng tháng và kiểm tra định kỳ toàn diện mỗi 3 tháng.', 20000000),
-- ('Combo Trám + Tẩy Trắng', 'Trám răng sâu hoặc mòn kết hợp tẩy trắng, phù hợp phục hồi thẩm mỹ mọi lý do. Kiểm tra 8 tháng/lần.', 1800000),
-- ('Combo Trồng Răng Giả + Bảo Hành', 'Trồng răng giả cố định, vệ sinh và bảo hành miễn phí 2 năm đầu, kiểm tra định kỳ 6 tháng.', 15000000);

-- Bảng LoaiRang
INSERT INTO LoaiRang (tenLoai, moTa) VALUES
('Răng cửa', 'Răng phía trước, chức năng cắn, tạo thẩm mỹ cho hàm răng, dễ bị gãy và sâu.'),
('Răng hàm', 'Răng trong cùng, chịu lực nhai lớn, thường dùng nghiền nát thức ăn.'),
('Răng nanh', 'Răng ở khoé miệng, hình nhọn, giúp xé nhỏ thức ăn dai.'),
('Răng khôn', 'Răng mọc muộn ở cuối hàm, thường gây đau và cần nhổ bỏ khi có vấn đề.'),
('Răng sữa', 'Loại răng trẻ nhỏ, thay thế bằng răng vĩnh viễn sau vài năm đầu đời.'),
('Răng tiền hàm', 'Phía trước răng hàm, có tác dụng chuyển đổi chức năng nghiền, cắn khi ăn.'),
('Răng sâu', 'Bất kỳ răng bị sâu, có thể là cửa, hàm hoặc nanh, cần điều trị và trám lại.'),
('Răng giả', 'Răng nhân tạo phục hồi vùng mất răng, được đặt bằng cầu hoặc implant.');

-- Bảng TinhTrangRang
INSERT INTO TinhTrangRang (loaiRangId, tenTinhTrang, moTa) VALUES
(1, 'Mòn men răng', 'Răng cửa bị mòn men do thói quen ăn uống hoặc đánh răng sai cách, cần phục hồi.'),
(2, 'Viêm tủy răng hàm', 'Tủy răng hàm bị viêm, bệnh nhân đau nhức, buốt kéo dài, cần điều trị tủy.'),
(3, 'Răng nanh mọc lệch', 'Răng nanh mọc sai vị trí gây mất thẩm mỹ và rối loạn khớp cắn, cần chỉnh nha.'),
(4, 'Sâu răng khôn', 'Răng khôn bị sâu, thường khó vệ sinh gây viêm nhiễm, nên điều trị và nhổ bỏ.'),
(5, 'Răng sữa lung lay', 'Răng sữa trẻ lung lay giai đoạn thay, cần theo dõi và xác định thời điểm nhổ.'),
(6, 'Viêm lợi quanh tiền hàm', 'Tiền hàm bị viêm lợi, đỏ đau, chảy máu chân răng khi ăn nhai cứng.'),
(7, 'Răng sâu ăn mòn', 'Răng sâu mức độ lớn, cấu trúc răng tổn thương nhiều, cần trám hoặc phục hình.'),
(8, 'Răng giả lỏng lẻo', 'Răng giả bị lỏng, cần kiểm tra lại chân răng, điều chỉnh hoặc thay mới.');

-- Bảng BangGia
INSERT INTO BangGia (dichVuId, gia, ghiChu) VALUES
(1, 1800000, 'Bọc sứ, kiểm tra định kỳ 2 năm/lần, bảo hành men 3 năm'),
(2, 400000, 'Cạo vôi răng, định kỳ khuyên dùng 6 tháng/lần'),
(3, 1200000, 'Tẩy trắng răng, khuyến nghị mỗi năm 1 lần'),
(4, 200000, 'Khám răng tổng quát, nên 6 tháng/lần, giá đã giảm'),
(5, 500000, 'Nhổ răng an toàn, kiểm tra lại sau 1 tuần, định kỳ khi có nhu cầu'),
(6, 8000000, 'Niềng răng chỉnh nha, kiểm tra định kỳ mỗi tháng'),
(7, 500000, 'Trám răng, kiểm tra tổng quát mỗi 8 tháng/lần'),
(8, 7500000, 'Trồng răng giả cố định, bảo hành kiểm tra miễn phí 6 tháng đầu');

-- Bảng LichTrucNhaSi
INSERT INTO LichTrucNhaSi (nhaSiID, thoiGianStart, thoiGianEnd)
VALUES
(1, '2025-10-25 08:00:00', '2025-10-25 12:00:00'),
(2, '2025-10-26 13:00:00', '2025-10-26 17:00:00');

-- Bảng LichHen
INSERT INTO LichHen (userId, nhaSiId, dichVuId, thoiGian, trangThai)
VALUES
(1, 1, 1, '2025-10-25 10:00:00', 'cho_xac_nhan'),
(2, 2, 2, '2025-10-26 14:30:00', 'da_xac_nhan');

-- Bảng PhanHoi
-- INSERT INTO PhanHoi (lichHenId, userId, danhGia, binhLuan)
-- VALUES
-- (1, 1, 5, 'Dịch vụ rất tốt, nhân viên thân thiện'),
-- (2, 2, 4, 'Bác sĩ nhiệt tình, tư vấn chi tiết');

-- Bảng ChuanDoanGoiY
INSERT INTO ChuanDoanGoiY (tinhTrangId, ketQuaGoiY, dichVuId) VALUES
(1, 'Phục hồi men bằng bọc sứ', 1),
(2, 'Điều trị tủy ở răng hàm', 2),
(3, 'Chỉnh nha niềng vị trí nanh', 6),
(4, 'Nhổ răng khôn kết hợp tư vấn', 5),
(5, 'Nhổ răng sữa và hướng dẫn chăm sóc', 5),
(6, 'Điều trị viêm lợi, vệ sinh chuyên sâu', 2),
(7, 'Trám răng sâu, bảo tồn mô răng', 7),
(8, 'Kiểm tra, chỉnh lại hoặc trồng mới răng giả', 8);

SELECT * FROM DichVu
TRUNCATE TABLE DichVu RESTART IDENTITY CASCADE;
ALTER TABLE DichVu ADD COLUMN imgUrl text;


INSERT INTO DichVu (tenDichVu, moTa, gia, imgUrl) VALUES
('Răng Bọc Sứ', 'Răng Bọc Sứ là dịch vụ thẩm mỹ răng cao cấp được ưa chuộng tại Hào Smile, giúp phục hồi và bảo vệ răng thật một cách tối ưu. Với phương pháp này, bác sĩ sẽ mài một lớp mỏng trên bề mặt răng thật để tạo không gian cho mão răng sứ bao phủ bên ngoài. Vật liệu sứ cao cấp được lựa chọn kỹ càng, thân thiện với môi trường miệng và có màu sắc, hình dáng tương tự răng thật, giúp mang lại nụ cười tự nhiên, rạng rỡ.
Quy trình Răng Bọc Sứ tại Hào Smile được thực hiện bài bản, gồm các bước khám và kiểm tra kỹ lưỡng để đảm bảo răng thật đủ điều kiện bọc sứ. Sau đó, bác sĩ tiến hành mài cùi răng chính xác và nhẹ nhàng, đảm bảo không làm tổn hại đến cấu trúc răng cũng như mô nướu quanh răng. Tiếp theo, lấy dấu răng bằng công nghệ hiện đại, kỹ thuật viên sẽ chế tác mão răng sứ phù hợp về kích thước, màu sắc và hình dáng, sau đó bác sĩ gắn mão sứ cố định, tạo lớp bảo vệ vững chắc, giúp răng chịu lực tốt, tăng độ bền và thẩm mỹ.
Điểm nổi bật của dịch vụ là khả năng chống chịu mài mòn, nhiệt độ cũng như các tác nhân gây hại từ thức ăn, mang lại hiệu quả lâu dài lên đến nhiều năm. Đặc biệt, mão sứ tại Hào Smile còn giúp phục hồi tính năng nhai, giảm thiểu ê buốt, mang lại sự thoải mái trong sinh hoạt hằng ngày. Ngoài ra, quá trình điều trị đều được thực hiện bởi đội ngũ bác sĩ giàu kinh nghiệm, tận tâm, kết hợp công nghệ hiện đại đảm bảo an toàn tuyệt đối và hạn chế tối thiểu các rủi ro có thể xảy ra.
Dịch vụ còn giúp khắc phục các khuyết điểm răng như răng sâu, sứt mẻ, đổi màu, hoặc răng hô nhẹ; đồng thời nâng cao tính thẩm mỹ của khuôn mặt một cách toàn diện. Tại Hào Smile, khách hàng được tư vấn tận tình về cách chăm sóc và bảo dưỡng răng sứ hiệu quả, giúp duy trì vẻ đẹp và chức năng răng bền lâu.
Với mục tiêu mang đến giải pháp thẩm mỹ răng tối ưu, dịch vụ Răng Bọc Sứ tại Hào Smile đã làm hài lòng hàng ngàn khách hàng, góp phần nâng cao sự tự tin và chất lượng cuộc sống. Nếu bạn đang tìm kiếm dịch vụ bọc răng sứ chất lượng, an toàn và uy tín, hãy đến với Hào Smile﻿ để trải nghiệm sự khác biệt và hiệu quả vượt trội của công nghệ nha khoa hiện đại.', 1500000, 'img/DichVu/rang-boc-su.jpg');

INSERT INTO DichVu (tenDichVu, moTa, gia, imgUrl) VALUES
('Cạo Vôi Răng', 'Dịch vụ cạo vôi răng tại [Hào Smile] là một bước quan trọng nhằm duy trì sức khỏe răng miệng và phòng ngừa các bệnh lý nghiêm trọng như viêm nướu, viêm nha chu, sâu răng và hôi miệng. Đây là thủ thuật nha khoa phổ biến, giúp loại bỏ lớp cao răng cứng đầu tích tụ lâu ngày dưới chân răng, nơi mà kem đánh răng hoặc bàn chải không thể làm sạch triệt để. Dịch vụ này không chỉ giúp làm sáng, sạch răng mà còn nâng cao sức khỏe răng miệng tổng thể, giữ cho hơi thở luôn thơm tho, tự tin mỗi khi giao tiếp.
Chuyên viên thực hiện sẽ dùng các thiết bị hiện đại, chuyên dụng để loại bỏ lớp cao răng một cách an toàn, không gây tổn thương tới các mô mềm, nướu hoặc men răng. Quá trình này cần có kỹ năng cao và kiến thức chuyên môn để chắc chắn lấy sạch lớp vôi răng mà không làm tổn thương khoang miệng. Sau khi thao tác, bác sĩ sẽ đánh bóng lại răng, giúp các mảng bám cứng đầu không còn khả năng sinh sôi trồng lại, hạn chế tối đa khả năng vi khuẩn gây bệnh phát triển, kéo dài tuổi thọ của răng và giảm nguy cơ mắc các bệnh lý nặng.
Ngoài quá trình loại bỏ cao răng, dịch vụ cạo vôi còn giúp cải thiện thẩm mỹ của hàm răng, làm sáng bóng, đều màu hơn. Khách hàng sẽ cảm nhận rõ rệt sự khác biệt ngay sau khi hoàn thành liệu trình, cảm giác răng sạch sẽ, thoáng mát và dễ chịu. Đặc biệt, với công nghệ hiện đại, nướu và các mô mềm được bảo vệ tối đa, không gây ê buốt hay đau đớn, ngay cả khi lớp vôi răng cứng đầu nhất.
Giá thành dịch vụ này tại các cơ sở uy tín dao động từ 200.000 đến 1.200.000 đồng, phụ thuộc vào mức độ vôi răng, số lượng răng, công nghệ sử dụng và từng cơ sở. Tại Hào Smile, cam kết cung cấp dịch vụ cạo vôi uy tín, với mức giá rõ ràng, minh bạch, và kỹ thuật điều trị đạt tiêu chuẩn quốc tế. Khách hàng sẽ được bác sĩ tư vấn cụ thể về mức độ cần làm sạch, quy trình, chi phí, cũng như các hướng dẫn chăm sóc hậu điều trị để duy trì hiệu quả lâu dài.
Hãy đến Hào Smile để được chăm sóc răng miệng chuyên nghiệp, giúp bạn có hàm răng sáng bóng, khỏe mạnh, tự tin tỏa sáng mỗi ngày!', 300000, 'img/DichVu/cao-voi-rang.jpg');


INSERT INTO DichVu (tenDichVu, moTa, gia, imgUrl) VALUES
('Tẩy Trắng Răng', 'Tẩy Trắng Răng﻿ tại Hào Smile﻿ là dịch vụ làm trắng răng bằng công nghệ hiện đại giúp lấy lại vẻ sáng bóng tự nhiên cho hàm răng của bạn. Chúng tôi sử dụng các phương pháp tẩy trắng an toàn như Laser Whitening, kết hợp tinh chất tẩy trắng có nồng độ chuẩn theo khuyến nghị của Hiệp hội Nha khoa thế giới, giúp loại bỏ hiệu quả các vết ố vàng, xỉn màu, mảng bám lâu ngày mà không gây ảnh hưởng đến men răng hay nướu. Quá trình tẩy trắng chỉ kéo dài khoảng 45 phút nhưng mang lại hiệu quả làm trắng răng rõ rệt, làm hài lòng ngay cả những khách hàng khó tính nhất.
Khác với các cách tẩy trắng truyền thống, công nghệ sử dụng ánh sáng Laser hiện đại giúp tăng tốc quá trình oxy hóa các phân tử màu trên bề mặt và sâu trong ngà răng, phá vỡ các chuỗi sắc tố gây ố, mang lại hàm răng trắng sáng hơn 2-3 tông màu mà không gây ê buốt hay đau rát. Quy trình được thực hiện bài bản, đảm bảo an toàn, với sự giám sát chặt chẽ của đội ngũ bác sĩ giàu kinh nghiệm tại Hào Smile﻿. Ngoài ra, chúng tôi có các liệu trình tẩy trắng linh hoạt, phù hợp với mọi đối tượng và tình trạng răng miệng khác nhau.
Dịch vụ còn giúp cải thiện thẩm mỹ khuôn mặt, giúp bạn thêm phần tự tin khi giao tiếp, nở nụ cười rạng rỡ, thu hút. Đặc biệt, sau khi tẩy trắng, khách hàng được tư vấn chế độ chăm sóc răng miệng và hẹn lịch kiểm tra lại nhằm duy trì độ trắng lâu dài, ngăn ngừa sự tái xuất hiện của vết ố.
Lựa chọn Tẩy Trắng Răng﻿ tại Hào Smile﻿, bạn hoàn toàn yên tâm với mức giá hợp lý, dịch vụ tận tâm và chất lượng cao nhất. Hãy để chúng tôi đồng hành cùng bạn trên hành trình sở hữu hàm răng khỏe mạnh, trắng sáng tự nhiên.', 1200000, 'img/DichVu/tay-trang-rang.jpg');

INSERT INTO DichVu (tenDichVu, moTa, gia, imgUrl) VALUES
('Khám Răng', 'Dịch vụ Khám Răng﻿ tại Hào Smile﻿ là bước đầu tiên và quan trọng nhất trong quy trình chăm sóc sức khỏe răng miệng toàn diện, giúp phát hiện sớm và điều trị hiệu quả các vấn đề về răng miệng như sâu răng, viêm nướu, viêm nha chu, răng mọc lệch hoặc các bệnh lý khác tiềm ẩn. Chúng tôi cung cấp dịch vụ khám răng tổng quát với các bước bài bản và công nghệ tiên tiến, đảm bảo sự an toàn và thoải mái tuyệt đối cho khách hàng.
Quá trình khám bắt đầu bằng việc bác sĩ tiến hành kiểm tra tổng quát toàn bộ khoang miệng: răng, nướu, lưỡi, vòm họng và môi. Đặc biệt, bác sĩ sẽ kiểm tra mảng bám, cao răng, tình trạng răng sâu, các vết nứt hoặc mòn men răng, cũng như độ chắc khỏe của các mô mềm. Với các thiết bị hỗ trợ hiện đại như máy chụp X-quang toàn hàm, CT Conebeam, bác sĩ có thể đánh giá chính xác các vấn đề ẩn sâu bên trong như sâu răng ở vị trí khó nhìn thấy, mất xương hàm hoặc răng mọc lệch không đúng vị trí.
Tiếp đó, bác sĩ sẽ đo độ sâu của túi lợi để phát hiện các dấu hiệu viêm nướu hoặc viêm nha chu, đồng thời đánh giá khá tổng quát sức khỏe của khớp cắn và niêm mạc môi miệng nhằm phát hiện các dấu hiệu bất thường hoặc bệnh lý nghiêm trọng khác. Quá trình này được thực hiện một cách nhẹ nhàng, không gây đau đớn cho khách hàng.
Sau khi khám xong, bác sĩ sẽ tư vấn chi tiết về tình trạng sức khỏe răng miệng, đề xuất phương án điều trị hoặc chăm sóc phù hợp nhất, đồng thời hướng dẫn khách hàng cách duy trì vệ sinh răng miệng đúng cách tại nhà. Ngoài ra, dịch vụ còn có các gói khám định kỳ, mang lại hiệu quả phòng ngừa tối ưu giúp bạn duy trì nụ cười khỏe mạnh và rạng rỡ lâu dài.
Lựa chọn dịch vụ Khám Răng﻿ tại Hào Smile﻿, bạn sẽ được trải nghiệm quy trình khám răng chuyên nghiệp, thân thiện với chi phí hợp lý cùng đội ngũ nha sĩ giàu kinh nghiệm, tận tâm. Đây chính là bước đầu tiên giúp bạn bảo vệ sức khỏe toàn diện cho hàm răng và nụ cười của mình.
', 200000, 'img/DichVu/kham-rang.jpg');

INSERT INTO DichVu (tenDichVu, moTa, gia, imgUrl) VALUES
('Nhổ Răng', 'Dịch vụ Nhổ Răng﻿ tại Hào Smile﻿ là một trong những thủ thuật nha khoa phổ biến, cần thiết nhằm xử lý triệt để các trường hợp răng bị tổn thương nặng, răng sâu không thể điều trị bảo tồn, răng mọc lệch hoặc các răng khôn gây đau đớn, khó chịu. Với phương pháp hiện đại và đội ngũ bác sĩ giàu kinh nghiệm, chúng tôi cam kết mang lại cho khách hàng trải nghiệm an toàn, nhẹ nhàng và hiệu quả tối ưu.
Quá trình nhổ răng tại Hào Smile﻿ được thực hiện theo quy trình chuẩn y khoa, bắt đầu từ việc khám tổng quát và chụp X-quang để đánh giá chính xác tình trạng răng, vị trí chân răng, mức độ phức tạp và các yếu tố liên quan. Từ đó, bác sĩ sẽ lên kế hoạch nhổ răng phù hợp, đảm bảo việc loại bỏ răng gây vấn đề nhanh chóng và an toàn nhất.
Chúng tôi sử dụng kỹ thuật gây tê tiên tiến giúp giảm thiểu đau nhức trong suốt quá trình nhổ răng. Với các trường hợp răng khôn mọc ngầm hoặc mọc lệch phức tạp, bác sĩ áp dụng phương pháp tiểu phẫu chuẩn xác, hạn chế tối đa các biến chứng như chảy máu, sưng tấy hay tổn thương các mô lành xung quanh.
Sau khi nhổ răng, khách hàng sẽ được hướng dẫn chăm sóc vết thương tại nhà một cách chi tiết, đồng thời được kê đơn thuốc hỗ trợ giảm đau, ngăn viêm nhiễm và thúc đẩy quá trình hồi phục nhanh chóng. Đội ngũ y tế tại Hào Smile﻿ luôn theo dõi sát sao tình trạng hồi phục của khách hàng và sẵn sàng hỗ trợ các vấn đề phát sinh nhằm đảm bảo sức khỏe lâu dài.
Với cam kết chất lượng dịch vụ và sự an tâm cho khách hàng, Hào Smile﻿ luôn nỗ lực mang đến giải pháp nhổ răng an toàn, hiệu quả và thân thiện nhất. Hãy để chúng tôi giúp bạn giải quyết các vấn đề răng miệng một cách nhanh chóng và nhẹ nhàng, giúp bạn có một nụ cười khỏe đẹp từ bên trong.', 500000, 'img/DichVu/nho-rang.jpg');

INSERT INTO DichVu (tenDichVu, moTa, gia, imgUrl) VALUES
('Niềng Răng', 'Tại nha khoa Hào Smile, chúng tôi tự hào mang đến dịch vụ niềng răng chỉnh nha chuyên sâu, một giải pháp tối ưu giúp bạn sở hữu hàm răng đều đẹp, nụ cười rạng rỡ và khuôn mặt hài hòa. Niềng răng không chỉ là phương pháp thẩm mỹ mà còn cải thiện sức khỏe răng miệng, giúp bạn tự tin hơn trong giao tiếp và cuộc sống hàng ngày.
Niềng răng chỉnh nha chuyên sâu được thiết kế để khắc phục các vấn đề răng miệng phổ biến như răng lệch lạc, răng hô, móm, chen chúc hoặc thưa. Với đội ngũ nha sĩ chuyên khoa giàu kinh nghiệm, Hào Smile cam kết mang lại hiệu quả tối ưu, giúp răng được sắp xếp đều đặn, khớp cắn chuẩn xác, đồng thời nâng cao tính thẩm mỹ cho tổng thể khuôn mặt. Mỗi khách hàng sẽ được tư vấn và xây dựng phác đồ điều trị cá nhân hóa, đảm bảo phù hợp với tình trạng răng miệng và nhu cầu riêng biệt.
Chúng tôi áp dụng các phương pháp niềng răng tiên tiến, bao gồm mắc cài kim loại truyền thống và mắc cài trong suốt hiện đại. Mắc cài kim loại truyền thống là lựa chọn bền vững, hiệu quả với chi phí hợp lý, phù hợp cho nhiều trường hợp chỉnh nha phức tạp. Trong khi đó, mắc cài trong suốt (như Invisalign) mang lại tính thẩm mỹ cao, gần như "vô hình", giúp bạn thoải mái trong giao tiếp mà không lo lộ mắc cài. Cả hai phương pháp đều được thực hiện dưới sự giám sát chặt chẽ của các nha sĩ chuyên môn cao, đảm bảo quá trình chỉnh nha diễn ra an toàn và hiệu quả.
Quy trình niềng răng tại Hào Smile được thực hiện bài bản, từ khâu thăm khám, chụp X-quang, lập kế hoạch điều trị đến theo dõi và điều chỉnh định kỳ. Các buổi tái khám định kỳ giúp nha sĩ kiểm tra tiến độ, điều chỉnh lực kéo của mắc cài để đảm bảo răng di chuyển đúng hướng và đạt kết quả mong muốn. Chúng tôi sử dụng công nghệ hiện đại và vật liệu chất lượng cao, đảm bảo an toàn, bền vững và mang lại trải nghiệm thoải mái nhất cho khách hàng.
Với chi phí hợp lý chỉ từ 8.000.000 VNĐ, dịch vụ niềng răng tại Hào Smile là lựa chọn lý tưởng để bạn đầu tư cho nụ cười hoàn hảo. Hãy đến với Hào Smile để được tư vấn chi tiết và đặt lịch hẹn ngay hôm nay! Chúng tôi cam kết đồng hành cùng bạn trên hành trình chinh phục nụ cười tự tin, rạng rỡ. Liên hệ ngay qua website hoặc hotline để bắt đầu hành trình chỉnh nha chuyên sâu cùng Hào Smile!', 8000000, 'img/DichVu/nieng-rang.jpg');

INSERT INTO DichVu (tenDichVu, moTa, gia, imgUrl) VALUES
('Trám Răng', 'Tại nha khoa Hào Smile, dịch vụ trám răng là giải pháp tối ưu giúp phục hồi và bảo vệ răng bị sâu, mẻ hoặc hư tổn, mang lại nụ cười tự tin và hàm răng khỏe mạnh. Với công nghệ hiện đại và vật liệu chất lượng cao, chúng tôi cam kết mang đến trải nghiệm điều trị an toàn, hiệu quả và thẩm mỹ tối ưu cho mọi khách hàng.
Trám răng là phương pháp nha khoa phổ biến, được thiết kế để khắc phục các vấn đề như răng sâu, răng mẻ, hoặc các lỗ hổng trên bề mặt răng do vi khuẩn hoặc tổn thương cơ học. Quy trình này không chỉ giúp phục hồi hình dáng và chức năng của răng mà còn ngăn chặn sự xâm nhập của vi khuẩn, bảo vệ răng khỏi nguy cơ hư hại thêm. Tại Hào Smile, chúng tôi sử dụng vật liệu trám chất lượng cao, có độ bền vượt trội và khả năng tương thích sinh học tốt, đảm bảo an toàn cho sức khỏe răng miệng và phù hợp với mọi loại răng.
Vật liệu trám mà Hào Smile sử dụng được nhập khẩu từ các thương hiệu uy tín, có màu sắc tự nhiên, gần giống với màu răng thật, giúp đảm bảo tính thẩm mỹ tối ưu. Đặc biệt, vật liệu này có khả năng chịu lực tốt, hỗ trợ chức năng nhai hiệu quả và duy trì độ bền lâu dài. Quy trình trám răng tại Hào Smile được thực hiện bởi đội ngũ nha sĩ chuyên khoa giàu kinh nghiệm, đảm bảo thao tác chính xác, nhẹ nhàng và không gây đau đớn. Trước khi tiến hành, khách hàng sẽ được thăm khám kỹ lưỡng, chụp X-quang (nếu cần) để đánh giá tình trạng răng và lựa chọn phương pháp trám phù hợp nhất.
Quy trình trám răng tại Hào Smile bao gồm làm sạch vùng răng bị tổn thương, loại bỏ mô sâu, sau đó đặt vật liệu trám vào và tạo hình để đảm bảo độ khít và thẩm mỹ. Sau khi hoàn tất, nha sĩ sẽ kiểm tra kỹ lưỡng để đảm bảo răng hoạt động tốt và mang lại cảm giác tự nhiên nhất. Toàn bộ quá trình diễn ra nhanh chóng, thường chỉ mất từ 20-30 phút, giúp bạn tiết kiệm thời gian mà vẫn đạt được hiệu quả mong muốn.
Với chi phí hợp lý chỉ từ 500.000 VNĐ, dịch vụ trám răng tại Hào Smile là lựa chọn lý tưởng để bảo vệ và phục hồi răng một cách hiệu quả. Hãy đến với Hào Smile để được tư vấn chi tiết và đặt lịch hẹn ngay hôm nay! Chúng tôi cam kết mang đến cho bạn trải nghiệm nha khoa chuyên nghiệp, an toàn và một nụ cười khỏe đẹp. Liên hệ qua website hoặc hotline của Hào Smile để bắt đầu hành trình chăm sóc răng miệng ngay bây giờ!', 500000, 'img/DichVu/tram-rang.jpg');

INSERT INTO DichVu (tenDichVu, moTa, gia, imgUrl) VALUES
('Trồng Răng', 'Tại nha khoa Hào Smile, dịch vụ trồng răng là giải pháp tiên tiến giúp tái tạo răng đã mất, mang lại hàm răng hoàn chỉnh, cải thiện chức năng nhai và nâng cao thẩm mỹ khuôn mặt. Với công nghệ cấy ghép implant đạt chuẩn quốc tế và đội ngũ nha sĩ chuyên môn cao, chúng tôi cam kết mang đến cho bạn nụ cười tự nhiên, bền vững và sự tự tin trong cuộc sống hàng ngày.
Trồng răng là phương pháp lý tưởng để thay thế răng bị mất do sâu răng, tai nạn hoặc các nguyên nhân khác. Tại Hào Smile, chúng tôi cung cấp hai giải pháp chính: trồng răng giả cố định và cấy ghép implant. Trồng răng giả cố định giúp khôi phục răng với chi phí hợp lý, trong khi cấy ghép implant là phương pháp hiện đại, sử dụng trụ titanium thay thế chân răng, kết hợp với mão sứ cao cấp để tạo ra răng mới có độ bền và vẻ đẹp tự nhiên như răng thật. Phương pháp implant không chỉ đảm bảo chức năng nhai vững chắc mà còn ngăn ngừa tình trạng tiêu xương hàm, bảo vệ cấu trúc khuôn mặt lâu dài.
Quy trình trồng răng tại Hào Smile được thực hiện theo tiêu chuẩn quốc tế, đảm bảo an toàn và hiệu quả. Đầu tiên, nha sĩ sẽ tiến hành thăm khám kỹ lưỡng, chụp X-quang và đánh giá tình trạng xương hàm để lập kế hoạch điều trị phù hợp. Với cấy ghép implant, trụ titanium được đặt chính xác vào xương hàm, tích hợp tự nhiên với xương để tạo nền tảng vững chắc. Sau đó, mão răng sứ được chế tác tỉ mỉ, có màu sắc và hình dáng tương đồng với răng thật, đảm bảo tính thẩm mỹ tối ưu. Toàn bộ quá trình được thực hiện với sự hỗ trợ của công nghệ hiện đại, giúp giảm thiểu đau đớn và rút ngắn thời gian hồi phục.
Đội ngũ nha sĩ tại Hào Smile có nhiều năm kinh nghiệm trong lĩnh vực trồng răng, luôn theo dõi sát sao và tư vấn chi tiết để đảm bảo kết quả tốt nhất cho khách hàng. Vật liệu sử dụng, từ trụ implant đến răng sứ, đều được nhập khẩu từ các thương hiệu uy tín, đảm bảo chất lượng cao, độ bền lâu dài và an toàn tuyệt đối. Sau khi hoàn tất, bạn sẽ sở hữu hàm răng chắc khỏe, tự nhiên, giúp cải thiện khả năng ăn nhai và mang lại vẻ đẹp hài hòa cho khuôn mặt.
Với chi phí chỉ từ 7.000.000 VNĐ, dịch vụ trồng răng tại Hào Smile là lựa chọn hoàn hảo để khôi phục nụ cười và sức khỏe răng miệng. Hãy liên hệ ngay với Hào Smile qua website hoặc hotline để được tư vấn và đặt lịch hẹn! Chúng tôi cam kết đồng hành cùng bạn trên hành trình chinh phục nụ cười tự tin, rạng rỡ!', 7000000, 'img/DichVu/trong-rang.jpg');


select * from Users
drop table ses
CREATE TABLE session (
    id TEXT PRIMARY KEY,
    user_id INT NOT NULL,
    expires_at TIMESTAMPTZ NOT NULL,
    CONSTRAINT FK_SESSION_USER FOREIGN KEY (user_id)
        REFERENCES Users(userId) ON DELETE CASCADE
);


-- Set giá trị cho created_at và updated_at nếu NULL
UPDATE users 
SET 
  created_at = COALESCE(created_at, CURRENT_TIMESTAMP),
  updated_at = COALESCE(updated_at, CURRENT_TIMESTAMP)
WHERE created_at IS NULL OR updated_at IS NULL;

-- Kiểm tra
SELECT userid, hoten, created_at, updated_at FROM users;

-- Tìm users có created_at hoặc updated_at NULL
SELECT * FROM ses 

-- Nếu có → Update
UPDATE users 
SET created_at = CURRENT_TIMESTAMP, updated_at = CURRENT_TIMESTAMP 
WHERE userid = 3; -- Phạm Quốc Phong


CREATE TABLE nhasi_dichvu (
    id SERIAL PRIMARY KEY,
    nhasiid INT NOT NULL,
    dichvuid INT NOT NULL,
    FOREIGN KEY (nhasiid) REFERENCES nhasi(nhasiid) ON DELETE CASCADE,
    FOREIGN KEY (dichvuid) REFERENCES dichvu(dichvuid) ON DELETE CASCADE,
    UNIQUE(nhasiid, dichvuid)
);

-- Nha sĩ 1 làm dịch vụ 1, 2, 3
INSERT INTO nhasi_dichvu (nhasiid, dichvuid) VALUES (1, 1);
INSERT INTO nhasi_dichvu (nhasiid, dichvuid) VALUES (1, 2);

UPDATE nhasi
SET gioitinh = CASE 
  WHEN gioitinh = 'nam' THEN 'Nam'
  WHEN gioitinh = 'nu' THEN 'Nữ'
  ELSE gioitinh
END;


-- Nha sĩ 2 làm dịch vụ 1, 4
INSERT INTO nhasi_dichvu (nhasiid, dichvuid) VALUES (2, 1);
INSERT INTO nhasi_dichvu (nhasiid, dichvuid) VALUES (2, 4);