-- Rebuilds the customer master. See 01_build_sales_table for why this is
-- one statement and what "reset" means here.
--
-- Every person, address, e-mail and account number in it is invented.
CREATE OR REPLACE TABLE customers AS
SELECT
       CAST(customer_no AS VARCHAR) AS customer_no,
       CAST(account AS VARCHAR) AS account,
       CAST(contact_name AS VARCHAR) AS contact_name,
       CAST(contact_email AS VARCHAR) AS contact_email,
       CAST(contact_phone AS VARCHAR) AS contact_phone,
       CAST(country AS VARCHAR) AS country,
       CAST(city AS VARCHAR) AS city,
       CAST(bank_account AS VARCHAR) AS bank_account,
       CAST(segment AS VARCHAR) AS segment,
       CAST(revenue_ytd AS DOUBLE) AS revenue_ytd
FROM (VALUES
  ('NW-C1001', 'Weber Handelsgruppe', 'Annika Weber', 'annika.weber@weber-handelsgruppe.example', '+49 89 100 000', 'Germany', 'Munich', 'DE44 5001 0517 5407 3249 31', 'Enterprise', 259300),
  ('NW-C1002', 'Nordlicht Retail AG', 'Tobias Brandt', 'tobias.brandt@nordlicht-retail.example', '+49 89 107 919', 'Germany', 'Hamburg', 'DE12 3704 0044 0619 8471 02', 'Mid-market', 172900),
  ('NW-C1003', 'Rheinpark Distribution', 'Sabine Kohler', 'sabine.kohler@rheinpark-distribution.example', '+49 89 115 838', 'Germany', 'Cologne', 'DE89 3705 0198 0083 5720 46', 'Reseller', 108100),
  ('NW-C1004', 'Wisla Trade Sp. z o.o.', 'Katarzyna Nowak', 'katarzyna.nowak@wisla-trade.example', '+48 22 123 757', 'Poland', 'Warsaw', 'PL61 1090 1014 0000 0712 1981 2874', 'Enterprise', 111300),
  ('NW-C1005', 'Malopolska Detal', 'Piotr Zielinski', 'piotr.zielinski@malopolska-detal.example', '+48 22 131 676', 'Poland', 'Krakow', 'PL27 1140 2004 0000 3002 0135 5387', 'Mid-market', 74200),
  ('NW-C1006', 'Baltyk Hurt', 'Agnieszka Lewandowska', 'agnieszka.lewandowska@baltyk-hurt.example', '+48 22 139 595', 'Poland', 'Gdansk', 'PL83 1050 1445 1000 0090 3025 1043', 'Reseller', 46400),
  ('NW-C1007', 'Lakeside Commerce Inc.', 'Jordan Rivera', 'jordan.rivera@lakeside-commerce.example', '+1 312 147 514', 'United States', 'Chicago', '4471 908 552', 'Enterprise', 402800),
  ('NW-C1008', 'Redstone Outfitters', 'Marcus Feld', 'marcus.feld@redstone-outfitters.example', '+1 312 155 433', 'United States', 'Austin', '2290 114 806', 'Mid-market', 268500),
  ('NW-C1009', 'High Plains Supply Co.', 'Elena Vasquez', 'elena.vasquez@high-plains.example', '+1 312 163 352', 'United States', 'Denver', '7714 335 219', 'Reseller', 167800),
  ('NW-C1010', 'Atlantico Varejo Ltda', 'Luiza Souza', 'luiza.souza@atlantico-varejo.example', '+55 11 171 271', 'Brazil', 'Sao Paulo', 'BR15 0036 0305 0000 1000 9795 493C 1', 'Enterprise', 136100),
  ('NW-C1011', 'Pinheiro Distribuidora', 'Rafael Moreira', 'rafael.moreira@pinheiro-distribuidora.example', '+55 11 179 190', 'Brazil', 'Curitiba', 'BR97 0018 0000 0000 1023 2740 941P 2', 'Mid-market', 90800),
  ('NW-C1012', 'Costa Norte Comercio', 'Beatriz Alves', 'beatriz.alves@costa-norte.example', '+55 11 187 109', 'Brazil', 'Recife', 'BR62 0027 0148 0000 2201 7735 118T 4', 'Reseller', 56700),
  ('NW-C1013', 'Tanaka Shoji K.K.', 'Haruki Tanaka', 'haruki.tanaka@tanaka-shoji.example', '+81 6 195 028', 'Japan', 'Osaka', '0142 771 9043', 'Enterprise', 234700),
  ('NW-C1014', 'Midori Retail Partners', 'Yuki Morimoto', 'yuki.morimoto@midori-retail.example', '+81 6 202 947', 'Japan', 'Nagoya', '0037 208 4415', 'Mid-market', 156400),
  ('NW-C1015', 'Kyushu Trading House', 'Naoko Ishida', 'naoko.ishida@kyushu-trading.example', '+81 6 210 866', 'Japan', 'Fukuoka', '0288 640 1172', 'Reseller', 97800),
  ('NW-C1016', 'Clarke Southern Group', 'Michael Clarke', 'michael.clarke@clarke-southern.example', '+61 3 218 785', 'Australia', 'Melbourne', '062-114 30558127', 'Enterprise', 123200),
  ('NW-C1017', 'Westward Merchants', 'Priya Raman', 'priya.raman@westward-merchants.example', '+61 3 226 704', 'Australia', 'Perth', '033-207 91240366', 'Mid-market', 82100),
  ('NW-C1018', 'Coral Coast Wholesale', 'Daniel Fitzgerald', 'daniel.fitzgerald@coral-coast.example', '+61 3 234 623', 'Australia', 'Brisbane', '084-455 27719048', 'Reseller', 51300)
) AS t(customer_no, account, contact_name, contact_email, contact_phone, country, city, bank_account, segment, revenue_ytd)
