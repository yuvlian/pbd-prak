#set page(paper: "a4", margin: (x: 2cm, y: 1.9cm))
#set text(size: 11pt)
#set heading(numbering: "1.1")
#show heading.where(level: 1): it => {
  v(0.6em)
  it
  v(0.3em)
}
#show heading.where(level: 2): it => {
  v(0.3em)
  it
  v(0.1em)
}
#show link: underline

#page(numbering: none, margin: (x: 2.5cm, y: 2cm))[
  #align(center)[
    #v(1cm)
    #text(size: 16pt, weight: "bold")[LAPORAN UJIAN AKHIR SEMESTER] \
    #text(size: 16pt, weight: "bold")[PEMROGRAMAN BASIS DATA (PRAKTIKUM)]
    #v(1.6cm)
    #image("image.png", width: 9.5cm)
    #v(1.6cm)
    #text(size: 14pt, weight: "bold")[ROMI FAJARI ATHALLAH YULIANDI] \
    #text(size: 14pt, weight: "bold")[NIM: 434251086]
  ]
  #v(1fr)
  #align(center)[
    #text(size: 13pt, weight: "bold")[PROGRAM STUDI D4 TEKNIK INFORMATIKA] \
    #text(size: 13pt, weight: "bold")[FAKULTAS VOKASI] \
    #text(size: 13pt, weight: "bold")[UNIVERSITAS AIRLANGGA] \
    #text(size: 13pt, weight: "bold")[2026/2027]
  ]
  #v(0.6cm)
]

#set page(numbering: "1 / 1")
#counter(page).update(1)

#set raw(tab-size: 4)
#show raw.where(block: true): set text(size: 7.5pt)
#show raw.where(block: true): it => block(
  width: 100%,
  fill: luma(247),
  stroke: 0.4pt + luma(200),
  inset: (x: 8pt, y: 6pt),
  radius: 2pt,
  it,
)

= DDL

== Tabel Master

