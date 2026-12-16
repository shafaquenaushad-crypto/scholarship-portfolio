import pandas as pd

file_path = input("Enter the full path of your TSV file: ")

df = pd.read_csv(file_path, sep="\t", dtype=str)

print("Original dataset shape:", df.shape)

df.columns = df.columns.str.strip()

df = df.dropna(how="all")

df = df.drop_duplicates()

for col in df.columns:
    df[col] = df[col].str.strip()

df.to_csv("cleaned_data.csv", index=False)

print("Cleaning completed!")
print("Cleaned dataset shape:", df.shape)
print("Saved as cleaned_data.csv")
