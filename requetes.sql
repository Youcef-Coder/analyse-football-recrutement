-- 1. Nettoyage de la valeur marchande (Access)
SELECT
    Fifa.*,
    Val(
        Replace(Replace([Value_Per_M], "$", ""), ",", ".")
    ) AS Valeur_Num
FROM Fifa;

-- Q1. Ailiers gauches <= 15 M$ (hors valeurs nulles)
SELECT *
FROM Fifa_Nettoyee
WHERE
    (
        ((Fifa_Nettoyee.[Valeur_Num]) <= 15)
        AND ((Fifa_Nettoyee.[Position]) = "LW")
        AND ((Fifa_Nettoyee.[Valeur_Num]) > 0)
    );

-- Q2. Top 50 note générale
SELECT TOP 50 *
FROM Q1_Candidats_Mbappe
ORDER BY [Q1_Candidats_Mbappe].Overall_Rating DESC;

-- Q3. Top 50 potentiel
SELECT TOP 50 *
FROM Q1_Candidats_Mbappe
ORDER BY [Q1_Candidats_Mbappe].Future_Potential DESC;

-- Q4. Top 50 plus jeunes
SELECT TOP 50 *
FROM Q1_Candidats_Mbappe
ORDER BY [Q1_Candidats_Mbappe].Age;

-- Q5. Top 50 score statistique global
SELECT TOP 50 *
FROM Q1_Candidats_Mbappe
ORDER BY [Q1_Candidats_Mbappe].Total_Stats_Score DESC;

-- Q6. Top 50 rapport qualité/prix
SELECT TOP 50
    ROUND(Q1_Candidats_Mbappe.Future_Potential / Q1_Candidats_Mbappe.Valeur_Num, 2) AS Rapport_qualite_prix,
    *
FROM Q1_Candidats_Mbappe
ORDER BY [Q1_Candidats_Mbappe].Future_Potential / [Q1_Candidats_Mbappe].Valeur_Num DESC;

-- Q7. Comptage des apparitions
SELECT TOP 1
    Name,
    Count(*) AS Nb_Apparitions
FROM (
    SELECT Name FROM Q2_Top_Overall_Rating
    UNION ALL SELECT Name FROM Q3_Top_Future_Potential
    UNION ALL SELECT Name FROM Q4_Top_Jeunes
    UNION ALL SELECT Name FROM Q5_Top_Total_Stats
    UNION ALL SELECT Name FROM Q6_Top_Qualite_Prix
) AS T
GROUP BY Name
ORDER BY Count(*) DESC;
