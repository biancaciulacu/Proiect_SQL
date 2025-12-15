CREATE TABLE proiect_retetar(
    id_reteta NUMBER PRIMARY KEY,
    id_produs_cafenea NUMBER,
    id_ingredient NUMBER,
    cantitate_necesara NUMBER NOT NULL
);

CREATE TABLE proiect_furnizori(
    id_furnizor NUMBER PRIMARY KEY,
    nume_furnizor varchar2(50) NOT NULL,
    telefon_furnizor VARCHAR2(20) NOT NULL
);

CREATE TABLE proiect_categorii_produse(
    id_categorie NUMBER PRIMARY KEY,
    nume_categorie VARCHAR(20) NOT NULL
);

CREATE TABLE proiect_detalii_comenzi(
    id_comanda_cafenea NUMBER PRIMARY KEY,
    id_produs NUMBER,
    pret_produs NUMBER NOT NULL,
    cantitate_comandata NUMBER, 
    marime_produs VARCHAR2(50),
    aroma_cafea VARCHAR2(50)
);

CREATE TABLE proiect_angajati(
    id_angajat_cafenea NUMBER PRIMARY KEY,
    nume_angajat VARCHAR2(50),
    prenume_angajat VARCHAR2(50),
    telefon_ang VARCHAR2(20) UNIQUE,
    email_ang VARCHAR(35) UNIQUE,
    functie VARCHAR2(50),
    sex VARCHAR2(1),
    salariu NUMBER NOT NULL,
    data_ang DATE NOT NULL
);

CREATE TABLE proiect_clienti(
    id_client_cafenea NUMBER PRIMARY KEY,
    nume_client VARCHAR2(50),
    prenume_client VARCHAR2(50),
    telefon_client VARCHAR(20) UNIQUE,
    email_client VARCHAR2(35) UNIQUE,
    puncte_loialitate NUMBER
);

CREATE TABLE proiect_produse(
    id_produs_cafenea NUMBER PRIMARY KEY,
    id_categorie NUMBER,
    nume_produs VARCHAR2(50) NOT NULL,
    pret_produs NUMBER,
    origine varchar2(50),
    descriere varchar2(255),
    CONSTRAINT FK_categorie FOREIGN KEY(id_categorie) 
    REFERENCES proiect_categorii_produse(id_categorie)
);


CREATE TABLE proiect_ingrediente(
    id_ingredient NUMBER PRIMARY KEY,
    nume_ingredient varchar2(50) NOT NULL,
    stoc_cantitate NUMBER,
    unitate_masura VARCHAR2(10),
    pret_unitate NUMBER,
    id_furnizor NUMBER,
    cantitate_pachet NUMBER,
    CONSTRAINT FK_furnizor FOREIGN KEY(id_furnizor) 
    REFERENCES proiect_furnizori(id_furnizor)
);

CREATE TABLE proiect_comenzi(
    id_comanda_cafenea NUMBER PRIMARY KEY,
    id_angajat_cafenea NUMBER,
    id_client_cafenea NUMBER,
    data_comanda DATE NOT NULL,
    total_comanda DECIMAL,
    modalitate_plata varchar2(20),
    CONSTRAINT FK_angajat FOREIGN KEY(id_angajat_cafenea) 
    REFERENCES proiect_angajati(id_angajat_cafenea),
    CONSTRAINT FK_client FOREIGN KEY(id_client_cafenea) 
    REFERENCES proiect_clienti(id_client_cafenea)
);

ALTER TABLE proiect_comenzi DROP COLUMN total_comanda;

ALTER TABLE proiect_detalii_comenzi 
ADD CONSTRAINT FK_produs_comandat
FOREIGN KEY (id_produs) REFERENCES proiect_produse(id_produs_cafenea);

ALTER TABLE proiect_retetar 
ADD CONSTRAINT FK_produs
FOREIGN KEY (id_produs_cafenea) REFERENCES proiect_produse(id_produs_cafenea);

ALTER TABLE proiect_retetar 
ADD CONSTRAINT FK_ingrediente
FOREIGN KEY (id_ingredient) REFERENCES proiect_ingrediente(id_ingredient);

ALTER TABLE proiect_detalii_comenzi 
DROP PRIMARY KEY;

ALTER TABLE proiect_detalii_comenzi 
ADD CONSTRAINT FK_comanda
FOREIGN KEY (id_comanda_cafenea) REFERENCES proiect_comenzi(id_comanda_cafenea);

