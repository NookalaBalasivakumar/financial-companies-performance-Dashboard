-- CREATE TABLE
CREATE TABLE company_profit_loss (
    company_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(100),
    industry VARCHAR(50),
    year INT,
    revenue DECIMAL(12,2),
    expense DECIMAL(12,2),
    profit_loss DECIMAL(12,2)
);

-- INSERT SAMPLE DATA

INSERT INTO company_profit_loss 
(company_name, industry, year, revenue, expense, profit_loss)
VALUES
('TCS','IT',2024,9500,6200,3300),
('Infosys','IT',2024,8700,5400,3300),
('Wipro','IT',2024,7600,5200,2400),
('Reliance Industries','Energy',2024,12000,8500,3500),
('HDFC Bank','Banking',2024,9800,6400,3400),
('ICICI Bank','Banking',2024,9200,6100,3100),
('Bharti Airtel','Telecom',2024,8000,5900,2100),
('Adani Enterprises','Infrastructure',2024,10500,7600,2900),
('L&T','Construction',2024,8800,6400,2400),
('Maruti Suzuki','Automobile',2024,9700,6800,2900),
('Mahindra & Mahindra','Automobile',2024,8600,5900,2700),
('Asian Paints','Manufacturing',2024,7400,5000,2400),
('Nestle India','Food',2024,7000,4200,2800),
('ITC Limited','Consumer Goods',2024,8300,5600,2700),
('Sun Pharma','Pharmaceutical',2024,9100,6200,2900),
('Dr Reddys','Pharmaceutical',2024,7900,5100,2800),
('Zomato','Food Delivery',2024,6500,4800,1700),
('Flipkart','E-Commerce',2024,9900,8600,1300),
('Paytm','FinTech',2024,6000,5700,300),
('HCL Technologies','IT',2024,8400,5800,2600),
('Tech Mahindra','IT',2024,7700,5600,2100),
('UltraTech Cement','Cement',2024,8900,6500,2400),
('Bajaj Finance','Finance',2024,9500,6700,2800),
('Apollo Hospitals','Healthcare',2024,8100,5900,2200),
('Indigo Airlines','Aviation',2024,9300,8800,500),
('Ola Electric','EV',2024,6200,6900,-700),
('Byjus','EdTech',2024,5800,7200,-1400),
('DMart','Retail',2024,8700,6000,2700),
('Godrej Consumer','Consumer Goods',2024,7600,5200,2400),
('JSW Steel','Steel',2024,9400,7300,2100);

select * from company_profit_loss;


SELECT SUM(revenue) AS total_revenue
FROM company_profit_loss;

SELECT COUNT(company_name) AS total_companies
FROM company_profit_loss;

SELECT SUM(expense) AS total_expense
FROM company_profit_loss;

SELECT SUM(profit_loss) AS total_profit
FROM company_profit_loss;


-- EACH COMPANY PROFIT COMPARISON + AVERAGE PROFIT

SELECT 
    company_name,
    
    SUM(profit_loss) AS total_profit,

    AVG(profit_loss) AS average_profit,

    RANK() OVER (ORDER BY SUM(profit_loss) DESc)

FROM company_profit_loss

GROUP BY company_name

ORDER BY total_profit DESC;


-- EACH COMPANY REVENUE COMPARISON + AVERAGE REVENUE

SELECT 
    company_name,

    SUM(revenue) AS total_revenue,

    AVG(revenue) AS average_revenue,

    RANK() OVER (ORDER BY SUM(revenue) DESC) AS revenue_rank

FROM company_profit_loss

GROUP BY company_name

ORDER BY total_revenue DESC;


SELECT company_name, profit_loss
FROM company_profit_loss
ORDER BY profit_loss DESC
LIMIT 1;

SELECT company_name, profit_loss
FROM company_profit_loss
WHERE profit_loss < 0;

SELECT industry,
SUM(revenue) AS total_revenue,
SUM(profit_loss) AS total_profit
FROM company_profit_loss
GROUP BY industry
ORDER BY total_profit DESC;

SELECT year,
SUM(revenue) AS total_revenue,
SUM(expense) AS total_expense,
SUM(profit_loss) AS total_profit
FROM company_profit_loss
GROUP BY year
ORDER BY year;


-- YEAR WISE PROFIT INCREASING OR DECREASING

SELECT 
    year,
    SUM(profit_loss) AS total_profit,

    LAG(SUM(profit_loss)) OVER (ORDER BY year) AS previous_year_profit,

    CASE
        WHEN SUM(profit_loss) >
             LAG(SUM(profit_loss)) OVER (ORDER BY year)
        THEN 'INCREASING'

        WHEN SUM(profit_loss) <
             LAG(SUM(profit_loss)) OVER (ORDER BY year)
        THEN 'DECREASING'

        ELSE 'NO CHANGE'
    END AS profit_trend

FROM company_profit_loss
GROUP BY year
ORDER BY year;

-- YEAR WISE REVENUE INCREASING OR DECREASING

SELECT 
    year,
    SUM(revenue) AS total_revenue,

    LAG(SUM(revenue)) OVER (ORDER BY year) AS previous_year_revenue,

    CASE
        WHEN SUM(revenue) >
             LAG(SUM(revenue)) OVER (ORDER BY year)
        THEN 'INCREASING'

        WHEN SUM(revenue) <
             LAG(SUM(revenue)) OVER (ORDER BY year)
        THEN 'DECREASING'

        ELSE 'NO CHANGE'
    END AS revenue_trend

FROM company_profit_loss
GROUP BY year
ORDER BY year;