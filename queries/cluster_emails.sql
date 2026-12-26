WITH raw AS (
  SELECT lower(trim(email)) AS addr
  FROM read_csv_auto(getvariable('pcap_file'))
  WHERE email IS NOT NULL
)
SELECT 'email=' || addr || ' count=' || count(*) AS kv
FROM raw
GROUP BY addr
HAVING count(*) > 1;