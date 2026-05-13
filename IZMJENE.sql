-- Isključujemo provjere zbog stranih ključeva
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE vozac;

INSERT INTO vozac (
    id, 
    ime, 
    prezime, 
    email, 
    lozinka, 
    broj_telefona, 
    marka_kamiona, 
    trenutna_kilometraza, 
    tip_goriva, 
    broj_vozacke_dozvole, 
    kategorija_dozvole, 
    datum_zaposlenja, 
    plata, 
    broj_dovrsenih_tura, 
    aktivan, 
    kamion_id, 
    oprema_id, 
    datum_kreiranja
) VALUES 
(1, 'Enes', 'Neimarlija', 'enes@routevision.com', '$2a$12$frGVY9RHPc4au4IV/s0L5u.Lw.kC9Q4qj6V/33fMC8hjlqPnbN8H.', '+387 61 111 111', 'Volvo', 150000, 'Dizel', 'DL-777', 'CE', '2023-01-10', 1800.00, 15, TRUE, 1, 1, NOW()),
(2, 'Ermin', 'Neimarlija', 'ermin@routevision.com', '$2a$12$frGVY9RHPc4au4IV/s0L5u.Lw.kC9Q4qj6V/33fMC8hjlqPnbN8H.', '+387 61 222 222', 'Scania', 120000, 'Dizel', 'DL-888', 'CE', '2023-02-15', 1800.00, 12, TRUE, 2, 2, NOW()),
(3, 'Anes', 'Neimarlija', 'anes@routevision.com', '$2a$12$frGVY9RHPc4au4IV/s0L5u.Lw.kC9Q4qj6V/33fMC8hjlqPnbN8H.', '+387 61 333 333', 'Mercedes', 95000, 'Dizel', 'DL-999', 'CE', '2023-03-20', 1800.00, 8, TRUE, 3, 3, NOW());

-- Vraćamo provjere
SET FOREIGN_KEY_CHECKS = 1;




-- 1. Privremeno isključujemo provjere i čistimo tabelu
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE kamion;

-- 2. Ubacujemo tačno 3 kamiona uvezana sa Enesom, Erminom i Anesom
INSERT INTO kamion (
    id, 
    registarska_tablica, 
    marka, 
    model, 
    godina_proizvodnje, 
    kapacitet_tone, 
    stanje_kilometra, 
    datum_registracije, 
    datum_zakljucnog_pregleda, 
    zaduzeni_vozac_id, 
    ime_vozaca, 
    prezime_vozaca, 
    aktivan, 
    datum_kreiranja
) VALUES
(1, 'M11-E-001', 'Volvo', 'FH16', 2022, 25.0, 150000, '2025-03-10', '2026-03-10', 1, 'Enes', 'Neimarlija', TRUE, NOW()),
(2, 'A22-M-002', 'Scania', 'R450', 2021, 24.0, 120000, '2025-06-15', '2026-06-15', 2, 'Ermin', 'Neimarlija', TRUE, NOW()),
(3, 'K33-T-003', 'Mercedes', 'Actros', 2023, 22.0, 95000, '2025-01-20', '2026-01-20', 3, 'Anes', 'Neimarlija', TRUE, NOW());

-- 3. Vraćamo provjere
SET FOREIGN_KEY_CHECKS = 1;




-- Isključujemo provjere i čistimo tabelu
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE oprema;

INSERT INTO oprema (
    id, 
    naziv, 
    vrsta, 
    kapacitet, 
    stanje, 
    datum_nabavke, 
    datum_zadnje_provjere, 
    napomena, 
    aktivan, 
    datum_kreiranja
) VALUES
-- 1. Prikolica za Enesa (Volvo)
(1, 'Poluprikolica Schmitz', 'Prikolica', 24.0, 'Odlično', '2023-06-12', '2025-01-01', 'Cerada - Nova', TRUE, NOW()),

-- 2. Hladnjača za Ermina (Scania)
(2, 'Thermo King Rashladna', 'Hladnjača', 22.0, 'Odlično', '2022-08-15', '2025-01-05', 'Režim -25C', TRUE, NOW()),

