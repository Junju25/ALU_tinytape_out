# Caravel User Project

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0) [![UPRJ_CI](https://github.com/efabless/caravel_project_example/actions/workflows/user_project_ci.yml/badge.svg)](https://github.com/efabless/caravel_project_example/actions/workflows/user_project_ci.yml) [![Caravel Build](https://github.com/efabless/caravel_project_example/actions/workflows/caravel_build.yml/badge.svg)](https://github.com/efabless/caravel_project_example/actions/workflows/caravel_build.yml)

| :exclamation: Important Note            |
|-----------------------------------------|

## Please fill in your project documentation in this README.md file 

Refer to [README](docs/source/index.md) for this sample project documentation.

## OpenLane LVS Fix

A patch is required for OpenLane 2023.07.19-1 to preserve
shorted terminal names during SPICE extraction.

After installing OpenLane, apply the patch from the
project root:

```bash
patch -d dependencies/openlane_src -p1 < patches/openlane_lvs_fix.patch
```

The ALU and user_project_wrapper passed LVS with zero errors.
