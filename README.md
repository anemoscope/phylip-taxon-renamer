# PHYLIP Taxon Renamer

A lightweight Bash/AWK utility for batch renaming taxon labels in PHYLIP alignment files using a two-column mapping table.

PHYLIP形式のアラインメント配列に含まれる分類群名・サンプル名を、対応表に基づいて一括置換するシェルスクリプト。

## Background

This utility was developed to streamline data preprocessing for phylogenetic analyses of RAD-seq data.

Sample identifiers generated during bioinformatic analyses often need to be replaced with meaningful taxon labels before downstream phylogenetic analyses. This script automates the renaming process while preserving the sequence alignment.

ipyradで処理済のRADデータを用いた分子系統解析の前処理として、サンプル名の置換作業を自動化・効率化するためにスクリプトを作った。

## Features

- Batch replacement of taxon labels
- Preservation of the original PHYLIP header　
- Detection of duplicate original and replacement labels　
- Detection of missing mappings　
- Support for Windows-style line endings (CRLF) in mapping files　
- Prevention of accidental overwriting of existing output files　

サンプル名の一括置換、ヘッダー情報の保持、サンプル名の重複の検出、対応表に存在しないサンプル名の検出、Windows形式の改行コードへの対応、既存ファイルの上書き防止を行う。

## Requirement

- Bash, AWK

このスクリプトはBashおよびAWKが利用できる環境で実行できる。

## Usage

```bash
bash rename_phy_taxa.sh INPUT.phy NAME_MAP.tsv OUTPUT.phy
```

### Input PHYLIP file

Example: `input.phy`

```text
3 8
sample_001  ATGCTAGC
sample_002  ATGCTAAC
sample_003  ATGCCAGC
```

### Name mapping file

Example: `name_map.tsv`

```tsv
sample_001	Species_A
sample_002	Species_B
sample_003	Species_C
```

The mapping file must contain two tab-separated columns without a header:

1. Original taxon label
2. Replacement taxon label

Taxon labels must not contain whitespace.

### Execution

```bash
bash rename_phy_taxa.sh input.phy name_map.tsv output.phy
```

### Expected output

```text
3 8
Species_A  ATGCTAGC
Species_B  ATGCTAAC
Species_C  ATGCCAGC
```

## Application to My Data

The script was successfully used in a phylogenetic research project involving a RAD-seq-derived alignment generated with ipyrad.

- Number of taxa: 36
- Number of RAD loci: 3,513
- Concatenated alignment length: 733,699 sites
- Operating system: macOS

実際の昆虫種の分子系統解析時に使用。ipyradで生成したRAD-seq由来の配列アラインメントに対して本スクリプトを使用し、サンプル名の一括置換に成功。

## Limitations

- Designed for relaxed, non-interleaved PHYLIP files containing one taxon and its complete aligned sequence per line.
- All taxon labels in the input alignment must be included in the mapping file.
- Replacement labels containing ampersands or backslashes should be avoided.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
