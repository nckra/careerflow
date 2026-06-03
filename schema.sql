CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100),
    sector VARCHAR(50)
);

CREATE TABLE applications (
    application_id INT PRIMARY KEY,
    company_id INT,
    position_title VARCHAR(100),
    application_date DATE,
    status VARCHAR(30),
    source_channel VARCHAR(50),
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);
