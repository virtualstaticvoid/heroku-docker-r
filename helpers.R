helpers.installPackages <- function(...) {
  package_list <- c(...)
  install_if_missing = function(p) {
    if (p %in% rownames(installed.packages()) == FALSE) {
      cat(paste("Installing package:", p, "\n"))
      install.packages(p, clean=TRUE, quiet=TRUE)
      # install.packages only gives a warning when it fails, so check and stop explicitly
      if (p %in% rownames(installed.packages()) == FALSE) {
        stop(paste("Failed to install package:", p), call.=FALSE)
      }
    }
    else {
      cat(paste("Skipping already installed package:", p, "\n"))
    }
  }
  invisible(sapply(package_list, install_if_missing))
}