-- 3. Kiper za Anesa (Mercedes)
(3, 'Kiper kadi Švarcmiler', 'Kiper', 25.0, 'Novo', '2024-01-05', '2025-01-08', 'Čelik visoke čvrstoće', TRUE, NOW()),

-- 4. Sigurnosna oprema (Opšte)
(4, 'ADR Komplet', 'Specijalna', 0.0, 'Novo', '2024-02-15', '2025-01-01', 'Komplet za opasne materije', TRUE, NOW()),

-- 5. Alat i održavanje (Opšte)
(5, 'Zimske gume Set', 'Potrošni', 0.0, 'Novo', '2024-11-01', '2024-11-01', 'Michelin - Montirano na flotu', TRUE, NOW());

-- Vraćamo provjere
SET FOREIGN_KEY_CHECKS = 1;


-- Isključujemo provjere i čistimo tabelu
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE klijent;

INSERT INTO klijent (
    id, 
    naziv_firme, 
    tip_klijenta, 
    adresa, 
    mjesto, 
    postanskiBroj, 
    drzava, 
    kontakt_osoba, 
    email, 
    broj_telefona, 
    broj_faksa, 
    poreska_broj, 
    naziv_banke, 
    racun_broj, 
    ukupna_narudena_kolicina, 
    ukupno_placeno, 
    aktivan, 
    datum_kreiranja
) VALUES
(1, 'Adriatic Trade Ltd', 'Privatna', 'Ulica Svetog Save 25', 'Sarajevo', '71000', 'BiH', 'Fahrudin Abdić', 'info@adriatic.ba', '033123456', '033123457', '420000000001', 'UniCredit', '101000', 500.00, 1140.75, TRUE, NOW()),
(2, 'Balkan Foods Export', 'Privatna', 'Industrijska 15', 'Pale', '71410', 'BiH', 'Mirna Adamović', 'contact@balkan.ba', '057234567', NULL, '420000000002', 'Raiffeisen', '202000', 5500.00, 0.00, TRUE, NOW()),
(3, 'Slovenija Logistika', 'Inostrana', 'Cesta Svobode 42', 'Ljubljana', '1000', 'Slovenija', 'Jovan Novak', 'log@slovenija.si', '+3861456', NULL, 'SI999999', 'NLB', '303000', 32.50, 1123.20, TRUE, NOW()),
(4, 'Import Export Centar', 'Privatna', 'Trgovska 8', 'Beograd', '11000', 'Srbija', 'Vesna Nikolić', 'office@import.rs', '+38111567', NULL, '100000001', 'Komercijalna', '404000', 30025.00, 0.00, TRUE, NOW()),
(5, 'Euro Express d.o.o.', 'Logistika', 'Banjalučka bb', 'Banja Luka', '78000', 'BiH', 'Dragan Marić', 'dragan@euroexpress.ba', '051333444', '051333445', '440000000005', 'Nova Banka', '555000', 0.00, 0.00, TRUE, NOW()),
(6, 'AustroTherm GmbH', 'Proizvodnja', 'Wiener Strasse 10', 'Beč', '1010', 'Austrija', 'Hans Muller', 'sales@austrotherm.at', '+431999888', NULL, 'ATU1234567', 'Erste Bank', '666000', 0.00, 0.00, TRUE, NOW());

-- Vraćamo provjere
SET FOREIGN_KEY_CHECKS = 1;

SET FOREIGN_KEY_CHECKS = 0;
SET SQL_SAFE_UPDATES = 0;

-- Brišemo stare i ubacujemo nove, jače fakture
TRUNCATE TABLE fakture;

