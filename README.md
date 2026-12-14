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

### Installing on a new computer (step-by-step)

Choose **one** method. **Docker** opens RStudio in your browser with the packages already installed. **RStudio Desktop** uses a local installation of R and the packages listed in `renv.lock`.

#### Option A — Docker with RStudio Server

The [Docker image (version 0.1.0)](https://github.com/users/Mael-Marquet/packages/container/package/metabolomics-rstudio) includes **R 4.5.2**, **Bioconductor 3.22** and **RStudio Server**. RStudio runs on your computer. The analysis starts only when you run a script.

**1. Install Docker**

Follow the instructions for your operating system.

-   **Windows (Intel or AMD)** — In **Task Manager → Performance → CPU**, check that **Virtualization** is enabled. To install [WSL 2](https://learn.microsoft.com/en-us/windows/wsl/install) for the first time, run this command in **PowerShell as administrator**.

    ```powershell
    wsl --install --no-distribution
    ```

    Restart Windows if prompted. Run `wsl --update` in PowerShell. Download [Docker Desktop for Windows](https://docs.docker.com/desktop/setup/install/windows-install/) for **x86_64 (AMD64)**, run the installer and keep **WSL 2** selected if prompted.

-   **macOS** — Check **Apple menu → About This Mac**. Download [Docker Desktop for Mac](https://docs.docker.com/desktop/setup/install/mac-install/) for **Apple silicon** or **Intel**, open `Docker.dmg` and drag Docker to **Applications**. On Apple silicon, Docker runs this `linux/amd64` image through emulation, which can slow down processing.

-   **Linux (x86_64)** — Select your distribution in the [Docker Desktop for Linux installation guide](https://docs.docker.com/desktop/setup/install/linux/) and follow the installation steps.

Open **Docker Desktop**, complete the initial setup and wait for the Docker engine to start.

**2. Download the workflow and open a terminal**

The workflow scripts come with the repository. On its GitHub page, click **Code → Download ZIP** or use a copy of the ZIP shared with you. **Extract the archive** before continuing. If you already cloned the repository, use your local copy.

Find the folder that contains `Main_Script.R` and `assets/`. Open a terminal **in that folder** so Docker can share it with RStudio.

-   **Windows** — In File Explorer, press **Alt+D**, type `powershell` and press **Enter**.
-   **macOS** — Open Terminal, type `cd` followed by a space, drag the folder from Finder into Terminal and press **Return**.
-   **Linux** — Right-click inside the folder and select **Open in Terminal**.

Check that Docker is ready by running the following command in this terminal.

```bash
docker info --format '{{.OSType}}'
```

The expected output is `linux`. If you see `windows`, choose **Switch to Linux containers** from the Docker Desktop menu.

**3. Start RStudio Server**

Copy the entire command for your operating system. Docker downloads the image on the first run and reuses it on subsequent runs.

**Windows — PowerShell**

```powershell
docker run --rm -d --name metabolomics --platform linux/amd64 `
  -p 127.0.0.1:8787:8787 `
  --mount "type=bind,source=$($PWD.Path),target=/home/rstudio/project" `
  ghcr.io/mael-marquet/metabolomics-rstudio:0.1.0
```

**macOS / Linux — Terminal**

```bash
docker run --rm -d --name metabolomics --platform linux/amd64 \
  -p 127.0.0.1:8787:8787 \
  --mount "type=bind,source=$PWD,target=/home/rstudio/project" \
  ghcr.io/mael-marquet/metabolomics-rstudio:0.1.0
```

**4. Sign in to RStudio**

Display the login details in the same terminal.

```bash
docker logs metabolomics
```

1. Find the line beginning with `The password is set to`. If it has not appeared yet, wait a few seconds and run the command again.
2. Open [http://localhost:8787](http://localhost:8787) in your browser. Sign in as **`rstudio`** using the password from the logs.
3. In the **Files** pane, click **project**. You should see the scripts from the folder you opened in step 2.

To check the installation, run these two lines in the **RStudio Console**.

```r
getRversion()
packageVersion("xcms")
```

You should see `4.5.2` and `4.8.0`, respectively.

> **Setup is complete.** When you are ready to start an analysis, see [How to Use](#usage) to run the full workflow or work step by step.
>
> **Package versions** — `Main_Script.R` may display version warnings. For example, it expects `shiny` 1.12.1 and the image includes 1.14.0. The `renv::restore()` step applies only to the local installation.

**5. Choose where to save your analysis**

When the Shiny window asks for the **Project Root Directory**, enter `/home/rstudio/project/analyse`. The workflow creates the `analyse` folder on your computer, next to `Main_Script.R`.

| Task | Location in your workflow folder |
|---|---|
| Copy your `.mzML` files when prompted | `analyse/mzML/mzML_data/` |
| Find the example metadata file | `analyse/Metadata/Metadata_Example.xlsx` |
| Check saved tables, charts and parameters | `analyse/Results/` |
| Find the `.RData` checkpoints | `analyse/Rdata_checkpoint/` |

In Shiny, select your completed metadata file under **Upload CSV or Excel file**.

**6. Stop and reopen RStudio**

Save your work in **project**, then run the following command in PowerShell or Terminal.

```bash
docker stop metabolomics
```

The `--rm` option removes the container when it stops. Files saved under **project** stay on your computer.

To reopen RStudio, start Docker Desktop, open a terminal in the same workflow folder and repeat **steps 3 and 4**. Each new container generates a new password.

#### Option B — RStudio Desktop

**1. Install R**

**Recommended : use [rig](https://github.com/r-lib/rig)**, a lightweight R version manager. It installs the exact version required (**R 4.5.2**) and lets you switch between R versions on the same machine without conflicts — useful since `renv.lock` pins this project to R 4.5.2 specifically.

``` bash
# install rig for your OS following the link above, then open a terminal or command prompt and run the following commands :
rig add 4.5.2
rig list
rig default "name associated with the version in the rig list" # Example : rig default 4.5-arm64
```

*Alternative :* Download and install R 4.5.2 manually from [CRAN](https://cran.r-project.org/) (choose your operating system — Windows, macOS, or Linux).

**2. Install compiler tools**

Some packages (particularly Bioconductor ones) may not have a pre-compiled binary available and need to be built from source. This requires a compiler toolchain, which is **not installed by default** on any operating system.

-   **Windows** : download and install [Rtools45](https://cran.r-project.org/bin/windows/Rtools/) (matching R 4.5.x). During installation, keep the default option to add Rtools to the system PATH.

- **macOS** : install the Xcode Command Line Tools, the Fortran compiler
  [(gfortran)](https://mac.r-project.org/tools/), and
  [Homebrew](https://brew.sh/), then use Homebrew to install the netCDF
  library (required by `ncdf4` when it is compiled from source).
  
  > **Note about `ncdf4`** : this package may cause problems during
    > `renv::restore()` on macOS if it needs to be compiled from source.
    > To avoid restoration issues, install the netCDF library and `pkg-config`
    > **before running `renv::restore()`**. Follow the steps below :

    **1. Xcode Command Line Tools** (Terminal app) :

    ```bash
    xcode-select --install
    ```

    **2. Homebrew** (choose one option) :

    - *Option A, graphical installer (recommended for beginners)* : download the `.pkg` file (`Homebrew-x.y.z.pkg`) from the [latest Homebrew release on GitHub](https://github.com/Homebrew/brew/releases/latest) (section *Assets*), then double-click it and follow the installation steps.
    - *Option B, command line* :

      ```bash
      /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
      ```

    **3. Check that Homebrew works** :

    ```bash
    brew --version
    ```

    If the result is "command not found", add Homebrew to your PATH (Apple Silicon shown below; on Intel Macs use `/usr/local/bin/brew`), then open a new Terminal window :

    ```bash
    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
    eval "$(/opt/homebrew/bin/brew shellenv)"
    ```

    **4. netCDF library** :

    ```bash
    brew install netcdf pkg-config
    ```

    Then **restart RStudio** so that the new tools are detected.

-   **Linux (Debian/Ubuntu)** : install a compiler and the development libraries required by several Bioconductor packages :

    ```bash
    # Open a terminal or command prompt and run the following commands :
    sudo apt update
    sudo apt install build-essential gfortran libxml2-dev libcurl4-openssl-dev \
      libssl-dev libfontconfig1-dev libharfbuzz-dev libfribidi-dev \
      libfreetype6-dev libpng-dev libtiff5-dev libjpeg-dev libnetcdf-dev
    ```

    Package names may differ slightly on other distributions (Fedora, Arch, etc.) — check your package manager.
    
**3. Install RStudio**

Download and install [RStudio Desktop](https://posit.co/download/rstudio-desktop/) (free version). This is the interface you will use to run R code.

**4. Install Git**

Git is required to download (clone) the repository from GitHub. Download and install [Git](https://git-scm.com/downloads).

**5. Clone the repository**

Open RStudio, then go to **File \> New Project \> Version Control \> Git**, and paste the repository URL :

```         
https://github.com/Mael-Marquet/Metabolomic-workflow-for-untargeted-LC-MS-MS.git
```

Choose a folder on your computer and click **Create Project**. RStudio will download the repository and open it automatically.

*Alternatively, run* `git clone https://github.com/Mael-Marquet/Metabolomic-workflow-for-untargeted-LC-MS-MS.git` *in a terminal. In RStudio, select **File → New Project → Existing Directory** and choose the cloned folder.*

**6. Restore the exact package environment**

The repository includes a `renv.lock` file that records the exact version of every package used during development, so your environment matches the one this workflow was built and tested on.

Check that you can see `renv.lock` at the project root in the **Files** pane. In the **RStudio Console**, install `renv` and activate it for this project.

```r
install.packages("renv")
renv::activate()
```

After the R session restarts, restore the packages listed in `renv.lock`.

```r
renv::restore()
```

This installs every package at the correct version into a project-local library. It can take a while the first time, depending on your connection.
> **Note :** `renv::restore()` sometimes needs to be run twice to complete successfully. If errors appear after the first run, simply run `renv::restore()` again.
You can run `renv::status()` afterwards to check that everything is in sync and no package is missing.

This step is recommended — the `check_and_load()` function in the main script can also install missing packages on its own. Use `renv::restore()` only if you need a guaranteed identical environment to the one used for development.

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