ALTER TABLE proiect_ingrediente
MODIFY pret_unitate NOT NULL;

ALTER TABLE proiect_produse
MODIFY pret_produs NOT NULL;

ALTER TABLE proiect_detalii_comenzi
ADD CONSTRAINT check_cantitate CHECK (cantitate_comandata BETWEEN 1 and 25);

drop table proiect_ingrediente cascade constraints;


/*inserare date*/

INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (1, 'The Bean Hunters Ltd.', '0721.145.100');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (2, 'Nordic Roast Supply', '0721.146.101');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (3, 'Oatly Distribution', '0721.147.102');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (4, 'Green Leaf Tea Co.', '0721.146.103');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (5, 'EcoPack Solutions', '0721.178.104');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (6, 'Global Sweets Import', '0721.180.105');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (7, 'Italian Espresso Machines', '0721.146.106');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (8, 'Pure Aqua Systems', '0721.175.107');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (9, 'Bio Fruits Delivery', '0721.146.108');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (10, 'Artisan Pastry Lab', '0721.145.109');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (11, 'Spice & Aromas Hub', '0721.100.110');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (12, 'Urban Logistics Group', '0721.170.111');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (13, 'Cacao Origins', '0721.100.112');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (14, 'Professional Hygiene', '0721.197.113');
INSERT INTO proiect_furnizori(id_furnizor, nume_furnizor, telefon_furnizor) VALUES (15, 'Paper Cups Factory', '0721.100.114');

INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (101, 'Smith', 'Oliver', '0744000001', 'oliver.s@cafe.com', 'Manager', 'M', 8500, TO_DATE('10/01/2021', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (102, 'Rossi', 'Matteo', '0744000002', 'matteo.r@cafe.com', 'Head Barista', 'M', 5500, TO_DATE('15/02/2021', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (103, 'Chen', 'Wei', '0744000003', 'wei.chen@cafe.com', 'Barista', 'M', 4000, TO_DATE('01/03/2022','DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (104, 'Anderson', 'Emma', '0744000004', 'emma.a@cafe.com', 'Casier', 'F', 3800, TO_DATE('20/03/2022', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (105, 'Dubois', 'Sophie', '0744000005', 'sophie.d@cafe.com', 'Ospatar', 'F', 3500, TO_DATE('10/04/2022', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (106, 'Kowalski', 'Jan', '0744000006', 'jan.k@cafe.com', 'Barista', 'M', 3800, TO_DATE('05/05/2023', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (107, 'Garcia', 'Elena', '0744000007', 'elena.g@cafe.com', 'Ajutor Bar', 'F', 3200, TO_DATE('01/06/2023', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (108, 'Muller', 'Hans', '0744000008', 'hans.m@cafe.com', 'Manager', 'M', 6800, TO_DATE('18/07/2023', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (109, 'Yamamoto', 'Yuki', '0744000009', 'yuki.y@cafe.com', 'Barista', 'F', 4200, TO_DATE('23/07/2023', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (110, 'Nielsen', 'Freja', '0744000010', 'freja.n@cafe.com', 'Casier', 'F', 3650, TO_DATE('16/09/2023', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (111, 'OConnor', 'Liam', '0744000011', 'liam.o@cafe.com', 'Barista', 'M', 4120, TO_DATE('17/09/2023', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (112, 'Lee', 'Michael', '0744000012', 'michael.l@cafe.com', 'Ospatar', 'M', 3000, TO_DATE('15/06/2024', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (113, 'Silva', 'Lucas', '0744000013', 'lucas.s@cafe.com', 'Curatenie', 'M', 2700, TO_DATE('29/10/2024', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (114, 'Popov', 'Natalia', '0744000014', 'natalia.p@cafe.com', 'Barista', 'F', 4560, TO_DATE('30/11/2024', 'DD/MM/YYYY'));
INSERT INTO proiect_angajati (id_angajat_cafenea, nume_angajat, prenume_angajat,telefon_ang,email_ang,functie,sex,salariu,data_ang) VALUES (115, 'Bernard', 'Hugo', '0744000015', 'hugo.b@cafe.com', 'Ajutor Bar', 'M', 3675, TO_DATE('30/11/2024', 'DD/MM/YYYY'));

INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (101, 'Smith', 'John', '0722123456', 'john.smith@gmail.com', 150);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (102, 'Garcia', 'Maria', '0745987654', 'maria.garcia@yahoo.es', 320);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (103, 'Muller', 'Hans', '0766112233', 'hans.muller@yahoo.de', 50);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (104, 'Dubois', 'Sophie', '0721000111', 'sophie.dubois@yahoo.fr', 10);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (105, 'Rossi', 'Alessandro', '0755888999', 'alessandro.rossi@yahoo.it', 0);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (106, 'Johansson', 'Erik', '0733445566', 'erik.johansson@gmail.com', 210);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (107, 'Novak', 'Jakub', '0722777888', 'jakub.novak@yahoo.com', 85);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (108, 'Andersson', 'Lars', '0741234567', 'lars.andersson@yahoo.se', 400);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (109, 'Kowalski', 'Piotr', '0765999000', 'piotr.kowalski@yahoo.pl', 120);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (110, 'OConnor', 'Liam', '0728111222', 'liam.oconnor@gmail.com', 25);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (111, 'Silva', 'Joao', '0751333444', 'joao.silva@yahoo.pt', 60);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (112, 'Papadopoulos', 'Nikos', '0732555666', 'nikos.p@gmail.com', 300);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (113, 'De Vries', 'Lucas', '0729888777', 'lucas.devries@gmail.com', 15);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (114, 'Popescu', 'Andra', '0747000123', 'andra.pop@yahoo.ro', 180);
INSERT INTO proiect_clienti (id_client_cafenea, nume_client, prenume_client, telefon_client, email_client, puncte_loialitate) VALUES (115, 'Bernard', 'Clara', '0766456789', 'clara.bernard@gmail.com', 95);

INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2301, 106, 111, to_date('21/06/2023', 'DD/MM/YYYY'), 'cash');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2302, 110, 107, to_date('17/09/2023', 'DD/MM/YYYY'), 'card');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2303, 104, 102, to_date('19/02/2024', 'DD/MM/YYYY'), 'card');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2304, 104, 113, to_date('20/02/2024', 'DD/MM/YYYY'), 'cash');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2305, 109, 101, to_date('22/02/2024', 'DD/MM/YYYY'), 'cash');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2306, 110, 108, to_date('28/02/2024', 'DD/MM/YYYY'), 'cash');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2307, 109, 109, to_date('08/03/2024', 'DD/MM/YYYY'), 'cash');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2308, 106, 108, to_date('10/03/2024', 'DD/MM/YYYY'), 'card');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2309, 110, 101, to_date('21/05/2024', 'DD/MM/YYYY'), 'cash');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2310, 103, 112, to_date('17/06/2024', 'DD/MM/YYYY'), 'card');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2311, 110, 108, to_date('21/06/2024', 'DD/MM/YYYY'), 'cash');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2312, 104, 106, to_date('10/01/2025', 'DD/MM/YYYY'), 'card');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2313, 115, 104, to_date('20/01/2025', 'DD/MM/YYYY'), 'card');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2314, 114, 115, to_date('14/07/2025', 'DD/MM/YYYY'), 'cash');
INSERT INTO PROIECT_COMENZI(id_comanda_cafenea, id_angajat_cafenea, id_client_cafenea, data_comanda, modalitate_plata) VALUES (2315, 104, 105, to_date('22/07/2025', 'DD/MM/YYYY'), 'cash');

INSERT INTO PROIECT_CATEGORII_PRODUSE(id_categorie, nume_categorie) VALUES (1, 'Bauturi');
INSERT INTO PROIECT_CATEGORII_PRODUSE(id_categorie, nume_categorie) VALUES (2, 'Mancare');

INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (201, 1, 'Espresso Dublu', 12.9,'Ethiopia');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (202, 1, 'Caffe Latte', 17, 'Brazilia');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (203, 1, 'Cappuccino', 16, 'Brazilia');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, ORIGINE) VALUES (204, 1, 'Flat White', 16, 'Columbia');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (205, 1, 'Americano', 13.9, 'Columbia');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (206, 1, 'Ceai Negru', 13, 'UK');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (207, 1, 'Ciocolata Calda', 15, 'Franta');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (208, 1, 'Macchiato', 12, 'Romania');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (209, 1, 'Fresh de portocale', 13, 'Romania');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (210, 2, 'Sandwich cu ou si sunca', 14.5, 'Romania');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (211, 2, 'Croissant', 10, 'Romania');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (212, 2, 'Brownie', 13, 'Romania');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (213, 2, 'Sandwich cu snitel', 15, 'Romania');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, origine) VALUES (214, 2, 'Gogoasa', 11.5, 'Romania');
INSERT INTO PROIECT_PRODUSE(id_produs_cafenea, id_categorie, nume_produs, pret_produs, ORIGINE) VALUES (215, 2, 'Briose', 12, 'Romania');

INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (1, 'Boabe Cafea', 15000, 'grame', 65.50, 1, 1000);
INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (2, 'Lapte', 40000, 'ml', 8.20, 3, 1000);
INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (3, 'Zahar Alb', 10000, 'grame', 5.50, 6, 1000);
INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (4, 'Cacao', 5000, 'grame', 45, 13, 1000);
INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (5, 'Ceai Negru', 200, 'buc', 14, 4, 20);
INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (6, 'Portocale', 25000, 'grame', 35, 9, 5000);
INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (7, 'Chifle', 48, 'buc', 12, 10, 6);
INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (8, 'Oua', 300, 'buc', 28, 9, 30);
INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (9, 'Sunca de pui', 5000, 'grame', 24.5, 12, 500);
INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (10, 'Piept de pui', 15000, 'grame', 32, 12,1000);
INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (11, 'Faina 000', 20000, 'grame', 4.8, 10, 1000);
INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (12, 'Unt 82%', 5000, 'grame', 11.5, 3, 200);
INSERT INTO proiect_ingrediente(id_ingredient, nume_ingredient, stoc_cantitate, unitate_masura, pret_unitate, id_furnizor, CANTITATE_PACHET) VALUES (13, 'Ulei', 12000, 'ml', 9.5, 12, 1000);

INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (1, 201, 1, 18);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (2, 202, 1, 9);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (3, 202, 2,250);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (4, 203, 1, 9);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (5, 203, 2, 150);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (6, 204, 1, 18);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (7, 204, 2, 180);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (8, 205, 1, 9);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (9, 206, 5, 1);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (10, 206, 3, 10);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (11, 207, 4, 30);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (12, 207, 2, 200);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (13, 208, 1, 9);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (14, 208, 2, 30);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (15, 209, 6, 500);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (16, 210, 7, 1);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (17, 210, 8, 1);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (18, 210, 9, 50);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (19, 210, 12, 10);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (20, 211, 11, 50);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (21, 211, 12, 30);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (22, 212, 4, 20);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (23, 212, 11, 30);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (24, 212, 3, 20);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (25, 212, 12, 20);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (26, 213, 7, 1);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (27, 213, 10, 120);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (28, 213, 13, 20);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (29, 213, 11, 10);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (30, 214, 11, 60);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (31, 214, 3, 15);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (32, 214, 13, 15);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (33, 214, 8, 1);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (34, 215, 11, 50);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (35, 215, 3, 20);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (36, 215, 8, 1);
INSERT INTO PROIECT_RETETAR (ID_RETETA, id_produs_cafenea, id_ingredient, cantitate_necesara) VALUES (37, 215, 2, 30);

INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2301, 203, 16, 1, 'M', 'Vanilie');
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2301, 212, 13, 1, 'Standard', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2302, 213, 15, 2, 'Standard', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2303, 201, 12.9, 1, 'S', 'Intens');
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2303, 211, 10, 2, 'Standard', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2304, 204, 16, 1, 'L', 'Caramel');
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2305, 202, 17, 1, 'L', 'Fara zahar');
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2305, 214, 11.5, 3, 'Standard', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2306, 205, 13.9, 1, 'M', 'Clasic');
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2307, 209, 13, 2,'M', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2307, 215, 12, 2, 'Stradard', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2308, 208, 12, 1, 'S', 'Alune');
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2309, 210, 14.5, 1, 'Standard', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2309, 206, 13, 1, 'L', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2310, 203, 16, 3, 'M', 'Caramel sarat');
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2311, 212, 13, 2, 'Standard', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2312, 201, 12.9, 1, 'S', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2313, 211, 10, 5, 'Standard', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2314, 213, 15, 1, 'Standard', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2314, 209, 13, 1, 'Standard', NULL);
INSERT INTO proiect_detalii_comenzi (id_comanda_cafenea, id_produs, pret_produs, cantitate_comandata, marime_produs, aroma_cafea) VALUES (2315, 202, 17, 2, 'M', 'Caramel sarat');

