"""Portable plotting entry point using the archived CSV extracts and GeoJSON."""
import argparse
from io import BytesIO
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "Carte_regions_python"
DEFAULTS = {
    "map": "ra.csv",
    "trend": "evolution_effectifs.csv",
    "comparison": "Evolution_Comparee_effectifs_regions_IDF_Hors_IDF.csv",
}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("kind", choices=DEFAULTS)
    parser.add_argument("--input", type=Path, help="Override the archived CSV extract")
    parser.add_argument("--output", type=Path, required=True, help="New PNG output file")
    args = parser.parse_args()
    output = args.output.resolve()
    if output.suffix.lower() != ".png":
        parser.error("--output must end in .png")
    if output.exists():
        parser.error("Output already exists; choose a new filename.")
    if not output.parent.is_dir():
        parser.error("Output parent directory must exist.")
    source = args.input or DATA / DEFAULTS[args.kind]

    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    import pandas as pd

    if args.kind == "map":
        import geopandas as gpd
        values = pd.read_csv(source)
        if values.shape[1] < 2:
            raise ValueError("Map CSV requires region names and numeric values.")
        names = values.iloc[:, 0]
        if names.duplicated().any():
            raise ValueError("Map CSV has duplicate region names.")
        numbers = pd.to_numeric(values.iloc[:, 1], errors="raise")
        regions = gpd.read_file(DATA / "regions-version-simplifiee.geojson")
        if regions.crs is not None:
            regions = regions.to_crs(epsg=2154)
        regions["value"] = regions["nom"].map(dict(zip(names, numbers)))
        if not regions["value"].notna().any():
            raise ValueError("No matching region names between CSV and GeoJSON.")
        missing = int(regions["value"].isna().sum())
        if missing:
            print(f"Warning: {missing} geographic features have no matching value.")
        fig, ax = plt.subplots(figsize=(10, 10))
        regions.plot(column="value", cmap="OrRd", legend=True, ax=ax,
                     edgecolor="0.8", missing_kwds={"color": "lightgrey"})
        ax.set_title("Regional student enrollment (archived extract)")
        ax.set_axis_off()
    elif args.kind == "trend":
        frame = pd.read_csv(source, sep=";")
        years = pd.to_numeric(frame["annee"], errors="raise")
        counts = pd.to_numeric(frame["effectif"], errors="raise")
        fig, ax = plt.subplots(figsize=(12, 6))
        ax.bar(years, counts)
        ax.set(xlabel="Academic entry year", ylabel="Enrollment",
               title="Student enrollment over time")
        ax.tick_params(axis="x", rotation=45)
    else:
        frame = pd.read_csv(source).set_index("Région")
        frame = frame.apply(pd.to_numeric, errors="raise")
        fig, ax = plt.subplots(figsize=(12, 6))
        frame.T.plot(ax=ax)
        ax.set(xlabel="Academic entry year", ylabel="Enrollment",
               title="Regional enrollment comparison")
        ax.tick_params(axis="x", rotation=45)
    fig.tight_layout()
    buffer = BytesIO()
    fig.savefig(buffer, format="png", dpi=150)
    plt.close(fig)
    # Exclusive creation: never overwrite archived or previously generated files.
    with output.open("xb") as handle:
        handle.write(buffer.getvalue())
    print(f"Created: {output}")


if __name__ == "__main__":
    main()
