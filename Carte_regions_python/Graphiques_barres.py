import numpy as np
import matplotlib.pyplot as plt
import pandas as pd
import sys

#df = pd.DataFrame()

if len(sys.argv) < 2:
    #df = pd.read_csv('Evolution_effectifs_regions_Hors_IDF.csv')
    df = pd.read_csv('Evolution_Comparee_effectifs_regions_IDF_Hors_IDF.csv')
else:
    df = pd.read_csv(sys.argv[1])

# Vérification des données
print(df.head())
df.set_index("Région").T.plot(figsize=(10,6))
plt.title('Comparaison de l évolution des effectifs par région entre 2001 et 2023')
plt.xlabel('Année')
plt.ylabel('Effectifs')
plt.legend(title = 'Région')
plt.grid(True,linestyle = '--')
plt.xticks(rotation = 45)
plt.tight_layout()
plt.show()

'''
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
'''