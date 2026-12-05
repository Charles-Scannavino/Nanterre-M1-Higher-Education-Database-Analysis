import numpy as np
import matplotlib.pyplot as plt
import geopandas as gpd
import descartes
import csv
import sys

#df = pd.DataFrame()

if len(sys.argv) < 2:
    csv_file = 'ra.csv'
else:
    csv_file = sys.argv[1]


regions_france = gpd.read_file('/Users/charles/Desktop/Nanterre/2024-2025/s1/Bases_de_donnees_avances/Projet/Carte_regions_python/regions-version-simplifiee.geojson')
valeurs_regions = {}
with open(csv_file) as valeurs_regions_csv:
    reader = csv.reader(valeurs_regions_csv)
    next(reader) # passe la 1° ligne du csv qui contient les noms des colonnes
    for row in reader:
        valeurs_regions[row[0]]=float(row[1])

# Ajouter les valeurs au GeoDataFrame
regions_france['valeur'] = regions_france['nom'].map(valeurs_regions)


# Vérifier et re-projeter dans le système Lambert-93 (EPSG:2154)
if regions_france.crs is None or regions_france.crs.to_string() != "EPSG:2154":
    regions_france = regions_france.to_crs(epsg=2154)

# Afficher la carte
fig, ax = plt.subplots(1, 1, figsize=(10, 10))
regions_france.plot(column='valeur', cmap='OrRd', linewidth=0.8, ax=ax, edgecolor='0.8', legend=True)
'''
regions_france.plot(ax=ax, color='white', edgecolor='black')

# Dessiner des cercles proportionnels aux valeurs
for idx, row in regions_france.iterrows():
    center = row['geometry'].centroid
    radius = np.sqrt(row['valeur']) *70  # Ajuste le rayon en fonction des valeurs
    circle = plt.Circle((center.x, center.y), radius, color='blue', alpha=0.5)
    ax.add_patch(circle)

# Fixer le rapport d'aspect
ax.set_aspect('equal')
'''
ax.set_title('Carte des effectifs étudiants par régions en 2023')
plt.show()