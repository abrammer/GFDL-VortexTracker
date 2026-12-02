#!/bin/bash

 # print line numbers in std out
 export PS4=' line $LINENO: '
 set -x
 # ----- Model input data info -----
 # Where the data files being stored
 export datadir="/data"
 export DATA="/out"
 export ncdf_filename='/data/track_file.nc'
 export tcvitals_file="/data/tcvitals"

 export initymdh=${1}  # Initialization forecast date/time matching your data (yyyymmddhh format)
 export atcfname=${2}  # ATCF name of model (4 char long)

 # Units of time in data file(s) (hours, mins, etc.)
 export lead_time_units='hours'
 export ncdf_time_units='hours'

 # ----- Additional Info -----
 # trkrtype=tracker for known storms, trkrtype=tcgen for genesis runs
 export trkrtype='tracker'

 # Variables to declare the model's grid and nesting configurations
 export modtyp='global'         # 'global' or 'regional'
 export nest_type='fixed'      # 'moveable' or 'fixed'

 # Set 'use_land_mask' = 'y' AND 'read_serperate_land_mask_file' = 'y' if landmask file is needed.
 export use_land_mask='n'
 export read_separate_land_mask_file='n'
 # Add path to landmask file below if 'y' to above variables, leave blank if 'n'
 export ncdf_ls_mask_filename=''

 # If developer would like to include vortex tilt diagnostics;
 # 'vortex_tilt_flag' = 'y'/'n'
 # 'vortex_tilt_parm' = '<tilt_parameter_name>'
 # 'vortex_tilt_allow_thresh' = float
 export vortex_tilt_flag='n'
 export vortex_tilt_parm=''
 export vortex_tilt_allow_thresh=''
 export file_sequence='onebig'
# -------------------------------------------------------------------------------------------------

# -------------------------------------------------------------------------------------------------
# DO NOT EDIT; the following code will save the information inputed and use it to run the tracker
export ncdfdir=${PWD}
export initdatadir=${PWD%/*/*}/init_data
export subdir=${PWD%/*/*}/subscripts
export vitalsdir=${subdir}/archived_vitals
export userinputs=${PWD%/*/*}/work/tmpfiles/userinputs.txt
export inp_data_type='netcdf'

cat << EOF > ${userinputs}
datadir='${datadir}'
ncdf_filename='${ncdf_filename}'
initymdh='${initymdh}'
lead_time_units='${lead_time_units}'  
atcfname='${atcfname}'
tcvitals_file='${tcvitals_file}'
trkrtype='${trkrtype}'
modtyp='${modtyp}'
nest_type='${nest_type}'
use_land_mask='${use_land_mask}'
read_separate_land_mask_file='${read_separate_land_mask_file}'
ncdf_ls_mask_filename='${ncdf_ls_mask_filename}'
vortex_tilt_flag='${vortex_tilt_flag}'
vortex_tilt_parm='${vortex_tilt_parm}'
vortex_tilt_allow_thresh='${vortex_tilt_allow_thresh}'
ncdfdir='${ncdfdir}'
initdatadir='${initdatadir}'
subdir='${subdir}'
vitalsdir='${vitalsdir}'
datatype='${inp_data_type}'
EOF

export runtrkr=${subdir}/runtrkr.sh
${runtrkr} || exit 1

# runtrkr.sh runs as a child process, so rebuild its wdir here
# (same definition as in runtrkr.sh: ${workdir}/${atcfname}.${pdy})
source ${PWD%/*/*}/work/tmpfiles/compileinputs.txt
wdir=${workdir}/${atcfname}.${initymdh:0:8}

if [ ! -f ${wdir}/trak.${atcfname}.atcfunix.${initymdh} ]; then
        exit 0
fi
while read line;
do
    if [ "${line:0:1}" != "T" ]; then
        basin=${line:0:2};
        echo ${line}
        if [ ${trkrtype} == 'tracker' ];then
            # echo ${DATA}/a${basin,,}${line:4:2}${line:8:4}.${atcfname}.${line:8:10}.dat
            echo  "${line}" >> ${DATA}/a${basin,,}${line:4:2}${line:8:4}.${atcfname}.${line:8:10}.dat ;
        else
            # echo ${DATA}/a${basin,,}${line:5:2}${line:10:4}.${atcfname}.${line:10:10}.dat
            echo "${line}" >> ${DATA}/a${basin,,}${line:5:2}${line:10:4}.${atcfname}.${line:10:10}.dat
        fi

    fi;
done <  ${wdir}/trak.${atcfname}.atcfunix.${initymdh}

set +x
# -------------------------------------------------------------------------------------------------