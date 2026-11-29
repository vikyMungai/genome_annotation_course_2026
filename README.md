# Genome annotation 
Genome annotation of the Arabidopsis thaliana assembly, which was performed during the "genome assembly" course at the Univeristy of Bern. 

## Repository structure
After running all the scripts, this will be the structure of the repository 
```text
.
├── busco_downloads/                      # BUSCO lineage datasets
├── busco_proteins/                       # BUSCO protein assessment results
├── data/                                 # Input data for genome annotation
├── logs/                                 # SLURM job output and error logs
│
├── output/
│   ├── AED_values/                       # Annotation Edit Distance analysis
│   ├── agat_statistics/                  # Gene annotation statistics
│   ├── comparisons/                     # Comparative genomics and pangenome analysis
│   ├── EDTA/                            # Transposable element annotation
│   ├── filter_gff/                       # Filtered gene annotations
│   ├── interProScan/                     # Protein functional annotation
│   ├── LTR_full_length/                  # Full-length LTR retrotransposon analysis
│   ├── MAKER/                            # Structural gene annotation
│   ├── TEsorter/                         # Transposable element classification
│   └── tmp/                              # Temporary files
│
├── scripts/
│   ├── perl_scripts/                     # Auxiliary Perl scripts
│   ├── R_scripts/                        # Data analysis and visualisation in R
│   ├── utils/                            # Utility scripts
│   │
│   ├── 01-run_EDTA.sh
│   ├── 02-run_TEsorter_full_length_LTRs.sh
│   ├── 03-run_full_length_LTRs_identity_copy.sh
│   ├── 04_1-index_fasta.sh
│   ├── 04_2-run_annotation_circlize.sh
│   ├── 05-extract_Copia_Gipsy_sequence.sh
│   ├── 06-run_TEsorter.sh
│   ├── 06_1-run_annotation_circlize.sh
│   ├── 07-run_parseRM.sh
│   ├── 08-run_plot_div.sh
│   ├── 09-run_maker.sh
│   ├── 10-merge_gff_files.sh
│   ├── 11-rename_gene_transcript.sh
│   ├── 12-run_InterProScan.sh
│   ├── 13-update_gff.sh
│   ├── 14-examine_AED.sh
│   ├── 14_1-plot_AED_values.sh
│   ├── 15-filter_gff.sh
│   ├── 16-busco_qc.sh
│   ├── 17-agat_ann_statistics.sh
│   ├── 17_1-run_annotation_circlize.sh
│   ├── 18-blast_comparison.sh
│   ├── 19-add_uniprot_data.sh
│   ├── 20-prepare_5_genes_genomeSpace.sh
│   ├── 21-run_gene_space.sh
│   ├── 22-run_process_pangenome.sh
│   └── 23-visualise_gene_space.sh
│
├── .gitignore                          
└── README.md                            
```

