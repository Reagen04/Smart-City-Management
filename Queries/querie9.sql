SELECT citizens_id, full_name, phone, email
FROM citizens
WHERE full_name LIKE 'A%'
  OR full_name LIKE 'M%'
ORDER BY full_name;