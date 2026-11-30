-- =====================================================================
--  SUPPLY CHAIN PRACTICE DATABASE  (setup script)
--  Run this ONCE in DBeaver: open it in a SQL editor and press
--  Alt+X (Execute SQL Script). Re-running it resets the data.
--  Written for SQLite; also runs on PostgreSQL / MySQL.
-- =====================================================================

DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id      INTEGER PRIMARY KEY,
    product_name    VARCHAR(60),
    category        VARCHAR(30),
    brand           VARCHAR(30),
    unit_cost       DECIMAL(8,2),   -- what we pay the supplier
    unit_price      DECIMAL(8,2),   -- what we charge the customer
    units_in_stock  INTEGER,
    reorder_level   INTEGER,        -- reorder when stock falls to/below this
    discontinued    INTEGER         -- 1 = discontinued, 0 = active
);

INSERT INTO products VALUES
( 1, 'Copy Paper 8.5x11 (Case)',      'Paper',            'Hammermill', 32.50, 49.99, 120,  50, 0),
( 2, 'Ballpoint Pens (12pk)',         'Writing',          'BIC',         3.10,  6.99, 300, 100, 0),
( 3, 'Gel Pens (12pk)',               'Writing',          'Pilot',       7.80, 14.99,  85, 100, 0),
( 4, 'Sticky Notes 3x3 (24pk)',       'Paper',            'Post-it',    11.25, 21.99,  40,  60, 0),
( 5, 'Desk Stapler',                  'Desk Accessories', 'Swingline',   9.40, 18.49,  55,  30, 0),
( 6, 'Staples (5000ct)',              'Desk Accessories', 'Swingline',   2.20,  4.99,   0,  40, 0),
( 7, 'Manila Folders (100ct)',        'Filing',           'Smead',       8.90, 16.99, 140,  50, 0),
( 8, 'Hanging File Folders (25ct)',   'Filing',           'Pendaflex',  10.75, 19.99,  25,  40, 0),
( 9, 'Dry Erase Markers (4pk)',       'Writing',          'Expo',        4.60,  9.49, 210,  80, 0),
(10, 'Paper Towels (12 rolls)',       'Janitorial',       'Bounty',     18.00, 29.99,  60,  25, 0),
(11, 'Disinfecting Wipes (3pk)',      'Janitorial',       'Clorox',      8.25, 14.49,  15,  50, 0),
(12, 'Toner Cartridge Black',         'Technology',       'HP',         58.00, 94.99,  35,  20, 0),
(13, 'Wireless Mouse',                'Technology',       'Logitech',   12.30, 24.99,  90,  30, 0),
(14, 'Fax Paper Rolls',               'Paper',            'Hammermill',  6.50, 11.99,  10,  20, 1),
(15, 'Floppy Disks (10pk)',           'Technology',       'Imation',     3.00,  7.99,   0,   0, 1),
(16, 'Coffee Pods (48ct)',            'Breakroom',        'Keurig',     19.50, 34.99,  75,  40, 0),
(17, 'Paper Cups (50ct)',             'Breakroom',        'Solo',        4.10,  8.49,   0,  30, 0),
(18, 'Highlighters (6pk)',            'Writing',          'Sharpie',     3.90,  7.99, 160,  60, 0);

CREATE TABLE shipments (
    shipment_id     INTEGER PRIMARY KEY,
    order_date      DATE,
    ship_date       DATE,           -- NULL if it never shipped
    delivered_date  DATE,           -- NULL if not delivered (yet)
    customer        VARCHAR(40),
    state           CHAR(2),
    warehouse       VARCHAR(20),
    carrier         VARCHAR(10),
    product_id      INTEGER,
    quantity        INTEGER,
    freight_cost    DECIMAL(8,2),
    status          VARCHAR(12)     -- Delivered, In Transit, Delayed, Cancelled
);