INSERT INTO fakture (
    id, broj_fakture, tura_id, klijent_id, datum_izdavanja, 
    odobrio_admin_id, datum_dospjeća, vrsta_usluge, cijena_po_km, 
    broj_km, iznos_usluge, porez, ukupan_iznos, status_placanja, 
    nacin_placanja, datum_placanja, aktivan, datum_kreiranja
) VALUES
-- Velika tura za Austriju (Plaćeno)
(1, 'INV-2025-001', 1, 6, '2025-01-01', 1, '2025-02-01', 'Međunarodni transport', 3.5, 1200, 4200.0, 714.0, 4914.0, 'Plaćeno', 'Transfer', '2025-01-05', TRUE, NOW()),

-- Tura za Sloveniju (Plaćeno)
(2, 'INV-2025-002', 2, 3, '2025-01-02', 2, '2025-02-02', 'Hladnjača export', 3.8, 950, 3610.0, 613.7, 4223.7, 'Plaćeno', 'Transfer', '2025-01-06', TRUE, NOW()),

-- Velika tura za Njemačku (Plaćeno)
(3, 'INV-2025-003', 3, 4, '2025-01-03', 3, '2025-02-03', 'Specijalni teret', 4.5, 1500, 6750.0, 1147.5, 7897.5, 'Plaćeno', 'Transfer', '2025-01-07', TRUE, NOW()),

-- Domaći transport (Plaćeno)
(4, 'INV-2025-004', 1, 1, '2025-01-04', 1, '2025-02-04', 'Dostava čelika', 3.0, 800, 2400.0, 408.0, 2808.0, 'Plaćeno', 'Transfer', '2025-01-07', TRUE, NOW()),

-- Još jedna jaka faktura da osiguramo plus
(5, 'INV-2025-005', 2, 2, '2025-01-05', 2, '2025-02-05', 'Prevoz hrane', 3.2, 1100, 3520.0, 598.4, 4118.4, 'Plaćeno', 'Transfer', '2025-01-08', TRUE, NOW());

SET FOREIGN_KEY_CHECKS = 1;
SET SQL_SAFE_UPDATES = 1;



-- 1. Isključujemo provjere i čistimo tabelu
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_SAFE_UPDATES = 0;
TRUNCATE TABLE narudzba;

-- 2. Ubacujemo 4 smislene narudžbe
INSERT INTO narudzba (
    id, 
    broj_narudzbe, 
    klijent_id, 
    datum_narudzbe, 
    datum_isporuke, 
    vrsta_robe, 
    kolicina, 
    jedinica_mjere, 
    lokacija_preuzimanja, 
    lokacija_dostave, 
    napomena, 
    status, 
    aktivan, 
    datum_kreiranja
) VALUES
-- Za Ermina (Hladnjača) - Klijent: Balkan Foods
(1, 'ORD-2025-001', 2, '2025-01-02', '2025-01-05', 'Smrznuto meso', 20.00, 'tona', 'Pale', 'Beč', 'Hladni režim -18C', 'Završena', TRUE, NOW()),

-- Za Anesa (Kiper/Čelik) - Klijent: Adriatic Trade
(2, 'ORD-2025-002', 1, '2025-01-03', '2025-01-06', 'Građevinski čelik', 24.00, 'tona', 'Zenica', 'Ljubljana', 'Paziti na osiguranje tereta', 'Završena', TRUE, NOW()),

-- Za Enesa (Cerada/ADR) - Klijent: AustroTherm
(3, 'ORD-2025-003', 6, '2025-01-05', '2025-01-08', 'Izolacioni paneli', 15.00, 'tona', 'Beč', 'Sarajevo', 'Laki teret', 'U toku', TRUE, NOW()),

-- Nova narudžba - Klijent: Euro Express
(4, 'ORD-2025-004', 5, '2025-01-07', '2025-01-12', 'Mješovita paletirana roba', 10.00, 'tona', 'Banja Luka', 'Berlin', 'Zbirni transport', 'Novo', TRUE, NOW());

-- 3. Vraćamo provjere
SET FOREIGN_KEY_CHECKS = 1;
SET SQL_SAFE_UPDATES = 1;



-- 1. Isključujemo provjere i čistimo tabelu
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_SAFE_UPDATES = 0;
TRUNCATE TABLE tura;

