# -------------------------------------------------------------------------------------------------
# DEFINE NETCDF VARIABLE DEFINITIONS
set -x

# When you are finished declaring the variables, please modify usercheck to = 'CHECKED'
# IMPORTANT: if this variable is not edited, the ncdf run script will intentionally break
export usercheck='CHECKED'

# The variables declared below are common meteorlogical variables that the source code uses to
# produce the cyclone(s) path. Please carefully go through your data file to match the variables
# listed below with the correct name they are recorded with in your file.
# All of the variables are defaulted to = 'X' because netcdf files vary with naming conventions.
# If your file does not include the variable, for example, temperature at 600mb (ncdf_temp600name)
# leave that set to = 'X'

export ncdf_num_netcdf_vars=999
export ncdf_rv850name="X"
export ncdf_rv700name="X"
export ncdf_u850name="u850"
export ncdf_v850name="v850"
export ncdf_u700name="u700"
export ncdf_v700name="v700"
export ncdf_z850name="z850"
export ncdf_z700name="z700"
export ncdf_mslpname="msl"
export ncdf_usfcname="u10"
export ncdf_vsfcname="v10"
export ncdf_u500name="u500"
export ncdf_v500name="v500"
export ncdf_u200name="X"
export ncdf_v200name="X"
export ncdf_tmean_300_500_name="X"
export ncdf_z500name="X"
export ncdf_z200name="X"
export ncdf_lmaskname="X"
export ncdf_z900name="X"
export ncdf_z800name="X"
export ncdf_z750name="X"
export ncdf_z650name="X"
export ncdf_z600name="X"
export ncdf_z550name="X"
export ncdf_z500name="X"
export ncdf_z450name="X"
export ncdf_z400name="X"
export ncdf_z350name="X"
export ncdf_z300name="X"
export ncdf_time_name="time"
export ncdf_lon_name="longitude"
export ncdf_lat_name="latitude"
export ncdf_sstname="X"
export ncdf_q850name="X"
export ncdf_rh1000name="X"
export ncdf_rh925name="X"
export ncdf_rh800name="X"
export ncdf_rh750name="X"
export ncdf_rh700name="X"
export ncdf_rh650name="X"
export ncdf_rh600name="X"
export ncdf_spfh1000name="X"
export ncdf_spfh925name="X"
export ncdf_spfh800name="X"
export ncdf_spfh750name="X"
export ncdf_spfh700name="X"
export ncdf_spfh650name="X"
export ncdf_spfh600name="X"
export ncdf_temp1000name="X"
export ncdf_temp925name="X"
export ncdf_temp800name="X"
export ncdf_temp750name="X"
export ncdf_temp700name="X"
export ncdf_temp650name="X"
export ncdf_temp600name="X"
export ncdf_omega500name="X"

# -------------------------------------------------------------------------------------------------
set +x
