import numpy as np
import matplotlib.pyplot as plt
import pandas as pd
import sys

#df = pd.DataFrame()

if len(sys.argv) < 2:
    df = pd.read_csv('/Users/charles/Desktop/Nanterre/2024-2025/s1/Bases_de_donnees_avances/Projet/Carte_regions_python/evolution_effectifs.csv', delimiter = ';')
else:
    df = pd.read_csv(sys.argv[1])

# Vérification des données
print(df.head())

# Créer un graphique à barres
plt.figure(figsize=(12, 6))
plt.bar(df['annee'], df['effectif'], color='blue', alpha=0.7)

# Ajouter des titres et des étiquettes
plt.title("Évolution des effectifs étudiants entre 2003-2023", fontsize=14)
plt.xlabel("Année", fontsize=12)
plt.ylabel("Effectif", fontsize=12)

# Améliorer la lisibilité des années (rotation des étiquettes)
plt.xticks(df['annee'], rotation=45)

# Afficher la grille
plt.grid(axis='y', linestyle='--', alpha=0.7)

# Afficher le graphique
plt.tight_layout()  # Ajuster automatiquement les marges
plt.show()