/*1.	Sa se afișeze numele angajaților si numărul de luni de când lucrează la cafenea.*/
        SELECT nume_angajat, 
        ROUND(MONTHS_BETWEEN(sysdate, data_ang)) as Luni_Vechime
        FROM proiect_angajati;

/*2.	Sa se afișeze comenzile care au mărimea produsului „L”.*/
        SELECT * 
        FROM proiect_detalii_comenzi
        WHERE marime_produs = 'L';

/*3.	Sa se afișeze data si ziua („Luni”, „Marți”) la care au fost plasate comenzile*/
        Select id_comanda_cafenea, data_comanda,
        TO_CHAR(data_comanda, 'Day') as Ziua
        from PROIECT_COMENZI;

/*4.	Pentru comenzile care au valoare NULL la coloana aroma_cafea, sa se afișeze textul „Aroma Standard”.*/
        SELECT id_comanda_cafenea, NVL(aroma_cafea, 'Aroma Standard')
        FROM proiect_detalii_comenzi;

/*5.	Sa se afișeze numele complet al angajaților cu majuscule si funcția pe care o ocupa într-o singura fraza.*/
        SELECT 'Angajatul ' || UPPER(nume_angajat) || ' ' || UPPER(prenume_angajat) || ' are functia: ' || UPPER(functie)
        FROM proiect_angajati;

/*6.	Sa se afișeze suma totală si salariul mediu pentru fiecare funcție.*/
        SELECT functie,
        SUM(salariu) as salariu_total,
        ROUND(AVG(salariu), 2) as salariu_mediu
        FROM proiect_angajati
        GROUP BY functie;


/*7.	Sa se afișeze numele clienților care au plasat cel puțin 2 comenzi.*/
        SELECT nume_client
        FROM proiect_clienti c, proiect_comenzi com
        WHERE c.id_client_cafenea = com.id_client_cafenea
        GROUP BY nume_client
        HAVING COUNT(com.id_comanda_cafenea)>2;

/*8.	Sa se afișeze valoare totală a ingredientelor din stoc.*/
        SELECT nume_ingredient, (stoc_cantitate/cantitate_pachet * pret_unitate) as valoare_totala
        FROM proiect_ingrediente;
  
/*9.	Sa se afișeze toate produsele si numele categoriei din care fac parte.*/
        SELECT p.nume_produs, cat.nume_categorie
        FROM proiect_produse p, proiect_categorii_produse cat
        WHERE p.id_categorie = cat.id_categorie;

/*10.	Sa se afișeze ce ingrediente si ce cantitate intra într-un Cappuccino. */
        SELECT i.nume_ingredient, r.cantitate_necesara
        FROM proiect_ingrediente i, proiect_retetar r, proiect_produse p
        WHERE p.id_produs_cafenea =  r.id_produs_cafenea AND r.id_ingredient = i.id_ingredient AND
        p.id_produs_cafenea = 203;

/*11.	Sa se afișeze toate produsele din meniu si de cate ori au fost comandate. Daca nu au fost comandate se va afișa valoarea 0.*/
        SELECT p.nume_produs, COUNT(c.id_comanda_cafenea) as produs_comandat
        FROM proiect_produse p, proiect_detalii_comenzi c
        WHERE p.id_produs_cafenea = c.id_produs(+)
        GROUP BY p.nume_produs;

/*12.	Sa se afișeze numele si telefonul tuturor persoanelor din baza de date (Angajați, Clienți, Furnizori).*/
        SELECT 'Angajat' as Tabela, nume_angajat as nume , telefon_ang as telefon
        FROM proiect_angajati
        UNION
        SELECT 'Clienti' ,nume_client, telefon_client
        FROM proiect_clienti
        UNION
        SELECT 'Furnizori',nume_furnizor, telefon_furnizor
        FROM proiect_furnizori;


/*13.	Sa se verifice daca exista prenume care apar atât in rândul angajaților cat si al clienților.*/
        SELECT a.id_angajat_cafenea, a.prenume_angajat, c.id_client_cafenea, c.prenume_client
        FROM proiect_angajati a, proiect_clienti c
        WHERE a.prenume_angajat = c.prenume_client;
