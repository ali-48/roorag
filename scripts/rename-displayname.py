#!/usr/bin/env python3
"""
Script pour renommer "Roo Code" en "RooRag" dans tous les fichiers de localisation.
Ce script modifie uniquement les chaînes d'affichage, pas les licences ou autres métadonnées.
"""

import json
import os
import sys
from pathlib import Path

# Répertoire racine du projet
PROJECT_ROOT = Path(__file__).parent.parent
SRC_DIR = PROJECT_ROOT / "src"

# Fichiers de localisation à modifier
LOCALIZATION_FILES = [
    "package.nls.json",
    "package.nls.fr.json",
    "package.nls.de.json",
    "package.nls.es.json",
    "package.nls.it.json",
    "package.nls.pt-BR.json",
    "package.nls.ru.json",
    "package.nls.zh-CN.json",
    "package.nls.zh-TW.json",
    "package.nls.ja.json",
    "package.nls.ko.json",
    "package.nls.ca.json",
    "package.nls.hi.json",
    "package.nls.id.json",
    "package.nls.nl.json",
    "package.nls.pl.json",
    "package.nls.tr.json",
    "package.nls.vi.json",
]

# Clés à modifier (Roo Code -> RooRag)
KEYS_TO_RENAME = [
    "extension.displayName",
    "views.contextMenu.label",
    "views.terminalMenu.label",
    "views.activitybar.title",
    "views.sidebar.name",
    "configuration.title",
]

def rename_in_file(file_path: Path):
    """Renomme les occurrences de Roo Code en RooRag dans un fichier JSON."""
    if not file_path.exists():
        print(f"⚠️  Fichier non trouvé: {file_path}")
        return False
    
    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        
        modifications = 0
        for key in KEYS_TO_RENAME:
            if key in data and data[key] == "Roo Code":
                data[key] = "RooRag"
                modifications += 1
                print(f"  ✓ {key}: Roo Code -> RooRag")
            elif key in data and "Roo Code" in data[key]:
                # Cas où la chaîne contient "Roo Code" mais n'est pas exactement "Roo Code"
                old_value = data[key]
                data[key] = data[key].replace("Roo Code", "RooRag")
                modifications += 1
                print(f"  ✓ {key}: {old_value} -> {data[key]}")
        
        if modifications > 0:
            # Sauvegarder le fichier
            with open(file_path, 'w', encoding='utf-8') as f:
                json.dump(data, f, indent='\t', ensure_ascii=False)
                # Ajouter un saut de ligne à la fin
                f.write('\n')
            print(f"✅ {file_path.name}: {modifications} modification(s)")
            return True
        else:
            print(f"ℹ️  {file_path.name}: Aucune modification nécessaire")
            return True
    
    except Exception as e:
        print(f"❌ Erreur avec {file_path}: {e}")
        return False

def main():
    print("=" * 60)
    print("Renommage de 'Roo Code' en 'RooRag' dans les fichiers de localisation")
    print("=" * 60)
    
    # Vérifier que nous sommes dans le bon répertoire
    if not (SRC_DIR / "package.json").exists():
        print(f"❌ Répertoire source incorrect: {SRC_DIR}")
        sys.exit(1)
    
    success_count = 0
    total_files = len(LOCALIZATION_FILES)
    
    for filename in LOCALIZATION_FILES:
        file_path = SRC_DIR / filename
        print(f"\n📄 Traitement de {filename}...")
        if rename_in_file(file_path):
            success_count += 1
    
    print("\n" + "=" * 60)
    print(f"Résumé: {success_count}/{total_files} fichiers modifiés avec succès")
    
    if success_count == total_files:
        print("✅ Tous les fichiers ont été mis à jour avec succès!")
        
        # Afficher un exemple de modification
        example_file = SRC_DIR / "package.nls.json"
        if example_file.exists():
            with open(example_file, 'r', encoding='utf-8') as f:
                data = json.load(f)
            print("\n📋 Exemple de modifications (package.nls.json):")
            for key in KEYS_TO_RENAME[:3]:  # Afficher seulement 3 clés
                if key in data:
                    print(f"  {key}: {data[key]}")
    else:
        print(f"⚠️  Certains fichiers n'ont pas pu être modifiés")
        sys.exit(1)

if __name__ == "__main__":
    main()