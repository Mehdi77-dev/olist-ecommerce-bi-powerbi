-- =========================================================================
-- PROJET BI SAISONNALITE : Requêtes Analytiques (OLAP)
-- =========================================================================

-- 1. Analyse temporelle des ventes (CA par Année, Trimestre et Mois)
-- Permet d'effectuer un drill-down ou roll-up temporel sur le chiffre d'affaires.
SELECT 
    t.annee, 
    t.trimestre, 
    t.mois, 
    SUM(f.prix_unitaire * f.quantite) AS chiffre_daffaires, 
    COUNT(DISTINCT f.commande_id) AS nombre_commandes
FROM f_saisonnalite f
JOIN d_temps t ON f.sk_temps = t.sk_temps
GROUP BY t.annee, t.trimestre, t.mois
ORDER BY t.annee, t.trimestre, t.mois;

-- 2. Analyse de la saisonnalité par catégorie de produit
-- Permet de comprendre quelles catégories se vendent le mieux selon la saison.
SELECT 
    t.saison, 
    p.categorie, 
    SUM(f.prix_unitaire * f.quantite) AS chiffre_daffaires,
    SUM(f.quantite) AS volume_vendu
FROM f_saisonnalite f
JOIN d_temps t ON f.sk_temps = t.sk_temps
JOIN d_produit p ON f.sk_produit = p.sk_produit
WHERE p.categorie IS NOT NULL
GROUP BY t.saison, p.categorie
ORDER BY t.saison, chiffre_daffaires DESC;

-- 3. Analyse géographique des performances commerciales
-- Permet d'analyser les ventes spatialement (État et Ville).
SELECT 
    c.etat, 
    c.ville, 
    SUM(f.prix_unitaire * f.quantite) AS chiffre_daffaires, 
    COUNT(DISTINCT f.commande_id) AS nombre_commandes
FROM f_saisonnalite f
JOIN d_client c ON f.sk_client = c.sk_client
GROUP BY c.etat, c.ville
ORDER BY chiffre_daffaires DESC;

-- 4. Analyse du panier moyen par saison
-- Permet d'étudier le comportement d'achat (panier moyen) selon la période de l'année.
SELECT 
    t.saison,
    SUM(f.prix_unitaire * f.quantite) / COUNT(DISTINCT f.commande_id) AS panier_moyen,
    SUM(f.prix_unitaire * f.quantite) AS chiffre_daffaires_total,
    COUNT(DISTINCT f.commande_id) AS nombre_total_commandes
FROM f_saisonnalite f
JOIN d_temps t ON f.sk_temps = t.sk_temps
GROUP BY t.saison
ORDER BY panier_moyen DESC;

-- 5. Top 10 des catégories générant le plus de revenus avec prix moyen
-- Analyse multidimensionnelle sur la dimension produit.
SELECT 
    p.categorie, 
    SUM(f.prix_unitaire * f.quantite) AS chiffre_daffaires,
    SUM(f.quantite) AS total_unites_vendues,
    AVG(f.prix_unitaire) AS prix_moyen
FROM f_saisonnalite f
JOIN d_produit p ON f.sk_produit = p.sk_produit
WHERE p.categorie IS NOT NULL
GROUP BY p.categorie
ORDER BY chiffre_daffaires DESC
LIMIT 10;