-- 2. Ubacujemo 3 smislene ture koje povezuju sve tvoje podatke
INSERT INTO tura (
    id, 
    broj_ture, 
    vozac_id, 
    kamion_id, 
    narudzba_id, 
    datum_pocetka, 
    vrijeme_pocetka, 
    datum_kraja, 
    vrijeme_kraja, 
    lokacija_pocetka, 
    lokacija_kraja, 
    prijedeni_kilometri, 
    prosjecna_brzina, 
    spent_fuel, 
    fuel_used, 
    napomena, 
    status, 
    aktivan, 
    kreirao_admin_id, 
    datum_kreiranja
) VALUES
-- Tura 1: Ermin (Hladnjača) je završio isporuku mesa (Narudžba 1)
(1, 'TRIP-2025-001', 2, 2, 1, '2025-01-02', '06:30', '2025-01-05', '16:00', 'Kakanj', 'Beč', 850, 80, 255.0, 255.0, 'Sve prošlo po planu, hladni lanac održan.', 'Završena', TRUE, 2, NOW()),

-- Tura 2: Anes (Kiper) je trenutno na putu za Ljubljanu (Narudžba 2)
(2, 'TRIP-2025-002', 3, 3, 2, '2025-01-06', '07:00', NULL, NULL, 'Kakanj', 'Ljubljana', 0, 0, 0.0, 0.0, 'Trenutno na granici.', 'U toku', TRUE, 1, NOW()),

-- Tura 3: Enes (Cerada) se priprema za polazak iz Beča (Narudžba 3)
(3, 'TRIP-2025-003', 1, 1, 3, '2025-01-08', '08:00', NULL, NULL, 'Beč', 'Sarajevo', 0, 0, 0.0, 0.0, 'Utovar u toku.', 'Novo', TRUE, 3, NOW());

-- 3. Vraćamo provjere
SET FOREIGN_KEY_CHECKS = 1;
SET SQL_SAFE_UPDATES = 1;








-- 1. Isključujemo provjere i čistimo tabelu
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_SAFE_UPDATES = 0;
TRUNCATE TABLE servisni_dnevnik;

-- 2. Ubacujemo 4 logična servisa povezana sa tvojim novim podacima
INSERT INTO servisni_dnevnik (
    id, 
    kamion_id, 
    vozac_id, 
    datum_servisa, 
    vrsta_servisa, 
    opisServisa, 
    kreirao_korisnik, 
    nadlezni_admin_id, 
    km_na_servisu, 
    troskovi, 
    serviser_naziv, 
    napomena, 
    aktivan, 
    datum_kreiranja
) VALUES
-- Veći servis za Enesov Volvo (ID 1), odobrila Anesa
(1, 1, 1, '2025-01-02', 'Redovni', 'Zamjena ulja i svih filtera', 'Anesa', 1, 150000, 850.0, 'Volvo SA', 'Odrađeno na vrijeme', TRUE, NOW()),

-- Manji kvar koji je prijavio Ermin (ID 2), odobrio Hamza
(2, 2, 2, '2025-01-04', 'Kvar', 'Zamjena sijalice fara i osigurača', 'Ermin', 2, 120000, 35.0, 'Vlastiti servis', 'Sitna popravka', TRUE, NOW()),

-- Nove gume za Anesov Mercedes (ID 3), odobrila Minela
(3, 3, 3, '2025-01-05', 'Gume', 'Set novih zimskih guma Michelin', 'Minela', 3, 95000, 2400.0, 'Guma M', 'Spremno za zimu', TRUE, NOW()),

-- Redovna kontrola pred put (Enes)
(4, 1, 1, '2025-01-07', 'Pregled', 'Provjera pritiska u gumama i kočnica', 'Enes', 1, 151200, 0.0, 'Vlastiti servis', 'Preventivno', TRUE, NOW());

-- 3. Vraćamo provjere
SET FOREIGN_KEY_CHECKS = 1;
SET SQL_SAFE_UPDATES = 1;










