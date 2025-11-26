import pandas as pd
import re


def extract_clean_catalog_id(catalog_id):
    if pd.isna(catalog_id):
        return None
    
    pattern = r'ab[0-9]{4,6}|[0-9]+\.[0-9]+\.[A-Z]+'
    match = re.search(pattern, str(catalog_id))
    
    return match.group(0) if match else None


def extract_size_from_text(text):
    if pd.isna(text):
        return None
    
    pattern = r'[0-9]+[a-zA-Zµ()\/]+'
    match = re.search(pattern, str(text))
    
    return match.group(0) if match else None


def format_size_with_spaces(size):
    if pd.isna(size):
        return None
    
    size_str = str(size)

    size_str = size_str.replace('ul', 'µl')

    formatted = re.sub(r'([0-9])([a-zA-Zµ])', r'\1 \2', size_str)
    
    return formatted


def build_product_name(catalog_id, size):
    size_no_spaces = size.replace(' ', '') if pd.notna(size) else ''
    
    return f"example product name - {catalog_id} - {size_no_spaces}"


def clean_dataset_1(df1):
    df1_clean = df1.copy()
    
    df1_clean['cleaned_catalog_id'] = df1_clean['supplier_catalog_id'].apply(
        extract_clean_catalog_id
    )
    
    print(f"Dataset 1: {len(df1_clean)} rows processed")
    print(f"  - {df1_clean['cleaned_catalog_id'].notna().sum()} catalog IDs successfully cleaned")
    
    return df1_clean


def clean_dataset_2(df2):
    df2_clean = df2.copy()
    df2_clean['cleaned_catalog_id'] = df2_clean['supplier_catalog_id'].apply(
        extract_clean_catalog_id
    )

    def get_combined_size(row):
        if pd.notna(row['samples_size']) and str(row['samples_size']).strip():
            return row['samples_size']
        else:
            return extract_size_from_text(row['product name'])
    
    df2_clean['combined_size'] = df2_clean.apply(get_combined_size, axis=1)
    
    print(f"\nDataset 2: {len(df2_clean)} rows processed")
    print(f"  - {df2_clean['cleaned_catalog_id'].notna().sum()} catalog IDs successfully cleaned")
    print(f"  - {df2_clean['samples_size'].isna().sum()} missing sizes recovered from product names")
    
    return df2_clean


def create_dataset_3(df1_clean, df2_clean):
    df3 = df2_clean.merge(
        df1_clean[['product_id', 'cleaned_catalog_id']],
        on='cleaned_catalog_id',
        how='left'
    )

    df3['product_id'] = df3['product_id'].astype('Int64')

    df3['formatted_size'] = df3['combined_size'].apply(format_size_with_spaces)

    df3['formatted_product_name'] = df3.apply(
        lambda row: build_product_name(row['cleaned_catalog_id'], row['formatted_size']),
        axis=1
    )
    
    df3_final = df3[[
        'product_id',
        'cleaned_catalog_id',
        'formatted_product_name',
        'formatted_size'
    ]].copy()
    
    df3_final.columns = ['product_id', 'supplier_catalog_id', 'product name', 'sample_size']
    
    df3_final = df3_final.sort_values('supplier_catalog_id').reset_index(drop=True)
    
    print(f"\nDataset 3: {len(df3_final)} rows created")
    print(f"  - {df3_final['product_id'].notna().sum()} matched products")
    print(f"  - {df3_final['product_id'].isna().sum()} unmatched products (new supplier offerings)")
    
    return df3_final


def main():

    print("=" * 70)
    print("ZAGENO Data Matching - Python Solution")
    print("=" * 70)
    
    print("\n[1/4] Reading input files...")
    df1 = pd.read_csv('Dataset1.csv')
    df2 = pd.read_csv('Dataset2.csv')
    print(f"  ✓ Dataset 1: {len(df1)} rows")
    print(f"  ✓ Dataset 2: {len(df2)} rows")
    
    print("\n[2/4] Cleaning Dataset 1...")
    df1_clean = clean_dataset_1(df1)
    
    print("\n[3/4] Cleaning Dataset 2...")
    df2_clean = clean_dataset_2(df2)
    
    print("\n[4/4] Creating Dataset 3...")
    df3 = create_dataset_3(df1_clean, df2_clean)
    
    output_file = 'Dataset3_Python_Output.csv'
    df3.to_csv(output_file, index=False)
    print(f"\n{'='*70}")
    print(f"✓ SUCCESS! Output saved to: {output_file}")
    print(f"{'='*70}")
    
    print("\nSample Output (first 10 rows):")
    print(df3.head(10).to_string(index=False))
    
    print("\n" + "="*70)
    print("STATISTICS:")
    print("="*70)
    match_rate = (df3['product_id'].notna().sum() / len(df3)) * 100
    print(f"Total Products: {len(df3)}")
    print(f"Matched Products: {df3['product_id'].notna().sum()} ({match_rate:.1f}%)")
    print(f"Unmatched Products: {df3['product_id'].isna().sum()} ({100-match_rate:.1f}%)")
    print("="*70)


if __name__ == "__main__":
    main()