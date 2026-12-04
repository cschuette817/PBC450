#kraken
#!/bin/sh

#Bioinformatics workflow for PBC450 metagenomics class

#make a directory for our work today
mkdir ~/PBC450_metagenomics

#move into the new directory
cd PBC450_metagenomics/

#copys some files we will need
cp -r /data/Classes/2026/PBC450/phyloseq .

#run the metagenomics nextflow pipeline on the 16S data
screen -L nextflow run epi2me-labs/wf-16s \
       --fastq /data/Classes/2026/PBC450/bluegrass_microbe_jam1/20261113_1006_MD-105906_FBG32207_e6ac6ef3/fastq_pass/ \
#this tells it where to pull the data from
       --classifier kraken2  \
#this tells it to run the kraken program
       --database_set ncbi_16s_18s \
#this tells it to compare it to bacterial reference genomes
       --min_len 800 \
       --max_len 2000  \
#these give the length restrictions for the sequence we want it to look at
       --out_dir results_16S \
#this creates a file for the results to go to
       -profile standard \
       --sample_sheet /data/Classes/2026/PBC450/bluegrass_microbe_jam1/20261113_1006_MD-105906_FBG32207_e6ac6ef3/samples_template16S.csv \
#this has the information on the different samples
       --include_read_assignments

#run the metagenomics nextflow pipeline on the ITS1 data
screen -L nextflow run epi2me-labs/wf-16s \
       --fastq /data/Classes/2026/PBC450/bluegrass_microbe_jam1/20261113_1006_MD-105906_FBG32207_e6ac6ef3/fastq_pass/ \
       --classifier kraken2  \
       --database_set ncbi_16s_18s_28s_ITS \
#this tells it to compare it to fungal reference genomes
       --min_len 300 \
       --max_len 2000  \
       --out_dir results_ITS \
       -profile standard \
       --sample_sheet /data/Classes/2026/PBC450/bluegrass_microbe_jam1/20261113_1006_MD-105906_FBG32207_e6ac6ef3/samples_templateITS.csv \
       --include_read_assignments


#-----------------------
#minimap2
#!/bin/sh

#Bioinformatics workflow for PBC450 metagenomics class

#make a directory for our work today
mkdir ~/PBC450_metagenomics

#move into the new directory
cd PBC450_metagenomics/

#copys some files we will need
#cp -r /data/Classes/2026/PBC450/phyloseq .

#uses the minimap2 program to map the DNA sequence against reference genomes

#run the metagenomics nextflow pipeline on the 16S data
screen -L nextflow run epi2me-labs/wf-16s \
       --fastq /data/Classes/2026/PBC450/bluegrass_microbe_jam1/20261113_1006_MD-105906_FBG32207_e6ac6ef3/fastq_pass/ \
       --classifier minimap2  \
       --database_set ncbi_16s_18s \
       --min_len 800 \
       --max_len 2000  \
       --out_dir minimap_results_16S \
       -profile standard \
       --sample_sheet /data/Classes/2026/PBC450/bluegrass_microbe_jam1/20261113_1006_MD-105906_FBG32207_e6ac6ef3/samples_template16S.csv \
       --include_read_assignments

#run the metagenomics nextflow pipeline on the ITS1 data
screen -L nextflow run epi2me-labs/wf-16s \
       --fastq /data/Classes/2026/PBC450/bluegrass_microbe_jam1/20261113_1006_MD-105906_FBG32207_e6ac6ef3/fastq_pass/ \
       --classifier minimap2  \
       --database_set ncbi_16s_18s_28s_ITS \
       --min_len 300 \
       --max_len 2000  \
       --out_dir minimap_results_ITS \
       -profile standard \
       --sample_sheet /data/Classes/2026/PBC450/bluegrass_microbe_jam1/20261113_1006_MD-105906_FBG32207_e6ac6ef3/samples_templateITS.csv \
       --include_read_assignments