#block(breakable: false)[
```sql
create table role (
    idrole int not null auto_increment,
    nama_role varchar(100) not null,
    primary key (idrole)
);
```

  #align(center)[#image("screenshots/desc_role.png", width: 261pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table satuan (
    idsatuan int not null auto_increment,
    nama_satuan varchar(45) not null,
    status tinyint not null,
    primary key (idsatuan)
);
```

  #align(center)[#image("screenshots/desc_satuan.png", width: 266pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table vendor (
    idvendor int not null auto_increment,
    nama_vendor varchar(100) not null,
    badan_hukum char(1) not null,
    status char(1) not null,
    primary key (idvendor)
);
```

  #align(center)[#image("screenshots/desc_vendor.png", width: 274pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table user (
    iduser int not null auto_increment,
    username varchar(45) not null,
    password varchar(100) not null,
    role_idrole int not null,
    primary key (iduser),
    unique key user_username_unique (username),
    key fk_user_role1 (role_idrole),
    constraint fk_user_role1 foreign key (role_idrole) references role (idrole)
);
```

  #align(center)[#image("screenshots/desc_user.png", width: 265pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table margin_penjualan (
    idmargin_penjualan int not null auto_increment,
    created_at timestamp null default null,
    persen double default null,
    status tinyint default null,
    user_iduser int not null,
    updated_at timestamp null default null,
    primary key (idmargin_penjualan),
    key fk_margin_penjualan_user1 (user_iduser),
    constraint fk_margin_penjualan_user1 foreign key (user_iduser) references user (iduser)
);
```

  #align(center)[#image("screenshots/desc_margin_penjualan.png", width: 290pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table barang (
    idbarang int not null auto_increment,
    jenis char(1) not null,
    nama varchar(45) not null,
    satuan_idsatuan int not null,
    status tinyint not null,
    harga int not null,
    primary key (idbarang),
    key fk_barang_satuan (satuan_idsatuan),
    constraint fk_barang_satuan foreign key (satuan_idsatuan) references satuan (idsatuan)
);
```

  #align(center)[#image("screenshots/desc_barang.png", width: 280pt)]
]
#v(0.4em)

== Tabel Transaksi

#block(breakable: false)[
```sql
create table pengadaan (
    idpengadaan bigint not null auto_increment,
    created_at timestamp null default null,
    user_iduser int not null,
    status char(1) default null,
    vendor_idvendor int not null,
    subtotal_nilai int default null,
    ppn int default null,
    total_nilai int default null,
    primary key (idpengadaan),
    key fk_pengadaan_user1 (user_iduser),
    key fk_pengadaan_vendor1 (vendor_idvendor),
    constraint fk_pengadaan_user1 foreign key (user_iduser) references user (iduser),
    constraint fk_pengadaan_vendor1 foreign key (vendor_idvendor) references vendor (idvendor)
);
```

  #align(center)[#image("screenshots/desc_pengadaan.png", width: 281pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table detail_pengadaan (
    iddetail_pengadaan bigint not null auto_increment,
    harga_satuan int default null,
    jumlah int default null,
    sub_total int default null,
    barang_idbarang int not null,
    pengadaan_idpengadaan bigint not null,
    primary key (iddetail_pengadaan),
    key fk_detail_pengadaan_barang1 (barang_idbarang),
    key fk_detail_pengadaan_pengadaan1 (pengadaan_idpengadaan),
    constraint fk_detail_pengadaan_barang1
        foreign key (barang_idbarang)
        references barang (idbarang),
    constraint fk_detail_pengadaan_pengadaan1
        foreign key (pengadaan_idpengadaan)
        references pengadaan (idpengadaan)
);
```

  #align(center)[#image("screenshots/desc_detail_pengadaan.png", width: 293pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table penerimaan (
    idpenerimaan bigint not null auto_increment,
    created_at timestamp null default null,
    status char(1) default null,
    pengadaan_idpengadaan bigint not null,
    user_iduser int not null,
    primary key (idpenerimaan),
    key fk_penerimaan_pengadaan1 (pengadaan_idpengadaan),
    key fk_penerimaan_user1 (user_iduser),
    constraint fk_penerimaan_pengadaan1
        foreign key (pengadaan_idpengadaan)
        references pengadaan (idpengadaan),
    constraint fk_penerimaan_user1 foreign key (user_iduser) references user (iduser)
);
```

  #align(center)[#image("screenshots/desc_penerimaan.png", width: 310pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table detail_penerimaan (
    iddetail_penerimaan bigint not null auto_increment,
    barang_idbarang int not null,
    penerimaan_idpenerimaan bigint not null,
    jumlah_terima int default null,
    harga_satuan_terima int default null,
    sub_total_terima int default null,
    primary key (iddetail_penerimaan),
    key fk_detail_penerimaan_barang1 (barang_idbarang),
    key fk_detail_penerimaan_penerimaan1 (penerimaan_idpenerimaan),
    constraint fk_detail_penerimaan_barang1
        foreign key (barang_idbarang)
        references barang (idbarang),
    constraint fk_detail_penerimaan_penerimaan1
        foreign key (penerimaan_idpenerimaan)
        references penerimaan (idpenerimaan)
);
```

  #align(center)[#image("screenshots/desc_detail_penerimaan.png", width: 298pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table penjualan (
    idpenjualan int not null auto_increment,
    created_at timestamp null default null,
    subtotal_nilai int default null,
    ppn int default null,
    total_nilai int default null,
    user_iduser int not null,
    margin_penjualan_idmargin_penjualan int not null,
    status char(1) not null default 'P',
    primary key (idpenjualan),
    key fk_penjualan_margin_penjualan1 (margin_penjualan_idmargin_penjualan),
    key fk_penjualan_user1 (user_iduser),
    constraint fk_penjualan_margin_penjualan1
        foreign key (margin_penjualan_idmargin_penjualan)
        references margin_penjualan (idmargin_penjualan),
    constraint fk_penjualan_user1 foreign key (user_iduser) references user (iduser)
);
```

  #align(center)[#image("screenshots/desc_penjualan.png", width: 355pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table detail_penjualan (
    iddetail_penjualan bigint not null auto_increment,
    harga_satuan int default null,
    jumlah int default null,
    subtotal int default null,
    penjualan_idpenjualan int not null,
    barang_idbarang int not null,
    primary key (iddetail_penjualan),
    key fk_detail_penjualan_barang1 (barang_idbarang),
    key fk_detail_penjualan_penjualan1 (penjualan_idpenjualan),
    constraint fk_detail_penjualan_barang1
        foreign key (barang_idbarang)
        references barang (idbarang),
    constraint fk_detail_penjualan_penjualan1
        foreign key (penjualan_idpenjualan)
        references penjualan (idpenjualan)
);
```

  #align(center)[#image("screenshots/desc_detail_penjualan.png", width: 283pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table retur (
    idretur bigint not null auto_increment,
    created_at timestamp null default null,
    penerimaan_idpenerimaan bigint not null,
    user_iduser int not null,
    status char(1) not null default 'P',
    primary key (idretur),
    key fk_retur_penerimaan1 (penerimaan_idpenerimaan),
    key fk_retur_user1 (user_iduser),
    constraint fk_retur_penerimaan1
        foreign key (penerimaan_idpenerimaan)
        references penerimaan (idpenerimaan),
    constraint fk_retur_user1 foreign key (user_iduser) references user (iduser)
);
```

  #align(center)[#image("screenshots/desc_retur.png", width: 314pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table detail_retur (
    iddetail_retur int not null auto_increment,
    jumlah int default null,
    alasan varchar(200) default null,
    detail_penerimaan_iddetail_penerimaan bigint not null,
    retur_idretur bigint not null,
    primary key (iddetail_retur),
    key fk_detail_retur_detail_penerimaan1 (detail_penerimaan_iddetail_penerimaan),
    key fk_detail_retur_retur1 (retur_idretur),
    constraint fk_detail_retur_detail_penerimaan1
        foreign key (detail_penerimaan_iddetail_penerimaan)
        references detail_penerimaan (iddetail_penerimaan),
    constraint fk_detail_retur_retur1 foreign key (retur_idretur) references retur (idretur)
);
```

  #align(center)[#image("screenshots/desc_detail_retur.png", width: 365pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create table kartu_stok (
    idkartu_stok bigint not null auto_increment,
    jenis_transaksi char(1) default null,
    masuk int default null,
    keluar int default null,
    stock int default null,
    created_at timestamp null default null,
    idtransaksi int default null,
    barang_idbarang int not null,
    primary key (idkartu_stok),
    key fk_kartu_stok_barang1 (barang_idbarang),
    constraint fk_kartu_stok_barang1 foreign key (barang_idbarang) references barang (idbarang)
);
```

  #align(center)[#image("screenshots/desc_kartu_stok.png", width: 281pt)]
]
#v(0.4em)

== SVG Hasil Reverse Engineer

#block(breakable: false)[
  #align(center)[#image("screenshots/reverse_engineer.svg", width: 100%)]
]

#pagebreak(weak: true)

= DML

#block(breakable: false)[
```sql
insert into role (idrole, nama_role) values
    (101, 'Apoteker'),
    (102, 'Admin'),
    (103, 'Kasir'),
    (104, 'Staff Gudang'),
    (105, 'Pelanggan');
