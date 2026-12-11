    # # # This source code is subject to the license referenced at
    # # # https://github.com/NRLMMD-GEOIPS.

 | # # # and U.S. DOD contractors only; Critical Technology; Oct 2020.
 | # # # Other requests for this document shall be referred to
 | # # # The Office of Naval Research (Code 32).
 | # # # Destroy by any method that will prevent disclosure of contents
 | # # # or reconstruction of the document.

fortran_utils GeoIPS Plugin
======================

The fortran_utils package is a GeoIPS-compatible plugin, intended to be used within the GeoIPS ecosystem.
Please see the
[GeoIPS Documentation](https://github.com/NRLMMD-GEOIPS/geoips#readme)
for more information on the GeoIPS plugin architecture and base infrastructure.

Package Overview
-----------------

The fortran_utils package includes fortran code with Python wrappers for use
within other geoips fortran code.


System Requirements
---------------------

* geoips >= 1.12.0
* Test data repos contained in $GEOIPS_TESTDATA_DIR for tests to pass.

IF REQUIRED: Install base geoips package
------------------------------------------------------------
SKIP IF YOU HAVE ALREADY INSTALLED BASE GEOIPS ENVIRONMENT

If GeoIPS Base is not yet installed, follow the
[installation instructions](https://github.com/NRLMMD-GEOIPS/geoips#installation)
within the geoips source repo documentation:

Install fortran_utils package
----------------------------
```bash
    # Assuming you followed the fully supported installation,
    # using $GEOIPS_PACKAGES_DIR and $GEOIPS_CONFIG_FILE:
    source $GEOIPS_CONFIG_FILE
    git clone https://github.com/NRLMMD-GEOIPS/fortran_utils $GEOIPS_PACKAGES_DIR/fortran_utils
    pip install -e $GEOIPS_PACKAGES_DIR/fortran_utils
```

Test fortran_utils installation
-----------------------------
```bash

    # Ensure GeoIPS Python environment is enabled.

    # fortran_utils package is used for True Color, cirrus detection, cloud layer, and other products.
    # Test those products to test fortran_utils functionality
```