/*14.	Sa se afiseze angajatii care NU au preluat comenzi in ultimii 2 ani.*/
        SELECT a.id_angajat_cafenea, a.nume_angajat, a.functie
        FROM proiect_angajati a
        WHERE a.id_angajat_cafenea NOT IN (
            SELECT ID_ANGAJAT_CAFENEA
            FROM proiect_comenzi
            where MONTHS_BETWEEN(sysdate, data_comanda) <= 24

        );
/*15.	Sa se afișeze produsele in funcție de preț si sa pună pe următoarele categorii:
            •	Preț mai mic de 12 => produs de buget
            •	Preț intre 12 si 15 => produs standard
            •	Preț mai mare de 15 => produs scump*/
        SELECT p.nume_produs, p.pret_produs,
        CASE WHEN p.pret_produs <12 THEN 'Produs de buget'
             WHEN p.pret_produs BETWEEN 12 AND 15 THEN 'Produs Standard'
             WHEN p.pret_produs >= 15 THEN 'Produs scump'
             ELSE 'Un produs oarecare' END as catalogare_produse
        FROM proiect_produse p
        GROUP BY p.nume_produs, p.pret_produs;

/*16.	Sa se afișeze angajații care au salariul mai mare decât salariul mediu.*/
        SELECT id_angajat_cafenea, nume_angajat, salariu
        FROM proiect_angajati
        WHERE salariu > (select AVG(salariu) FROM proiect_angajati);


/*17.	Sa se afișeze produsele care au cel mai mare preț din categoria respectiva.*/
        SELECT p1.id_produs_cafenea, p1.nume_produs, cat.nume_categorie
        FROM proiect_produse p1, proiect_categorii_produse cat
        WHERE p1.id_categorie = cat.id_categorie
        AND p1.pret_produs = (SELECT MAX(p2.pret_produs) FROM proiect_produse p2 WHERE p1.id_categorie = p2.id_categorie);

/*18.	Sa se afișeze organigrama cafenelei arătându-se nivelul ierarhic (pentru acest se va adăuga o coloana noua in tabela Angajați, unde se vor adăuga managerii pentru diferiți angajați).*/
        ALTER TABLE proiect_angajati ADD id_manager number;
        UPDATE proiect_angajati SET id_manager = 101 WHERE id_angajat_cafenea = 102;
        UPDATE proiect_angajati SET id_manager = 102 WHERE id_angajat_cafenea = 103;
        UPDATE proiect_angajati SET id_manager = 102 WHERE id_angajat_cafenea = 106;
        UPDATE PROIECT_ANGAJATI SET id_manager = 102 WHERE id_angajat_cafenea = 107;
        UPDATE proiect_angajati SET id_manager = 102 WHERE id_angajat_cafenea = 109;
        UPDATE proiect_angajati SET id_manager = 102 WHERE id_angajat_cafenea = 111;
        UPDATE proiect_angajati SET id_manager = 102 WHERE id_angajat_cafenea = 114;
        UPDATE proiect_angajati SET id_manager = 102 WHERE id_angajat_cafenea = 115;
        UPDATE proiect_angajati SET id_manager = 101 WHERE id_angajat_cafenea = 104;
        UPDATE proiect_angajati SET id_manager = 101 WHERE id_angajat_cafenea = 105;
        UPDATE proiect_angajati SET id_manager = 101 WHERE id_angajat_cafenea = 108;
        UPDATE proiect_angajati SET id_manager = 108 WHERE id_angajat_cafenea = 110;
        UPDATE proiect_angajati SET id_manager = 108 WHERE id_angajat_cafenea = 112;
        UPDATE proiect_angajati SET id_manager = 108 WHERE id_angajat_cafenea = 113;

        SELECT LEVEL, LPAD('  ', LEVEL) || nume_angajat as organigrama
        FROM proiect_angajati
        CONNECT BY PRIOR id_angajat_cafenea = id_manager
        START WITH id_angajat_cafenea = 101;

/*19.	Sa se arate profitul obținut pe urma vânzării produselor (preț vânzare – cost producție).*/
        SELECT p.nume_produs, p.pret_produs,
        ROUND(p.pret_produs- SUM(r.cantitate_necesara * (i.pret_unitate/i.cantitate_pachet)), 2) as profit
        FROM proiect_produse p, proiect_retetar r, proiect_ingrediente i
        WHERE p.id_produs_cafenea = r.id_produs_cafenea
        AND i.id_ingredient = r.id_ingredient
        GROUP BY p.nume_produs, p.pret_produs
        ORDER BY profit DESC;

