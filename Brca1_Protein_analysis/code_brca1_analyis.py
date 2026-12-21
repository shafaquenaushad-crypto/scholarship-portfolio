from Bio import Entrez
from Bio import SeqIO
from Bio.SeqUtils.ProtParam import ProteinAnalysis

import pandas as pd
import matplotlib.pyplot as plt

from collections import Counter

Entrez.email = "shafaquenaushad@gmail.com"

print("Downloading BRCA1 protein sequence...")

accession_id = "NP_009225.1"

handle = Entrez.efetch(
    db="protein",
    id=accession_id,
    rettype="fasta",
    retmode="text"
)

record = SeqIO.read(handle, "fasta")
handle.close()

SeqIO.write(record, "BRCA1_protein.fasta", "fasta")

protein_sequence = str(record.seq)

print("Sequence downloaded successfully!")

protein_analysis = ProteinAnalysis(protein_sequence)

protein_length = len(protein_sequence)
molecular_weight = protein_analysis.molecular_weight()

amino_acid_counts = Counter(protein_sequence)

amino_acid_data = []

for amino_acid, count in sorted(amino_acid_counts.items()):
    percentage = (count / protein_length) * 100

    amino_acid_data.append({
        "Amino Acid": amino_acid,
        "Count": count,
        "Percentage": round(percentage, 2)
    })

df = pd.DataFrame(amino_acid_data)

print("\nAmino Acid Composition:")
print(df)

df.to_csv("BRCA1_amino_acid_composition.csv", index=False)

print("\nBRCA1 PROTEIN ANALYSIS")
print("----------------------")

print("Accession ID:", accession_id)
print("Protein Length:", protein_length, "amino acids")
print("Molecular Weight:", round(molecular_weight, 2), "Da")
print("Different Amino Acids:", len(amino_acid_counts))

plt.figure(figsize=(12, 6))

plt.bar(df["Amino Acid"], df["Count"])

plt.title("BRCA1 Protein Amino Acid Composition")
plt.xlabel("Amino Acid")
plt.ylabel("Number of Amino Acids")

plt.tight_layout()

plt.savefig("BRCA1_amino_acid_composition.png")

plt.show()

print("\nAnalysis completed successfully!")
