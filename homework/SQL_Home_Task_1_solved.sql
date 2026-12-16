USE code_train;
/* ARABICA_COFFEE DATASET*/
-- 1. Hər bir Species və CountryOfOrigin üzrə kahvələrin sayını hesablayın.
SELECT Species, CountryOfOrigin, COUNT(1) AS kahve_sayi
FROM arabica_coffee
GROUP BY Species, CountryOfOrigin;

-- 2. Hər bir Owner və FarmName üçün torbaların ümumi sayını tapın.
SELECT Owner, FarmName, SUM(NumberOfBags) AS toplam_torba
FROM arabica_coffee
GROUP BY Owner, FarmName;

-- 3. Hər bir CountryOfOrigin və Region üzrə kahvələrin ortalama CupperPoints qiymətini hesablayın.
SELECT CountryOfOrigin, Region, AVG(CupperPoints) AS orta_CupperPoints
FROM arabica_coffee
GROUP BY CountryOfOrigin, Region;

-- 4. Regiona görə Unikal rəng siyahısını sorğulayın
SELECT DISTINCT Region, Color
FROM arabica_coffee;

-- 5. Species və ProcessingMethod üzrə AltitudeMeanMeters sütunundakı orta hündürlüyü müəyyənləşdirin.
SELECT Species, ProcessingMethod, AVG(AltitudeMeanMeters) AS orta_hundurluk
FROM arabica_coffee
GROUP BY Species, ProcessingMethod;

-- 6. Yalnız rəngsiz partiyalar üçün (None) hər bir Producer və CountryOfOrigin üçün Moisture dəyərlərinin ortalamasını hesablayın.
-- The question marks colourless lots as 'None', so we filter on that text value in the Color column.
-- Sual rəngsiz partiyaları 'None' kimi göstərir, ona görə Color sütununda bu mətn dəyəri ilə filtr edirik.
SELECT Producer, CountryOfOrigin, AVG(Moisture) AS orta_Moisture
FROM arabica_coffee
WHERE Color = 'None'
GROUP BY Producer, CountryOfOrigin;

-- 7. Region və Variety üzrə TotalCupPoints dəyərlərinin ədədi ortasını tapın. Nəticələrdən yalnız ədədi ortası 80-85 aralığında olanlar qalsın.
SELECT Region, Variety, AVG(TotalCupPoints) AS orta_TotalCupPoints
FROM arabica_coffee
GROUP BY Region, Variety
HAVING AVG(TotalCupPoints) >= 80 AND AVG(TotalCupPoints) <= 85;

-- 8. Species və AltitudeHighMeters üzrə fərqli Owner sahiblərinin sayını hesablayın.
SELECT Species, AltitudeHighMeters, COUNT(DISTINCT Owner) AS ferqli_Owner_sayi
FROM arabica_coffee
GROUP BY Species, AltitudeHighMeters;

-- 9. Hər bir FarmName, Producer və LotNumber üzrə torbaların ümumi sayını tapın.
SELECT FarmName, Producer, LotNumber, SUM(NumberOfBags) AS toplam_torba
FROM arabica_coffee
GROUP BY FarmName, Producer, LotNumber;

-- 10. ProcessingMethod və HarvestYear üzrə AltitudeLowMeters sütunundakı ən aşağı hündürlüyü müəyyənləşdirin.
SELECT ProcessingMethod, HarvestYear, MIN(AltitudeLowMeters) AS en_asagi_hundurluk
FROM arabica_coffee
GROUP BY ProcessingMethod, HarvestYear;

-- 11. Species və CountryOfOrigin üzrə CategoryOneDefects dəyərlərinin toplamını hesablayın.
SELECT Species, CountryOfOrigin, SUM(CategoryOneDefects) AS toplam_CategoryOneDefects
FROM arabica_coffee
GROUP BY Species, CountryOfOrigin;

-- 12. Hər bir Owner, FarmName və Region üçün CategoryTwoDefects dəyərlərinin ortalamasını tapın.
SELECT Owner, FarmName, Region, AVG(CategoryTwoDefects) AS orta_CategoryTwoDefects
FROM arabica_coffee
GROUP BY Owner, FarmName, Region;

-- 13. CountryOfOrigin və Variety üzrə Quakers toplam sayını hesablayın.
SELECT CountryOfOrigin, Variety, SUM(Quakers) AS toplam_Quakers
FROM arabica_coffee
GROUP BY CountryOfOrigin, Variety;

-- 14. Region və ProcessingMethod üzrə fərqli CertificationBody orqanlarının sayını müəyyənləşdirin.
SELECT Region, ProcessingMethod, COUNT(DISTINCT CertificationBody) AS ferqli_CertificationBody_sayi
FROM arabica_coffee
GROUP BY Region, ProcessingMethod;

-- 15. Species və HarvestYear üzrə Aroma qiymətlərinin ortalamasını hesablayın.
SELECT Species, HarvestYear, AVG(Aroma) AS orta_Aroma
FROM arabica_coffee
GROUP BY Species, HarvestYear;

