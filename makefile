# # # This source code is subject to the license referenced at
# # # https://github.com/NRLMMD-GEOIPS.

REPO_DIR:=$(shell dirname $(realpath $(firstword $(MAKEFILE_LIST))))

# Write to shared library location, where other packages can use these
# libraries during build.
SHARED_LIB=${GEOIPS_DEPENDENCIES_DIR}/share/lib/fortran_utils/
SHARED_INC=${GEOIPS_DEPENDENCIES_DIR}/share/inc/fortran_utils/

all:
	make -C src/config
	make -C src/orderpack
	make -C src/utils
	make -C src/utils $(REPO_DIR)/fortran_utils/lib/clip.o
	make -C src/utils $(REPO_DIR)/fortran_utils/lib/datetime_utils.o
	make -C src/utils $(REPO_DIR)/fortran_utils/lib/file_io_utils.o
	make -C src/utils $(REPO_DIR)/fortran_utils/lib/normalize.o
	make -C src/utils $(REPO_DIR)/fortran_utils/lib/percentile.o
	make -C src/utils $(REPO_DIR)/fortran_utils/lib/prettyprint.o
	make -C src/utils $(REPO_DIR)/fortran_utils/lib/string_operations.o
	# Copy to shared lib and inc for other packages build
	mkdir -p $(SHARED_LIB)
	mkdir -p $(SHARED_INC)
	cp $(REPO_DIR)/fortran_utils/lib/*.o $(SHARED_LIB)
	cp $(REPO_DIR)/fortran_utils/lib/*.so $(SHARED_LIB)
	cp $(REPO_DIR)/fortran_utils/inc/*.mod $(SHARED_INC)

clean:
	make -C src/config clean
	make -C src/orderpack clean
	make -C src/utils clean
	rm -fv ${GEOIPS_DEPENDENCIES_DIR}/share/lib/fortran_utils/*
	rm -fv ${GEOIPS_DEPENDENCIES_DIR}/share/inc/fortran_utils/*
