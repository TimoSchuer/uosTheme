#' University of Osnabrück Color Palette
#'
#' @param n Number of colors to return
#' @return A vector of colors in hex format
#' @export
color_palette_uos <- function(n) {
  uos_colors <- c("#AC0634", "#FBB900", "#3E3E40", "#CFCFCF")

  if (n <= length(uos_colors)) {
    return(uos_colors[1:n])
  }

  grDevices::colorRampPalette(uos_colors)(n)
}

#' Scale for colors using University of Osnabrück palette
#'
#' @param ... Additional arguments passed to discrete_scale()
#' @return A ggplot2 color scale
#' @import ggplot2
#' @export
scale_color_uos <- function(...) {
  ggplot2::discrete_scale(
    "colour",
    "uos",
    color_palette_uos,
    ...
  )
}

#' Scale for fills using University of Osnabrück palette
#'
#' @param ... Additional arguments passed to discrete_scale()
#' @return A ggplot2 fill scale
#' @import ggplot2
#' @export
scale_fill_uos <- function(...) {
  ggplot2::discrete_scale(
    "fill",
    "uos",
    color_palette_uos,
    ...
  )
}
