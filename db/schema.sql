CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    hoten TEXT NOT NULL,
    sodt TEXT NOT NULL,
    matkhau TEXT NOT NULL,
    role TEXT CHECK (role IN ('user', 'admin')) DEFAULT 'user'
);

CREATE TABLE dichvu (
    dichvuid SERIAL PRIMARY KEY,
    tendichvu TEXT NOT NULL,
    mota TEXT NOT NULL,
    gia NUMERIC(12, 2) NOT NULL,
    imgurl TEXT
);

CREATE TABLE nhasi (
    nhasiid SERIAL PRIMARY KEY,
    tennhasi TEXT NOT NULL,
    gioitinh TEXT CHECK (gioitinh IN ('nam', 'nu')) NOT NULL,
    mota TEXT NOT NULL,
    sodt TEXT NOT NULL,
    email TEXT
);

CREATE TABLE lichhen (
    lichhenid SERIAL PRIMARY KEY,
    id INT,
    nhasiid INT,
    dichvuid INT,
    thoigian TIMESTAMP NOT NULL,
    trangthai TEXT DEFAULT 'cho_xac_nhan',
    CONSTRAINT fk_lichhen_user FOREIGN KEY (id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_lichhen_nhasi FOREIGN KEY (nhasiid) REFERENCES nhasi(nhasiid) ON DELETE CASCADE,
    CONSTRAINT fk_lichhen_dichvu FOREIGN KEY (dichvuid) REFERENCES dichvu(dichvuid) ON DELETE CASCADE,
    CONSTRAINT chk_lichhen CHECK (trangthai IN ('cho_xac_nhan','da_xac_nhan','da_kham','huy'))
);

CREATE TABLE lichtrucnhasi (
    lichtrucid SERIAL PRIMARY KEY,
    nhasiid INT NOT NULL,
    thoigianstart TIMESTAMP NOT NULL,
    thoigianend TIMESTAMP NOT NULL,
    CONSTRAINT fk_ltns_nhasi FOREIGN KEY (nhasiid)
        REFERENCES nhasi(nhasiid) ON DELETE CASCADE
);

-- BẢNG BẢNG GIÁ
-- CREATE TABLE banggia (
--     idbanggia SERIAL PRIMARY KEY,
--     dichvuid INT NOT NULL,
--     gia DECIMAL(15,2) NOT NULL,
--     ngayapdung DATE DEFAULT CURRENT_DATE,
--     ghichu TEXT,
--     CONSTRAINT fk_banggia_dichvu FOREIGN KEY (dichvuid)
--         REFERENCES dichvu(dichvuid) ON DELETE CASCADE
-- );

CREATE TABLE loairang (
    loairangid SERIAL PRIMARY KEY,
    tenloai TEXT NOT NULL,
    mota TEXT
);

CREATE TABLE tinhtrangrang (
    tinhtrangid SERIAL PRIMARY KEY,
    loairangid INT NOT NULL,
    tentinhtrang TEXT NOT NULL,
    mota TEXT,
    CONSTRAINT fk_tinhtrang_loairang FOREIGN KEY (loairangid)
        REFERENCES loairang(loairangid) ON DELETE CASCADE
);

CREATE TABLE chuandoangoiy (
    chuandoanid SERIAL PRIMARY KEY,
    tinhtrangid INT NOT NULL,
    ketquagoiy TEXT NOT NULL,
    dichvuid INT,
    CONSTRAINT fk_chuandoan_tinhtrang FOREIGN KEY (tinhtrangid)
        REFERENCES tinhtrangrang(tinhtrangid) ON DELETE CASCADE,
    CONSTRAINT fk_chuandoan_dichvu FOREIGN KEY (dichvuid)
        REFERENCES dichvu(dichvuid) ON DELETE SET NULL
);

CREATE TABLE session (
    id TEXT PRIMARY KEY,
    user_id INT NOT NULL,
    expires_at TIMESTAMPTZ NOT NULL,
    CONSTRAINT fk_session_user FOREIGN KEY (user_id)
        REFERENCES users(id) ON DELETE CASCADE
);