/*20.	In ce zi a săptămânii s-au plasat cele mai multe comenzi?*/
        SELECT TO_CHAR(data_comanda, 'Day') as Ziua
        FROM proiect_comenzi
        GROUP BY TO_CHAR(data_comanda, 'Day')
        ORDER BY COUNT(id_comanda_cafenea) DESC;
/*21.	Sa se afișeze angajații care au fost angajați in același an cu Garcia Elena*/
        SELECT nume_angajat, data_ang
        FROM proiect_angajati 
        WHERE TO_CHAR(data_ang, 'YYYY') = (SELECT TO_CHAR(data_ang, 'YYYY')
                                           FROM proiect_angajati
                                           WHERE nume_angajat = 'Garcia');
/*22.	Sa se afișeze ce a cumpărat fiecare client, categoria produsului si prețul acestuia.*/   
        SELECT cl.id_client_cafenea, p.nume_produs ,cat.id_categorie, p.pret_produs
        FROM proiect_clienti cl, proiect_categorii_produse cat, proiect_produse p, proiect_comenzi com, proiect_detalii_comenzi d
        WHERE cl.id_client_cafenea = com.id_client_cafenea 
        AND com.id_comanda_cafenea = d.id_comanda_cafenea
        AND d.id_produs = p.id_produs_cafenea
        AND p.id_categorie = cat.id_categorie;
/*23.	Sa se afișeze furnizorii care au cele mai multe produse in meniu.*/
        SELECT f.nume_furnizor, COUNT(DISTINCT r.id_produs_cafenea) as nr_produse
        FROM proiect_furnizori f, proiect_ingrediente i, proiect_retetar r
        WHERE f.id_furnizor = i.id_furnizor
        AND i.id_ingredient = r.id_ingredient
        GROUP BY f.nume_furnizor
        ORDER BY COUNT(DISTINCT r.id_produs_cafenea) DESC;
/*24.	Sa se afișeze datele calendaristice in care s-au vândut produse in valoare totala de peste 45 de lei.*/
        SELECT TO_CHAR(data_comanda, 'Day') as Ziua
        FROM proiect_comenzi c,  proiect_detalii_comenzi d
        WHERE c.id_comanda_cafenea = d.id_comanda_cafenea
        AND (d.pret_produs*d.cantitate_comandata) > 45
        GROUP BY TO_CHAR(data_comanda, 'Day');
/*25.	Sa se creeze un view in care sa se afișeze categoria, numele, prețul si originea produsului si sa se mareasca pretul produselor cu 15%.*/
        CREATE OR REPLACE VIEW v_proiect_produse
        AS SELECT id_categorie, nume_produs, pret_produs, origine
        FROM proiect_produse;
        UPDATE v_proiect_produse
        SET pret_produs = pret_produs *1.15;
        SELECT * FROM v_proiect_produse;
/*26.	Sa se creeze un trigger pentru actualizarea stocului (se vor adăuga rânduri noi in tabela Detalii Comenzi pentru a verifica funcționalitatea).*/
        CREATE OR REPLACE VIEW v_proiect_ingrediente
        AS SELECT i.stoc_cantitate, d.cantitate_comandata, r.cantitate_necesara
        FROM proiect_ingrediente i, proiect_detalii_comenzi d, proiect_retetar r
        WHERE r.id_produs_cafenea = d.id_produs AND r.id_ingredient = i.id_ingredient;

        SELECT * FROM proiect_ingrediente;

        CREATE OR REPLACE TRIGGER t_stoc
        INSTEAD OF UPDATE ON v_proiect_ingrediente
        BEGIN
                UPDATE v_proiect_ingrediente SET stoc_cantitate = stoc_cantitate - (cantitate_necesara * cantitate_comandata);
        END;

/*27.   Sa se afiseze subalternii ale caror prenume incep cu litera E sau L si sa se ordoneze crescator dupa id.*/
        SELECT id_angajat_cafenea, prenume_angajat, id_manager, LEVEL
        FROM proiect_angajati
        WHERE UPPER(prenume_angajat) LIKE 'E%' OR UPPER(prenume_angajat) LIKE 'L%'
        CONNECT BY PRIOR id_angajat_cafenea = id_manager
        START WITH id_angajat_cafenea = 101
        ORDER BY id_angajat_cafenea ASC;
        