```

  #align(center)[#image("screenshots/data_role.png", width: 91pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
insert into user (iduser, username, password, role_idrole) values
    (201, 'rina.wijaya', sha2('Rina@2026', 256), 101),
    (202, 'budi.santoso', sha2('Budi@2026', 256), 102),
    (203, 'sari.dewi', sha2('Sari@2026', 256), 103),
    (204, 'dedi.pratama', sha2('Dedi@2026', 256), 104),
    (205, 'admin', sha2('password', 256), 102);
```

  #align(center)[#image("screenshots/data_user.png", width: 424pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
insert into satuan (idsatuan, nama_satuan, status) values
    (301, 'Tablet', 1),
    (302, 'Kapsul', 1),
    (303, 'Strip', 1),
    (304, 'Botol', 1),
    (305, 'Tube', 1),
    (306, 'Dus', 1);
```

  #align(center)[#image("screenshots/data_satuan.png", width: 136pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
insert into vendor (idvendor, nama_vendor, badan_hukum, status) values
    (401, 'PT Kimia Farma Trading & Distribution', 'P', 'A'),
    (402, 'PT Enseval Putera Megatrading', 'P', 'A'),
    (403, 'CV Anugrah Pharmindo Lestari', 'C', 'A');
```

  #align(center)[#image("screenshots/data_vendor.png", width: 285pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
insert into margin_penjualan
    (idmargin_penjualan, created_at, persen, status, user_iduser, updated_at) values
    (501, '2026-11-11 08:00:00', 10, 0, 202, '2026-11-11 09:00:00'),
    (502, '2026-11-11 09:00:00', 15, 0, 202, '2026-11-11 10:00:00'),
    (503, '2026-11-11 10:00:00', 20, 1, 202, NULL),
    (504, '2026-11-11 11:00:00', 25.5, 0, 201, '2026-11-11 12:00:00'),
    (505, '2026-11-11 12:00:00', 30, 1, 201, '2026-11-11 13:00:00');