## Project workflow 
1. [Retreive Flye and Trinity assembly](#1-retreive-data) 
2. [TE Annotation using EDTA](#2-te-annotation-using-edta)
3. [Visualizing and comparing TE annotations from EDTA](#3-visualizing-and-comparing-te-annotations-from-edta)
4. [Refining TE Classification of all TE sequences with TEsorter](#4-refining-te-classification-of-all-te-sequences-with-tesorter)
5. [Dynamics of TEs](#5-dynamics-of-tes)
6. [Annotation of genes with the MAKER](#6--annotation-of-genes-with-the-maker)
7. [Filtering and Refining Gene Annotations](#7-filtering-and-refining-gene-annotations)
8. [Quality Assessment of Gene Annotations](#8-quality-assessment-of-gene-annotations)
9. [Sequence homology to functionally validated proteins](#9-sequence-homology-to-functionally-validated-proteins)


### 1. Retreive data 
The assembly.fasta was downloaded from the previous repository. The assembly Flye was choosen, as it was the best across the three tools used: Flye, Hifiasm and LJA. 
```shell 
cp /data/users/vmungai/assembly-annotation-course2026/results/assembly/flye/assembly.fasta /data/users/vmungai/genome_annotation_course_2026/data/raw_data/assemblies/flye
```
The Trinity assembly was also downloaded from the same git repository. 
```shell 
cp /data/users/vmungai/assembly-annotation-course2026/results/assembly/trinity.Trinity.fasta /data/users/vmungai/genome_annotation_course_2026/data/raw_data/assemblies/trinity
```

The link to the repository, where the assembly where taken from: https://github.com/vikyMungai/assembly-annotation-course2026.git 

### 2. TE Annotation using EDTA
##### `scripts/01-run_EDTA.sh` 
Using the pipeline EDTA (Extensive de novo TE Annotator), it was generated a non-redundant TE library. 

**Output directory**: `output/EDTA`

#### 2.1 Intact full length LTR-RTs

##### `/scripts/02-run_TEsorter_full_length_LTRs.sh`
The TE annotations from Step 2 are visualised, the focus is on the structure-based annotation of full-length LTR retrotransposons (LTR-RTs). By looking at the percent identity, it is possible to know the evolutionary divergence between the two flanking LTRs and infer the relative age of the element and date their insertion. 
The full length LTR-RTs are then split into Clades. 

**Output directory**: `output/LTR_full_length`

##### scripts/03-run_full_length_LTRs_identity_copy.sh
Plot LTR-RT identity by clade and globally for Copia versus Gypsy. 

**Output directory**: `plots/TEsorter_full_length_LTRs`

### 3. Visualizing and comparing TE annotations from EDTA

#### 3.1 Visualizing TE Annotations
##### `scripts/04_1-index_fasta.sh`
Indexed the assembly .fasta file to generate the plot. 
##### `scripts/04_2-run_annotation_circlize.sh`
Generate plots that show the distribution of TEs across the genome.

**Output directory**: `/plots/04_2-annotation_circlize`

### 4. Refining TE Classification of all TE sequences with TEsorter

##### `scripts/05-extract_Copia_Gipsy_sequence.sh`
Extract the Copia and Gypsy sequences from the EDTA-generated TE library. 

**Output directory**: `output/EDTA`

##### `scripts/06_1-run_annotation_circlize.sh`
The script to generate the plot that show the distribution of TEs across the genome, was re-run but with more clades. For this reason the script was copied again to keep the older version. Although, the plot will be overwritten. 

**Output directory**: `plots/04_2-annotation_circlize`

##### `scripts/06-run_TEsorter.sh`
Classify TEs based on their protein domains.

**Output directory**: `output/EDTA`

##### `scripts/07-run_parseRM.sh`
Classify TEs based on their protein domains.

**Output directory**: `output/EDTA`

### 5. Dynamics of TEs
##### `scripts/07-run_parseRM.sh`
To estimate the Insertion Age, the divergence of TE copies from their representative sequences in the EDTA library is used to provide an approximation. 

**Output directory**: `output/EDTA/assembly.fasta.mod.EDTA.anno`

For intact LTR retrotransposons, the synonymous substitution rate can be used to estimate insertion age from the divergence between their two LTRs.

##### `scripts/08-run_plot_div.sh`
Plot the abundance of TEs across divergence classes, to allow to examine patterns of TE sequence divergence among superfamilies. 

**Output directory**: `plots/TE_landscape`

### 6.  Annotation of genes with the MAKER
##### `scripts/09-run_maker.sh` and `scripts/10-merge_gff_files.sh`
Predict gene structures based on sequence patterns and merge the individual GFF files into a single file. 

**Output directory**: `output/MAKER`

### 7. Filtering and Refining Gene Annotations
##### `scripts/11-rename_gene_transcript.sh`
Rename genes and transcripts in both the GFF3 and FASTA files, ensuring that all gene models have consistent IDs. 

**Output directory**: `output/MAKER`

##### `scripts/12-run_InterProScan.sh`
Annotation of protein sequences with functional domains with InterProScan, using data from Pfam as a primary application. 

**Output directory**: `output/interProScan`

##### `scripts/14-examine_AED.sh` 
Summarise annotation AED values as a cumulative distribution to analyse how well gene models are supported by the evidence, such as RNA-seq or protein homology alignments. 

**Output directory**: `output\AED_values` 

##### `scripts/14_1-plot_AED_values.sh`
Plot the cumulative distribution of the AED values in R. 

**Output directory**: `plots`

##### `scripts/15-filter_gff.sh`
ilter the GFF file based on the AED values and functional annotations from InterProScan. 
The filter applied are: quality and gene features. 
After the filtering, it is assessed the number of mRNA sequences remained after filtering. 

**Output directory**: `output\filter_gff`

### 8. Quality Assessment of Gene Annotations
##### `scripts/16-busco_qc.sh`
Checks genome or annotation completeness by identifying the presence of highly conserved single-copy orthologs across a broad range of taxa and whether in the annotation of the assembly they are present as single copy, duplicated, fragmented, or missing.

##### `scripts/17-agat_ann_statistics.sh`
Use AGAT to generate statistics about the final gene annotations gff3 file.


### 9. Sequence homology to functionally validated proteins
##### `scripts/18-blast_comparison.sh`
Compare the filtered proteins with reviewed plant UniProt proteins and TAIR10 representative proteins.

**Output directory**: `output/comparisons/blast`

##### `scripts/19-add_uniprot_data.sh`
Add the UniProt functions to copies of the filtered protein and gene annotations. 

**Output directory**: `output/comparisons/uniprot`
The output are the annotated GFF3 and FASTA files with putative functions from UniProt database, pfam domains, and GO terms. You will also have the best blast hit to Arabidopsis thaliana TAIR10 representative gene models.

##### `scripts/20-prepare_5_genes_genomeSpace.sh`
Extract gene coordinates from your filtered GFF3 and subtract 1 from the GFF3 start to obtain a O-based BED start. Match FASTA IDs to BED gene IDs by removing MAKER transcript suffixes such as -RA.

It is suggested to check that each accession does not report duplicate IDs and no differences between BED and FASTA IDs, no missing IDs, and no extra IDs.

**Output directory**: `output/comparisons`

##### `scripts/21-run_gene_space.sh`
Run the tool GENESPACE on the 5 accessions selected. 

**Output directory**: `output/comparisons/gene_space`

##### `scripts/22-run_process_pangenome.sh`
The script does the following steps: 
1. Read the pan-gene table generated by GENESPACE, which links genes across accessions to pan-gene entries using TAIR10 as the reference and records their positions, orthogroups and assignment flags.
2. Count genes for each pgID (the identifier of a positional pan-gene entry linking corresponding genes across accessions) in each accession
3. Classify entries as core (present in all accessions), accessory (present insome but not all), or accession-specific (present in one accession) and create a plot pangenome_presence_frequency.pdf.
4. As a copy-variable core entry is present in every accession, but its copy number differs between accessions, it counts syntenic copies (only genes marked PASS including zero for combinations without a PASS gene).
5. For each gene set separately, select entries present in every accession whose copy numbers differ. Print the number of qualifying entries in core_summary.
6. Plot up to 20 qualifying entries per set with the largest copy-number differences "copy_variable_core_comparison.pdf". 

**Output directory**: `output/comparisons/gene_space/process_pangenome`

##### `scripts/23-visualise_gene_space`
Create dotplots to inspect conserved gene order and possible structural rearrangements between species (deletions, duplications, insertions, translocations, inversions) and within species (retained old duplicated genomic regions;
relicts of past whole genome duplication events).

The script was run a second time to improve the scaffold order and display orientation. 
**Output directory**: `output/comparisons/gene_space/processed_riparian`



## How to run the repository 
After retrieving the data (see [Retrieved raw data](#1-retreive-data)), the Bash scripts in the `scripts` directory must be run in numerical order, as indicated by the `[0-9]{2}-*.sh` naming convention. Jobs that depend on outputs from previous steps should only be submitted after the required previous job has completed successfully.

The following commands must be executed from the repository root directory: 
```bash
sbatch scripts/01-run_EDTA.sh               
sbatch scripts/02-run_TEsorter_full_length_LTRs.sh                          
sbatch scripts/03-run_full_length_LTRs_identity_copy.sh  
sbatch scripts/04_1-index_fasta.sh                    
sbatch scripts/04_2-run_annotation_circlize.sh         
sbatch scripts/05-extract_Copia_Gipsy_sequence.sh  
sbatch scripts/06-run_TEsorter.sh  
sbatch scripts/06_1-run_annotation_circlize.sh               
sbatch scripts/07-run_parseRM.sh   
sbatch scripts/08-run_plot_div.sh
sbatch scripts/09-run_maker.sh     
sbatch scripts/10-merge_gff_files.sh
sbatch scripts/11-rename_gene_transcript.shsbatch scripts/01-run_EDTA.sh               
sbatch scripts/12-run_InterProScan.sh                         
sbatch scripts/13-update_gff.sh   
sbatch scripts/14-examine_AED.sh               
sbatch scripts/14_1-plot_AED_values.sh        
sbatch scripts/15-filter_gff.sh   
sbatch scripts/16-busco_qc.sh
sbatch scripts/17-agat_ann_statistics.sh              
sbatch scripts/17_1-run_annotation_circlize.sh
sbatch scripts/18-blast_comparison.sh  
sbatch scripts/19-add_uniprot_data.sh 
sbatch scripts/20-prepare_5_genes_genomeSpace.sh
sbatch scripts/21-run_gene_space.sh
sbatch scripts/22-run_process_pangenome.sh
sbatch scripts/23-visualise_gene_space.sh
```

The scripts have been created to be run on the IBU cluster using SLURM. 
In some of the script a reservation is used. As it is not valid anymore, it is necessary to remove it before running teh script. 
The following lines needs to be removed, if present: 
```shell 
#SBATCH --account=class-sbl-30004-ws-2026
#SBATCH --reservation=class-sbl-30004-2026-11-11
```

### Author 
Vittoria Mungai 
vittoria.mungai@students.unibe.ch
