<p align="center">

<img src="assets/logo_gexim.png" height="300"/>

</p>

# Metabolomics Workflow for Untargeted LC-MS/MS

**Author :** Maël Marquet — [mael.marquet\@univ-grenoble-alpes.fr](mailto:mael.marquet@univ-grenoble-alpes.fr)\
**Affiliation :** GExiM (Grenoble Expertise in Metabolomics), TrEE (Translational Microbiology - Evolution - Engineering), UMR 5525 TIMC (Recherche Translationnelle et Innovation en Médecine et Complexité), Université Grenoble Alpes\
**License :** MIT\
**Status :** Active development

[Installation](#installation) · [Input Files](#inputs) · [How to Use](#usage)

------------------------------------------------------------------------

## Overview

This repository provides a dynamic and user-guided workflow with Shiny app for untargeted LC-MS/MS metabolomics data processing and analysis. The pipeline is designed to be reproducible, modular, and accessible to both beginner and advanced R users.

The workflow covers the full analysis chain : from `.mzML` file import to statistical analysis, with interactive Shiny-based guidance at key steps.

The complete workflow is summarized in the diagram below :

<p align="center">

<img src="assets/workflow_global.svg" alt="Global workflow for untargeted LC-MS/MS metabolomics" width="1000"/>

</p>

------------------------------------------------------------------------

## Requirements

### R version

This workflow requires **R 4.5.2**. The Docker image includes this version. For a local installation, follow the rig instructions below.

### Computational requirements

The computational resources required by the workflow depend on the number of `.mzML` files, the acquisition size, the number of detected features, and the number of samples.

The following values are indicative and can be adapted depending on the dataset and the processing strategy :

| Resource | Recommended |
|--------------------------------|----------------------------------------|
| Operating system | Windows / macOS / Linux |
| R version | R 4.5.2 |
| CPU | 8 cores / 16+ cores |
| RAM | 16 GB / 64 GB |
| Storage | SSD recommended ; sufficient space for `.mzML` data, intermediate files and results |
| Internet connection | Required for package installation and may be required for external annotation or database-dependent steps |
| GPU | Not required |

### Additional considerations

-   **RAM:** Large LC-MS/MS datasets, feature matrices, and parallel processing can require substantial memory.
-   **CPU:** Several steps can benefit from parallel computation, particularly feature processing and some statistical analyses.
-   **Storage:** Additional disk space is required for `.mzML` files, intermediate objects, checkpoints, and generated results.
-   **GPU:** GPU acceleration is not required for the current workflow.

### CRAN packages (local versions recorded in `renv.lock`)

The following packages are automatically installed and loaded by the main script :

| Package      | Role                                      |
|--------------|-------------------------------------------|
| renv         | Create Reproducible R Environments        |
| shiny        | Interactive interface                     |
| dplyr        | Data manipulation                         |
| ggplot2      | Data visualization                        |
| tidyr        | Data reshaping                            |
| stringr      | String manipulation                       |
| tibble       | Modern data frames                        |
| readxl       | Read Excel files                          |
| jsonlite     | JSON parsing                              |
| viridis      | Colorblind-friendly palettes              |
| ggrepel      | Non-overlapping labels                    |
| ggtext       | Text Rendering Support for ggplot2        |
| factoextra   | Multivariate visualization                |
| matrixStats  | Efficient matrix statistics               |
| e1071        | ML & stats tools                          |
| patchwork    | Combine ggplots                           |
| FactoMineR   | Multivariate analysis                     |
| vegan        | Ecological statistics (PERMANOVA)         |
| colourpicker | Color picker for Shiny                    |
| ggdendro     | Dendrogram plotting                       |
| circlize     | Circular visualization                    |
| cluster      | Clustering algorithms                     |
| ranger       | Random Forest                             |
| gridExtra    | Combine plots                             |
| lme4         | Mixed effects models                      |
| lmerTest     | Tests for mixed models                    |
| future       | Future parallel processing                |
| future.callr | Callr backend for future                  |
| parallelly   | Parallel backend utilities                |
| future.apply | Parallel apply functions                  |
| VIM          | Missing data visualization and imputation |
| reactable    | Interactive tables                        |
| caret        | Machine learning utilities                |
| openxlsx     | Write and style Excel files               |
| igraph       | Graph-based feature grouping              |
| ggsignif     | Significance Brackets for 'ggplot2'       |

### Bioconductor packages

| Package        | Role                                         |
|----------------|----------------------------------------------|
| mzR            | Mass spectrometry data access                |
| MSnbase        | MS data processing                           |
| xcms           | LC-MS preprocessing                          |
| BiocParallel   | Parallel computing                           |
| impute         | Missing value imputation                     |
| imputeLCMD     | Missing value imputation (LC-MS)             |
| ComplexHeatmap | Advanced heatmaps                            |
| ropls          | OPLS-DA / PLS-DA models                      |
| Spectra        | Manage and Access MS data                    |
| MsCoreUtils    | Mass spectrometry utilities                  |
| MsBackendMgf   | Import/export of MS/MS spectra in MGF format |
| MsBackendMsp   | Import/export of MS/MS spectra in MSP format |

------------------------------------------------------------------------

<a name="installation"></a>
<a name="installing-on-a-new-computer-step-by-step"></a>

## Installing on a new computer

Choose [Docker](#docker-setup) or [RStudio Desktop](#desktop-setup) &ensp;·&ensp; [Notes](#setup-notes)

<a name="docker-setup"></a>

### <img src="https://cdn.jsdelivr.net/gh/devicons/devicon@v2.17.0/icons/docker/docker-original.svg" width="33" height="33" align="absmiddle" alt=""> &nbsp; RStudio via Docker

`01` &nbsp; **Install and open Docker Desktop** &ensp; [Windows](https://docs.docker.com/desktop/setup/install/windows-install/) &ensp;·&ensp; [macOS](https://docs.docker.com/desktop/setup/install/mac-install/) &ensp;·&ensp; [Linux](https://docs.docker.com/desktop/setup/install/linux/)\
Windows requires [virtualization and WSL 2](#windows-wsl).

`02` &nbsp; **Download and extract the workflow**\
[GitHub](https://github.com/Mael-Marquet/Metabolomic-workflow-for-untargeted-LC-MS-MS) → **Code ▾** (green button) → **Download&nbsp;ZIP**\
**Windows** → right-click the ZIP → **Extract All** &ensp;·&ensp; **macOS** → double-click the ZIP

<a name="terminal-folder"></a>

`03` &nbsp; **Choose where to open the terminal**

- **Quick setup** → Open the terminal in the **extracted folder** containing `Main_Script.R` and `assets/`.
- **Separate study folder** → Create `Studie/`. Rename the extracted folder `Workflow` and move it into `Studie/`. Open the terminal in **`Studie/`**. [See the layout](#study-folder)

| System | Open a terminal in the chosen folder |
|:---|:---|
| **Windows** | File Explorer → <kbd>Alt</kbd> + <kbd>D</kbd> → type `powershell` → <kbd>Enter</kbd> |
| **macOS** | Terminal → `cd` + <kbd>Space</kbd> → drag in the folder → <kbd>Return</kbd> |
| **Linux** | Right-click → **Open in Terminal** |

`04` &nbsp; **Start RStudio Server** in that terminal. Run the command for your system.

**Windows** &ensp;·&ensp; PowerShell

```
docker run --rm -d --name metabolomics --platform linux/amd64 `
  -p 127.0.0.1:8787:8787 `
  --mount "type=bind,source=$($PWD.Path),target=/home/rstudio/project" `
  ghcr.io/mael-marquet/metabolomics-rstudio:0.1.0
```

**macOS / Linux** &ensp;·&ensp; Terminal

```
docker run --rm -d --name metabolomics --platform linux/amd64 \
  -p 127.0.0.1:8787:8787 \
  --mount "type=bind,source=$PWD,target=/home/rstudio/project" \
  ghcr.io/mael-marquet/metabolomics-rstudio:0.1.0
```

`05` &nbsp; **Get your password** from the line starting with `The password is set to`.

```
docker logs metabolomics
```

<a name="rstudio-login"></a>

`06` &nbsp; **Open [localhost:8787](http://localhost:8787)** in your browser.\
Sign in as `rstudio` with the password from step 5. If Shiny is blocked, [allow pop-ups for localhost](#shiny-popups).

> **Quick setup** → Files → project → `Main_Script.R`\
> **Studie** → Files → project → Workflow → `Main_Script.R`\
> [How to Use](#usage) &ensp;·&ensp; [Docker notes](#docker-notes)

<a name="desktop-setup"></a>

### <img src="https://cdn.jsdelivr.net/gh/devicons/devicon@v2.17.0/icons/rstudio/rstudio-original.svg" width="27" height="27" align="absmiddle" alt=""> &nbsp; RStudio Desktop

`01` &nbsp; **Install R 4.5.2**\
Install [rig](https://github.com/r-lib/rig), then run these commands in PowerShell or Terminal.

```
rig add 4.5.2
rig list
```

Run `rig default <name>` with the name from `rig list`, e.g. `rig default 4.5-arm64`.

`02` &nbsp; **Install build tools**

| System | Installation |
|:---|:---|
| **Windows** | [Rtools45](https://cran.r-project.org/bin/windows/Rtools/) → keep the default settings |
| **macOS** | [Xcode tools, gfortran and Homebrew](#mac-build-tools) → `brew install netcdf pkg-config` |
| **Linux** | Run the [Debian / Ubuntu commands](#linux-build-tools) |

`03` &nbsp; **Install [Git](https://git-scm.com/downloads) and [RStudio Desktop](https://posit.co/download/rstudio-desktop/)** (free).

`04` &nbsp; **Clone the repository**\
RStudio → **File** → **New Project** → **Version Control** → **Git**

```
https://github.com/Mael-Marquet/Metabolomic-workflow-for-untargeted-LC-MS-MS.git
```

Paste the URL → choose a folder → **Create Project**.

`05` &nbsp; **Activate renv**\
Check for `renv.lock` in **Files**, then run both lines in the **RStudio Console**.

```
install.packages("renv")
renv::activate()
```

`06` &nbsp; **Restore packages** in the **Console** after R restarts.

```
renv::restore()
```

> **Files** → `Main_Script.R`\
> [How to Use](#usage) &ensp;·&ensp; [Desktop notes](#desktop-notes)

<a name="setup-notes"></a>

## Optional setup notes

[Docker](#docker-notes) &ensp;·&ensp; [RStudio Desktop](#desktop-notes) &ensp;·&ensp; [↑ Installation](#installation)

<a name="docker-notes"></a>

### Docker

<a name="windows-wsl"></a>

#### First-time setup

**Windows · Intel or AMD**

1. **Task Manager → Performance → CPU** → check that virtualization is **Enabled**.
2. To install [WSL 2](https://learn.microsoft.com/en-us/windows/wsl/install) for the first time, open **PowerShell as administrator**.

   ```powershell
   wsl --install --no-distribution
   ```

3. Restart Windows if prompted. Run `wsl --update` in PowerShell.
4. Install Docker Desktop for **x86_64 (AMD64)**. Keep **WSL 2** selected if prompted.

**macOS · Apple silicon or Intel**

Check **Apple menu → About This Mac**. Download the matching installer, open `Docker.dmg` and drag Docker to **Applications**. On Apple silicon, emulation of the `linux/amd64` image can slow down processing.

**Linux · x86_64**

Follow the Docker Desktop instructions for your distribution.

Open Docker Desktop, finish setup and wait for the engine to start. [Back to Docker ↑](#docker-setup)

#### What Docker installs

**Environment** &nbsp; The [Docker image (0.1.0)](https://github.com/users/Mael-Marquet/packages/container/package/metabolomics-rstudio) includes RStudio Server, R 4.5.2, Bioconductor 3.22 and the R packages. Docker downloads it once and reuses it. RStudio runs on your computer. Analysis begins when you run a script.

**Scripts** &nbsp; Use an extracted ZIP or an existing clone. Docker shares the folder where you run `docker run` with RStudio at `/home/rstudio/project`. Save your work inside **project**.

<a name="study-folder"></a>

#### Keep scripts and results separate

Create a folder called `Studie`. Move the entire extracted folder into it and rename that inner folder `Workflow`. Keep `Main_Script.R`, the other scripts and `assets/` together.

```text
Studie/        ← Terminal here
├── Workflow/  ← Scripts
│   ├── Main_Script.R
│   ├── assets/
│   └── ...
└── analyse/   ← Made by Shiny
```

In RStudio, **Files → project** shows the contents of `Studie/`. Open **Workflow → Main_Script.R**. [Back to step 3](#terminal-folder)

<a name="shiny-popups"></a>

#### Allow Shiny pop-ups

If a Shiny window is blocked, stay on the RStudio tab. Allow pop-ups **only for** `http://localhost:8787`.

| Browser | Steps |
|:---|:---|
| **Safari** (Mac) | Safari → Settings for This Website → Pop-up Windows → **Allow** |
| **Chrome / Edge** (Windows) | Address bar → **Pop-up blocked** icon → **Always allow pop-ups and redirects** for this site → **Done** |

In Safari, you can also use **Safari → Settings → Websites → Pop-up Windows**. Set **localhost** to **Allow**.

Open the blocked window from the address bar or retry from the RStudio prompt. [Back to step 6](#rstudio-login)

#### Connection and version checks

**Docker engine** &nbsp; Run `docker info --format '{{.OSType}}'`. Expect `linux`. If you see `windows`, choose **Switch to Linux containers** in Docker Desktop.

**Password missing** &nbsp; Wait a few seconds and run `docker logs metabolomics` again.

**RStudio Console** &nbsp; Check your versions.

```
getRversion()           # 4.5.2
packageVersion("xcms")  # 4.8.0
```

`Main_Script.R` may flag package versions. For example, it expects `shiny` 1.12.1 and the image includes 1.14.0. Use `renv::restore()` only for the local RStudio Desktop installation.

#### Where to save your analysis

In Shiny, set **Project Root Directory** to `/home/rstudio/project/analyse` and click **Submit**. Use this same path for both layouts.

- **Quick setup** → `analyse/` appears beside `Main_Script.R`.
- **Separate study folder** → `Studie/analyse/` appears beside `Studie/Workflow/`.

| Files | Folder inside `analyse/` |
|:---|:---|
| Raw `.mzML` files | `mzML/mzML_data/` |
| Metadata template | `Metadata/` |
| Tables, charts and settings | `Results/` |
| Saved `.RData` files | `Rdata_checkpoint/` |

Copy your `.mzML` files when prompted. Use `analyse/Metadata/Metadata_Example.xlsx` as a template, then select your completed file under **Upload CSV or Excel file** in Shiny.

#### Stop and reopen RStudio

**Stop** &nbsp; Save your work in **project**, then run this in PowerShell or Terminal.

```
docker stop metabolomics
```

`--rm` removes the container when it stops. Files saved in **project** stay on your computer.

**Reopen** &nbsp; Start Docker Desktop and repeat [steps 3–6](#docker-setup) in the same folder. Each new container generates a new password.

<a name="desktop-notes"></a>

### RStudio Desktop

#### R 4.5.2

`renv.lock` records R 4.5.2 as the project version. [rig](https://github.com/r-lib/rig) lets you install it and switch between R versions. You can also install R 4.5.2 manually from [CRAN](https://cran.r-project.org/).

#### Build tools

Some packages, particularly Bioconductor packages, require compilation from source when a prebuilt binary is unavailable. The compiler and development libraries may need a separate installation.

**Windows**

Rtools45 matches R 4.5.x. Keep the default installation path and, if offered, the option to add Rtools to PATH.

<a name="mac-build-tools"></a>

**macOS**

If R builds `ncdf4` from source, install netCDF and `pkg-config` before running `renv::restore()`.

1. Run `xcode-select --install` in Terminal and install [gfortran](https://mac.r-project.org/tools/).
2. Install [Homebrew](https://brew.sh/). For the graphical installer, open the [latest release](https://github.com/Homebrew/brew/releases/latest) → **Assets** → download and open `Homebrew-x.y.z.pkg`. Alternatively, use Terminal.

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

3. Run `brew --version`. If Terminal reports `command not found`, add Homebrew to your PATH. On Apple silicon, run the commands below. On Intel, replace `/opt/homebrew/bin/brew` with `/usr/local/bin/brew` in both lines.

   ```bash
   echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
   eval "$(/opt/homebrew/bin/brew shellenv)"
   ```

4. Open a new Terminal window → run `brew install netcdf pkg-config` → restart RStudio if open.

<a name="linux-build-tools"></a>

**Debian / Ubuntu**

```
sudo apt update
sudo apt install build-essential gfortran libxml2-dev libcurl4-openssl-dev \
  libssl-dev libfontconfig1-dev libharfbuzz-dev libfribidi-dev \
  libfreetype6-dev libpng-dev libtiff5-dev libjpeg-dev libnetcdf-dev
```

For other distributions such as Fedora or Arch, check the equivalent package names in your package manager. [Back to RStudio Desktop ↑](#desktop-setup)

#### Clone from a terminal

RStudio Desktop uses Git to download the repository and opens it as an R project. You can also clone it directly from a terminal.

```
git clone https://github.com/Mael-Marquet/Metabolomic-workflow-for-untargeted-LC-MS-MS.git
```

In RStudio, choose **File → New Project → Existing Directory** and select the cloned folder.

#### Restore and check package versions

`renv.lock` records the package versions used during development. `renv::restore()` installs them in a project-specific library. The first restore can take a while, depending on your connection.

- If the first restore fails, check the error, install any missing build tools and run `renv::restore()` again.
- Run `renv::status()` to check for missing packages or version differences.
- The main script also uses `check_and_load()` to install missing packages. Use `renv::restore()` to match the recorded versions.

[↑ Installation](#installation) &ensp;·&ensp; [How to Use →](#usage)

------------------------------------------------------------------------

### External Tools and Databases

| Tool/Database | Role | Reference |
|---|---|---|
| [GNPS2 - Everything Bagel](https://gnps2.org) | Feature detection, alignment, and MS/MS analysis (local or online execution) | [GNPS2 Documentation](https://doi.org/10.64898/2026.08.17.744735) |
| [MSConvert](https://proteowizard.sourceforge.io/download.html) | Raw spectrometer data conversion to .mzML format | Part of ProteoWizard |

**Notes:**
- GNPS2 can be executed locally (recommended for data privacy) or through the online GNPS2 platform
- The workflow supports the Everything Bagel module for automated parameter optimization and feature detection
- MSConvert must be used externally before running the workflow (conversion is not integrated)

------------------------------------------------------------------------

<a name="inputs"></a>

## Input Files

The workflow expects the following input files:

### Raw data

-   `.mzML` files for LC-MS/MS raw data

### Metadata file

-   Format : **Excel (`.xlsx`)** or **CSV (`.csv`)**
-   The Shiny interface provides guidance for creating and validating this file
-   A guide containing instructions, along with an example, will be provided when the code is run.

------------------------------------------------------------------------

<a name="usage"></a>

## How to Use

### ⚡ Option 1 : Full Pipeline Execution (Recommended for processing)

Run the **complete workflow** in one go in RStudio :

1. Open `RUN_PIPELINE.R`
2. Press (**Ctrl+A**) + (**Ctrl+Enter**) to run the entire pipeline
3. Monitor progress in the console


### 🕵️ Option 2 : Step-by-step Execution (Recommended for learning / special needs)

For better understanding of each processing stage:

1. Open the main execution script `Main_Script.R` in RStudio.
2. Run the installation and loading section.
3. Follow the interactive Shiny windows when they appear.
4. Press **Submit** in each window to validate choices and save parameters.
5. Continue through the pipeline step by step.

*It is still recommended to run step by step at least once to understand each stage.*

------------------------------------------------------------------------

## User Guidance

A Shiny-based interface is included to help users:

-   Create or validate the metadata file
-   Follow step-by-step execution instructions
-   Understand the workflow structure
-   Navigate advanced or partial execution safely

------------------------------------------------------------------------

## Important Notes

-   **Do not modify the code during execution** unless you know what you are doing.

> ⚠️ **IMPORTANT:** All acquired samples must be at the same concentration.

-   Always press **Submit** when the figure or result you want to save is displayed.

-   Outputs are **saved automatically**.

-   `.RData` checkpoints are automatically saved and can be used to resume specific steps without restarting the entire workflow.

-   When a Shiny page becomes **grayed out**, the current step is finished. Close or leave the page and return to the R code to proceed with the next step.

To restore the data at a specific step :

``` r
load(file = "Rdata_checkpoint/'your_choice'.RData")
```

------------------------------------------------------------------------

## Outputs

At every step of the pipeline, three types of outputs are generated when applicable :

-   **Data** : processed feature tables
-   **Charts** : quality control and result plots
-   **Parameters** : parameters used at that step, for full traceability

Additional generated outputs include :

-   Normalization and drift correction results
-   Statistical analysis figures (PCA, heatmap, volcano plot, etc.)
-   Annotation tables
-   General summary report

All outputs are automatically saved and organized following the `Results/` directory structure (see below), mirroring each step of the workflow.

------------------------------------------------------------------------

## Root file directory structure

```         

"your_root_file_name"/
├── Metadata/
├── mzML/
│   ├── mzML_data/
│   └── mzML_diluted_QC/
├── Rdata_checkpoint/
└── Results/
    ├── Charts/
    │   ├── 1_Pre-processing/
    │   ├── 2_Processing/
    |   │   ├── 01_Quality Control/
    |   │   ├── 02_RT_filter/
    |   │   ├── 03_Blank-based_filter/
    |   │   ├── 04_Sample_Outlier_Exclusion/
    |   │   ├── 05_Missing_Value_Filter/
    |   │   ├── 06_Missing_Value_Imputation/
    |   │   ├── 07_Permissive_CV_pre_LOESS/
    |   │   ├── 08_Intra_Batch_Drift_Correction/
    |   │   ├── 09_Normalization/
    |   │   ├── 10_Strict_CV/
    |   │   ├── 11_Data_Transformation/
    |   │   └── 12_Data_Scaling/
    │   ├── 3_Annotation/
    │   ├── 4_Unsupervised_analyses/
    │   └── 5_Supervised_analyses/
    │
    ├── Data/
    │   ├── 1_Pre-processing/
    │   ├── 2_Processing/
    |   │   ├── 01_Quality Control/
    |   │   ├── 02_RT_filter/
    |   │   ├── 03_Blank-based_filter/
    |   │   ├── 04_Sample_Outlier_Exclusion/
    |   │   ├── 05_Missing_Value_Filter/
    |   │   ├── 06_Missing_Value_Imputation/
    |   │   ├── 07_Permissive_CV_pre_LOESS/
    |   │   ├── 08_Intra_Batch_Drift_Correction/
    |   │   ├── 09_Normalization/
    |   │   ├── 10_Strict_CV/
    |   │   ├── 11_Data_Transformation/
    |   │   └── 12_Data_Scaling/
    │   ├── 3_Annotation/
    │   ├── 4_Unsupervised_analyses/
    │   └── 5_Supervised_analyses/
    │
    └── Parameters/
        ├── 1_Pre-processing/
        ├── 2_Processing/
        │   ├── 01_Quality Control/
        │   ├── 02_RT_filter/
        │   ├── 03_Blank-based_filter/
        │   ├── 04_Sample_Outlier_Exclusion/
        │   ├── 05_Missing_Value_Filter/
        │   ├── 06_Missing_Value_Imputation/
        │   ├── 07_Permissive_CV_pre_LOESS/
        │   ├── 08_Intra_Batch_Drift_Correction/
        │   ├── 09_Normalization/
        │   ├── 10_Strict_CV/
        │   ├── 11_Data_Transformation/
        │   └── 12_Data_Scaling/
        ├── 3_Annotation/
        ├── 4_Unsupervised_analyses/
        └── 5_Supervised_analyses/
        
```

------------------------------------------------------------------------

## Limitations

### Scientific

- **Missing-value imputation**: QRILC assumes left-censored missingness. Imputation can affect subsequent results, and its uncertainty is not propagated into statistical tests.

- **Annotation and quantification**: Spectral matches may remain ambiguous, especially for isomers. Identification confidence depends on supporting retention-time and authentic-standard evidence. Intensities represent relative abundance, not calibrated concentrations.

- **PLS-DA / OPLS-DA**: Score-plot separation does not establish reliable discrimination. Two PLS components or one orthogonal OPLS component may be imposed when not retained by automatic selection. Permutation p-values concern internal Q2, not test BA; the BA standard deviation is not a confidence interval. Only successful resampling fits contribute to metrics.

- **Validation scope and sample independence**: Scaling and component selection use training data, but upstream preprocessing is not nested within validation. Outcome-dependent filtering can inflate performance estimates. Splits and permutations do not account for PairedID. Dependent samples and confounding require caution; predictive generalisation needs independent confirmation.

- **Paired / longitudinal analyses**: Small subject numbers limit mixed-model inference and statistical power. Subjects absent from either comparison group, and features with failed or singular model fits, are excluded.

- **VIP selection and multiple testing**: VIP scores and stability are descriptive measures. VIP-prefiltered volcano analyses reuse the same data, introducing selection bias not addressed by BH correction. BH is applied separately per tested feature set and hypothesis, without global correction across hypotheses.

### Pratical

-   **Raw data conversion** : Raw spectrometer data must be converted to `.mzML` format using an external tool (e.g. MSConvert) before running the workflow ; this conversion step is not integrated into the pipeline.
-   **Annotation** : Annotation using third-party spectral libraries requires an internet connection ; a local (in-house) database can be used as an offline alternative.
-   **Sequential execution** : The pipeline is designed to run sequentially, with each step depending on the previous one. Going back to an earlier step without fully understanding its impact on downstream checkpoints can lead to inconsistent results.
-   Example datasets are not yet included in the repository.

------------------------------------------------------------------------

## Acknowledgments

This project was developed with assistance from various tools and resources, including AI-assisted development for documentation and code review.

------------------------------------------------------------------------

## License

This project is licensed under the **MIT License**. See the [LICENSE](LICENSE) file for details.

------------------------------------------------------------------------

## Contact

**Maël Marquet**\
GExiM (Grenoble Expertise in Metabolomics)\
TrEE (Translational Microbiology - Evolution - Engineering)\
UMR 5525 TIMC, Université Grenoble Alpes\
[mael.marquet\@univ-grenoble-alpes.fr](mailto:mael.marquet@univ-grenoble-alpes.fr)

For questions, suggestions, or collaboration, feel free to reach out by email or open an issue on GitHub once the repository is made public.
