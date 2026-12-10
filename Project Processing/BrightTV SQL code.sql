SELECT 
    v.UserID,
    p.Name,
    p.Surname,
    p.Email,
    p.Gender,
    p.Race,
    CASE
    WHEN p.Age BETWEEN 0 AND 18 THEN 'Minor 0-18'
    WHEN p.Age BETWEEN 19 AND 35 THEN 'Young Adult 19-35'
    WHEN p.Age BETWEEN 36 AND 55 THEN 'Adult 36-55'
    WHEN p.Age BETWEEN 56 AND 75 THEN 'Senior 56-75'
    ELSE 'Elderly 75+'
END AS age_range,
    p.Province,
    p.`Social Media Handle`,
    v.Channel2,
CASE 
    WHEN CAST(from_utc_timestamp(v.RecordDate2,'Africa/Johannesburg')  AS TIME) BETWEEN '00:00:00' AND '02:59:59' THEN 'Midnight to 3 AM'
    WHEN CAST(from_utc_timestamp(v.RecordDate2,'Africa/Johannesburg')  AS TIME) BETWEEN '03:00:00' AND '05:59:59' THEN '3 AM to 6 AM'
    WHEN CAST(from_utc_timestamp(v.RecordDate2,'Africa/Johannesburg')  AS TIME) BETWEEN '06:00:00' AND '08:59:59' THEN '6 AM to 9 AM'
    WHEN CAST(from_utc_timestamp(v.RecordDate2,'Africa/Johannesburg')  AS TIME) BETWEEN '09:00:00' AND '11:59:59' THEN '9 AM to Midday'
    WHEN CAST(from_utc_timestamp(v.RecordDate2,'Africa/Johannesburg')  AS TIME) BETWEEN '12:00:00' AND '14:59:59' THEN 'Midday to 3 PM'
    WHEN CAST(from_utc_timestamp(v.RecordDate2,'Africa/Johannesburg')  AS TIME) BETWEEN '15:00:00' AND '17:59:59' THEN '3 PM to 6 PM'
    WHEN CAST(from_utc_timestamp(v.RecordDate2,'Africa/Johannesburg')  AS TIME) BETWEEN '18:00:00' AND '20:59:59' THEN '6 PM to 9 PM'
    WHEN CAST(from_utc_timestamp(v.RecordDate2,'Africa/Johannesburg')  AS TIME) BETWEEN '21:00:00' AND '23:59:59' THEN '9 PM to Midnight'
END AS time_slots,
    CAST(v.RecordDate2 AS DATE) AS date,
    CAST(from_utc_timestamp(v.RecordDate2,'Africa/Johannesburg') AS TIME) AS time,
    CAST(v.`Duration 2` AS TIME) AS duration_time,
    DAYNAME(CAST(v.RecordDate2 AS DATE)) AS day_name, 
    DAYOFWEEK(CAST(v.RecordDate2 AS DATE)) AS day_number,
    MONTHNAME(CAST(v.RecordDate2 AS DATE)) AS month_name, 
    MONTH(CAST(v.RecordDate2 AS DATE)) AS month_number ,

    SUM(CAST(
    EXTRACT(HOUR FROM `Duration 2`) + 
    (EXTRACT(MINUTE FROM `Duration 2`) / 60.0) + 
    (EXTRACT(SECOND FROM `Duration 2`) / 3600.0) 
  AS DECIMAL(10, 2))) AS total_duration_decimal_hours,

    COUNT(v.UserID) AS total_viewership

FROM brightlearn.brighttv.user_profiles AS p
INNER JOIN brightlearn.brighttv.viewership AS v
ON p.UserID = v.UserID
GROUP BY ALL;