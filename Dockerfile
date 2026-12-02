# Standalone GFDL-VortexTracker image (NetCDF input), driven by the repo's
# run/scripts/netcdf/setup_netcdf.sh -> run/subscripts/runtrkr.sh chain.
# Base image and build steps mirror .github/workflows/github_runtests_gnu.yml.
FROM ghcr.io/noaa-gfdl/gfdl-vortextracker/vortex-ci-gnu:gcc14.2.0_spackv1.2

ENV NetCDF_INCLUDE_DIRS=/opt/views/view/include/
ARG ROOT=/opt/GFDL-VortexTracker

# Keep the repo layout: the run scripts locate everything relative to it.
COPY compile ${ROOT}/compile
COPY run     ${ROOT}/run

# Build; executables land in compile/src_code/exec (gettrk.x, supvit.x, ...).
RUN mkdir -p ${ROOT}/compile/src_code/build && cd ${ROOT}/compile/src_code/build \
    && cmake -DCMAKE_PREFIX_PATH=/opt/views/view/ .. \
    && make \
    && make test \
    && make install

# What compiletrkr.sh would normally provide to runtrkr.sh:
#  - work/tmpfiles/compileinputs.txt (paths, compiler, system)
#  - system-envs/<compiler>/<system>.sh (no lmod in the container; libs are
#    already in the spack view, so `module` is a no-op)
# workdir=/out puts tracker output in /out/<stamp>/<atcfname>.<yyyymmdd>/.
RUN mkdir -p ${ROOT}/run/work/tmpfiles /out /data \
    && printf '%s\n' \
       "rootdir='${ROOT}'" \
       "rundir='${ROOT}/run'" \
       "scrdir='${ROOT}/run/scripts'" \
       "workdir='/out'" \
       "compdir='${ROOT}/compile'" \
       "codedir='${ROOT}/compile/src_code'" \
       "execdir='${ROOT}/compile/src_code/exec'" \
       "builddir='${ROOT}/compile/src_code/build'" \
       "system='docker'" \
       "compiler='gcc'" \
       > ${ROOT}/run/work/tmpfiles/compileinputs.txt \
    && printf '%s\n' \
       'module() { :; }' \
       'export FC=gfortran CC=gcc' \
       > ${ROOT}/compile/system-envs/gcc/docker.sh

# setup_netcdf.sh must run from its own directory (uses $PWD).
# Expects /data/track_file.nc and /data/tcvitals (set in setup_netcdf.sh).
# Usage:
#   docker run --rm -v /path/to/case:/data -v /path/to/out:/out \
#     gfdl-vortextracker <yyyymmddhh> <atcfname>
WORKDIR ${ROOT}/run/scripts/netcdf
ENTRYPOINT ["./setup_netcdf.sh"]
