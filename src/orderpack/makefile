# # # This source code is subject to the license referenced at
# # # https://github.com/NRLMMD-GEOIPS.

REPO_DIR:=$(shell dirname $(realpath $(firstword $(MAKEFILE_LIST))))
REPO_DIR:=$(shell dirname $(realpath $(REPO_DIR)))
REPO_DIR:=$(shell dirname $(realpath $(REPO_DIR)))

G2SRC=$(REPO_DIR)/src
LIB=$(REPO_DIR)/fortran_utils/lib
INC=$(REPO_DIR)/fortran_utils/inc

FINCS = -I. -I$(INC)
FLIBS = -L. -L$(LIB)

ifeq ('$(GEOIPS_FORTRAN_COMPILER)','ifort')
FC = ifort
FFLAGS = -warn all -fPIC -O3 -module $(INC) $(FLIBS) $(FINCS)
else
FC = gfortran
FFLAGS = -Wall -fPIC -O3 -J$(INC) $(FLIBS) $(FINCS)
endif

$(LIB)/mrgrnk.o: mrgrnk.f90
	echo "${GEOIPS_FORTRAN_COMPILER} $(FC) $(FCNAME)"
	mkdir -p $(LIB) $(INC)
	touch $(LIB)/__init__.py
	$(FC) -c $(FFLAGS) $< -o $@

clean:
	rm -fv $(REPO_DIR)/fortran_utils/lib/*
	rm -fv $(REPO_DIR)/fortran_utils/inc/*