```

  #align(center)[#image("screenshots/data_margin_penjualan.png", width: 372pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
insert into barang
    (idbarang, jenis, nama, satuan_idsatuan, status, harga) values
    (601, 'O', 'Paracetamol 500mg', 303, 1, 5000),
    (602, 'O', 'Amoxicillin 500mg', 303, 1, 12000),
    (603, 'O', 'OBH Combi Batuk Flu 100ml', 304, 1, 15000),
    (604, 'S', 'Vitamin C 1000mg', 306, 1, 25000),
    (605, 'A', 'Masker Medis 3 Ply', 306, 1, 35000),
    (606, 'A', 'Povidone Iodine 60ml', 304, 1, 18000);
```

  #align(center)[#image("screenshots/data_barang.png", width: 320pt)]
]
#v(0.4em)

#pagebreak(weak: true)

= View (Master Table)

#block(breakable: false)[
```sql
create or replace view v_role as
    select idrole, nama_role
    from role;
```

  #align(center)[#image("screenshots/view_v_role.png", width: 91pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create or replace view v_satuan as
    select 
        idsatuan,
        nama_satuan,
        if(status = 1, 'Aktif', 'Nonaktif') as status_teks
    from satuan;
```

  #align(center)[#image("screenshots/view_v_satuan.png", width: 154pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create or replace view v_vendor as
    select
        idvendor,
        nama_vendor,
        case badan_hukum
            when 'P' then 'PT'
            when 'C' then 'CV'
            when 'U' then 'UD'
            else badan_hukum
        end as badan_hukum_teks,
        if(status = 'A', 'Aktif', 'Nonaktif') as status_teks
    from vendor;
```

  #align(center)[#image("screenshots/view_v_vendor.png", width: 320pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create or replace view v_user as
    select
        u.iduser,
        u.username,
        u.role_idrole as idrole,
        r.nama_role
    from user u
    left join role r on r.idrole = u.role_idrole;
```

  #align(center)[#image("screenshots/view_v_user.png", width: 184pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create or replace view v_margin_penjualan as
    select
        m.idmargin_penjualan,
        m.created_at,
        m.persen,
        if(m.status = 1, 'Aktif', 'Nonaktif') as status_teks,
        m.user_iduser as iduser,
        u.username,
        m.updated_at
    from margin_penjualan m
    left join user u on u.iduser = m.user_iduser;
```

  #align(center)[#image("screenshots/view_v_margin_penjualan.png", width: 428pt)]
]
#v(0.4em)

#block(breakable: false)[
```sql
create or replace view v_barang as
    select
        b.idbarang,
        case b.jenis
            when 'O' then 'Obat'
            when 'S' then 'Suplemen'
            when 'A' then 'Alat Kesehatan'
            else b.jenis
        end as jenis_teks,
        b.nama,
        b.satuan_idsatuan as idsatuan,
        s.nama_satuan,
        if(b.status = 1, 'Aktif', 'Nonaktif') as status_teks,
        b.harga
    from barang b
    left join satuan s on s.idsatuan = b.satuan_idsatuan;
```

  #align(center)[#image("screenshots/view_v_barang.png", width: 405pt)]
]
#v(0.4em)

#pagebreak(weak: true)

= Trigger

#block(breakable: false)[
```sql
drop trigger if exists trg_margin_updated_at;

delimiter //

create trigger trg_margin_updated_at
before update on margin_penjualan
for each row
    set new.updated_at = now()//

delimiter ;
```
]
#v(0.6em)

#block(breakable: false)[
```sql
drop trigger if exists trg_detail_penerimaan_stok;

delimiter //

create trigger trg_detail_penerimaan_stok
after insert on detail_penerimaan
for each row
    insert into kartu_stok
        (
            jenis_transaksi,
            masuk,
            keluar,
            stock,
            created_at,
            idtransaksi,
            barang_idbarang
        )
    values
        (
            'P',
            new.jumlah_terima,
            0,
            fn_stok_barang(new.barang_idbarang) + new.jumlah_terima,
            now(),
            new.penerimaan_idpenerimaan,
            new.barang_idbarang
        )//

delimiter ;
```
]

= Stored Procedure

#block(breakable: false)[
```sql
drop procedure if exists sp_simpan_user;

delimiter //

create procedure sp_simpan_user(
    in p_iduser    int,
    in p_username  varchar(45),
    in p_password  varchar(100),
    in p_idrole    int,
    in p_is_update tinyint
)
begin
    if p_is_update = 0 then
        insert into user
            (
                username,
                password,
                role_idrole
            )
        values
            (
                p_username,
                sha2(p_password, 256),
                p_idrole
            );

    elseif p_password = '' then
        update user
            set username = p_username, role_idrole = p_idrole
            where iduser = p_iduser;

    else
        update user
            set
                username = p_username,
                password = sha2(p_password, 256),
                role_idrole = p_idrole
            where iduser = p_iduser;
    end if;
end//

delimiter ;
```
]
#v(0.6em)

