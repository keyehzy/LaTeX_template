# Build directory
$out_dir = 'build';

# Core engine command – switch pdflatex to lualatex if needed
$pdflatex = 'pdflatex -interaction=nonstopmode -synctex=0 -halt-on-error -file-line-error %O %S';

# If you don’t use a precompiled format yet, fallback:
# $pdflatex = 'pdflatex -interaction=nonstopmode -synctex=0 -halt-on-error -file-line-error %O %S';

# Use biber if the project uses it; latexmk autodetects via .bcf/.bib
$biber = 'biber %O %B';
$bibtex = 'bibtex %O %B';

# Enable make-like deps for TikZ externalization/minted/pythontex
$latex = 'pdflatex %O %S';          # used for dep scans
$use_make = 1;

# Quiet output, fail fast
$silent = 1;

# Viewer sync off for speed; enable if you want SyncTeX
$sync_mode = 0;

# Rebuild rules
$max_repeat = 5;  # safety for cross-ref convergence

# Clean junk
@generated_exts = qw( aux bbl bcf blg fdb_latexmk fls idx ilg ind lof log lot out run.xml synctex.gz toc );
add_cus_dep('glo','gls',0,'makeglossaries');

# Shell-escape only if needed (TikZ externalize, minted, pythontex)
$pdflatex =~ s/pdflatex/pdflatex -shell-escape/ if -e 'tex_enable_shell_escape.flag';
