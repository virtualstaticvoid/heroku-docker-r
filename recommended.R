#
# The recommended packages (r-cran-*) in the CRAN apt repository are shared by all versions
#  of R, so they may have been built with a newer version of R than the one installed, and
#  aren't guaranteed to load. This script rebuilds any such packages from source.
#

minor <- function(version) package_version(version)[, 1:2]

outdated <- function() {
  pkgs <- installed.packages(.Library, priority = "recommended", noCache = TRUE)
  # "Built" is either the version only, or in the form "R 4.6.1; x86_64-pc-linux-gnu; ..."
  built <- sub("^R ([0-9.]+);.*$", "\\1", pkgs[, "Built"])
  rownames(pkgs)[minor(built) > minor(as.character(getRversion()))]
}

pkgs <- outdated()

if (length(pkgs) > 0) {
  cat("Rebuilding recommended packages:", pkgs, "\n")
  install.packages(pkgs, lib = .Library, repos = "https://cloud.r-project.org/",
                   clean = TRUE, quiet = TRUE, Ncpus = 4)
}

if (length(outdated()) > 0) {
  stop("packages built with a newer version of R: ", paste(outdated(), collapse = ", "))
}
