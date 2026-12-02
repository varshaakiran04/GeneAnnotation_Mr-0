# Copies and bp per Copia/Gypsy clade in the genome (Section 3)
suppressPackageStartupMessages(library(tidyverse))

base <- "/data/users/vkiran/assembly_annotation_course/annotation/output"

# Genomic Copia/Gypsy copies from EDTA, with their library family name
gff <- read.table(file.path(base, "EDTA/assembly.fasta.mod.EDTA.TEanno.gff3"),
                  sep = "\t", quote = "", comment.char = "#", stringsAsFactors = FALSE) %>%
  filter(V3 %in% c("Copia_LTR_retrotransposon", "Gypsy_LTR_retrotransposon")) %>%
  mutate(Superfamily = sub("_LTR.*", "", V3),
         family = str_match(V9, "Name=([^;]+)")[, 2],
         len = V5 - V4 + 1)

# TEsorter clades for the library families
read_cls <- function(f) {
  x <- read_tsv(f, show_col_types = FALSE)
  names(x)[1] <- "TE"
  x %>% mutate(family = sub("#.*", "", TE)) %>% select(family, Clade)
}
cls <- bind_rows(read_cls(file.path(base, "TElib_TEsorter/Copia_sequences.fa.rexdb-plant.cls.tsv")),
                 read_cls(file.path(base, "TElib_TEsorter/Gypsy_sequences.fa.rexdb-plant.cls.tsv")))

res <- gff %>% left_join(cls, by = "family") %>%
  mutate(Clade = replace_na(Clade, "unclassified"))

cat("Copia/Gypsy copies in genome:", nrow(res),
    "| with a TEsorter clade:", sum(res$Clade != "unclassified"), "\n\n")

summary <- res %>%
  group_by(Superfamily, Clade) %>%
  summarise(copies = n(), bp = sum(len), .groups = "drop") %>%
  arrange(Superfamily, desc(bp))
print(summary, n = Inf)

write_tsv(summary, file.path(base, "TElib_TEsorter/clade_abundance.tsv"))