-- 16. CountryOfOrigin və GradingDate üzrə Flavor qiymətlərinin ortalamasını tapın.
SELECT CountryOfOrigin, GradingDate, AVG(Flavor) AS orta_Flavor
FROM arabica_coffee
GROUP BY CountryOfOrigin, GradingDate;

-- 17. FarmName və Owner üzrə Aftertaste qiymətlərinin ortalamasını tapın.
SELECT FarmName, Owner, AVG(Aftertaste) AS orta_Aftertaste
FROM arabica_coffee
GROUP BY FarmName, Owner;

-- 18. Region və AltitudeHighMeters üzrə Acidity qiymətlərinin ortalamasını hesablayın.
SELECT Region, AltitudeHighMeters, AVG(Acidity) AS orta_Acidity
FROM arabica_coffee
GROUP BY Region, AltitudeHighMeters;

-- 19. Species və Producer üzrə Body qiymətlərinin ortalamasını tapın.
SELECT Species, Producer, AVG(Body) AS orta_Body
FROM arabica_coffee
GROUP BY Species, Producer;

-- 20. Quakers olmayan (0) sortlarda CountryOfOrigin və ProcessingMethod üzrə Balance, Sweetness qiymətlərinin ortalamasını hesablayın.
SELECT CountryOfOrigin, ProcessingMethod, AVG(Balance) AS orta_Balance, AVG(Sweetness) AS orta_Sweetness
FROM arabica_coffee
WHERE Quakers = 0
GROUP BY CountryOfOrigin, ProcessingMethod;

-- 21. Owner və Variety üzrə Uniformity qiymətlərinin ortalamasını tapın.
SELECT Owner, Variety, AVG(Uniformity) AS orta_Uniformity
FROM arabica_coffee
GROUP BY Owner, Variety;

-- 22.FarmName və Region üzrə CleanCup qiymətlərinin toplamını tapın.
SELECT FarmName, Region, SUM(CleanCup) AS toplam_CleanCup
FROM arabica_coffee
GROUP BY FarmName, Region;

-- 23.Species və CountryOfOrigin üzrə Sweetness qiymətlərinin ortalamasını hesablayın.
SELECT Species, CountryOfOrigin, AVG(Sweetness) AS orta_Sweetness
FROM arabica_coffee
GROUP BY Species, CountryOfOrigin;

-- 24.Producer və Region üzrə fərqli LotNumber sayını tapın.
SELECT Producer, Region, COUNT(DISTINCT LotNumber) AS ferqli_LotNumber_sayi
FROM arabica_coffee
GROUP BY Producer, Region;

-- 25.Species və CountryOfOrigin üzrə NumberOfBags dəyərlərinin toplamını hesablayın.
SELECT Species, CountryOfOrigin, SUM(NumberOfBags) AS toplam_NumberOfBags
FROM arabica_coffee
GROUP BY Species, CountryOfOrigin;

-- 26.FarmName və HarvestYear üzrə BagWeight dəyərlərinin ortalamasını tapın.
SELECT FarmName, HarvestYear, AVG(BagWeight) AS orta_BagWeight
FROM arabica_coffee
GROUP BY FarmName, HarvestYear;

-- 27.Region və AltitudeMeanMeters üzrə CupperPoints qiymətlərinin ortalamasını tapın.
SELECT Region, AltitudeMeanMeters, AVG(CupperPoints) AS orta_CupperPoints
FROM arabica_coffee
GROUP BY Region, AltitudeMeanMeters;

-- 28.Species və ProcessingMethod üzrə unikal CertificationAddress sayını müəyyənləşdirin.
SELECT Species, ProcessingMethod, COUNT(DISTINCT CertificationAddress) AS unikal_CertificationAddress_sayi
FROM arabica_coffee
GROUP BY Species, ProcessingMethod;

-- 29.CountryOfOrigin və Region üzrə TotalCupPoints qiymətlərinin ortalamasını tapın.
SELECT CountryOfOrigin, Region, AVG(TotalCupPoints) AS orta_TotalCupPoints
FROM arabica_coffee
GROUP BY CountryOfOrigin, Region;

-- 30. Son istifadə tarixi 2018-ci ildə bitən partiyalar üçün FarmName və Variety üzrə Moisture dəyərlərinin ortalamasını hesablayın.
-- "Son istifadə tarixi" is the Expiration column, so we keep dates from 1 Jan 2018 up to the end of 2018.
-- "Son istifadə tarixi" Expiration sütunudur, ona görə 1 yanvar 2018-dən 2018-in sonuna qədər olan tarixləri saxlayırıq.
SELECT FarmName, Variety, AVG(Moisture) AS orta_Moisture
FROM arabica_coffee
WHERE Expiration >= '2018-01-01' AND Expiration < '2019-01-01'
GROUP BY FarmName, Variety;
