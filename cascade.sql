--questao 1
create schema avaliacaocontinua

--questao 2
create table avaliacaocontinua.company(
    company_name varchar(100) not null,
    city varchar(100),
    CONSTRAINT pk_company PRIMARY KEY (company_name)
)


--questao 3
create table avaliacaocontinua.employee(
    person_name varchar(100) not null,
    street varchar(100),
    city varchar(100),
    CONSTRAINT pk_employee PRIMARY KEY (person_name)
)


--questao 4
create table avaliacaocontinua.manages(
    person_name varchar(100) not null,
    manager_name varchar(100),
    constraint pk_manages PRIMARY KEY (person_name)
)


--questao 5
CREATE TABLE avaliacaocontinua.works (
    person_name VARCHAR(100) NOT NULL,
    company_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2),
    CONSTRAINT pk_works PRIMARY KEY (person_name)
);


--questao 6
ALTER TABLE avaliacaocontinua.works
ADD CONSTRAINT fk_works_employee
FOREIGN KEY (person_name)
REFERENCES avaliacaocontinua.employee(person_name)
ON UPDATE CASCADE
ON DELETE CASCADE;

--questao 7
alter table avaliacaocontinua.works 
add CONSTRAINT fk_works_company
FOREIGN KEY (company_name)
REFERENCES avaliacaocontinua.company(company_name)
on update CASCADE
on delete CASCADE;

--questao 8

ALTER TABLE avaliacaocontinua.manages
ADD CONSTRAINT fk_manages_employee
FOREIGN KEY (person_name)
REFERENCES avaliacaocontinua.employee(person_name)
ON UPDATE CASCADE
ON DELETE CASCADE;