INSERT INTO shipments VALUES
( 1, '2026-09-02', '2026-09-03', '2026-09-05', 'Northside Dental',         'IL', 'Carol Stream', 'UPS',    1,  10,  45.00, 'Delivered'),
( 2, '2026-09-03', '2026-09-04', '2026-09-06', 'Lakeview Law Group',       'IL', 'Carol Stream', 'FedEx',  7,   6,  18.50, 'Delivered'),
( 3, '2026-09-05', '2026-09-08', '2026-09-11', 'Prairie State Bank',       'WI', 'Milwaukee',    'UPS',   12,   4,  22.75, 'Delivered'),
( 4, '2026-09-08', '2026-09-09', '2026-09-12', 'DeKalb Public Schools',    'IL', 'Carol Stream', 'Estes',   1,  60, 210.00, 'Delivered'),
( 5, '2026-09-10', NULL,         NULL,         'Fox Valley Clinic',        'IL', 'Carol Stream', 'USPS',   11,  12,   0.00, 'Cancelled'),
( 6, '2026-09-12', '2026-09-14', '2026-09-17', 'Midwest Logistics Co',     'IN', 'Indianapolis', 'XPO',    10,  40, 185.40, 'Delivered'),
( 7, '2026-09-15', '2026-09-16', '2026-09-18', 'Summit Accounting',        'MI', 'Indianapolis', 'FedEx',   2,  25,  12.90, 'Delivered'),
( 8, '2026-09-17', '2026-09-18', '2026-09-24', 'Riverside Library',        'IA', 'Milwaukee',    'USPS',    4,   8,   9.75, 'Delivered'),
( 9, '2026-09-19', '2026-09-21', '2026-09-23', 'Oak Brook Realty',         'IL', 'Carol Stream', 'UPS',    16,  15,  38.20, 'Delivered'),
(10, '2026-09-22', '2026-09-23', '2026-09-26', 'Wheaton College Bookstore','IL', 'Carol Stream', 'UPS',    18,  30,  16.40, 'Delivered'),
(11, '2026-09-24', '2026-09-25', '2026-09-30', 'Twin Cities Pediatrics',   'MN', 'Milwaukee',    'FedEx',  11,  20,  41.60, 'Delivered'),
(12, '2026-09-28', '2026-09-29', '2026-10-01', 'Northside Dental',         'IL', 'Carol Stream', 'UPS',     3,  10,  11.25, 'Delivered'),
(13, '2026-10-01', '2026-10-02', '2026-10-05', 'Prairie State Bank',       'WI', 'Milwaukee',    'XPO',     1,  45, 162.00, 'Delivered'),
(14, '2026-10-03', '2026-10-05', '2026-10-09', 'DeKalb Public Schools',    'IL', 'Carol Stream', 'Estes',   9,  80,  57.30, 'Delivered'),
(15, '2026-10-06', '2026-10-07', '2026-10-10', 'Lakeview Law Group',       'IL', 'Carol Stream', 'FedEx',   8,  12,  21.10, 'Delivered'),
(16, '2026-10-08', NULL,         NULL,         'Oak Brook Realty',         'IL', 'Carol Stream', 'UPS',    15,   5,   0.00, 'Cancelled'),
(17, '2026-10-10', '2026-10-12', '2026-10-15', 'Great Lakes Dental Lab',   'MI', 'Indianapolis', 'UPS',    13,  10,  17.80, 'Delivered'),
(18, '2026-10-13', '2026-10-14', '2026-10-21', 'Midwest Logistics Co',     'IN', 'Indianapolis', 'XPO',     1, 100, 340.00, 'Delivered'),
(19, '2026-10-15', '2026-10-16', '2026-10-19', 'Fox Valley Clinic',        'IL', 'Carol Stream', 'USPS',   11,  24,  19.95, 'Delivered'),
(20, '2026-10-17', '2026-10-19', '2026-10-22', 'Summit Accounting',        'MI', 'Indianapolis', 'FedEx',  12,   6,  29.40, 'Delivered'),
(21, '2026-10-20', '2026-10-21', '2026-10-23', 'Riverside Library',        'IA', 'Milwaukee',    'UPS',     7,  15,  24.60, 'Delivered'),
(22, '2026-10-22', '2026-10-23', '2026-10-30', 'Twin Cities Pediatrics',   'MN', 'Milwaukee',    'XPO',    10,  30, 132.00, 'Delivered'),
(23, '2026-10-24', '2026-10-26', '2026-10-28', 'Wheaton College Bookstore','IL', 'Carol Stream', 'UPS',     2,  50,  14.80, 'Delivered'),
(24, '2026-10-27', '2026-10-28', '2026-10-31', 'Northside Dental',         'IL', 'Carol Stream', 'FedEx',  16,  10,  27.50, 'Delivered'),
(25, '2026-10-29', NULL,         NULL,         'Great Lakes Dental Lab',   'MI', 'Indianapolis', 'FedEx',  14,  20,   0.00, 'Cancelled'),
(26, '2026-11-02', '2026-11-03', '2026-11-06', 'DeKalb Public Schools',    'IL', 'Carol Stream', 'Estes',   7,  70,  88.00, 'Delivered'),
(27, '2026-11-04', '2026-11-05', '2026-11-09', 'Prairie State Bank',       'WI', 'Milwaukee',    'UPS',     5,   8,  15.60, 'Delivered'),
(28, '2026-11-06', '2026-11-09', NULL,         'Midwest Logistics Co',     'IN', 'Indianapolis', 'XPO',    17,  60,  76.25, 'Delayed'),
(29, '2026-11-09', '2026-11-10', '2026-11-13', 'Lakeview Law Group',       'IL', 'Carol Stream', 'UPS',     4,  12,  13.40, 'Delivered'),
(30, '2026-11-11', '2026-11-12', NULL,         'Twin Cities Pediatrics',   'MN', 'Milwaukee',    'FedEx',  11,  30,  48.90, 'Delayed'),
(31, '2026-11-13', '2026-11-16', '2026-11-19', 'Summit Accounting',        'MI', 'Indianapolis', 'USPS',   18,  20,   8.95, 'Delivered'),
(32, '2026-11-16', '2026-11-17', '2026-11-20', 'Fox Valley Clinic',        'IL', 'Carol Stream', 'UPS',    10,  18,  52.30, 'Delivered'),
(33, '2026-11-18', '2026-11-19', NULL,         'Riverside Library',        'IA', 'Milwaukee',    'USPS',    9,  10,   7.60, 'Delayed'),
(34, '2026-11-19', '2026-11-20', '2026-11-24', 'Oak Brook Realty',         'IL', 'Carol Stream', 'FedEx',   1,  20,  96.00, 'Delivered'),
(35, '2026-11-20', '2026-11-23', NULL,         'Great Lakes Dental Lab',   'MI', 'Indianapolis', 'UPS',    12,   3,  18.90, 'In Transit'),
(36, '2026-11-23', '2026-11-24', NULL,         'Wheaton College Bookstore','IL', 'Carol Stream', 'UPS',     3,  40,  22.10, 'In Transit'),
(37, '2026-11-24', '2026-11-25', NULL,         'Northside Dental',         'IL', 'Carol Stream', 'Estes',  10,  50, 145.00, 'In Transit'),
(38, '2026-11-25', NULL,         NULL,         'Prairie State Bank',       'WI', 'Milwaukee',    'UPS',     6,  10,   0.00, 'Cancelled'),
(39, '2026-11-26', '2026-11-27', NULL,         'Midwest Logistics Co',     'IN', 'Indianapolis', 'XPO',     1,  80, 275.00, 'In Transit'),
(40, '2026-11-27', '2026-11-30', NULL,         'Lakeview Law Group',       'IL', 'Carol Stream', 'FedEx',  13,   4,  11.20, 'In Transit');

-- Quick check: should return 18 and 40
SELECT COUNT(*) AS product_rows  FROM products;
SELECT COUNT(*) AS shipment_rows FROM shipments;
