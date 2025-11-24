# The code allows to merge the different AOH maps of migratory bird species. 
# Migratory birds (1,816 species) have different AOH for breeding (1,446 species), 
# non-breeding (1,550 species) and resident (1,290 species) that are coded using, 
# B, N and R, respectively. This code allows obtaining a single AOH per species. 

library(raster)
library(sp)
library(sf)

path <- "path"
setwd(path)
order <- "ORDER" # Species order  in capitals
species <- "genus_species" # Species binomial name separated by underscore


x <- list(if (file.exists(paste0(order,"/",species,"_N.tif"))){
  raster(paste0(order,"/",species,"_N.tif"))
},  
if(file.exists(paste0(order,"/",species,"_B.tif"))){
  raster(paste0(order,"/",species,"_B.tif"))
},
if(file.exists(paste0(order,"/",species,"_R.tif"))){
  raster(paste0(order,"/",species,"_R.tif"))
})
x <- x[!sapply(x,is.null)] 
AOH_all <- do.call(merge, x)

writeRaster(AOH_all,paste0(order,"/",species,".tif"))

