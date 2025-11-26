-- Open up psql and create a sql_lab database if you haven't already done so. 
-- If you already have a sql_lab database, no need to create it again.
--CREATE DATABASE sql_lab;

-- Write SQL commands under the prompts below, and run the file to get results.

-- In case there is already a computers table, drop it
DROP TABLE IF EXISTS computers;

-- Create a computers table
-- The table should have id, make, model, cpu_speed, memory_size,
--  price, release_date, photo_url, storage_amount, number_usb_ports,
--  number_firewire_ports, number_thunderbolt_ports
CREATE TABLE computers (
  id SERIAL PRIMARY KEY,
  make VARCHAR(255),
  model VARCHAR(255), 
  cpu_speed VARCHAR(255), 
  memory_size VARCHAR(255),
  price FLOAT, 
  release_date DATE, 
  photo_url TEXT, 
  storage_amount VARCHAR(255), 
  number_usb_ports INT,
  number_firewire_ports INT, 
  number_thunderbolt_ports INT
);

-- -- Insert 4 computers into the computers table
INSERT INTO computers (
  make, 
  model, 
  cpu_speed, 
  memory_size,
  price, 
  release_date, 
  photo_url, 
  storage_amount, 
  number_usb_ports,
  number_firewire_ports, 
  number_thunderbolt_ports
)
VALUES (
  'Alienware Area-51 Gaming Desktop', 
  'AAT2250', 
  'Intel® Core™ Ultra 9 285K processor (24-Core, 76MB Total Cache, 3.7GHz to 5.7GHz)', 
  '64GB Dual Channel DDR5 (2x 32GB - Green) 6400 MT/s',
  4749.99, 
  '2025-01-01', 
  'https://i.dell.com/is/image/DellContent/content/dam/ss2/product-images/dell-client-products/desktops/alienware-desktops/area-51-r8/media-gallery/360mm/desktop-alienware-area51-r8-360-silver-gallery-2.psd?fmt=png-alpha&pscan=auto&scl=1&hei=402&wid=303&qlt=100,1&resMode=sharp2&size=303,402&chrss=full', 
  '4 TB, M.2, Gen 4 PCIe NVMe, SSD', 
  12,
  0,
  2
),(
  'Mac Pro', 
  'Mac PRO $$$$', 
  'Apple M2 Ultra with 24-core CPU, 76-core GPU, 32-core Neural Engine', 
  '192GB unified memory',
  12199.00, 
  '2025-01-01', 
  'https://store.storeimages.cdn-apple.com/1/as-images.apple.com/is/mac-pro-tower-hero-cto?wid=800&hei=800&fmt=jpeg&qlt=90&fit=constrain&.v=Y3VUWllZRGtOUE0xT2FZd0dwYTJkYjdhMkNTSzRrUXR1NkRFMkZudVo3RVc5UkV4dGkzS2VmcDRwV2szQlhTK0F2ZWI0R2RXeG5yc0thVVdZb3dRYkhUMWhVUHRJZjdoL2FwK1FRaFljV3hzMHhycXdBZk4zZVJ3N3V6RWFWRUc', 
  '8TB SSD storage', 
  0,
  0,
  8
),(
  'Alienware Aurora Gaming Desktop', 
  'ACT1250', 
  'Intel® Core™ Ultra 7 processor 265F (20-Core, 66MB Total Cache, 1.8GHz to 5.3GHz)', 
  '32GB Dual Channel DDR5 (2x 16GB - Green) 5200 MT/s',
  1299.99, 
  '2025-01-01', 
  'https://i.dell.com/is/image/DellContent/content/dam/ss2/product-images/dell-client-products/desktops/alienware-aurora-r16-arl/media-gallery/240mm/desktop-alienware-act1250-240mm-bk-gallery-3.psd?fmt=png-alpha&pscan=auto&scl=1&hei=402&wid=428&qlt=100,1&resMode=sharp2&size=428,402&chrss=full', 
  '1 TB, M.2, PCIe NVMe, SSD', 
  7,
  0,
  3
),(
  '14-inch MacBook Pro', 
  'MACBOOK PRO $$$$', 
  'Apple M4 Max chip with 14-core CPU, 32-core GPU, 16-core Neural Engine', 
  '36GB unified memory',
  3199.00, 
  '2025-01-01', 
  'https://store.storeimages.cdn-apple.com/1/as-images.apple.com/is/mbp14-spaceblack-cto-hero-202410?wid=400&hei=400&fmt=jpeg&qlt=90&.v=YnlWZDdpMFo0bUpJZnBpZjhKM2M3WmJldjZKNUozZEJDc2p3M25qTEh4MlRLNDVIb25yeWxTSzhxdXNNaFBBZmJGcXNRQnFCV0w3WVRjTExvdm1ic1hTV3ZRdjl4cmtKRlU2NkJLZXo1VHBBU25Ob2N5dVQyQmxkN0IyWWVHdW0', 
  '1TB SSD storage', 
  0,
  0,
  3
);

-- Select all entries from the computers table
SELECT * FROM computers;

-- HUNGRY FOR MORE? 
-- Look at this afternoon's instructor notes and read on altering tables before attempting below

-- Alter the computers_models, removing the storage_amount column
-- and add storage_type and storage_size columns
ALTER TABLE computers
DROP COLUMN storage_amount,
ADD COLUMN storage_type VARCHAR(255),
ADD COLUMN storage_size VARCHAR(255);