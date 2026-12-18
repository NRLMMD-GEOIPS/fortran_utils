#!/bin/bash

# # # This source code is subject to the license referenced at
# # # https://github.com/NRLMMD-GEOIPS.

# Script to generate config.f90 file with hard coded paths to the ancildat directories, using
# appropriate locations based on GEOIPS_OUTDIRS environment variable.

fname="config.f90"
if [[ "$GEOIPS_ANCILDAT" != "" ]]; then
    ancildatdir="$GEOIPS_ANCILDAT"
else
    ancildatdir="$GEOIPS_OUTDIRS/ancildat"
fi

if [[ "$GEOIPS_ANCILDAT_AUTOGEN" != "" ]]; then
    ancildat_autogen="$GEOIPS_ANCILDAT_AUTOGEN"
else
    ancildat_autogen="$GEOIPS_OUTDIRS/ancildat_autogen"
fi

echo "module config"
echo "    implicit none"
echo ""
echo "    character(len=256), parameter :: ancildat_path = &"
echo "      '$ancildatdir'"

echo "    character(len=256), parameter :: ancildat_autogen_path = &"
echo "      '$ancildat_autogen'"
echo ""
echo "    !integer, parameter :: bd = 8 ! bit depth"
echo ""
echo "    !f2py character(len=256) :: ancildat_path, ancildat_autogen_path"
echo ""
echo "end module config"