#block(breakable: false)[
```sql
drop procedure if exists sp_terima_pengadaan;

delimiter //

create procedure sp_terima_pengadaan(
    in p_idpenerimaan bigint,
    in p_idpengadaan bigint,
    in p_barang_idbarang int,
    in p_jumlah int
)
begin
    declare v_harga int;
    declare v_baris int;

    if p_jumlah > 0 and p_jumlah <= fn_sisa_pesanan(p_idpengadaan, p_barang_idbarang) then
        select min(harga_satuan) 
            into v_harga
            from detail_pengadaan
            where pengadaan_idpengadaan = p_idpengadaan
            and barang_idbarang = p_barang_idbarang;

        if v_harga is not null then
            insert into detail_penerimaan
                (
                    penerimaan_idpenerimaan,
                    barang_idbarang,
                    jumlah_terima,
                    harga_satuan_terima,
                    sub_total_terima
                )
            values
                (
                    p_idpenerimaan,
                    p_barang_idbarang,
                    p_jumlah,
                    v_harga,
                    v_harga * p_jumlah
                );

            select count(*)
                into v_baris
                from detail_pengadaan dp
                where dp.pengadaan_idpengadaan = p_idpengadaan
                and fn_sisa_pesanan(p_idpengadaan, dp.barang_idbarang) > 0;

            update pengadaan p
                set p.status = if(v_baris > 0, 'P', 'S')
                where p.idpengadaan = p_idpengadaan;
        end if;
    end if;
end//

delimiter ;
```
]
#v(0.6em)

#block(breakable: false)[
```sql
drop procedure if exists sp_aktifkan_margin;

delimiter //

create procedure sp_aktifkan_margin(
    in p_idmargin_penjualan int,
    in p_iduser int
)
begin
    declare v_lock int;
    declare v_exists int default 0;

    start transaction;

    select idmargin_penjualan
        into v_lock
        from margin_penjualan
        where user_iduser = p_iduser
        order by idmargin_penjualan
        limit 1
        for update;

    select count(*)
        into v_exists
        from margin_penjualan
        where idmargin_penjualan = p_idmargin_penjualan;

    if v_exists > 0 then
        update margin_penjualan
            set status = 0
            where user_iduser = p_iduser
            and status = 1
            and idmargin_penjualan <> p_idmargin_penjualan;

        update margin_penjualan
            set
                status = 1,
                user_iduser = p_iduser
            where idmargin_penjualan = p_idmargin_penjualan;
    end if;

    commit;
end//

delimiter ;
```
]

#pagebreak(weak: true)

= Function

#block(breakable: false)[
```sql
drop function if exists fn_stok_barang;

delimiter //

create function fn_stok_barang(p_idbarang int)
returns int
reads sql data
begin
    declare total int;

    select stock into total from kartu_stok
        where barang_idbarang = p_idbarang
        order by idkartu_stok desc
        limit 1;

    return coalesce(total, 0);
end//

delimiter ;
```
]
#v(0.6em)

#block(breakable: false)[
```sql
drop function if exists fn_sisa_pesanan;

delimiter //

create function fn_sisa_pesanan(p_idpengadaan bigint, p_idbarang int)
returns int
reads sql data
begin
    declare v_pesan int;
    declare v_terima int;

    select coalesce(sum(dp.jumlah), 0)
        into v_pesan
        from detail_pengadaan dp
        where dp.pengadaan_idpengadaan = p_idpengadaan
        and dp.barang_idbarang = p_idbarang;

    select coalesce(sum(dpt.jumlah_terima), 0)
        into v_terima
        from detail_penerimaan dpt
        join penerimaan pt on pt.idpenerimaan = dpt.penerimaan_idpenerimaan
        where pt.pengadaan_idpengadaan = p_idpengadaan
        and dpt.barang_idbarang = p_idbarang;

    return v_pesan - v_terima;
end//

delimiter ;
```
]

= Link GitHub

Link repository: #link("https://github.com/yuvlian/pbd-prak")[https://github.com/yuvlian/pbd-prak]

Link source code laporan ini: #link("https://github.com/yuvlian/pbd-prak/blob/main/laporan/laporan-uas.typ")[https://github.com/yuvlian/pbd-prak/blob/main/laporan/laporan-uas.typ]
