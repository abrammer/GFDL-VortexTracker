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
export ncdf_u200name="u200"
export ncdf_v200name="v200"
export ncdf_tmean_300_500_name="X"
export ncdf_z500name="z500"
export ncdf_z200name="z200"
export ncdf_lmaskname="X"
export ncdf_z900name="z900"
export ncdf_z800name="z800"
export ncdf_z750name="z750"
export ncdf_z650name="z650"
export ncdf_z600name="z600"
export ncdf_z550name="z550"
export ncdf_z500name="z500"
export ncdf_z450name="z450"
export ncdf_z400name="z400"
export ncdf_z350name="z350"
export ncdf_z300name="z300"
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
export ncdf_spfh1000name="q1000"
export ncdf_spfh925name="q925"
export ncdf_spfh800name="q800"
export ncdf_spfh750name="q750"
export ncdf_spfh700name="q700"
export ncdf_spfh650name="q650"
export ncdf_spfh600name="q600"
export ncdf_temp1000name="t1000"
export ncdf_temp925name="t925"
export ncdf_temp800name="t800"
export ncdf_temp750name="t750"
export ncdf_temp700name="t700"
export ncdf_temp650name="t650"
export ncdf_temp600name="t600"
export ncdf_omega500name="w500"

# -------------------------------------------------------------------------------------------------
set +x