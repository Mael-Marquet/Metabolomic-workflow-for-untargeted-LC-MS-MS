########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

# Metadata Example Creation

create_metadata_example <- function(metadata_folder) {
  
  example_df <- data.frame(
    
    
    MassiveID     = c("MSV000080673", "MSV000080673", "MSV000080673", "MSV000080673", "MSV000080673",
                      "MSV000080673", "MSV000080673", "MSV000080673", "MSV000080673", "MSV000080673",
                      "MSV000080673", "MSV000080673", "MSV000080673", "MSV000080673", "MSV000080673",
                      "MSV000080673", "MSV000080673", "MSV000080673", "MSV000080673", "MSV000080673",
                      "MSV000080673", "MSV000080673", "MSV000080673", "MSV000080673"),
    
    Country       = c("France", "France", "France", "France", "France",
                      "France", "France", "France", "France", "France",
                      "France", "France", "France", "France", "France",
                      "France", "France", "France", "France", "France",
                      "France", "France", "France", "France"),
    
    YearOfAnalysis = c("2025", "2025", "2025", "2025", "2025",
                       "2025", "2025", "2025", "2025", "2025",
                       "2025", "2025", "2025", "2025", "2025",
                       "2025", "2025", "2025", "2025", "2025",
                       "2025", "2025", "2025", "2025"),
    
    MassSpectrometer = c("Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634",
                         "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634",
                         "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634",
                         "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634",
                         "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634", "Q Exactive Plus|MS:1002634"),
    
    SampleCollectionMethod = c("swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)",
                               "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)",
                               "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)",
                               "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)",
                               "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)", "swabs, solution (95% EtOH)"),
    
    SampleExtractionMethod = c("methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)",
                               "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)",
                               "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)",
                               "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)",
                               "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)", "methanol-water (4:1)"),
    
    IonizationSourceAndPolarity = c("electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)",
                                    "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)",
                                    "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)",
                                    "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)",
                                    "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)", "electrospray ionization (positive)"),
    
    ChromatographyAndPhase = c("reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)",
                               "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)",
                               "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)",
                               "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)",
                               "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)", "reverse phase (C18)"),
    
    NCBITaxonomy          = c("9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens",
                              "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens",
                              "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens",
                              "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens",
                              "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens", "9606|Homo sapiens"),
    
    UBERONBodyPartName    = c("blood plasma", "blood plasma", "blood plasma", "blood plasma", "blood plasma",
                              "blood plasma", "blood plasma", "blood plasma", "blood plasma", "blood plasma",
                              "blood plasma", "blood plasma", "blood plasma", "blood plasma", "blood plasma",
                              "blood plasma", "blood plasma", "blood plasma", "blood plasma", "blood plasma",
                              "blood plasma", "blood plasma", "blood plasma", "blood plasma"),
    
    HealthStatus          = c("chronic illness", "chronic illness", "chronic illness", "chronic illness", "chronic illness",
                              "chronic illness", "chronic illness", "chronic illness", "chronic illness", "chronic illness",
                              "chronic illness", "chronic illness", "chronic illness", "chronic illness", "chronic illness",
                              "chronic illness", "chronic illness", "chronic illness", "chronic illness", "chronic illness",
                              "chronic illness", "chronic illness", "chronic illness", "chronic illness"),
    
    DOIDCommonName        = c("cystic fibrosis", "cystic fibrosis", "cystic fibrosis", "cystic fibrosis", "cystic fibrosis",
                              "cystic fibrosis", "cystic fibrosis", "cystic fibrosis", "cystic fibrosis", "cystic fibrosis",
                              "cystic fibrosis", "cystic fibrosis", "cystic fibrosis", "cystic fibrosis", "cystic fibrosis",
                              "cystic fibrosis", "cystic fibrosis", "cystic fibrosis", "cystic fibrosis", "cystic fibrosis",
                              "cystic fibrosis", "cystic fibrosis", "cystic fibrosis", "cystic fibrosis"),
    
    filename       = c("QC01.mzML", "1M0.mzML", "QCdil16_a.mzML", "QCdil8_a.mzML", "QCdil4_a.mzML",
                       "5M0.mzML", "Blank01.mzML", "2M0.mzML", "QC02.mzML", "4M0.mzML",
                       "3M0.mzML", "1M3.mzML", "5M3.mzML", "QC03.mzML", "Blank02.mzML",
                       "2M3.mzML", "6M0.mzML", "3M6.mzML", "4M6.mzML", "QC04.mzML",
                       "5M12.mzML", "6M6.mzML", "3M12.mzML", "QC05.mzML"),
    
    SampleName     = c("QC01", "1M0", "QCdil16_a", "QCdil8_a", "QCdil4_a",
                       "5M0", "Blank01", "2M0", "QC02", "4M0",
                       "3M0", "1M3", "5M3", "QC03", "Blank02",
                       "2M3", "6M0", "3M6", "4M6", "QC04",
                       "5M12", "6M6", "3M12", "QC05"),
    
    SampleType     = c("pool_QC", "Bio", "pool_Qcdil", "pool_Qcdil", "pool_Qcdil",
                       "Bio", "blank_analysis", "Bio", "pool_QC", "Bio",
                       "Bio", "Bio", "Bio", "pool_QC", "blank_analysis",
                       "Bio", "Bio", "Bio", "Bio", "pool_QC",
                       "Bio", "Bio", "Bio", "pool_QC"),
    
    Group          = c(NA_character_, "Not Treated", NA_character_, NA_character_, NA_character_,
                       "Not Treated", NA_character_, "Not Treated", NA_character_, "Not Treated",
                       "Not Treated", "Treated", "Treated", NA_character_, NA_character_,
                       "Treated", "Not Treated", "Treated", "Treated", NA_character_,
                       "Treated", "Treated", "Treated", NA_character_),
    
    Batch          = c(1,1,1,1,1, 1,1,1,1,2, 2,1,1,2,2, 1,2,2,2,2, 1,2,2,2),
    
    OrderInjection = c(1,3,5,7,9, 11,13,15,17,19, 21,23,25,27,29, 31,33,35,37,39, 41,43,45,47),
    
    PairedID       = c(NA_real_,1,NA_real_,NA_real_,NA_real_, 5,NA_real_,2,NA_real_,4,
                       3,1,5,NA_real_,NA_real_, 2,6,3,4,NA_real_, 5,6,3,NA_real_),
    
    Longitudinal_TimePoint = c(NA_real_, "M0", NA_real_, NA_real_, NA_real_,
                               "M0", NA_real_, "M0", NA_real_, "M0",
                               "M0", "M3", "M3", NA_real_, NA_real_,
                               "M3", "M0", "M6", "M6", NA_real_,
                               "M12", "M6", "M12", NA_real_),
    
    Hypothesis_1   = c(NA_character_,"Responder",NA_character_,NA_character_,NA_character_,"Responder",NA_character_,
                       "Non-Responder",NA_character_,"Responder","Responder","Responder","Non-Responder",NA_character_,
                       NA_character_, "Non-Responder","Non-Responder","Non-Responder","Responder",
                       NA_character_,"Non-Responder","Responder","Responder",NA_character_),
    
    Hypothesis_2   = c(NA_character_,"Mild",NA_character_,NA_character_,NA_character_,"Mild",NA_character_,"Severe",
                       NA_character_,"Severe","Moderate",NA_character_,NA_character_,NA_character_,
                       NA_character_, NA_character_,"Moderate",NA_character_,NA_character_,NA_character_,
                       NA_character_,NA_character_,NA_character_,NA_character_),
    
    stringsAsFactors = FALSE
  )
  
  # ── Column categories ─────────────────────────────────────────────────────
  # required_cols     : checked/read by get_metadata_table() -> the app will fail without them
  # recommended_cols  : everything else -> ReDU/GNPS2 format, useful for a MassIVE deposit
  #                     but not used by the R code
  
  required_cols <- c("filename", "Country", "YearOfAnalysis", "SampleName", "SampleType",
                     "Group", "OrderInjection", "PairedID", "Longitudinal_TimePoint",
                     "Batch", "Hypothesis_1")
  
  recommended_cols <- setdiff(names(example_df), required_cols)
  
  col_index <- function(cols) which(names(example_df) %in% cols)
  
  wb <- openxlsx::createWorkbook()
  openxlsx::addWorksheet(wb, "Metadata_Example")
  
  # ── Header styles ─────────────────────────────────────────────────────────
  
  header_style_required <- openxlsx::createStyle(
    fontColour     = "#FFFFFF",
    fgFill         = "red2",
    halign         = "CENTER",
    textDecoration = "bold",
    border         = "TopBottomLeftRight"
  )
  
  header_style_recommended <- openxlsx::createStyle(
    fontColour     = "#FFFFFF",
    fgFill         = "cyan4",
    halign         = "CENTER",
    textDecoration = "bold",
    border         = "TopBottomLeftRight"
  )
  
  openxlsx::writeData(wb, "Metadata_Example", example_df, headerStyle = header_style_required)
  
  openxlsx::addStyle(wb, "Metadata_Example", header_style_required,
                     rows = 1, cols = col_index(required_cols), gridExpand = TRUE)
  openxlsx::addStyle(wb, "Metadata_Example", header_style_recommended,
                     rows = 1, cols = col_index(recommended_cols), gridExpand = TRUE)
  
  # ── Align all cells to the centre ───────────────────────────────────
  
  openxlsx::addStyle(wb, "Metadata_Example",
                     style      = openxlsx::createStyle(halign = "CENTER", border = "TopBottomLeftRight",
                                                        borderColour = "#AAAAAA"),
                     rows       = 2:2000,
                     cols       = 1:ncol(example_df),
                     gridExpand = TRUE)
  
  # ── Conditional formatting by SampleType ────────────────────────────────────
  
  sample_type_col        <- which(names(example_df) == "SampleType")
  sample_type_col_letter <- openxlsx::int2col(sample_type_col)
  
  cf_styles <- list(
    "Bio"            = openxlsx::createStyle(bgFill = "#EAF4FB"),
    "pool_QC"        = openxlsx::createStyle(bgFill = "#FFF9E6"),
    "blank_analysis" = openxlsx::createStyle(bgFill = "#FCE8E8"),
    "pool_Qcdil"     = openxlsx::createStyle(bgFill = "#EDE8FC")
  )
  
  for (type in names(cf_styles)) {
    openxlsx::conditionalFormatting(
      wb, "Metadata_Example",
      cols  = 1:ncol(example_df),
      rows  = 2:2000,
      rule  = paste0('$', sample_type_col_letter, '2="', type, '"'),
      style = cf_styles[[type]]
    )
  }
  
  # ── Data validation : SampleType drop-down list (fixed column reference) ──
  
  openxlsx::dataValidation(
    wb, "Metadata_Example",
    cols  = sample_type_col, rows = 2:2000,
    type  = "list",
    value = '"Bio,pool_QC,blank_analysis,pool_Qcdil"'
  )
  
  # ── Final formatting ─────────────────────────────────────────────────────
  
  openxlsx::setColWidths(wb, "Metadata_Example", cols = 1:ncol(example_df), widths = "auto")
  openxlsx::freezePane(wb, "Metadata_Example", firstRow = TRUE)
  
  out_path <- file.path(metadata_folder, "Metadata_Example.xlsx")
  openxlsx::saveWorkbook(wb, out_path, overwrite = TRUE)
  message("✔ Metadata example saved → ", out_path)
}

########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#' Function to select the pre-processing method (XCMS or GNPS2 Everything Bagel)
#'  and load the Everything Bagel aligned_features table if selected
#'
#' @param param_folder Folder path to save parameters
#' @param data_folder  Folder to save the loaded table
#' @return List with is_EB (logical) and, if TRUE, the loaded aligned_features
#'         data frame. NULL if canceled by the user.
#'

select_preprocessing_method <- function(param_folder, data_folder) {
  
  # Internal function for the Shiny interface
  
  run_preprocessing_gui <- function() {
    
    options(shiny.maxRequestSize = 50 * 1024^2)  # 50 Mo max
    
    ui <- fluidPage(
      tags$head(tags$style(HTML("
        body { font-family: 'Segoe UI', Arial, sans-serif; }
        .well { background-color: #f7f9fb; border-radius: 8px; }
        h4 { color: #2c3e50; }
        .btn-success { background-color: #27ae60; border-color: #27ae60; }
        a { color: #2980b9; }
      "))),
      titlePanel(" Pre-processing method selection"),
      sidebarLayout(
        sidebarPanel(
          checkboxInput(
            inputId = "is_EB",
            label   = tags$b("Use the Everything Bagel (GNPS2) feature finder instead of XCMS ?"),
            value   = TRUE
          ),
          conditionalPanel(
            condition = "input.is_EB == true",
            br(),
            fileInput(
              inputId = "eb_file",
              label   = "Upload the Everything Bagel feature table (aligned_features.csv)",
              accept  = c(".csv", ".tsv", ".txt", ".xlsx", ".xls")
            ),
            fileInput(
              inputId = "eb_mgf_file",
              label   = "Upload the Everything Bagel file (aligned_features.mgf)",
              accept  = c(".mgf")
            )
          ),
          br(),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4(icon("dna"), " XCMS"),
          p("XCMS is a widely used R package for feature detection, retention-time alignment, ",
            "and grouping of LC-MS data. It typically requires iterative manual parameter tuning ",
            "to reach good performance."),
          
          conditionalPanel(
            condition = "input.is_EB == true",
            hr(),
            h4(icon("bolt"), " Everything Bagel (EB) - GNPS2"),
            p("The Everything Bagel feature finder is an open-source, ultra-fast feature finding ",
              "tool for untargeted LC-MS metabolomics, built in Rust and integrated in the GNPS2 ",
              "infrastructure."),
            p("EB automatically determines its own parameters from the input data, removing the ",
              "need for manual optimization, and combines feature detection, retention-time ",
              "alignment, gap-filling, and feature grouping (isotope, adduct and in-source ",
              "fragment calling) in a single fast workflow."),
            p("Benchmarked against XCMS and MassCube, EB reached comparable or better sensitivity ",
              "and quantitative accuracy while using up to 150 times fewer CPU-hours and up to ",
              "113 times less wall time."),
            p("The aligned_features table contains the quantified consensus feature table, while ",
              "the aligned_features.mgf file contains the consensus MS/MS spectra grouped to each ",
              "feature, used downstream for library annotation and molecular networking."),
            p("EB is accessible as a command-line tool, a desktop app, a web app (",
              tags$a(href = "https://featurefinding.gnps2.org", "featurefinding.gnps2.org", target = "_blank"),
              "), and a GNPS2 Nextflow workflow."),
            tags$div(style = "margin-top:10px; font-size:90%; color:#7f8c8d;",
                     "Reference : Shin et al., The Everything Bagel Feature Finder, bioRxiv 2026. ",
                     tags$a(href = "https://doi.org/10.64898/2026.08.17.744735",
                            "https://doi.org/10.64898/2026.08.17.744735", target = "_blank"))
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$submit, {
        
        if (!isTRUE(input$is_EB)) {
          stopApp(list(is_EB = FALSE))
        } else {
          if (is.null(input$eb_file)) {
            showNotification("Please upload the Everything Bagel aligned_features table first.", type = "error")
            return(NULL)
          }
          if (is.null(input$eb_mgf_file)) {
            showNotification("Please upload the Everything Bagel aligned_features.mgf file first.", type = "error")
            return(NULL)
          }
          stopApp(list(
            is_EB     = TRUE,
            file_path = input$eb_file$datapath,
            file_name = input$eb_file$name,
            mgf_path  = input$eb_mgf_file$datapath,
            mgf_name  = input$eb_mgf_file$name
          ))
        }
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  register(SerialParam())
  
  # Run the GUI and retrieve the user choice
  
  choice <- run_preprocessing_gui()
  
  if (is.null(choice)) {
    message("Pre-processing method selection canceled by user.")
    return(NULL)
  }
  
  # Check if the user chose XCMS instead of Everything Bagel
  
  if (!isTRUE(choice$is_EB)) {
    message("XCMS selected for pre-processing.")
    return(list(is_EB = FALSE))
  }
  
  
  # Load the aligned_features table
  
  ext <- tolower(tools::file_ext(choice$file_name))
  
  aligned_features <- switch(
    ext,
    "xlsx" = readxl::read_excel(choice$file_path),
    "xls"  = readxl::read_excel(choice$file_path),
    "tsv"  = read.delim(choice$file_path, sep = "\t", check.names = FALSE, stringsAsFactors = FALSE),
    "txt"  = read.delim(choice$file_path, sep = "\t", check.names = FALSE, stringsAsFactors = FALSE),
    "csv"  = read.csv(choice$file_path, check.names = FALSE, stringsAsFactors = FALSE),
    stop("Unsupported file extension for the Everything Bagel aligned_features table : ", ext)
  )
  aligned_features <- as.data.frame(aligned_features)
  
  message("Everything Bagel aligned_features table loaded : ", nrow(aligned_features), " features.\n")
  
  
  # Load consensus MS/MS spectra
  
  if (file.exists(choice$mgf_path) && file.info(choice$mgf_path)$size > 0) {
    consensus_mgf <- Spectra(choice$mgf_path, source = MsBackendMgf())
  } else {
    consensus_mgf <- Spectra()
  }
  
  message("Consensus MGF loaded : ", length(consensus_mgf), " MS/MS spectra.\n")
  
  
  # Export : loaded aligned_features table and consensus MGF
  
  export_dir <- file.path(data_folder, "1_Pre-processing", "Everything_Bagel")
  dir.create(export_dir, recursive = TRUE, showWarnings = FALSE)
  
  write.csv(aligned_features, file.path(export_dir, "EB_aligned_features.csv"), row.names = FALSE)
  message("Aligned features table exported : ", file.path(export_dir, "EB_aligned_features.csv"), "\n")
  
  mgf_export_path <- file.path(export_dir, "EB_consensus_mgf.mgf")
  
  if (length(consensus_mgf) > 0) {
    file.copy(choice$mgf_path, mgf_export_path, overwrite = TRUE)
  } else {
    file.create(mgf_export_path)
  }
  
  message("Consensus MGF exported : ", mgf_export_path, "\n")
  
  
  # Save parameters
  
  param_dir <- file.path(param_folder, "1_Pre-processing", "Everything_Bagel")
  dir.create(param_dir, recursive = TRUE, showWarnings = FALSE)
  
  write_json(
    list(is_EB = TRUE, eb_file = choice$file_name, eb_mgf_file = choice$mgf_name),
    pretty = TRUE, auto_unbox = TRUE,
    path = file.path(param_dir, "Preprocessing_method_Param.json")
  )
  
  
  # Return results
  
  list(is_EB = TRUE, aligned_features = aligned_features, ms2_consensus = consensus_mgf)
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#' Get standards parameters
#'
#' @param defaults Optional list of default parameters
#' @return List of standard parameters
#' 

get_standards <- function(defaults = list()) {
  
  `%||%` <- function(a, b) if (!is.null(a)) a else b
  
  # Default standards
  
  if (length(defaults) == 0) {
    defaults <- list(
      DL_Leucine_d10 = list(rt = c(120, 160), mz = c(142.16, 142.17), theo = 142.164672),
      L_Tryptophan_2_4_5_6_7_d5 = list(rt = c(365, 395), mz = c(210.123, 210.133), theo = 210.128537),
      DL_Phenyl_d5_alanine = list(rt = c(270, 320), mz = c(171.113, 171.121), theo = 171.117638)
    )
  }
  
  ui <- fluidPage(
    titlePanel("Standard Parameters Input"),
    sidebarLayout(
      sidebarPanel(
        numericInput("n_std", tags$span(style = "font-weight:bold; font-size:20px;",
                                        "Number of standards in your study :"), value = length(defaults), min = 0, step = 1),
        uiOutput("standards_ui"),
        actionButton("submit", "Submit", class = "btn-success")
      ),
      mainPanel(
        h4(tags$b("Usage")),
        p("Here, standards are used to verify peak picking, alignment and grouping. On their own, they do not provide a complete picture of the compounds, but they do give a rough idea. It is therefore advisable to distribute the standards across the entire m/z range of the measurements."),
        p("If you do not have any internal standards, this does not affect the rest of the workflow (although it is recommended). Enter 0 to skip standard checks."),
        br(),
        h4("Parameter Description"),
        tags$b("Standard name"),
        p("Defines the name of the reference compound used."),
        tags$b("Retention time (RT)"),
        p("Defines the expected retention time window in seconds where the compound is detected."),
        tags$b("m/z range"),
        p("Defines the observed mass-to-charge ratio interval used to detect the compound signal."),
        tags$b("Theoretical m/z"),
        p("Defines the expected exact mass-to-charge ratio of the compound based on its chemical formula.")
      )
    )
  )
  
  server <- function(input, output, session) {
    output$standards_ui <- renderUI({
      n <- input$n_std
      req(n >= 0)
      std_names <- names(defaults)
      lapply(seq_len(n), function(i) {
        std <- if(i <= length(defaults)) std_names[i] else paste0("Standard_", i)
        tagList(
          textInput(paste0("name_", i), "Standard Name :", value = std),
          numericInput(paste0("rt_min_", i), "RT min [s] :", value = if(i <= length(defaults)) defaults[[std]]$rt[1] else 0),
          numericInput(paste0("rt_max_", i), "RT max [s] :", value = if(i <= length(defaults)) defaults[[std]]$rt[2] else 0),
          numericInput(paste0("mz_min_", i), "m/z min :", value = if(i <= length(defaults)) defaults[[std]]$mz[1] else 0),
          numericInput(paste0("mz_max_", i), "m/z max :", value = if(i <= length(defaults)) defaults[[std]]$mz[2] else 0),
          numericInput(paste0("theo_", i), "Theoretical m/z :", value = if(i <= length(defaults)) defaults[[std]]$theo else 0),
          div(style = "border-top: 1px solid #888; margin-top: 10px; margin-bottom: 10px;")
        )
      })
    })
    
    observeEvent(input$submit, {
      n <- input$n_std
      req(n >= 0)
      res <- list()
      for (i in seq_len(n)) {
        name <- input[[paste0("name_", i)]]
        res[[name]] <- list(
          rt = c(input[[paste0("rt_min_", i)]], input[[paste0("rt_max_", i)]]),
          mz = c(input[[paste0("mz_min_", i)]], input[[paste0("mz_max_", i)]]),
          theo = input[[paste0("theo_", i)]]
        )
      }
      stopApp(res)
    })
    
    observeEvent(input$exit, { stopApp(NULL) })
  }
  
  runApp(shinyApp(ui, server), launch.browser = TRUE)
}



########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#' Peak Picking and Standards Visualization Function
#'
#' @param file_list_tot List of mzML file paths
#' @param param_folder Folder path to save parameters
#' @param defaults Optional list of default parameters
#' @param standards List of standard parameters
#' @return List containing peak picking results and standard plots
#' 

perform_peak_picking_centwave <- function(file_list_tot, param_folder, defaults = list(), standards) {
  
  `%||%` <- function(a, b) if (!is.null(a)) a else b
  
  # Read mzML files
  
  xdata <- readMSData(file_list_tot, mode = "onDisk")
  
  # Check xdata m/z dispersion on standards to suggest a ppm value
  
  check_ppm_dispersion <- function(xdata, rt_range, mz_range, iso_ppm, roi_gap_ppm = 3) {
    
    broad <- xdata |> filterMsLevel(1L) |> filterRt(rt_range)
    if (!length(broad)) return(list(ppm = NA_real_))
    
    pks <- as(filterMz(broad, mz_range), "data.frame")
    if (!NROW(pks)) return(list(ppm = NA_real_))
    pks <- pks[is.finite(pks$i) & pks$i > 0, , drop = FALSE]
    if (!nrow(pks)) return(list(ppm = NA_real_))
    apex_mz <- pks$mz[which.max(pks$i)]
    
    # zoom around apex_mz directly from pks (already loaded) instead of re-filtering xdata
    
    window <- apex_mz * iso_ppm * 1e-6
    apex_pks <- pks[pks$mz >= apex_mz - window & pks$mz <= apex_mz + window, ]
    if (!nrow(apex_pks)) return(list(ppm = NA_real_))
    
    apex_pks <- do.call(rbind, lapply(split(apex_pks, apex_pks$rt), function(z) z[which.max(z$i), ]))
    ppm_obs <- diff(quantile(apex_pks$mz, probs = c(0.05, 0.95))) / mean(apex_pks$mz) * 1e6
    
    # cluster mz points into candidate ROI: start a new ROI when the ppm gap to the previous point is too large 
    
    mz_sort_order <- order(apex_pks$mz)
    ppm_gap_to_prev <- c(0, diff(apex_pks$mz[mz_sort_order]) / apex_pks$mz[mz_sort_order][-1] * 1e6)
    apex_pks$roi <- NA_integer_
    apex_pks$roi[mz_sort_order] <- cumsum(ppm_gap_to_prev > roi_gap_ppm) + 1
    
    # correlation of per-sample intensity between ROI: high correlation => likely the same compound
    
    roi_cor <- NULL
    n_roi_clusters <- length(unique(apex_pks$roi))
    if (n_roi_clusters > 1) {
      intensity_by_sample_roi <- aggregate(i ~ file + roi, data = apex_pks, FUN = max)
      intensity_wide <- reshape(intensity_by_sample_roi, idvar = "file", timevar = "roi", direction = "wide")
      log_intensity_matrix <- log10(as.matrix(intensity_wide[, -1, drop = FALSE]))
      colnames(log_intensity_matrix) <- paste0("ROI", seq_len(n_roi_clusters))
      roi_cor <- list(
        correlation_matrix = cor(log_intensity_matrix, use = "pairwise.complete.obs"),
        shared_sample_count = crossprod(!is.na(log_intensity_matrix))
      )
    }
    
    eic <- chromatogram(xdata, rt = rt_range, mz = mz_range, aggregationFun = "max")
    list(ppm = unname(ppm_obs), eic = eic, apex_pks = apex_pks, roi_cor = roi_cor)
  }
  
  # Plot helper, reused both for the live preview and for the final recorded plots
  
  plot_ppm_diag <- function(std_name, d) {
    
    roi_present <- !is.null(d$roi_cor)
    n_roi <- if (roi_present) nrow(d$roi_cor$correlation_matrix) else 1
    roi_colors <- c("#E41A1C", "#377EB8", "#4DAF4A", "#FF7F00", "#984EA3", "#A65628")[seq_len(n_roi)]
    n_panels <- if (roi_present) 4 else 2
    panel_heights <- if (roi_present) c(1, 1, 1, 1.3) else c(1, 1)
    
    par(mfrow = c(1, 1))  # reset any leftover layout state before starting
    layout(matrix(seq_len(n_panels), ncol = 1, byrow = TRUE),
           heights = panel_heights)
    par(mar = c(4, 4, 3, 1))
    
    # panel 1: EIC, drawn manually (base R) 
    
    sample_rt <- lapply(seq_len(ncol(d$eic)), function(j) rtime(d$eic[1, j]))
    sample_int <- lapply(seq_len(ncol(d$eic)), function(j) intensity(d$eic[1, j]))
    plot(range(unlist(sample_rt)), range(unlist(sample_int), na.rm = TRUE), type = "n",
         xlab = "Retention time (s)", ylab = "Intensity", main = paste("EIC -", std_name))
    for (j in seq_along(sample_rt)) lines(sample_rt[[j]], sample_int[[j]], col = adjustcolor("black", 0.4))
    grid()
    
    # panel 2: mass peaks colored by intensity 
    
    log_intensity <- log10(d$apex_pks$i)
    log_intensity[!is.finite(log_intensity)] <- min(log_intensity[is.finite(log_intensity)])
    intensity_palette <- colorRampPalette(c("blue", "cyan", "green", "yellow", "orange", "red"))(256)
    intensity_breaks <- seq(min(log_intensity), max(log_intensity), length.out = 257)
    point_color_by_intensity <- intensity_palette[1]
    if (!anyDuplicated(intensity_breaks)) {
      point_color_by_intensity <- intensity_palette[cut(log_intensity, breaks = intensity_breaks, include.lowest = TRUE, labels = FALSE)]
    }
    plot(d$apex_pks$rt, d$apex_pks$mz, pch = 19, cex = 0.7, col = point_color_by_intensity,
         xlab = "Retention time (s)", ylab = "m/z",
         main = paste0("mass peaks (intensity) - ", std_name, " (", round(d$ppm, 1), " ppm)"))
    grid()
    
    if (!roi_present) return(invisible())
    
    # panel 3: mass peaks colored by ROI, so grouping is visible 
    
    point_color_by_roi <- roi_colors[d$apex_pks$roi]
    plot(d$apex_pks$rt, d$apex_pks$mz, pch = 19, cex = 0.7, col = point_color_by_roi,
         xlab = "Retention time (s)", ylab = "m/z", main = paste0("mass peaks (ROI) - ", std_name))
    grid()
    legend("topright", legend = paste0("ROI", seq_len(n_roi)), col = roi_colors, pch = 19, bty = "n", cex = 1, horiz = TRUE)
    
    # panel 4: readable ROI x ROI correlation matrix 
    
    correlation_matrix <- d$roi_cor$correlation_matrix
    shared_sample_count <- d$roi_cor$shared_sample_count
    n_roi <- nrow(correlation_matrix)
    
    cells <- expand.grid(row = 1:n_roi, col = 1:n_roi) # one row per cell of the matrix: row/col are matrix indices, x/y are plot coordinates
    cells$x <- cells$col                    # col index -> x position, direct
    cells$y <- n_roi - cells$row + 1        # row index -> y position, flipped (row 1 = top of plot)
    
    cells$corr  <- correlation_matrix[cbind(cells$row, cells$col)]
    cells$n     <- shared_sample_count[cbind(cells$row, cells$col)]
    cells$diag  <- cells$row == cells$col
    
    color_scale <- colorRampPalette(c("#377EB8", "white", "#E41A1C"))(200)
    cells$color <- ifelse(cells$diag, "grey90", color_scale[round((cells$corr + 1) / 2 * 199) + 1])
    cells$label <- ifelse(cells$diag, "", sprintf("%.2f\n(n=%d)", cells$corr, cells$n))
    
    plot(c(0, n_roi + 1), c(0, n_roi + 1), type = "n", xaxt = "n", yaxt = "n", xlab = "", ylab = "", asp = 1,
         main = paste0("ROI correlation across samples - ", std_name))
    rect(cells$x - 0.5, cells$y - 0.5, cells$x + 0.5, cells$y + 0.5, col = cells$color, border = "white")
    text(cells$x, cells$y, cells$label, cex = 1.3, font = 2)
    
    text(1:n_roi, n_roi + 0.9, colnames(correlation_matrix), cex = 1.2, font = 2, col = roi_colors)
    text(0.3, n_roi - (1:n_roi) + 1, colnames(correlation_matrix), cex = 1.2, font = 2, col = roi_colors, srt = 90)
    
  }
  
  review_ppm_dispersion <- function(xdata, standards) {
    
    if (!length(standards)) return(list())
    
    register(SerialParam())
    initial_diag <- lapply(standards, function(s) check_ppm_dispersion(xdata, s$rt, s$mz, 15, 3))
    if (!any(vapply(initial_diag, function(d) is.finite(d$ppm), logical(1)))) return(list())
    
    ui <- fluidPage(
      titlePanel("Interactive plot of m/z (ppm) distribution for internal standards"),
      sidebarLayout(
        sidebarPanel(
          selectInput("std_sel", "Standard displayed :", choices = names(standards)),
          sliderInput("iso_ppm", "Search window (ppm) :", min = 1, max = 50, value = 15, step = 1),
          sliderInput("roi_gap_ppm", "ROI clustering gap (ppm) :", min = 1, max = 20, value = 3, step = 1),
          hr(),
          h4("Observed dispersion (all standards)"),
          tableOutput("ppm_table"),
          uiOutput("recommended_ppm"),
          hr(),
          numericInput("final_ppm", "\U0001F50D Select the ppm value to be used by the peak detection algorithm :",
                       value = NA, min = 1, step = 1),
          hr(),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(plotOutput("diag_plot", height = "95vh"))
      )
    )
    
    server <- function(input, output, session) {
      
      # Recomputed each time iso_ppm changes -> this is the "loop" the operator explores
      
      iso_ppm_db <- debounce(reactive(input$iso_ppm), 5000)
      roi_gap_db <- debounce(reactive(input$roi_gap_ppm), 5000)
      
      ppm_diag_reactive <- reactive({
        req(iso_ppm_db(), roi_gap_db())
        if (iso_ppm_db() == 15 && roi_gap_db() == 3) return(initial_diag)
        lapply(standards, function(s) check_ppm_dispersion(xdata, s$rt, s$mz, iso_ppm_db(), roi_gap_db()))
      })
      
      
      output$ppm_table <- renderTable({
        d <- ppm_diag_reactive()
        data.frame(Standard = names(d), `ppm observe` = round(sapply(d, function(x) x$ppm), 1), check.names = FALSE)
      })
      
      output$recommended_ppm <- renderUI({
        
        d <- ppm_diag_reactive()
        
        ppm_values <- sapply(d, function(x) x$ppm)
        
        ppm_values <- ppm_values[is.finite(ppm_values)]
        
        if(length(ppm_values) == 0){
          return(NULL)
        }
        
        suggested <- round(max(ppm_values) + 1)
        
        tags$div(
          style = "font-weight:bold; color:#0066cc;",
          paste0("Recommended ppm value : ", suggested)
        )
      })
      
      output$diag_plot <- renderPlot({
        d <- ppm_diag_reactive()[[req(input$std_sel)]]
        if (is.null(d) || !is.finite(d$ppm)) {
          plot.new(); title(paste("No data points for ", input$std_sel))
          return(invisible())
        }
        plot_ppm_diag(input$std_sel, d)
      })
      
      # Only here does the app actually stop -> results + plots are built and returned
      
      observeEvent(input$submit, {
        
        # Safety
        if(is.na(input$final_ppm)){
          showNotification(
            "Please select the ppm value used by the peak detection algorithm.",
            type = "error",
            duration = 5
          )
          return(NULL)
        }
        
        d <- ppm_diag_reactive()
        plots <- list()
        for (std in names(d)) {
          if (!is.finite(d[[std]]$ppm)) next
          plot_ppm_diag(std, d[[std]])
          plots[[std]] <- recordPlot()
        }
        par(mfrow = c(1, 1))
        
        stopApp(list(
          ppm_Centwave = input$final_ppm,
          iso_ppm = iso_ppm_db(),
          roi_gap_ppm = roi_gap_db(),
          ppm_diag = d,
          plots = plots
        ))
      })
      
      observeEvent(input$exit, { stopApp(NULL) })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  # Usage
  
  result_ppm_dispersion <- review_ppm_dispersion(xdata, standards)
  if (is.null(result_ppm_dispersion)) { message("Stopped by user.") ; return(NULL) }
  
  ppm_diag_plots <- result_ppm_dispersion$plots %||% list()
  if (length(result_ppm_dispersion)) defaults$ppm <- result_ppm_dispersion$ppm_Centwave
  
  # Get CentWave parameters
  
  get_centwave_params <- function(defaults) {
    
    ui <- fluidPage(
      
      tags$head(
        tags$style(HTML("
          .param-section-title {
            margin-top: 26px;
            margin-bottom: 10px;
            padding-left: 10px;
            border-left: 4px solid #2C7BE5;
            font-weight: 600;
            font-size: 15px;
            letter-spacing: 0.4px;
            text-transform: uppercase;
            color: #2c3e50;
          }
          .param-section-title:first-of-type { margin-top: 4px; }
 
          .param-hint {
            font-size: 12.5px;
            color: #8a93a0;
            margin-bottom: 18px;
          }
 
          details.param-card {
            background: #fbfcfd;
            border: 1px solid #e3e7ec;
            border-radius: 8px;
            margin-bottom: 8px;
            overflow: hidden;
          }
 
          details.param-card summary {
            cursor: pointer;
            list-style: none;
            padding: 10px 14px;
            font-size: 14px;
            font-weight: 600;
            color: #1f2d3d;
            background: #f1f4f8;
            display: flex;
            align-items: center;
          }
          details.param-card summary::-webkit-details-marker { display: none; }
          details.param-card summary::before {
            content: '\u25B8';
            color: #2C7BE5;
            margin-right: 8px;
            display: inline-block;
            transition: transform 0.15s ease;
          }
          details.param-card[open] summary::before { transform: rotate(90deg); }
          details.param-card[open] summary { border-bottom: 1px solid #e3e7ec; }
 
          .param-card-body {
            padding: 12px 16px;
            font-size: 13.5px;
            line-height: 1.55;
            color: #3a3f44;
          }
          .param-card-body ul { margin: 6px 0 0 18px; padding: 0; }
          .param-card-body li { margin-bottom: 4px; }
        "))
      ),
      
      titlePanel("Peak Picking : CentWave + Predicted Isotope Parameters"),
      sidebarLayout(
        sidebarPanel(
          
          p("\u2757 Parameters marked with this symbol may require adjustment depending on your dataset."),
          hr(),
          numericInput("ppm", "\u2757 ppm tolerance (in ppm)",
                       value = defaults$ppm %||% 7, min = 0, step = 1),
          numericInput("peak_min", "Peak width min (s)",
                       value = defaults$peakwidth[1] %||% 4, min = 1, step = 1),
          numericInput("peak_max", "Peak width max (s)",
                       value = defaults$peakwidth[2] %||% 60, min = 1, step = 1),
          numericInput("snthresh", "\u2757 Signal-to-noise threshold",
                       value = defaults$snthresh %||% 3, min = 1, step = 1),
          numericInput("snthreshIsoROIs", "S/N threshold for isotope detection",
                       value = defaults$snthreshIsoROIs %||% 3, min = 1, step = 1),
          
          numericInput("noise", "\u2757 Noise threshold",
                       value = defaults$noise %||% 3e5, min = 100, step = 5e4),
          div(style = "color: #888; font-size: 12px; margin-top: -10px;",
              textOutput("noise_sci")),
          
          numericInput("prefilter_k", "Prefilter k",
                       value = defaults$prefilter[1] %||% 3, min = 1, step = 1),
          
          numericInput("prefilter_I", "\u2757 Prefilter I",
                       value = defaults$prefilter[2] %||% 3e5, min = 0, step = 5e4),
          div(style = "color: #888; font-size: 12px; margin-top: -10px;",
              textOutput("prefilter_I_sci")),
          
          numericInput("mzdiff", "\u2757 Minimum m/z difference",
                       value = defaults$mzdiff %||% -0.001, step = 0.0001),
          selectInput("mzCenterFun", "m/z center function",
                      choices = c("wMean", "mean", "apex", "wMeanApex3"),
                      selected = defaults$mzCenterFun %||% "wMean"),
          numericInput("maxIso", "Max isotopes",
                       value = defaults$maxIso %||% 3, min = 1, max = 5, step = 1),
          numericInput("maxCharge", "Max charge state",
                       value = defaults$maxCharge %||% 3, min = 1, max = 5, step = 1),
          selectInput("polarity", "\u2757 Polarity",
                      choices = c("positive", "negative"),
                      selected = defaults$polarity %||% "positive"),
          checkboxInput("fitgauss", "Fit Gaussian",
                        value = defaults$fitgauss %||% FALSE),
          checkboxInput("verboseColumns", "Verbose columns",
                        value = defaults$verboseColumns %||% TRUE),
          checkboxInput("mzIntervalExtension", "m/z interval extension",
                        value = defaults$mzIntervalExtension %||% FALSE),
          
          br(),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4("Parameter Description"),
          p(class = "param-hint", "Click a parameter below to expand its detailed explanation."),
          
          div(class = "param-section-title", "Detection & Thresholds"),
          
          tags$details(class = "param-card",
                       tags$summary("ppm tolerance"),
                       div(class = "param-card-body",
                           p("Maximum tolerated m/z deviation (in parts per million) between consecutive scans during ",
                             "region of interest (ROI) construction. A ROI is extended scan by scan as long as the ",
                             "difference between the current m/z and the running mean m/z of the ROI stays below this value. ",
                             "Typical values : 5–10 ppm for Orbitrap, 15–25 ppm for TOF instruments. ",
                             tags$span("Too high : distinct signals get merged into one ROI ; too low : real traces get fragmented.",
                                       style = "color:red;"))
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Signal-to-noise threshold"),
                       div(class = "param-card-body",
                           p("Minimum signal-to-noise ratio a peak candidate must reach after CWT filtering to be retained. ",
                             "Noise is estimated locally within each ROI. ",
                             "Values of 3–10 are common ; increase if noise is being detected as peaks, ",
                             "decrease if weak genuine peaks are being missed.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("S/N threshold for isotope detection"),
                       div(class = "param-card-body",
                           p("Same concept as snthresh, but applied during the ", tags$em("second"), " centWave run ",
                             "dedicated to predicted isotope ROIs. Since isotope peaks are typically weaker than the ",
                             "monoisotopic peak, this value is generally set lower than or equal to snthresh.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Noise threshold"),
                       div(class = "param-card-body",
                           p("Absolute minimum intensity below which a centroid is discarded at the very first step ",
                             "(before ROI construction). This eliminates low-level chemical noise early and speeds up processing. ",
                             tags$b("Setting this value equal to or slightly below Prefilter I is a common starting point."),
                             " Inspect the raw mass spectrum to estimate a reasonable threshold.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Prefilter (k, I)"),
                       div(class = "param-card-body",
                           p("Pre-filter applied to mass traces : a ROI is only retained if it contains at least ",
                             tags$b("k"), " data points with intensity ≥ ", tags$b("I"), ". ",
                             "Example : (3, 3e5) requires at least 3 points above 3×10⁵ to validate a trace. ",
                             "This filter is very effective at reducing the number of ROIs processed and therefore computation time. ",
                             tags$b("The I value should be consistent with the noise threshold."))
                       )
          ),
          
          div(class = "param-section-title", "Peak Shape & Integration"),
          
          tags$details(class = "param-card",
                       tags$summary("Peak width (min / max)"),
                       div(class = "param-card-body",
                           p("Expected range of chromatographic peak durations in seconds. These bounds guide the ",
                             "continuous wavelet transform (CWT) : only wavelet scales corresponding to this duration ",
                             "range are tested. Too narrow → broad peaks are missed ; too wide → increased false positives. ",
                             "Check on an extracted ion chromatogram (EIC) of a well-resolved compound before setting these values.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Minimum m/z difference"),
                       div(class = "param-card-body",
                           p("Minimum m/z difference required between two peaks with overlapping retention times. ",
                             "During post-processing, if two overlapping peaks differ in m/z by less than this value, ",
                             "only the more intense one is kept. ",
                             "A negative value allows overlap and is the xcms default for high-resolution data ",
                             "(Orbitrap, Q-ToF), since close m/z signals can be trusted as genuinely distinct. ",
                             "A positive value forces stricter separation and suits lower-resolution instruments.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("m/z center function"),
                       div(class = "param-card-body",
                           p("Method used to compute the representative m/z of each chromatographic peak:"),
                           tags$ul(
                             tags$li(tags$b("wMean"), ": intensity-weighted mean of all m/z values across the peak (recommended default)."),
                             tags$li(tags$b("mean"), ": simple arithmetic mean of the peak's m/z values."),
                             tags$li(tags$b("apex"), ": m/z value at the peak apex only."),
                             tags$li(tags$b("wMeanApex3"), ": intensity-weighted mean of the apex m/z and its two neighbouring points.")
                           )
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Fit Gaussian"),
                       div(class = "param-card-body",
                           p("If enabled, a Gaussian model is fitted to each detected peak. ",
                             "This primarily affects the reported retention time position (rt), not peak shape. ",
                             "May improve RT precision on well-resolved peaks, but introduces a risk of overfitting ",
                             "on noisy or asymmetric peaks. ",
                             tags$b("Disabled by default ; only enable if RT accuracy is critical."))
                       )
          ),
          
          div(class = "param-section-title", "Isotopes & Charge"),
          
          tags$details(class = "param-card",
                       tags$summary("Max isotopes"),
                       div(class = "param-card-body",
                           p("Maximum number of isotope peaks predicted per detected peak in the first centWave run. ",
                             "For each monoisotopic peak M, the expected positions of M+1, M+2, …, M+maxIso are calculated ",
                             "based on charge state and isotopic spacing (~1.003355 Da -> ", tags$span(tags$sup("13"), "C)"), 
                             "These positions define the ROIs for the second centWave run. ",
                             "3–5 is sufficient for most small organic molecules ; increase for peptides or heavy compounds.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Max charge state"),
                       div(class = "param-card-body",
                           p("Maximum charge state considered when predicting isotope positions. ",
                             "At z = 1, isotopic spacing is ~1 Da ; at z = 2, ~0.5 Da, etc. ",
                             "For standard metabolomics (small molecules, positive mode), z = 1–2 is sufficient. ",
                             "Increase for lipidomics or proteomics data where higher charge states are expected.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Polarity"),
                       div(class = "param-card-body",
                           p("Ionisation polarity of the acquired data. ",
                             "Used to orient adduct prediction during isotope searching. ",
                             "Must match the acquisition polarity of the mzML files being processed.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("m/z interval extension"),
                       div(class = "param-card-body",
                           p("Controls the width of the m/z window around predicted isotope positions during the second centWave pass. ",
                             "If ", tags$b("TRUE"), " (xcms default), the window is slightly ", tags$b("widened"), " to account for ",
                             "measurement uncertainty — improves isotope detection sensitivity but may increase false positives. ",
                             "If ", tags$b("FALSE"), ", the window is strictly limited to the predicted m/z position.")
                       )
          ),
          
          div(class = "param-section-title", "Output"),
          
          tags$details(class = "param-card",
                       tags$summary("Verbose columns"),
                       div(class = "param-card-body",
                           p("Adds extra metadata columns to the peak table output (e.g. integration parameters, ROI statistics). ",
                             "Useful for parameter optimisation and diagnostic purposes, but increases output size. ",
                             "Can be disabled once parameters are validated for production runs.")
                       )
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      
      output$noise_sci <- renderText({
        req(input$noise)
        paste("\u2192", formatC(input$noise, format = "e", digits = 2))
      })
      
      output$prefilter_I_sci <- renderText({
        req(input$prefilter_I)
        paste("\u2192", formatC(input$prefilter_I, format = "e", digits = 2))
      })
      
      observeEvent(input$submit, {
        stopApp(list(
          ppm = input$ppm,
          peakwidth = c(input$peak_min, input$peak_max),
          snthresh = input$snthresh,
          snthreshIsoROIs = input$snthreshIsoROIs,
          prefilter = c(input$prefilter_k, input$prefilter_I),
          mzdiff = input$mzdiff,
          noise = input$noise,
          mzCenterFun = input$mzCenterFun,
          maxIso = input$maxIso,
          maxCharge = input$maxCharge,
          polarity = input$polarity,
          fitgauss = input$fitgauss,
          verboseColumns = input$verboseColumns,
          mzIntervalExtension = input$mzIntervalExtension
        ))
      })
      
    }
    
    shiny::runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  # Get parameters
  
  pp_parameters <- get_centwave_params(defaults)
  
  if (is.null(pp_parameters)) {
    message("Peak picking canceled by user.")
    return(NULL)
  }
  
  # Create CentWaveParam object
  
  pp <- CentWavePredIsoParam(                                 # Peak detection (first centwave run) + isotope detection (second centwave run)
    ppm = pp_parameters$ppm,                                  # Tolerance in ppm
    peakwidth = pp_parameters$peakwidth,                      # Peak width range in seconds (Time window : peak duration)
    snthresh = pp_parameters$snthresh,                        # Signal-to-noise threshold, a lower value allows for less strictness
    snthreshIsoROIs = pp_parameters$snthreshIsoROIs,          # Signal to noise ratio cutoff to be used in the second centWave run to identify peaks for predicted isotope ROIs.
    prefilter = pp_parameters$prefilter,                      # Mass range filter (k, I) : Mass traces are only retained if they contain at least k peaks with intensity ⁠>= I⁠
    mzdiff = pp_parameters$mzdiff,                            # Minimum difference in m/z between two adjacent peaks for them to be considered as two distinct peaks : negative to allow overlap
    fitgauss = pp_parameters$fitgauss,                        # If already centroided, less useful/overfitting
    noise = pp_parameters$noise,                              # Centroids with intensity ⁠< noise⁠ are omitted from ROI detection
    mzCenterFun = pp_parameters$mzCenterFun,                  # wMean : Intensity-weighted mean m/z of peak points
    maxIso = pp_parameters$maxIso,                            # n isotopes
    maxCharge = pp_parameters$maxCharge,                      # Maximum charge state to consider
    polarity = pp_parameters$polarity,                        # Polarity of the data
    verboseColumns = pp_parameters$verboseColumns,            # Additional peak meta data columns should be returned
    mzIntervalExtension = pp_parameters$mzIntervalExtension   # Uses a more restrictive m/z search range, centred on the predicted isotope position
  )
  
  # Parallelisation
  
  register(
    SnowParam(
      workers = max(2, parallelly::availableCores(omit = 2L)),
      type="SOCK"
    )
  )
  
  # Perform peak picking
  
  xdata_peaks <- findChromPeaks(xdata, param = pp)
  
  # Standard plots function
  
  plot_standards <- function(xdata_peaks, standards) {
    
    if (!length(standards)) return(list())
    
    n_files <- length(fileNames(xdata_peaks))
    cols <- viridis(n_files)
    
    plots_list <- list()
    
    for (std in names(standards)) {
      
      rt <- standards[[std]]$rt
      mz <- standards[[std]]$mz
      plot_title <- paste("Standard :", std, "- After Peak Picking")
      xlab <- "Retention time (s)"
      ylab <- expression(italic(m)/z)
      peaks <- chromPeaks(xdata_peaks, rt = rt, mz = mz, msLevel = 1L)
      no_peaks <- NROW(peaks) == 0L
      
      # Create a new plot for each standard
      
      if (no_peaks) {
        plot(NA, xlim = rt, ylim = mz, xlab = xlab, ylab = ylab, main = plot_title)
      } else {
        plotChromPeaks(
          xdata_peaks,
          file = 1,
          col = cols[1],
          xlim = rt,
          ylim = mz,
          main = plot_title,
          xlab = xlab,
          ylab = ylab
        )
        
        # Add other files if they exist
        
        if (n_files > 1) {
          for (i in 2:n_files) {
            plotChromPeaks(
              xdata_peaks,
              file = i,
              col = cols[i],
              xlim = rt,
              ylim = mz,
              add = TRUE
            )
          }
        }
      }
      
      # Add theoretical m/z line and legend
      
      abline(h = standards[[std]]$theo, lty = 2, lwd = 2, col = "black")
      if (no_peaks) text(mean(rt), mean(mz), "No peaks detected")
      legend("topright",
             legend = paste("Theoretical m/z =", standards[[std]]$theo),
             lty = 2, lwd = 2, col = "black", bty = "n")
      
      # Plot listing
      
      plots_list[[std]] <- recordPlot()
      
    }
    
    return(plots_list)
  }
  
  # Generate standard plots
  
  plots_pp_list <- plot_standards(xdata_peaks, standards)
  
  # Save parameters
  
  pp_list <- as.list(pp)
  write_json(pp_list, pretty = TRUE, auto_unbox = TRUE,
             path = file.path(param_folder, "1_Pre-processing/CentWavePredIsoParam.json"))
  
  # Return results
  
  list(
    xdata_peaks = xdata_peaks,
    standards = standards,
    standard_plots_PP = plots_pp_list,
    ppm_diag_plots = ppm_diag_plots,
    parameters = pp_list
  )
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#' Obiwarp Alignment Function with Standards Visualization
#'
#' @param xdata_peaks XCMSnSet object with peak data
#' @param qc_names Vector of QC sample names
#' @param param_folder Folder path to save parameters
#' @param standards List of standards with their parameters
#' @return List containing aligned data and standard plots
#' 

perform_obiwarp_alignment <- function(xdata_peaks, qc_names, param_folder, standards) {
  
  # Get Obiwarp parameters
  
  get_obiwarp_params <- function(defaults = list()) {
    
    `%||%` <- function(a, b) if (!is.null(a)) a else b
    
    ui <- fluidPage(
      
      tags$head(
        tags$style(HTML("
          hr {
            border: none;
            border-top: 1px solid #e3e7ec;
            margin: 24px 0;
          }
 
          .info-note {
            background: #eef5ff;
            border-left: 4px solid #2C7BE5;
            border-radius: 6px;
            padding: 12px 16px;
            margin-bottom: 4px;
            font-size: 13.5px;
            line-height: 1.55;
            color: #2c3e50;
          }
          .info-note b {
            display: block;
            margin-bottom: 4px;
            font-size: 14px;
          }
 
          .param-section-title {
            margin-top: 26px;
            margin-bottom: 10px;
            padding-left: 10px;
            border-left: 4px solid #2C7BE5;
            font-weight: 600;
            font-size: 15px;
            letter-spacing: 0.4px;
            text-transform: uppercase;
            color: #2c3e50;
          }
          .param-section-title:first-of-type { margin-top: 4px; }
 
          .param-hint {
            font-size: 12.5px;
            color: #8a93a0;
            margin-bottom: 18px;
          }
 
          details.param-card {
            background: #fbfcfd;
            border: 1px solid #e3e7ec;
            border-radius: 8px;
            margin-bottom: 8px;
            overflow: hidden;
          }
 
          details.param-card summary {
            cursor: pointer;
            list-style: none;
            padding: 10px 14px;
            font-size: 14px;
            font-weight: 600;
            color: #1f2d3d;
            background: #f1f4f8;
            display: flex;
            align-items: center;
          }
          details.param-card summary::-webkit-details-marker { display: none; }
          details.param-card summary::before {
            content: '\u25B8';
            color: #2C7BE5;
            margin-right: 8px;
            display: inline-block;
            transition: transform 0.15s ease;
          }
          details.param-card[open] summary::before { transform: rotate(90deg); }
          details.param-card[open] summary { border-bottom: 1px solid #e3e7ec; }
 
          .param-card-body {
            padding: 12px 16px;
            font-size: 13.5px;
            line-height: 1.55;
            color: #3a3f44;
          }
          .param-card-body ul { margin: 6px 0 0 18px; padding: 0; }
          .param-card-body li { margin-bottom: 4px; }
        "))
      ),
      
      titlePanel("Alignment : Obiwarp Parameters"),
      sidebarLayout(
        sidebarPanel(
          
          p("\u2757 Parameters marked with this symbol may require adjustment depending on your dataset."),
          hr(),
          
          numericInput("binSize", "\u2757 Bin size (m/z dimension)",
                       value = defaults$binSize %||% 0.05, min = 0.01, step = 0.01),
          selectInput("distFun", "Distance function",
                      choices = c("cor", "cor_opt", "cov", "prd", "euc"),
                      selected = defaults$distFun %||% "cor_opt"),
          numericInput("response", "\u2757 Responsiveness (0-100)",
                       value = defaults$response %||% 50, min = 0, max = 100, step = 1),
          checkboxInput("localAlignment", "Local alignment",
                        value = defaults$localAlignment %||% FALSE),
          numericInput("rtimeDifferenceThreshold", 
                       "Retention time gap threshold (× median scan interval)",
                       value = defaults$rtimeDifferenceThreshold %||% 5, min = 0, step = 1),
          
          br(),
          
          if (.Platform$OS.type == "windows") {
            tagList(
              checkboxInput("firewallRestricted",
                            "\U0001F510 Local network restricted (firewall/antivirus not confirmed by IT)",
                            value = FALSE)
            )
          },
          
          br(),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4("Selection of the reference sample"),
          
          div(class = "info-note",
              tags$b("QC reference"),
              p("The reference sample selected for this stage is a pooled QC sample, used as a quality control reference
            for downstream alignment. The reference QC was chosen as the most representative QC sample,
            defined as the one with a median number of detected peaks across all QC injections, in order to minimize the
            influence of outliers in signal complexity.")
          ),
          
          hr(),
          h4("Parameter Description"),
          p(class = "param-hint", "Click a parameter below to expand its detailed explanation."),
          
          div(class = "param-section-title", "Profile Matrix & Distance"),
          
          tags$details(class = "param-card",
                       tags$summary("Bin size (m/z dimension)"),
                       div(class = "param-card-body",
                           p("Defines the bin width in the m/z dimension used to build the profile matrix on which ",
                             "OBI-Warp alignment operates. Each sample's chromatogram is discretised into m/z bins of this size ",
                             "before pairwise comparison. Smaller values preserve more m/z detail but increase memory usage ",
                             "and computation time significantly. ",
                             "Typical values : 0.01–0.1 for high-resolution instruments (Orbitrap), 0.5–1 for lower-resolution data (TOF, QqQ).")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Distance function"),
                       div(class = "param-card-body",
                           p("Defines the similarity metric used to compare two profile matrices during alignment:"),
                           tags$ul(
                             tags$li(tags$b("cor"), ": Pearson correlation between intensity vectors of consecutive scans."),
                             tags$li(tags$b("cor_opt"), ": optimised Pearson correlation (faster implementation, recommended default)."),
                             tags$li(tags$b("cov"), ": covariance — sensitive to absolute intensity differences, less robust to scaling."),
                             tags$li(tags$b("prd"), ": product of intensities — emphasises high-intensity regions."),
                             tags$li(tags$b("euc"), ": Euclidean distance — sensitive to intensity magnitude, less suited for LC-MS data with varying total signal.")
                           ),
                           p(tags$span("cor_opt calculate only 10% diagonal band of distance matrix ; better runtime.",
                                       style = "color:blue;"))
                       )
          ),
          
          div(class = "param-section-title", "Warping & Retention Time Correction"),
          
          tags$details(class = "param-card",
                       tags$summary("Responsiveness (0–100)"),
                       div(class = "param-card-body",
                           p("Controls the flexibility of the warping function applied to correct retention times. ",
                             tags$b("response = 0"), ": purely linear correction — only the start and end anchor points are used, ",
                             "resulting in a rigid, global shift. ",
                             tags$b("response = 100"), ": maximum flexibility — all bijective anchor points are used, ",
                             "allowing the alignment to follow fine-grained local RT drifts. ",
                             "Intermediate values balance between global robustness and local adaptability. ",
                             tags$span("High values can overfit on noisy anchor points ; start with 20–50 and increase if systematic local drift is visible.",
                                       style = "color:#FD7E14;"))
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Local alignment"),
                       div(class = "param-card-body",
                           p("If disabled (default), OBI-Warp performs ", tags$b("global alignment"), ": every part of the chromatogram ",
                             "is warped, including regions with no shared peaks. ",
                             "If enabled, ", tags$b("local alignment"), " only adjusts regions where anchor points were confidently identified, ",
                             "leaving unmatched regions unadjusted. ",
                             "Local alignment can be beneficial for complex datasets with large RT regions containing no signal, ",
                             "but may leave some regions uncorrected.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Retention time gap threshold"),
                       div(class = "param-card-body",
                           p("Defines the threshold for detecting gaps in the sequence of consecutive scan retention times within a sample. ",
                             "A gap is identified when the RT difference between two consecutive MS1 spectra exceeds ",
                             tags$b("rtimeDifferenceThreshold × the median RT interval"), " observed across all consecutive scans of that sample. ",
                             "Spectra acquired ", tags$em("after"), " such a gap are ", tags$b("not adjusted"), " — their original retention times are preserved. ",
                             "The default value of 5 is appropriate for standard LC-MS data. ",
                             tags$b("For Waters instruments with lock-mass scans, or for DDA/LC-MS/MS data where MS2 scans interrupt MS1 acquisition, ",
                                    "this threshold may need to be increased to avoid false gap detection."))
                       )
          ),
          
          hr(),
          
          div(class = "info-note",
              tags$b("Parallel computing (Windows only)"),
              p("If your local firewall/antivirus blocks socket connections on 127.0.0.1, ",
                "parallel processing may crash mid-alignment. If not confirmed by IT, ",
                "keep this checked : slower, but always works.")
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$submit, {
        stopApp(list(
          binSize = input$binSize,
          distFun = input$distFun,
          response = input$response,
          localAlignment = input$localAlignment,
          rtimeDifferenceThreshold = input$rtimeDifferenceThreshold,
          firewallRestricted = if (.Platform$OS.type == "windows") input$firewallRestricted else FALSE
        ))
      })
    }
    
    shiny::runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  # Get parameters
  
  obi_params <- get_obiwarp_params()
  
  if (is.null(obi_params)) {
    message("Alignment canceled by user.")
    return(NULL)
  }
  
  # Find reference QC for alignment
  
  peaks_df <- as.data.frame(chromPeaks(xdata_peaks))
  peak_counts <- table(peaks_df$sample)
  
  xdata_peaks_sample_names <- sampleNames(xdata_peaks)
  names(peak_counts) <- xdata_peaks_sample_names[as.numeric(names(peak_counts))]
  
  qc_names_mzML <- paste0(qc_names, ".mzML")
  qc_counts <- peak_counts[qc_names_mzML]
  
  qc_ref_align <- names(qc_counts)[which.min(abs(qc_counts - median(qc_counts, na.rm = TRUE)))]
  idx_med_QC <- match(qc_ref_align, xdata_peaks_sample_names)
  
  
  # Create ObiwarpParam object
  
  obiwarp_param <- ObiwarpParam(
    binSize = obi_params$binSize,                                      # bin size (in mz dimension) to be used for the profile matrix generation
    centerSample = idx_med_QC,                                         # index of the center sample in the experiment. It defaults to floor(median(1:length(fileNames(object))))
    distFun = obi_params$distFun,                                      # cor_opt for better runtime
    response = obi_params$response,                                    # Responsiveness of warping. 0 will give a linear warp based on start and end points. 100 will use all bijective anchors
    localAlignment = obi_params$localAlignment,                        # Local rather than global alignment
    rtimeDifferenceThreshold = obi_params$rtimeDifferenceThreshold     # Threshold to identify a gap in the sequence of retention times of (MS1) spectra of a sample/file (intra-sample)
  )
  
  # Perform alignment
  
  n_cores <- min(10, parallel::detectCores() - 2)
  
  bp_param <- if (.Platform$OS.type == "unix") {
    MulticoreParam(workers = n_cores)
  } else if (obi_params$firewallRestricted) {
    SerialParam()
  } else {
    SnowParam(workers = n_cores)
  }
  
  register(bp_param)
  
  xdata_aligned <- adjustRtime(xdata_peaks, param = obiwarp_param)
  
  # Standard plots function 
  
  plot_align_standards <- function(xdata_peaks, standards) {
    
    if (!length(standards)) return(list())
    
    n_files <- length(fileNames(xdata_peaks))
    cols <- viridis(n_files)
    
    plots_list <- list()
    
    for (std in names(standards)) {
      
      rt <- standards[[std]]$rt
      mz <- standards[[std]]$mz
      plot_title <- paste("Standard :", std, "- After Alignment")
      xlab <- "Retention time (s)"
      ylab <- expression(italic(m)/z)
      peaks <- chromPeaks(xdata_peaks, rt = rt, mz = mz, msLevel = 1L)
      no_peaks <- NROW(peaks) == 0L
      
      # Create a new plot for each standard
      if (no_peaks) {
        plot(NA, xlim = rt, ylim = mz, xlab = xlab, ylab = ylab, main = plot_title)
      } else {
        plotChromPeaks(
          xdata_peaks,
          file = 1,
          col = cols[1],
          xlim = rt,
          ylim = mz,
          main = plot_title,
          xlab = xlab,
          ylab = ylab
        )
        
        # Add other files if they exist
        
        if (n_files > 1) {
          for (i in 2:n_files) {
            plotChromPeaks(
              xdata_peaks,
              file = i,
              col = cols[i],
              xlim = rt,
              ylim = mz,
              add = TRUE
            )
          }
        }
      }
      
      # Add theoretical m/z line and legend
      
      abline(h = standards[[std]]$theo, lty = 2, lwd = 2, col = "black")
      if (no_peaks) text(mean(rt), mean(mz), "No peaks detected")
      legend("topright",
             legend = paste("Theoretical m/z =", standards[[std]]$theo),
             lty = 2, lwd = 2, col = "black", bty = "n")
      
      # Plot listing
      
      plots_list[[std]] <- recordPlot()
    }
    
    return(plots_list)
  }
  
  # Generate standard plots after alignment
  
  plots_align_list <- plot_align_standards(xdata_aligned, standards)
  
  # Save parameters
  
  obiwarp_list <- as.list(obiwarp_param)
  write_json(obiwarp_list, pretty = TRUE, auto_unbox = TRUE,
             path = file.path(param_folder, "1_Pre-processing/obiwarp_param.json"))
  
  # Return results
  
  list(
    aligned_data = xdata_aligned,
    alignment_parameters = obiwarp_list,
    standard_plots_align = plots_align_list,
    reference_qc = qc_ref_align
  )
}

########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#' Complete Feature Grouping Function with Standards Visualization
#'
#' @param xdata_aligned XCMSnSet object with aligned peak data
#' @param param_folder Folder path to save parameters
#' @param chart_folder Folder path to save charts
#' @param standards List of standards with their parameters
#' @return List containing grouped data and grouping plots
#' 

perform_feature_grouping <- function(xdata_aligned, metadata_table, param_folder,
                                     chart_folder, standards) {
  
  # Get PeakDensity parameters
  
  get_peakdensity_params <- function(defaults = list()) {
    
    `%||%` <- function(a, b) if (!is.null(a)) a else b
    
    ui <- fluidPage(
      
      tags$head(
        tags$style(HTML("
          .param-section-title {
            margin-top: 26px;
            margin-bottom: 10px;
            padding-left: 10px;
            border-left: 4px solid #2C7BE5;
            font-weight: 600;
            font-size: 15px;
            letter-spacing: 0.4px;
            text-transform: uppercase;
            color: #2c3e50;
          }
          .param-section-title:first-of-type { margin-top: 4px; }
 
          .param-hint {
            font-size: 12.5px;
            color: #8a93a0;
            margin-bottom: 18px;
          }
 
          details.param-card {
            background: #fbfcfd;
            border: 1px solid #e3e7ec;
            border-radius: 8px;
            margin-bottom: 8px;
            overflow: hidden;
          }
 
          details.param-card summary {
            cursor: pointer;
            list-style: none;
            padding: 10px 14px;
            font-size: 14px;
            font-weight: 600;
            color: #1f2d3d;
            background: #f1f4f8;
            display: flex;
            align-items: center;
          }
          details.param-card summary::-webkit-details-marker { display: none; }
          details.param-card summary::before {
            content: '\u25B8';
            color: #2C7BE5;
            margin-right: 8px;
            display: inline-block;
            transition: transform 0.15s ease;
          }
          details.param-card[open] summary::before { transform: rotate(90deg); }
          details.param-card[open] summary { border-bottom: 1px solid #e3e7ec; }
 
          .param-card-body {
            padding: 12px 16px;
            font-size: 13.5px;
            line-height: 1.55;
            color: #3a3f44;
          }
          .param-card-body ul { margin: 6px 0 0 18px; padding: 0; }
          .param-card-body li { margin-bottom: 4px; }
        "))
      ),
      
      titlePanel("Grouping : PeakDensity Parameters"),
      sidebarLayout(
        sidebarPanel(
          
          p("\u2757 Parameters marked with this symbol may require adjustment depending on your dataset."),
          hr(),
          
          numericInput("bw", "Bandwidth (smoothing kernel)",
                       value = defaults$bw %||% 5, min = 0.1, step = 0.1),
          numericInput("minFraction", "\u2757 Minimum fraction of samples per feature",
                       value = defaults$minFraction %||% 0.25, min = 0, max = 1, step = 0.01),
          numericInput("minSamples", "\u2757 Minimum number of samples per group",
                       value = defaults$minSamples %||% 5, min = 1, step = 1),
          numericInput("binSize", "\u2757 Bin size (m/z slice)",
                       value = defaults$binSize %||% 0.0035, min = 0.0001, step = 0.0001),
          numericInput("ppm", "\u2757 ppm tolerance",
                       value = defaults$ppm %||% 7, min = 0, step = 0.1),
          
          br(),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4("Parameter Description"),
          p(class = "param-hint", "Click a parameter below to expand its detailed explanation."),
          
          div(class = "param-section-title", "Retention Time Grouping"),
          
          tags$details(class = "param-card",
                       tags$summary("Bandwidth"),
                       div(class = "param-card-body",
                           p("Defines the standard deviation (in seconds) of the smoothing kernel passed to ",
                             tags$code("stats::density()"), ", applied to the RT distribution of peaks within each m/z slice. ",
                             "A kernel density estimate is built from the RT positions of all peaks across samples, ",
                             "and local maxima in this smoothed distribution define the candidate feature groups. ",
                             "A larger bandwidth merges peaks with greater RT spread into the same feature ; ",
                             "a smaller value is more selective but may split a single feature across multiple groups. ",
                             tags$span(
                               "In practice, bw should be set to a value slightly larger than the expected residual RT ",
                               "deviation between samples after alignment. Start with a small value (e.g. 2–5 s) and ",
                               "visually inspect the feature grouping results — if a single compound is split into multiple ",
                               "features across samples, increase bw; if unrelated compounds are merged, decrease it.",
                               style = "color:#FD7E14;"))
                       )
          ),
          
          div(class = "param-section-title", "Sample Prevalence Filters"),
          
          tags$details(class = "param-card",
                       tags$summary("Minimum fraction"),
                       div(class = "param-card-body",
                           p("Minimum proportion of samples within the biological/QC group (group 1) in which a peak must ",
                             "be detected for the feature to be retained. ",
                             "In the current pipeline, all samples except blanks are assigned to a single group — ",
                             "BIO and QC samples are treated together as group 1, while blank samples are assigned ",
                             tags$code("NA"), " and are entirely excluded from feature definition. ",
                             "For example, with minFraction = 0.25, at least 25% of the non-blank samples must contain ",
                             "a detected peak at that RT/m/z position. ",
                             tags$b("Since only one group is used here, this parameter acts as a simple global filter ",
                                    "on the fraction of non-blank samples."),
                             " Setting this too high discards low-prevalence features (e.g. present in only a few samples); ",
                             "too low retains many noise-derived features.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Minimum samples"),
                       div(class = "param-card-body",
                           p("Minimum absolute number of non-blank samples in which a peak must be detected, ",
                             "regardless of their fraction. Acts as a hard count floor : even if minFraction is satisfied, ",
                             "a feature detected in fewer samples than this threshold is rejected. ",
                             "In this pipeline, since blanks are set to ", tags$code("NA"),
                             " and therefore ignored, this count applies only to BIO and QC samples. ",
                             tags$b("Useful as a safety net when the total number of samples is small : ",
                                    "a fraction-based filter alone may accept features present in very few samples."))
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Combination of conditions"),
                       div(class = "param-card-body",
                           p("Both conditions are evaluated jointly using a logical ", tags$b("AND"), " within each sample group. ",
                             "A feature is retained if, in ", tags$b("at least one group"), ", the fraction of samples with a detected peak ",
                             "is ≥ minFraction ", tags$b("AND"), " the total count of samples with a peak across the full dataset ",
                             "is ≥ minSamples.")
                       )
          ),
          
          div(class = "param-section-title", "m/z Slicing"),
          
          tags$details(class = "param-card",
                       tags$summary("Bin size"),
                       div(class = "param-card-body",
                           p("Width of the m/z slices used to partition the full m/z range before applying density-based grouping. ",
                             "Within each slice, the RT positions of all detected peaks (across all samples) are pooled and ",
                             "a kernel density estimate is computed to identify co-eluting peak groups. ",
                             "A smaller bin size reduces the chance of grouping peaks from chemically distinct compounds with close m/z values, ",
                             "but increases computation time. ",
                             tags$b("For high-resolution instruments (Orbitrap), values of 0.001–0.01 Da are typical. ",
                                    "binSize and ppm work together : the effective slice width is max(binSize, ppm × mz / 1e6)."))
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Ppm tolerance"),
                       div(class = "param-card-body",
                           p("Adds a relative m/z-dependent component to the bin size. When ppm > 0, the effective slice width ",
                             "at a given m/z is max(binSize, ppm × mz / 1e6), meaning higher m/z values automatically receive wider grouping windows. ",
                             "This is physically motivated : mass accuracy degrades proportionally with m/z on most instruments. ",
                             "Setting ppm = 0 (default) uses a fixed ", tags$b("binSize"), " across the full m/z range. ",
                             tags$span("Use ppm when your dataset spans a wide m/z range and you observe that high-m/z features are being split artificially.",
                                       style = "color:#FD7E14;"))
                       )
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$submit, {
        stopApp(list(
          bw = input$bw,
          minFraction = input$minFraction,
          minSamples = input$minSamples,
          binSize = input$binSize,
          ppm = input$ppm
        ))
      })
      
    }
    
    shiny::runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  # Get parameters
  
  pdp_params <- get_peakdensity_params()
  
  if (is.null(pdp_params)) {
    message("Feature grouping canceled by user.")
    return(NULL)
  }
  
  # PeakDensityParam : sampleGroups creation 
  
  files_order <- tools::file_path_sans_ext(basename(fileNames(xdata_aligned))) # Extract filenames without path and extension
  
  # Match file order with metadata_table
  
  idx <- match(files_order, metadata_table$SampleName) # index in metadata_table
  
  # Build sampleGroups vector : (Providing NA for all blanks in an experiment will for example avoid features to be defined for signals (chrom peaks) present only in blank samples.)
  
  sampleGroups <- rep(1, length(files_order))                  # initialize : assign group 1 to all samples
  sampleGroups[metadata_table$SampleType[idx] == "blank_analysis"] <- NA   # overwrite blanks with NA
  
  
  # Perform feature grouping
  
  pdp <- PeakDensityParam(                                        # Density-based on alignment
    sampleGroups = sampleGroups,                                  # Samples sharing the same group label are considered together when defining features, while samples assigned NA are ignored and do not contribute to feature definition steps
    bw = pdp_params$bw,                                           # Defining the bandwidth (standard deviation of the smoothing kernel) to be used
    minFraction = pdp_params$minFraction,                         # Minimum fraction of samples where a feature must be present
    minSamples = pdp_params$minSamples,                           # Minimum fraction of samples in at least 1 group where the peak must appear
    binSize = pdp_params$binSize,                                 # Defines the fixed width of the m/z slice used to group neighboring peaks. All peaks within a range of X m/z will be considered “close” for grouping.
    ppm = pdp_params$ppm                                          # m/z dependent: bin size adjusted by ppm, max = binSize + ppm * max m/z
  )
  
  xdata_grouped <- groupChromPeaks(xdata_aligned, param = pdp)
  
  # Save parameters
  
  pdp_list <- as.list(pdp)
  write_json(pdp_list, pretty = TRUE, auto_unbox = TRUE,
             path = file.path(param_folder, "1_Pre-processing/PeakDensityParam.json"))
  
  # Create standard plots for grouping verification
  
  fd <- as.data.frame(featureDefinitions(xdata_grouped))
  
  create_grouping_plots <- function() {
    
    grouping_plots <- list()
    
    for (std in names(standards)) {
      
      rt <- standards[[std]]$rt
      mz <- standards[[std]]$mz
      plot_title <- paste("Standard :", std, "- Grouping")
      xlab <- "Retention time (s)"
      ylab <- expression(italic(m)/z)
      peaks <- chromPeaks(xdata_grouped, rt = rt, mz = mz, msLevel = 1L)
      no_peaks <- NROW(peaks) == 0L
      
      # Subset features in the window
      
      fd_sub <- fd[
        fd$rtmed >= standards[[std]]$rt[1] & fd$rtmed <= standards[[std]]$rt[2] &
          fd$mzmed >= standards[[std]]$mz[1] & fd$mzmed <= standards[[std]]$mz[2],
        , drop = FALSE]
      
      # Create plot
      
      n_files <- length(fileNames(xdata_grouped))
      cols <- viridis(n_files)
      
      if (no_peaks) {
        plot(NA, xlim = rt, ylim = mz, xlab = xlab, ylab = ylab, main = plot_title)
      } else {
        plotChromPeaks(
          xdata_grouped,
          file = 1,
          col = cols[1],
          xlim = rt,
          ylim = mz,
          xlab = xlab,
          ylab = ylab,
          main = plot_title
        )
        
        if (n_files > 1) {
          for (i in 2:n_files) {
            plotChromPeaks(
              xdata_grouped,
              file = i,
              col = cols[i],
              xlim = rt,
              ylim = mz,
              add = TRUE
            )
          }
        }
      }
      
      # Add features if any
      
      if (!no_peaks && nrow(fd_sub) > 0) {
        points(fd_sub$rtmed, fd_sub$mzmed, pch = 4, col = "red", lwd = 2, cex = 1.2)
        
        for (r in seq_len(nrow(fd_sub))) {
          rect(
            xleft = as.numeric(fd_sub$rtmin[r]),
            xright = as.numeric(fd_sub$rtmax[r]),
            ybottom = as.numeric(fd_sub$mzmin[r]),
            ytop = as.numeric(fd_sub$mzmax[r]),
            border = "red", lty = 2, lwd = 2
          )
        }
      }
      
      # Add theoretical m/z line and legend
      
      abline(h = standards[[std]]$theo, lty = 2, lwd = 2, col = "black")
      if (no_peaks) text(mean(rt), mean(mz), "No peaks detected")
      legend(
        "topright",
        legend = c(
          paste("Theoretical m/z =", standards[[std]]$theo),
          "Feature centroid",
          "m/z and RT limits of \n a feature after grouping"
        ),
        col = c("black", "red", "red"),
        lty = c(2, NA, 2),
        lwd = c(2, NA, 2),
        pch = c(NA, 4, NA),
        pt.cex = c(NA, 1.2, NA),
        bty = "n"
      )
      
      # Plot listing
      
      grouping_plots[[std]] <- recordPlot()
      
    }
    
    return(grouping_plots)
  }
  
  create_density_plots_standard <- function() {
    
    density_plots <- list()
    
    for (std in names(standards)) {
      rt <- standards[[std]]$rt
      mz <- standards[[std]]$mz
      peaks <- chromPeaks(xdata_grouped, rt = rt, mz = mz, msLevel = 1L, type = "apex_within")
      eic <- if (NROW(peaks) > 0L) chromatogram(xdata_grouped, rt = rt, mz = mz)
      
      if (is.null(eic) || !any(hasChromPeaks(eic))) {
        message(paste("No peaks for standard", std, "- skipped"))
        next
      }
      
      plotChromPeakDensity(eic, param = pdp, simulate = !hasFeatures(eic))
      title(main = paste("Standard :", std, "- Density (actual grouping, bw =", pdp_params$bw, ")"))
      density_plots[[std]] <- recordPlot()
    }
    
    return(density_plots)
  }
  
  # Plot Creation 
  
  grouping_plots <- create_grouping_plots()
  standard_density_plots <- create_density_plots_standard()
  
  # Return results
  
  list(
    grouped_data = xdata_grouped,
    grouping_parameters = pdp_list,
    grouping_plots = grouping_plots,
    standard_density_plots = standard_density_plots,
    feature_definitions = fd,
    Verif_sampleGroups = data.frame(file = files_order,
                                    idx = idx,
                                    type = metadata_table$SampleType[idx],
                                    group = sampleGroups)
  )
  
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#' Gap Filling Function with Standards Visualization
#'
#' @param xdata_grouped XCMSnExp object with grouped (corresponded) peak data
#' @param data_folder Folder path to save the peak filled summary
#' @param param_folder Folder path to save parameters
#' @return List containing gap-filled data and standard plots
#' 

perform_gap_filling <- function(xdata_grouped, data_folder, param_folder) {
  
  # Get FillChromPeaks parameters
  
  get_gapfilling_params <- function(defaults = list()) {
    
    `%||%` <- function(a, b) if (!is.null(a)) a else b
    
    ui <- fluidPage(
      
      tags$head(
        tags$style(HTML("
          .param-section-title {
            margin-top: 26px;
            margin-bottom: 10px;
            padding-left: 10px;
            border-left: 4px solid #2C7BE5;
            font-weight: 600;
            font-size: 15px;
            letter-spacing: 0.4px;
            text-transform: uppercase;
            color: #2c3e50;
          }
          .param-section-title:first-of-type { margin-top: 4px; }
 
          .param-hint {
            font-size: 12.5px;
            color: #8a93a0;
            margin-bottom: 18px;
          }
 
          details.param-card {
            background: #fbfcfd;
            border: 1px solid #e3e7ec;
            border-radius: 8px;
            margin-bottom: 8px;
            overflow: hidden;
          }
 
          details.param-card summary {
            cursor: pointer;
            list-style: none;
            padding: 10px 14px;
            font-size: 14px;
            font-weight: 600;
            color: #1f2d3d;
            background: #f1f4f8;
            display: flex;
            align-items: center;
          }
          details.param-card summary::-webkit-details-marker { display: none; }
          details.param-card summary::before {
            content: '\u25B8';
            color: #2C7BE5;
            margin-right: 8px;
            display: inline-block;
            transition: transform 0.15s ease;
          }
          details.param-card[open] summary::before { transform: rotate(90deg); }
          details.param-card[open] summary { border-bottom: 1px solid #e3e7ec; }
 
          .param-card-body {
            padding: 12px 16px;
            font-size: 13.5px;
            line-height: 1.55;
            color: #3a3f44;
          }
          .param-card-body ul { margin: 6px 0 0 18px; padding: 0; }
          .param-card-body li { margin-bottom: 4px; }
        "))
      ),
      
      titlePanel("Gap Filling : FillChromPeaksParam"),
      sidebarLayout(
        sidebarPanel(
          
          p("\u2757 Parameters marked with this symbol may require adjustment depending on your dataset."),
          hr(),
          
          numericInput("expandMz", "\u2757 m/z expansion factor",
                       value = defaults$expandMz %||% 0, min = 0, step = 0.1),
          numericInput("expandRt", "\u2757 RT expansion factor",
                       value = defaults$expandRt %||% 0, min = 0, step = 0.1),
          numericInput("ppm", "\u2757 ppm tolerance",
                       value = defaults$ppm %||% 0, min = 0, step = 1),
          numericInput("fixedMz", "Fixed m/z addition (Da)",
                       value = defaults$fixedMz %||% 0, min = 0, step = 0.001),
          numericInput("fixedRt", "Fixed RT addition (s)",
                       value = defaults$fixedRt %||% 0, min = 0, step = 1),
          
          br(),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4("Parameter Description"),
          p(class = "param-hint", "Click a parameter below to expand its detailed explanation."),
          
          div(class = "param-section-title", "Integration Window"),
          
          tags$details(class = "param-card",
                       tags$summary("m/z expansion factor"),
                       div(class = "param-card-body",
                           p("Relative expansion applied to the m/z range of a feature (i.e. the mzmin/mzmax spanned by its detected peaks) ",
                             "before integrating the missing signal in samples with no assigned peak. The window is widened by ",
                             "expandMz \u00d7 (mzmax - mzmin) on each side. A value of 0 keeps the exact feature m/z width ; ",
                             "increase slightly (e.g. 0.2\u20130.5) if the feature's m/z range is very narrow and integration seems too strict.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("RT expansion factor"),
                       div(class = "param-card-body",
                           p("Relative expansion applied to the retention time range of a feature before integration, following the same logic ",
                             "as the m/z expansion factor. Useful when residual RT drift remains after alignment and the feature's RT window ",
                             "is too narrow to capture the missing signal in some samples.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("ppm tolerance"),
                       div(class = "param-card-body",
                           p("Additional m/z-dependent expansion, applied on top of expandMz, expressed in ppm of the feature's m/z. ",
                             "Adds robustness for high m/z features where a fixed expandMz might be insufficient. ",
                             "Set to 0 to rely only on expandMz / fixedMz.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Fixed m/z / RT addition"),
                       div(class = "param-card-body",
                           p("Constant value added to the integration window on top of the relative expansion, expressed in Da for fixedMz ",
                             "and in seconds for fixedRt. Unlike expandMz/expandRt, this addition does not scale with the feature's own width, ",
                             "which helps for very narrow features where a purely relative expansion would remain too small. ",
                             tags$b("Leave at 0 unless integration fails to recover an expected signal for a specific standard."))
                       )
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$submit, {
        stopApp(list(
          expandMz = input$expandMz,
          expandRt = input$expandRt,
          ppm = input$ppm,
          fixedMz = input$fixedMz,
          fixedRt = input$fixedRt
        ))
      })
      
    }
    
    shiny::runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  # Get parameters
  
  gf_parameters <- get_gapfilling_params()
  
  if (is.null(gf_parameters)) {
    message("Gap filling canceled by user.")
    return(NULL)
  }
  
  # Create FillChromPeaksParam object
  
  fgp <- FillChromPeaksParam(               # Defines the m/z-rt region used to integrate signal for samples missing a peak for a feature
    expandMz = gf_parameters$expandMz,      # Feature-relative m/z window expansion
    expandRt = gf_parameters$expandRt,      # Feature-relative RT window expansion
    ppm = gf_parameters$ppm,                # Additional ppm-based m/z expansion
    fixedMz = gf_parameters$fixedMz,        # Constant m/z addition (Da)
    fixedRt = gf_parameters$fixedRt         # Constant RT addition (s)
  )
  
  # Perform gap filling
  
  n_missing_before <- sum(is.na(featureValues(xdata_grouped)))
  
  xdata_filled <- fillChromPeaks(xdata_grouped, param = fgp, msLevel = 1L)
  
  n_missing_after <- sum(is.na(featureValues(xdata_filled)))
  n_filled_peaks <- sum(chromPeakData(xdata_filled)$is_filled)
  
  
  # Quality Control 
  
  cp <- chromPeaks(xdata_filled)
  cpd <- chromPeakData(xdata_filled)
  fdef <- featureDefinitions(xdata_filled)
  
  summary_rows <- list()
  
  for (i in seq_len(nrow(fdef))) {
    idx <- fdef$peakidx[[i]]
    is_filled <- cpd$is_filled[idx]
    into <- cp[idx, "into"]
    
    filled_into <- into[is_filled]
    if (length(filled_into) == 0) next
    
    detected_into <- into[!is_filled]
    med_detected <- if (length(detected_into) > 0) median(detected_into, na.rm = TRUE) else NA
    med_filled <- median(filled_into, na.rm = TRUE)
    
    summary_rows[[length(summary_rows) + 1]] <- data.frame(
      feature = rownames(fdef)[i],
      n_detected = length(detected_into),
      n_filled = length(filled_into),
      median_detected_into = med_detected,
      median_filled_into = med_filled,
      ratio_detected_to_filled = med_detected / med_filled
    )
  }
  
  if (length(summary_rows) == 0L) {
    filled_summary <- data.frame(
      feature = character(),
      n_detected = integer(),
      n_filled = integer(),
      median_detected_into = numeric(),
      median_filled_into = numeric(),
      ratio_detected_to_filled = numeric()
    )
    message("No filled peaks : intensity comparison is not applicable.")
  } else {
    filled_summary <- do.call(rbind, summary_rows)
    filled_summary <- filled_summary[order(filled_summary$ratio_detected_to_filled), ]
    
    ratio_median <- round(median(filled_summary$ratio_detected_to_filled, na.rm = TRUE), 2)
    
    message("--- Filled peaks vs detected peaks intensity ---")
    message("Median ratio (detected/filled) across features : ", round(ratio_median, 1))
    if (ratio_median < 1) {
      message("\U00002757 WARNING : Gapfilled peaks are LARGER than detected peaks !")
      message("→ Gap filling may be creating artefacts")
      message("→ Consider reducing expandMz/expandRt parameters")
    }
    print(utils::head(filled_summary, 10))
  }
  
  
  # Save data
  
  utils::write.csv(
    filled_summary,
    file.path(data_folder, "1_Pre-processing/GapFillingPeak_summary.csv"),
    row.names = FALSE
  )
  
  # Save parameters
  
  gf_list <- as.list(fgp)
  write_json(gf_list, pretty = TRUE, auto_unbox = TRUE,
             path = file.path(param_folder, "1_Pre-processing/FillChromPeaksParam.json"))
  
  # Return results
  
  list(
    xdata_filled = xdata_filled,
    gapfilling_parameters = gf_list,
    n_missing_before = n_missing_before,
    n_missing_after = n_missing_after,
    n_filled_peaks = n_filled_peaks,
    filled_summary = filled_summary
  )
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

# Cluster admissible pairs. Complete linkage requires every pair in a group to pass.
cluster_feature_pairs <- function(pairs, n_features, min_correlation) {
  groups <- rep(NA_integer_, n_features)
  if (!nrow(pairs)) return(groups)
  
  graph <- igraph::make_graph(as.vector(rbind(pairs$a, pairs$b)), n = n_features, directed = FALSE)
  component <- igraph::components(graph)$membership
  group_id <- 0L
  for (edges in split(seq_len(nrow(pairs)), component[pairs$a])) {
    members <- sort(unique(c(pairs$a[edges], pairs$b[edges])))
    if (length(members) > 3000L)
      stop("Clustering component exceeds 3000 features. Reduce RT tolerance or increase correlation thresholds.", call. = FALSE)
    a <- match(pairs$a[edges], members)
    b <- match(pairs$b[edges], members)
    distance <- matrix(2, length(members), length(members))  # Keep rejected pairs apart.
    distance[cbind(a, b)] <- distance[cbind(b, a)] <- 1 - pairs$r[edges]
    diag(distance) <- 0
    tree <- stats::hclust(stats::as.dist(distance), method = "complete")
    for (group in split(members, stats::cutree(tree, h = 1 - min_correlation + 1e-12))) {
      if (length(group) < 2L) next
      group_id <- group_id + 1L
      groups[group] <- group_id
    }
  }
  groups
}

#' Detect candidate duplicates, isotopes and adducts, then apply the selected merges.
#'
#' @param xdata_filled XCMSnExp object after gap filling
#' @param data_folder,param_folder Output folders for data and settings
#' @param blank_names,qc_names Sample names from metadata. Use character(0) for an empty group.
#' @param adduct_table Optional definitions with adduct, total_shift, charge, n_mol, polarity and optional numeric freq
#' @param params Named overrides for the default settings
#' @param use_shiny Open the settings window
#' @param output_subdir Subfolder for exported results
#' @return Annotated definitions, merged intensities, annotations, summary, settings and filtered XCMS 


find_adducts <- function(xdata_filled, data_folder, param_folder, blank_names, qc_names,  # Example input: 6 XCMS features, 1 blank and 1 QC.
                         adduct_table = NULL, params = NULL, use_shiny = TRUE,  # Example uses the built-in table and use_shiny = FALSE.
                         output_subdir = "1_Pre-processing") {  # Default output folder name.
  
  # Settings and XCMS data ----------------------------------------------------
  
  # Inline examples use F1 through F6, bio1 through bio6, QC and Blank.
  # The example uses defaults and runs without the settings window.
  
  settings <- list(polarity = "pos", ppm = 5, mz_abs_tol = 0.001, rt_tol = 2,  # Positive mode; ppm = 5, RT window = 2 s.
                   cor_threshold = 0.7, min_common_samples = 5L, dup_ppm = 5,  # Adduct r >= 0.7; at least 5 shared samples.
                   dup_rt_tol = 2, dup_cor = 0.98, max_isotopes = 3L, iso_cor_threshold = 0.9,  # Duplicate r >= 0.98; up to 3 isotopes, r >= 0.9.
                   iso_ratio_cv_max = 0.3, iso_ratio_min = 0.005, common_adduct_freq = 3,  # M+1 CV < 0.3; median >= 0.005; common freq >= 3.
                   merge_duplicates = TRUE, merge_isotopes = TRUE, merge_adducts = TRUE)  # All 3 merge flags are TRUE.
  
  overrides <- names(params)                          # NULL when params = NULL.
  unknown <- setdiff(overrides, names(settings))      # NULL in this run; e.g. "rttol" would be unknown.
  if (length(unknown)) stop("Unknown settings: ", paste(unknown, collapse = ", "), call. = FALSE)  # Skipped; there are no unknown setting names.
  settings[overrides] <- params[overrides]            # The 17 settings keep their defaults.
  if (use_shiny) settings <- find_adducts_shiny(settings)  # Skipped here because use_shiny = FALSE.
  if (is.null(settings)) return(invisible(NULL))      # Skipped; settings is a list.
  
  definitions <- as.data.frame(xcms::featureDefinitions(xdata_filled))  # Data frame with 6 rows; columns include mzmed and rtmed.
  intensities <- xcms::featureValues(xdata_filled, value = "into", method = "medret", filled = TRUE)  # 6 x 8 matrix; bio1 = c(100, 40, 10, 30, 80, 60).
  detected <- xcms::featureValues(xdata_filled, value = "into", method = "medret", filled = FALSE)  # 6 x 8 matrix; bio1 = c(NA, 40, 10, NA, 80, 60).
  ids <- rownames(definitions)                        # c("F1", "F2", "F3", "F4", "F5", "F6")
  mz <- definitions$mzmed                             # c(151.007276, 151.007476, 152.010631, 172.989221, 301.007276, 250)
  rt <- definitions$rtmed                             # c(100, 100.1, 100.3, 100.2, 101.4, 104)
  features <- seq_along(ids)                          # c(1, 2, 3, 4, 5, 6)
  samples <- colnames(intensities)                    # c("bio1", ..., "bio6", "QC", "Blank")
  
  raw_extension <- "\\.(mzml|mzxml|mzdata|cdf|netcdf|raw|wiff|d)$"  # Pattern for extensions such as ".mzML".
  sample_keys <- sub(raw_extension, "", basename(samples), ignore.case = TRUE)  # Example normalization: "/data/QC.mzML" -> "QC".
  declared_samples <- c(as.character(blank_names), as.character(qc_names))  # c("Blank", "QC")
  missing_samples <- declared_samples[!sub(raw_extension, "", basename(declared_samples), ignore.case = TRUE) %in% sample_keys]  # character(0)
  if (length(missing_samples)) stop("Blank or QC samples not found: ", paste(missing_samples, collapse = ", "), call. = FALSE)  # Skipped; both declared labels matched.
  is_blank <- sample_keys %in% sub(raw_extension, "", basename(blank_names), ignore.case = TRUE)  # c(FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, TRUE)
  is_qc <- sample_keys %in% sub(raw_extension, "", basename(qc_names), ignore.case = TRUE)  # c(FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, TRUE, FALSE)
  biological <- !is_blank & !is_qc                    # c(TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, FALSE, FALSE)
  if (sum(biological) < settings$min_common_samples)  # 6 < 5 is FALSE.
    stop("Not enough biological samples for correlation.", call. = FALSE)  # With 4 biological samples, this would stop the run.
  
  intensities[!is.finite(intensities) | intensities <= 0] <- NA_real_  # Bio1 stays c(100, 40, 10, 30, 80, 60).
  median_intensity <- apply(intensities[, !is_blank, drop = FALSE], 1, stats::median, na.rm = TRUE)  # F1 to F6: c(160, 64, 16, 48, 128, 96).
  median_intensity[is.na(median_intensity)] <- 0      # All 6 medians are defined in this run.
  
  # 1. Find nearby features and calculate Pearson correlations --------------
  
  rt_order <- order(rt)                               # c(1, 2, 4, 3, 5, 6)
  sorted_rt <- rt[rt_order]                           # F1=100, F2=100.1, F4=100.2, F3=100.3, F5=101.4, F6=104.
  window_end <- findInterval(sorted_rt + max(settings$rt_tol, settings$dup_rt_tol), sorted_rt)  # c(5, 5, 5, 5, 5, 6); the window is 2 s.
  if (sum(window_end - features) > 5e6)               # sum(c(4, 3, 2, 1, 0, 0)) = 10.
    stop("More than 5 million candidate pairs. Reduce the RT tolerance.", call. = FALSE)  # A candidate count of 5,000,001 would stop here.
  
  left <- rep.int(features, window_end - features)    # c(1, 1, 1, 1, 2, 2, 2, 3, 3, 4)
  pairs <- data.frame(a = rt_order[left], b = rt_order[left + sequence(window_end - features)])  # 10 x 2 data frame; first pairs: (1,2), (1,4), (1,3), (1,5).
  
  detected_full <- detected[ids, samples, drop = FALSE]  # 6 x 8 matrix; bio1 = c(NA, 40, 10, NA, 80, 60).
  detected_full[!is.finite(detected_full) | detected_full <= 0] <- NA_real_  # Bio1 has two NA values, at F1 and F4.
  detected <- detected_full[, biological, drop = FALSE]  # 6 x 6 matrix; columns bio1 through bio6.
  log_detected <- log2(detected)                      # 6 x 6 log2 matrix; F1 in bio2 = log2(120) = 6.91.
  
  pairs$r <- rep(NA_real_, nrow(pairs))               # 10 NA values, one per candidate pair.
  for (rows in split(seq_len(nrow(pairs)), pairs$a)) {  # For F1, rows = c(1, 2, 3, 4).
    x <- log_detected[pairs$a[rows[1L]], ]            # F1: c(NA, 6.91, 7.13, 7.32, 7.49, 7.64), rounded.
    y <- t(log_detected[pairs$b[rows], , drop = FALSE])  # 6 x 4 matrix; columns F2, F4, F3, F5.
    shared <- colSums(!is.na(y) & !is.na(x))          # Shared detections: c(F2=5, F4=5, F3=5, F5=5).
    valid <- which(shared >= settings$min_common_samples)  # c(1, 2, 3, 4)
    if (length(valid))                                # TRUE for the four F1 pairs.
      pairs$r[rows[valid]] <- suppressWarnings(stats::cor(x, y[, valid, drop = FALSE], use = "pairwise.complete.obs"))  # pairs$r[1:4] = c(1, 1, 1, 1).
  }
  
  rt_gap <- abs(rt[pairs$a] - rt[pairs$b])            # First four gaps: c(0.1, 0.2, 0.3, 1.4) s.
  mz_gap <- abs(mz[pairs$a] - mz[pairs$b])            # First four gaps: c(0.000200, 21.981945, 1.003355, 150).
  mz_tolerance <- sqrt(2) * pmax(mz * settings$ppm * 1e-6, settings$mz_abs_tol)  # F1: sqrt(2) * max(0.000755, 0.001) = 0.001414.
  coelute <- !is.na(pairs$r) & rt_gap <= settings$rt_tol  # All 10 candidate pairs meet this RT and correlation check.
  
  # 2. Find duplicate peaks and choose the most intense representative -------
  
  duplicate_tolerance <- pmax(pmax(mz[pairs$a], mz[pairs$b]) * settings$dup_ppm * 1e-6, settings$mz_abs_tol)  # F1-F2: max(0.000755, 0.001) = 0.001 Da.
  duplicate_edges <- !is.na(pairs$r) & pairs$r >= settings$dup_cor &  # F1-F2: r = 1 >= 0.98.
    rt_gap <= settings$dup_rt_tol & mz_gap <= duplicate_tolerance  # F1-F2 passes: 0.1 s <= 2 and 0.000200 <= 0.001.
  duplicate_groups <- cluster_feature_pairs(pairs[duplicate_edges, ], length(ids), settings$dup_cor)  # c(1, 1, NA, NA, NA, NA)
  
  duplicate_of <- rep(NA_integer_, length(ids))       # 6 NA integers before choosing representatives.
  for (group in split(features, duplicate_groups)) {  # group = c(1, 2), or F1 and F2.
    representative <- group[order(-median_intensity[group], group)[1L]]  # 1 (F1); its median 160 exceeds F2's 64.
    duplicate_of[setdiff(group, representative)] <- representative  # c(NA, 1, NA, NA, NA, NA)
  }
  
  # 3. Detect consecutive isotopes at charges 1 and 2 ------------------------
  
  parent <- rep(NA_integer_, length(ids))             # 6 NA integers; one parent slot per feature.
  charge <- isotope_rank <- parent                    # 6 NA integers in each vector.
  isotope_error <- rep(NA_real_, length(ids))         # 6 NA numeric values.
  
  unique_peak <- is.na(duplicate_of)                  # c(TRUE, FALSE, TRUE, TRUE, TRUE, TRUE)
  isotope_edges <- coelute & pairs$r >= settings$iso_cor_threshold & unique_peak[pairs$a] & unique_peak[pairs$b]  # Accepted pair rows: c(2, 3, 4, 8, 9, 10).
  isotope_pairs <- pairs[isotope_edges, ]             # 6 x 3 data frame: a, b and r.
  lighter <- ifelse(mz[isotope_pairs$a] <= mz[isotope_pairs$b], isotope_pairs$a, isotope_pairs$b)  # c(1, 1, 1, 3, 4, 3)
  heavier <- ifelse(lighter == isotope_pairs$a, isotope_pairs$b, isotope_pairs$a)  # c(4, 3, 5, 4, 5, 5)
  candidates <- split(heavier, lighter)               # list("1"=c(4, 3, 5), "3"=c(4, 5), "4"=5)
  detected_median <- apply(detected, 1L, stats::median, na.rm = TRUE)  # F1 to F6: c(160, 60, 15, 48, 120, 90).
  
  for (root in intersect(order(mz), lighter)) {       # Root indices: c(1, 3, 4); start with F1.
    if (!is.na(parent[root])) next                    # F1 has no parent; F3 is later skipped as its isotope.
    nearby <- candidates[[as.character(root)]]        # For F1: c(4, 3, 5), or F4, F3 and F5.
    gap <- mz[nearby] - mz[root]                      # c(21.981945, 1.003355, 150)
    best <- integer(0)                                # integer(0)
    for (z in c(1L, 2L)) {                            # Try z = 1, then z = 2.
      selected <- integer(0)                          # integer(0) at the start of each charge trial.
      errors <- numeric(0)                            # numeric(0) at the start of each charge trial.
      for (step in seq_len(settings$max_isotopes)) {  # At z = 1, M+1 is found and M+2 is tested next.
        
        error <- gap - step * 1.0033548 / z           # At z = 1, M+1: c(20.9785902, 2e-7, 148.9966452).
        if (step == 2L) {                             # TRUE at the M+2 trial.
          for (offset in c(1.9957958, 1.9970499)) {   # M+2 alternates: sulfur-34, then chlorine-37.
            alternative <- gap - offset / z           # For sulfur-34 at z = 1: gap - 1.9957958.
            closer <- abs(alternative) < abs(error)   # For that sulfur trial: c(FALSE, TRUE, FALSE).
            error[closer] <- alternative[closer]      # F3's error becomes -0.9924408 at the M+2 trial.
          }
        }
        
        matches <- which(is.na(parent[nearby]) & !nearby %in% selected & abs(error) <= mz_tolerance[nearby])  # At z = 1, M+1: 2, the position of F3 in nearby.
        if (!length(matches)) break                   # At z = 1, M+2 and z = 2, M+1: integer(0), so stop the trial.
        
        if (step == 1L) {                             # TRUE for the accepted M+1 spacing.
          ratios <- sweep(detected[nearby[matches], , drop = FALSE], 2L, detected[root, ], "/")  # 1 x 6 matrix; F3/F1 = c(NA, 0.1, 0.1, 0.1, 0.1, 0.1).
          ratio <- apply(ratios, 1L, stats::median, na.rm = TRUE)  # c(F3 = 0.1)
          cv <- apply(ratios, 1L, stats::sd, na.rm = TRUE) / rowMeans(ratios, na.rm = TRUE)  # c(F3 = 0)
          max_ratio <- 1.5 * 0.0107 / (1 - 0.0107) * (mz[root] * z / 12)  # 0.20416 for F1 at z = 1.
          matches <- matches[which(cv < settings$iso_ratio_cv_max & ratio >= settings$iso_ratio_min & ratio <= max_ratio)]  # 2; CV and median ratio both pass.
        } else if (step <= 3L) {                      # For an accepted spacing at M+2 or M+3.
          matches <- matches[which(detected_median[nearby[matches]] < detected_median[root])]  # Example: a candidate median of 170 fails against F1's 160.
        }
        
        if (!length(matches)) break                   # FALSE for F3 at M+1.
        closest <- matches[which.min(abs(error[matches]))]  # 2, the position in nearby with the smallest valid error.
        selected <- c(selected, nearby[closest])      # 3, the original feature index of F3.
        errors <- c(errors, error[closest])           # About 2e-7 m/z.
      }
      if (length(selected) > length(best)) {          # 1 > 0 for z = 1; z = 2 finds zero ranks.
        best <- selected                              # 3 (F3)
        best_charge <- z                              # 1
        best_errors <- errors                         # About 2e-7 m/z.
      }
    }
    
    if (!length(best)) next                           # FALSE for F1; its winning pattern contains F3.
    parent[best] <- root                              # c(NA, NA, 1, NA, NA, NA)
    charge[c(root, best)] <- best_charge              # c(1, NA, 1, NA, NA, NA)
    isotope_rank[best] <- seq_along(best)             # c(NA, NA, 1, NA, NA, NA)
    isotope_error[best] <- best_errors / mz[best] * 1e6  # F3: about 0.001316 ppm.
  }
  
  # 4. Find compounds in each correlated group -----------------------------
  
  monoisotopic <- unique_peak & is.na(parent)         # c(TRUE, FALSE, FALSE, TRUE, TRUE, TRUE)
  adduct_edges <- coelute & pairs$r >= settings$cor_threshold & monoisotopic[pairs$a] & monoisotopic[pairs$b]  # Only pair rows 2, 4 and 9 pass.
  clusters <- rep(NA_integer_, length(ids))           # 6 NA integers before grouping.
  if (any(adduct_edges)) {                            # TRUE; there are 3 eligible edges.
    edges <- as.vector(rbind(pairs$a[adduct_edges], pairs$b[adduct_edges]))  # c(1, 4, 1, 5, 4, 5), read as endpoint pairs.
    graph <- igraph::make_graph(edges, n = length(ids), directed = FALSE)  # Undirected graph with 6 vertices and 3 edges.
    components <- igraph::components(graph)           # Component sizes: c(3, 1, 1, 1).
    clusters <- match(components$membership, which(components$csize > 1L))  # c(1, NA, NA, 1, 1, NA)
  }
  
  if (is.null(adduct_table)) {                        # TRUE; the example supplies no adduct table.
    adduct_table <- data.frame(                       # 19 x 5 data frame before mode filtering.
      adduct = c("[M+H]+", "[M+Na]+", "[M+NH4]+", "[M+K]+", "[M+H-H2O]+", "[M+ACN+H]+",  # First labels: "[M+H]+", "[M+Na]+", "[M+NH4]+", ...
                 "[M+2Na-H]+", "[2M+H]+", "[2M+Na]+", "[M+2H]2+",  # More positive labels, including dimers and charge 2.
                 "[M-H]-", "[M+FA-H]-", "[M+Cl]-", "[M+CH3COO]-", "[M-H2O-H]-",  # Start of the negative-mode labels.
                 "[M+Na-2H]-", "[2M-H]-", "[2M+FA-H]-", "[M-2H]2-"),  # Last negative label: "[M-2H]2-".
      total_shift = c(1.007276, 22.989221, 18.033823, 38.963158, -17.003289, 42.033825,  # First two shifts: 1.007276 and 22.989221 Da.
                      44.971160, 1.007276, 22.989221, 2.014552,  # [2M+H]+ uses the proton shift 1.007276 Da.
                      -1.007276, 44.998201, 34.969402, 59.013851, -19.017841,  # [M-H]- uses a shift of -1.007276 Da.
                      20.974669, -1.007276, 44.998201, -2.014552),  # The last shift is -2.014552 Da.
      charge   = c(1, 1, 1, 1, 1, 1, 1, 1, 1, 2, -1, -1, -1, -1, -1, -1, -1, -1, -2),  # Signed charges; 2 for [M+2H]2+ and -2 for [M-2H]2-.
      n_mol    = c(1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1),  # For example, n_mol = 2 for [2M+H]+.
      polarity = c(rep("pos", 10), rep("neg", 9)),    # 10 "pos" rows, then 9 "neg" rows.
      stringsAsFactors = FALSE                        # Labels and polarity are character columns.
    )
  }
  
  missing_columns <- setdiff(c("adduct", "total_shift", "charge", "n_mol", "polarity"), names(adduct_table))  # character(0)
  if (length(missing_columns)) stop("Missing adduct table columns: ", paste(missing_columns, collapse = ", "), call. = FALSE)  # Skipped; all 5 required columns are present.
  adduct_table <- adduct_table[which(adduct_table$polarity == settings$polarity), , drop = FALSE]  # 10 x 5 data frame for "pos".
  if (!nrow(adduct_table)) stop("No adducts for the selected polarity: ", settings$polarity, call. = FALSE)  # 10 rows remain, so continue.
  
  default_freq <- c("[M+H]+" = 4, "[M-H]-" = 4, "[M+Na]+" = 3, "[M+NH4]+" = 3, "[M+K]+" = 2)  # Example entries: "[M+H]+" = 4, "[M+Na]+" = 3.
  if (is.null(adduct_table[["freq"]])) adduct_table$freq <- NA_real_  # Adds a numeric freq column with 10 NA values.
  missing_freq <- is.na(adduct_table$freq)            # 10 TRUE values for the built-in table.
  freq <- default_freq[as.character(adduct_table$adduct[missing_freq])]  # c(4, 3, 3, 2, NA, NA, NA, NA, NA, NA)
  adduct_table$freq[missing_freq] <- ifelse(is.na(freq), 1, freq)  # c(4, 3, 3, 2, 1, 1, 1, 1, 1, 1)
  ion_charge <- abs(adduct_table$charge)              # c(1, 1, 1, 1, 1, 1, 1, 1, 1, 2)
  
  primary <- compound <- rep(NA_integer_, length(ids))  # Each vector starts with 6 NA integers.
  monomer <- rep(FALSE, length(ids))                  # 6 FALSE values.
  adduct <- rep(NA_character_, length(ids))           # 6 NA character values.
  neutral_mass <- adduct_error <- rep(NA_real_, length(ids))  # Each vector starts with 6 NA numeric values.
  compound_id <- 0L                                   # 0 before accepting the first compound.
  
  for (group in split(features, clusters)) {          # group = c(1, 4, 5), or F1, F4 and F5.
    while (length(group) >= 2L) {                     # 3 >= 2 is TRUE on entry.
      
      hypotheses <- which(outer(charge[group], ion_charge, "==") |  # Known charges in this group: c(1, NA, NA).
                            outer(is.na(charge[group]), ion_charge %in% c(1L, 2L), "&"), arr.ind = TRUE)  # 29 x 2 index matrix; F4 and F5 can also try charge 2.
      feature <- group[hypotheses[, 1L]]              # First three elements: c(1, 4, 5).
      ion <- hypotheses[, 2L]                         # First three elements: c(1, 1, 1), all [M+H]+.
      mass_factor <- ion_charge[ion] / adduct_table$n_mol[ion]  # Example: 1 for F1 [M+H]+; 0.5 for F5 [2M+H]+.
      masses <- (mz[feature] * ion_charge[ion] - adduct_table$total_shift[ion]) / adduct_table$n_mol[ion]  # Hypotheses 1, 5 and 24 all give 150 Da.
      tolerance <- mz_tolerance[feature] * mass_factor  # F5 [2M+H]+: 0.002128443 * 0.5 = 0.001064221 Da.
      freq <- adduct_table$freq[ion]                  # For hypotheses 1, 5 and 24: c(4, 3, 1).
      is_monomer <- adduct_table$n_mol[ion] == 1L     # For hypotheses 1, 5 and 24: c(TRUE, TRUE, FALSE).
      ppm_scale <- 1e6 / (mass_factor * mz[feature])  # F1 [M+H]+: 1e6 / 151.007276 = 6622.2.
      
      mass_order <- which(is.finite(masses) & masses > 0)  # 1:29; all hypothesis masses are valid here.
      mass_order <- mass_order[order(masses[mass_order])]  # Starts c(25, 22, 26, 23, ...); 150 Da is at positions 14:16.
      if (length(mass_order) < 2L) break              # 29 < 2 is FALSE.
      
      sorted_mass <- masses[mass_order]               # 29 masses, from about 64.009 to 600 Da.
      width <- max(tolerance[mass_order])             # 0.004256886 Da.
      first <- findInterval(sorted_mass - width, sorted_mass, left.open = TRUE) + 1L  # For i = 14: first[14] = 14.
      last <- findInterval(sorted_mass + width, sorted_mass)  # For i = 14: last[14] = 16.
      
      best <- integer(0)                              # integer(0) before evaluating anchors.
      best_error <- Inf                               # Inf before evaluating anchors.
      best_prior <- -Inf                              # -Inf before evaluating anchors.
      
      for (i in seq_along(mass_order)) {              # Example iteration i = 14, the F1 [M+H]+ match.
        anchor <- mass_order[i]                       # 1, the hypothesis at sorted mass position 14.
        matching <- mass_order[seq.int(first[i], last[i])]  # c(1, 5, 24), the three 150 Da hypotheses.
        error <- abs(masses[matching] - masses[anchor])  # c(0, 0, 0) Da from the 150 Da anchor.
        close <- error <= pmax(tolerance[matching], tolerance[anchor]) &  # All three satisfy the neutral-mass tolerance.
          abs(rt[feature[matching]] - rt[feature[anchor]]) <= settings$rt_tol  # RT gaps are c(0, 0.2, 1.4) s; close = c(TRUE, TRUE, TRUE).
        matching <- matching[close]                   # c(1, 5, 24)
        if (length(unique(feature[matching])) < max(2L, length(best))) next  # 3 distinct features, enough to continue.
        matching <- matching[order(error[close] * ppm_scale[matching], -freq[matching])]  # c(1, 5, 24); equal ppm errors, then freq 4, 3, 1.
        
        selected <- anchor                            # 1 before adding the other matches.
        for (hit in matching) {                       # hit takes 1, 5, then 24.
          if (!feature[hit] %in% feature[selected] && !ion[hit] %in% ion[selected])  # Skip hit 1; hits 5 and 24 add unused features and labels.
            selected <- c(selected, hit)              # selected grows to c(1, 5), then c(1, 5, 24).
        }
        
        n <- length(selected)                         # 3 features.
        if (n < max(2L, length(best)) || !any(is_monomer[selected]) ||  # The group contains two monomers.
            (n == 2L && max(freq[selected]) < settings$common_adduct_freq)) next  # The extra common-adduct cutoff applies only when n = 2.
        mean_error <- mean(abs(masses[selected] - stats::median(masses[selected])) * ppm_scale[selected])  # 0 ppm; all three hypotheses give 150 Da.
        prior <- sum(freq[selected])                  # 4 + 3 + 1 = 8.
        if (n > length(best) || mean_error < best_error || (mean_error == best_error && prior > best_prior)) {  # The three-feature group beats the previously found pair.
          best <- selected                            # c(1, 5, 24)
          best_error <- mean_error                    # 0 ppm.
          best_prior <- prior                         # 8.
        }
      }
      if (length(best) < 2L) break                    # FALSE because best contains 3 hypotheses.
      
      members <- feature[best]                        # c(1, 4, 5), or F1, F4 and F5.
      compound_id <- compound_id + 1L                 # 1.
      compound[members] <- compound_id                # c(1, NA, NA, 1, 1, NA)
      monomer[members] <- is_monomer[best]            # c(TRUE, FALSE, FALSE, TRUE, FALSE, FALSE)
      eligible <- best[is_monomer[best]]              # c(1, 5), the two monomer hypotheses.
      primary_order <- order(-freq[eligible], -median_intensity[feature[eligible]])  # c(1, 2) because priorities are c(4, 3).
      primary[members] <- feature[eligible[primary_order[1L]]]  # c(1, NA, NA, 1, 1, NA); F1 is the primary.
      adduct[members] <- as.character(adduct_table$adduct[ion[best]])  # c("[M+H]+", NA, NA, "[M+Na]+", "[2M+H]+", NA)
      median_mass <- stats::median(masses[best])      # 150 Da.
      neutral_mass[members] <- median_mass            # c(150, NA, NA, 150, 150, NA)
      adduct_error[members] <- (masses[best] - median_mass) * ppm_scale[best]  # c(0, NA, NA, 0, 0, NA) ppm.
      group <- setdiff(group, members)                # integer(0); all three members have been assigned.
    }
  }
  
  # 5. Sum intensities under the final feature IDs ---------------------------
  
  target <- features                                  # c(1, 2, 3, 4, 5, 6)
  isotopes <- which(!is.na(parent))                   # 3 (F3)
  duplicates <- which(!is.na(duplicate_of))           # 2 (F2)
  if (settings$merge_isotopes) target[isotopes] <- parent[isotopes]  # c(1, 2, 1, 4, 5, 6)
  
  if (settings$merge_adducts) {                       # TRUE with the default settings.
    to_primary <- which(monomer[target])              # c(1, 3, 4): F1, F3 via F1, and F4.
    target[to_primary] <- primary[target[to_primary]]  # c(1, 2, 1, 1, 5, 6)
  }
  if (settings$merge_duplicates) target[duplicates] <- target[duplicate_of[duplicates]]  # c(1, 1, 1, 1, 5, 6)
  
  moved <- which(target != features)                  # c(2, 3, 4), the rows that move to F1.
  intensities[moved, ] <- detected_full[moved, , drop = FALSE]  # Bio1 in those rows: c(40, 10, NA), replacing c(40, 10, 30).
  merged <- rowsum(intensities, target, na.rm = TRUE)  # 3 x 8 matrix; bio1 = c(150, 80, 60).
  merged[merged == 0] <- NA_real_                     # All-missing sums become NA.
  rownames(merged) <- ids[as.integer(rownames(merged))]  # c("F1", "F5", "F6")
  
  # Annotate all original features and export the retained XCMS selection ----
  
  parent_or_self <- features                          # c(1, 2, 3, 4, 5, 6)
  parent_or_self[isotopes] <- parent[isotopes]        # c(1, 2, 1, 4, 5, 6)
  
  annotation <- data.frame(                           # 6 x 18 data frame of all original features.
    feature_id = ids, mzmed = mz, rtmed = rt, median_intensity = median_intensity,  # Example F1: m/z 151.007276, RT 100, median 160.
    duplicate_of = ids[duplicate_of], isotope = ifelse(is.na(isotope_rank), NA_character_, paste0("M+", isotope_rank)),  # F2 is a duplicate of F1; F3 has isotope = "M+1".
    isotope_of = ids[parent], isotope_ppm_error = round(isotope_error, 2), charge = charge,  # F3: isotope_of = "F1", error = 0 after rounding, charge = 1.
    cluster_id = clusters[parent_or_self], compound_id = compound[parent_or_self],  # F3 inherits cluster 1 and compound 1.
    adduct = adduct, neutral_mass = neutral_mass, adduct_mz_ppm_error = adduct_error,  # F5: "[2M+H]+", 150 Da, 0 ppm.
    is_primary = !is.na(primary) & primary == features, primary_feature = ids[primary],  # F1 is primary; F4 and F5 point to "F1".
    merged_into = ifelse(target == features, NA_character_, ids[target]), kept = target == features  # F2, F3 and F4 merge into F1; F1, F5 and F6 are kept.
  )
  
  extra_columns <- setdiff(names(annotation), c("feature_id", "mzmed", "rtmed"))  # 15 column names, from median_intensity through kept.
  definitions[extra_columns] <- annotation[extra_columns]  # 6 metadata rows with 15 annotation columns added.
  
  summary <- list(n_features = length(ids), n_pairs_tested = nrow(pairs),  # n_features = 6; n_pairs_tested = 10.
                  n_duplicates = length(duplicates), n_isotopes = length(isotopes),  # n_duplicates = 1; n_isotopes = 1.
                  n_compounds = compound_id, n_merged_rows = nrow(merged))  # n_compounds = 1; n_merged_rows = 3.
  
  parameters <- c(settings, list(blank_samples = samples[is_blank], qc_samples = samples[is_qc],  # Records the settings plus blank = "Blank" and QC = "QC".
                                 correlation_sample_names = samples[biological], summary = summary, adduct_table = adduct_table))  # 22 list entries in all, including bio1 to bio6 and the adduct table.
  
  out_data <- file.path(data_folder, output_subdir)   # Example: "./data/1_Pre-processing".
  out_params <- file.path(param_folder, output_subdir)  # Example: "./params/1_Pre-processing".
  for (folder in unique(c(out_data, out_params))) dir.create(folder, recursive = TRUE, showWarnings = FALSE)  # Create the two output folders if needed.
  
  utils::write.csv(data.frame(feature_id = rownames(merged), merged, check.names = FALSE),  # 3 x 9 CSV table with feature_id plus 8 samples.
                   file.path(out_data, "merged_feature_intensities.csv"), row.names = FALSE)  # Write the merged intensity CSV.
  utils::write.csv(annotation, file.path(out_data, "feature_annotations.csv"), row.names = FALSE)  # 6 x 18 CSV with one row per original feature.
  jsonlite::write_json(parameters, file.path(out_params, "adduct_search_params.json"),  # Write the settings, sample lists, summary and adduct table.
                       auto_unbox = TRUE, pretty = TRUE, digits = NA, na = "null")  # JSON null represents an NA value.
  
  list(feature_definitions = definitions, merged_feature_intensities = merged,  # Returned list includes the 6-row definitions and 3 x 8 matrix.
       annotation = annotation, summary = summary, params = parameters,  # Also returns the 6 x 18 annotations, summary and parameters.
       xdata_fusionned = xcms::filterFeatureDefinitions(xdata_filled, features = rownames(merged)))  # Retained XCMS features: c("F1", "F5", "F6").
}

# Set the thresholds and merges for one run

find_adducts_shiny <- function(p) {
  ui <- shiny::fluidPage(
    title = "Adduct, isotope and duplicate search",
    shiny::tags$head(shiny::tags$style(shiny::HTML("
      body { background: #f5f7fb; }
      .fa-settings {
        max-width: 1280px;
        margin: 0 auto;
        padding: 32px 14px 40px;
        color: #182333;
      }
      .fa-header {
        margin-bottom: 24px;
        padding: 5px 0 5px 17px;
        border-left: 4px solid #2c7be5;
      }
      .fa-header h1 { margin: 0 0 7px; font-size: 30px; font-weight: 700; }
      .fa-hint { color: #46556a; line-height: 1.5; margin: 0 0 14px; }
      .fa-header .fa-hint { margin-bottom: 0; }
      .fa-layout { display: grid; grid-template-columns: 276px minmax(0, 1fr); gap: 20px; }
      .fa-cards { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 16px; }
      .fa-card, .fa-run, .fa-advanced {
        background: #fff;
        border: 1px solid #dfe6ef;
        border-radius: 9px;
        padding: 17px;
      }
      .fa-run { align-self: start; }
      .fa-run h2, .fa-step-title h2 {
        font-size: 17px;
        line-height: 1.25;
        font-weight: 700;
        margin: 0;
      }
      .fa-run h2 { margin-bottom: 16px; }
      .fa-run h3, .fa-advanced h3 {
        font-size: 14px;
        font-weight: 700;
        margin: 0 0 11px;
      }
      .fa-run hr { margin: 16px 0; border-color: #e6ecf4; }
      .fa-step-title { display: flex; align-items: center; gap: 9px; margin-bottom: 8px; }
      .fa-step-number {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 25px;
        height: 25px;
        border-radius: 6px;
        background: #e8f2ff;
        color: #174e94;
        font-weight: 700;
      }
      .fa-fields { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 0 12px; }
      .fa-settings .shiny-input-container { max-width: 100%; }
      .fa-settings .control-label { color: #263547; font-weight: 600; }
      .fa-settings .form-control { border-color: #cdd8e5; }
      .fa-settings summary:focus-visible, .fa-settings .btn:focus-visible {
        outline: 2px solid #2169bf;
        outline-offset: 3px;
      }
      .fa-settings .checkbox label { line-height: 1.45; }
      .fa-actions { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 17px; }
      .fa-actions .btn { flex: 1 1 auto; }
      .fa-actions .btn-primary { background: #2568bf; border-color: #2568bf; }
      .fa-actions .btn-primary:hover { background: #1d549b; border-color: #1d549b; }
      .fa-advanced { margin-top: 16px; padding: 14px 17px; }
      .fa-advanced summary {
        display: list-item;
        cursor: pointer;
        color: #25364e;
        font-weight: 700;
      }
      .fa-advanced summary::marker { color: #2568bf; }
      @media (max-width: 1000px) {
        .fa-layout { grid-template-columns: 240px minmax(0, 1fr); gap: 14px; }
        .fa-cards { grid-template-columns: 1fr; }
      }
      @media (max-width: 680px) {
        .fa-settings { padding: 20px 4px 26px; }
        .fa-header h1 { font-size: 24px; }
        .fa-layout { grid-template-columns: 1fr; }
      }
      @media (max-width: 360px) {
        .fa-fields { grid-template-columns: 1fr; }
      }
    "))),
    shiny::div(
      class = "fa-settings",
      shiny::tags$header(
        class = "fa-header",
        shiny::h1("Adduct, isotope and duplicate search"),
        shiny::p(class = "fa-hint", "Set the matching thresholds and choose which features to merge.")
      ),
      shiny::div(
        class = "fa-layout",
        shiny::tags$aside(
          class = "fa-run",
          shiny::h2("Run settings"),
          shiny::radioButtons("polarity", "Ionization mode",
                              c("Positive" = "pos", "Negative" = "neg"), p$polarity,
                              inline = TRUE),
          shiny::hr(),
          shiny::h3("Feature reduction"),
          shiny::checkboxInput("merge_duplicates", "Sum duplicate peak intensities", p$merge_duplicates),
          shiny::checkboxInput("merge_isotopes", "Sum isotopes into the monoisotopic feature",
                               p$merge_isotopes),
          shiny::checkboxInput("merge_adducts", "Sum adducts into the primary ion", p$merge_adducts),
          shiny::div(
            class = "fa-actions",
            shiny::actionButton("submit", "Run and export", class = "btn-primary"),
            shiny::actionButton("cancel", "Cancel")
          )
        ),
        shiny::div(
          shiny::div(
            class = "fa-cards",
            shiny::tags$section(
              class = "fa-card",
              shiny::div(
                class = "fa-step-title",
                shiny::span(class = "fa-step-number", "1"),
                shiny::h2("Prescreening")
              ),
              shiny::p(class = "fa-hint", "Compare log2 intensities of detected peaks with nearby retention times. Blanks and QC samples are excluded."),
              shiny::div(
                class = "fa-fields",
                shiny::numericInput("rt_tol", "Isotope and adduct RT (s)",
                                    value = p$rt_tol, step = 0.1, width = "100%"),
                shiny::numericInput("min_common_samples", "Minimum shared samples",
                                    value = p$min_common_samples, min = 2, step = 1, width = "100%")
              )
            ),
            shiny::tags$section(
              class = "fa-card",
              shiny::div(
                class = "fa-step-title",
                shiny::span(class = "fa-step-number", "2"),
                shiny::h2("Duplicates")
              ),
              shiny::p(class = "fa-hint", "Match peaks with close m/z and RT. The peak with the highest median intensity represents the group."),
              shiny::div(
                class = "fa-fields",
                shiny::numericInput("dup_ppm", "Mass tolerance (ppm)",
                                    value = p$dup_ppm, step = 0.1, width = "100%"),
                shiny::numericInput("dup_rt_tol", "Maximum RT difference (s)",
                                    value = p$dup_rt_tol, step = 0.1, width = "100%"),
                shiny::numericInput("dup_cor", "Minimum correlation",
                                    value = p$dup_cor, step = 0.01, width = "100%")
              )
            ),
            shiny::tags$section(
              class = "fa-card",
              shiny::div(
                class = "fa-step-title",
                shiny::span(class = "fa-step-number", "3"),
                shiny::h2("Isotopes")
              ),
              shiny::p(class = "fa-hint", "Compare consecutive isotope patterns at charges 1 and 2."),
              shiny::div(
                class = "fa-fields",
                shiny::numericInput("iso_cor_threshold", "Minimum correlation",
                                    value = p$iso_cor_threshold, step = 0.01, width = "100%"),
                shiny::numericInput("max_isotopes", "Maximum isotope rank",
                                    value = p$max_isotopes, step = 1, width = "100%"),
                shiny::numericInput("iso_ratio_cv_max", "Maximum M+1/M0 ratio CV",
                                    value = p$iso_ratio_cv_max, min = 0, step = 0.01, width = "100%"),
                shiny::numericInput("iso_ratio_min", "Minimum median M+1/M0 ratio",
                                    value = p$iso_ratio_min, min = 0, step = 0.001, width = "100%")
              )
            ),
            shiny::tags$section(
              class = "fa-card",
              shiny::div(
                class = "fa-step-title",
                shiny::span(class = "fa-step-number", "4"),
                shiny::h2("Adducts")
              ),
              shiny::p(class = "fa-hint", "Rank neutral-mass matches by feature count, mean ppm error and adduct priority."),
              shiny::div(
                class = "fa-fields",
                shiny::numericInput("cor_threshold", "Minimum correlation",
                                    value = p$cor_threshold, step = 0.01, width = "100%"),
                shiny::numericInput("common_adduct_freq", "Minimum adduct priority for two-feature groups",
                                    value = p$common_adduct_freq, min = 0, step = 0.1, width = "100%")
              )
            )
          ),
          shiny::tags$details(
            class = "fa-advanced",
            shiny::tags$summary("Advanced settings"),
            shiny::div(
              class = "fa-fields",
              shiny::numericInput("ppm", "Mass tolerance (ppm)", value = p$ppm, step = 0.1, width = "100%"),
              shiny::numericInput("mz_abs_tol", "Minimum m/z tolerance (Da)",
                                  value = p$mz_abs_tol, step = 0.0001, width = "100%")
            )
          )
        )
      )
    )
  )
  
  shiny::runApp(shiny::shinyApp(ui = ui, server = function(input, output, session) {
    done <- FALSE
    session$onSessionEnded(function() {
      if (!done) shiny::stopApp(NULL)
    })
    
    shiny::observeEvent(input$cancel, {
      done <<- TRUE
      shiny::stopApp(NULL)
    })
    
    shiny::observeEvent(input$submit, {
      values <- p
      for (name in names(values)) {
        values[name] <- list(input[[name]])
      }
      numeric_fields <- names(p)[vapply(p, is.numeric, logical(1))]
      numbers <- unlist(values[numeric_fields])
      if (length(numbers) != length(numeric_fields) || any(!is.finite(numbers) | numbers < 0) ||
          values$min_common_samples < 2 || values$max_isotopes < 1 ||
          any(numbers[c("cor_threshold", "dup_cor", "iso_cor_threshold")] > 1)) {
        shiny::showNotification("Check the matching thresholds and sample counts.", type = "error")
        return()
      }
      
      done <<- TRUE
      shiny::stopApp(values)
    })
  }), launch.browser = TRUE)
}



########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#' Function to extract MS2 spectra from grouped/aligned features and export them to MGF and/or MSP format
#'
#' @param xdata_filled XCMSnExp object with grouped/aligned and filled features (output of the correspondence step)
#' @param param_folder Folder path to save parameters
#' @param data_folder Folder path to save the exported spectra files
#' @param gnps_feature_metadata Metadata for features retained after fusion, indexed by XCMS feature ID
#' @param gnps_intensity_matrix Intensities for retained features, indexed by XCMS feature ID
#' @return NULL if no spectra were exported, otherwise a list with:
#'         - `ms2_consensus`: Consensus Spectra object with one spectrum per feature
#'         - `export_parameters`: Parameters used for the extraction and export
#'         - `feature_scanIndex_matching`: Mapping between features and scan indices
#'         - `gnps_feature_table`: Exported GNPS2 feature table, if available
#'
#' @details This function assumes the following packages are already attached in the session :
#'          shiny, Spectra, MsBackendMgf, MsBackendMsp, xcms, future, future.apply, future.callr,
#'          doFuture, parallelly, tictoc, dplyr, jsonlite.

export_MS2_spectra <- function(xdata_filled, param_folder, data_folder,
                               gnps_feature_metadata = NULL, gnps_intensity_matrix = NULL) {
  
  # Internal function for the Shiny interface
  
  run_ms2_export_gui <- function() {
    
    ui <- fluidPage(
      titlePanel("MS2 Spectra Extraction (MGF / MSP export)"),
      sidebarLayout(
        sidebarPanel(
          checkboxInput(
            inputId = "do_extraction",
            label   = "Do you want to extract the MS2 spectra of your features (.mgf and .msp) ?",
            value   = FALSE
          ),
          conditionalPanel(
            condition = "input.do_extraction == true",
            br(),
            numericInput(
              inputId = "ppm_value",
              label   = "ppm tolerance",
              value   = 7,
              min     = 0,
              step    = 1
            ),
            selectInput(
              inputId  = "spectra_method",
              label    = "Spectrum selection method",
              choices  = c(
                "all"         = "all",
                "closest_rt"  = "closest_rt",
                "largest_tic" = "largest_tic",
                "largest_bpi" = "largest_bpi",
                "signal"      = "signal"
              ),
              selected = "largest_tic"
            ),
            numericInput(
              inputId = "min_prop",
              label   = "Minimum proportion of samples required for a fragment to be kept",
              value   = 0.75, min = 0.6, max = 1, step = 0.05
            ),
          ),
          br(),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4("Why extract MS2 spectra ?"),
          p("Extracting the MS2 (fragmentation) spectra associated with each feature allows you to perform ",
            "putative annotation / identification of your metabolites, by submitting them to GNPS ",
            "Feature-Based Molecular Networking (FBMN), SIRIUS, or any other annotation tool ",
            "accepting .mgf or .msp files."),
          br(),
          tags$b(style = "color:red;", "WARNING :"),
          p(style = "color:red;",
            "This step can take several hours depending on the computing power of your machine. ",
            "Example : a matrix with 9000 features, including about 4772 MS2 spectra, took approximately ",
            "70 minutes with 10 cores and 32 Go of RAM. Be careful of RAM saturation with large datasets ",
            "and/or a high number of parallel workers."),
          br(),
          conditionalPanel(
            condition = "input.do_extraction == true",
            h4("Parameter description"),
            tags$b("ppm tolerance :"),
            p("Mass accuracy tolerance (in ppm) to expand the m/z range of each peak (on each side) by
               a value dependent on the peak's m/z. A smaller value is more ",
              "stringent (higher specificity), a larger value is more permissive (higher sensitivity to ",
              "mass drift of the instrument)."),
            br(),
            tags$b("Step 1 — Spectrum selection method (within each sample) :"),
            p("Even within a single sample, a chromatographic peak can have several MS2 scans ",
              "associated to it. This happens because dynamic exclusion only lasts for a limited ",
              "time window (often 10-30s) : if the peak elutes longer than that, the same precursor ",
              "can be re-selected once exclusion expires. Other reasons include different charge ",
              "states or isotopologues being triggered as separate precursor events, methods using ",
              "multiple/stepped collision energies on purpose, or the tolerant m/z/RT matching itself ",
              "picking up a nearby co-eluting/isobaric compound. This parameter defines which of these ",
              "candidate spectra is retained for that peak, in that sample :"),
            tags$ul(
              tags$li(tags$b("all"), " (default) : return all spectra for each chromatographic peak."),
              tags$li(tags$b("closest_rt"), " : return the spectrum with the retention time closest to the ",
                      "peak's retention time (at apex)."),
              tags$li(tags$b("largest_tic"), " : return the spectrum with the largest total signal (sum of ",
                      "peaks intensities)."),
              tags$li(tags$b("largest_bpi"), " : return the spectrum with the largest peak intensity ",
                      "(maximal peak intensity)."),
              tags$li(tags$b("signal"), " : only for object being a XCMSnExp : return the spectrum with the ",
                      "sum of intensities most similar to the peak's apex signal (\"maxo\") ; only supported ",
                      "for msLevel = 2.")
            ),
            br(),
            tags$b("Step 2 — Consensus spectrum construction (across samples) :"),
            p("After Step 1, one candidate spectrum remains per sample supporting that feature. Instead of picking a ",
              "single sample's spectrum, this second step merges all candidate spectra into one consensus ",
              "spectrum per feature : a fragment is kept only if it is found consistently, at the same m/z ",
              "(within the ppm tolerance above), across a sufficient proportion of the candidate spectra. ",
              "This filters out fragments that appear in only one or a few samples (noise, co-eluting ",
              "compounds, chimeric spectra) and keeps only the reproducible fragmentation pattern."),
            
            p(em("Note : the two steps above are sequential, not alternatives. Step 1 selects one ",
                 "candidate spectrum per sample ; Step 2 then merges those candidates into the ",
                 "feature's final consensus spectrum, using the proportion threshold above."))
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$submit, {
        if (!isTRUE(input$do_extraction)) {
          stopApp(list(do_extraction = FALSE))
        } else {
          stopApp(list(
            do_extraction       = TRUE,
            ppm_value           = input$ppm_value,
            spectra_method      = input$spectra_method,
            min_prop            = input$min_prop
          ))
        }
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  # Run the GUI and retrieve parameters
  
  MS2_export_list <- run_ms2_export_gui()
  
  # Check if the user canceled
  
  if (is.null(MS2_export_list)) {
    message("MS2 extraction canceled by user.")
    return(NULL)
  }
  
  # Check if the user chose to skip the extraction
  
  if (!isTRUE(MS2_export_list$do_extraction)) {
    message("MS2 extraction skipped by user.")
    return(NULL)
  }
  
  
  # Parallel backend setup
  
  n_workers <- max(2, parallelly::availableCores(omit = 3L))
  cat("Workers requested :", n_workers, "\n")
  
  plan(callr, workers = n_workers)   # no sockets, no admin rights needed
  
  cat("Active future plan   :", class(plan())[1], "\n")
  cat("Future workers       :", nbrOfWorkers(), "\n")
  cat("BiocParallel backend :", class(bpparam())[1], "\n")
  
  
  # MS2 spectra extraction (parallelized across features)
  
  feature_definitions <- featureDefinitions(xdata_filled)
  all_feat <- seq_len(nrow(feature_definitions))
  chunks   <- split(all_feat, cut(seq_along(all_feat), breaks = nbrOfWorkers(), labels = FALSE))
  
  cat("Total features :", length(all_feat), "| Chunks :", length(chunks),
      "| ~", ceiling(length(all_feat) / nbrOfWorkers()), "features/worker\n")
  
  results_list <- future_lapply(
    chunks,
    function(ids) {
      featureSpectra(
        xdata_filled,
        msLevel     = 2L,
        expandRt    = 0,
        ppm         = MS2_export_list$ppm_value,
        skipFilled  = TRUE,
        features    = ids,
        return.type = "Spectra",
        method      = MS2_export_list$spectra_method
      )
    },
    future.globals  = list(xdata_filled = xdata_filled, MS2_export_list = MS2_export_list),
    future.packages = c("xcms", "Spectra")
  )
  
  # Combine chunks and drop the empty ones
  
  feature_ms2 <- Reduce(c, Filter(function(x) length(x) > 0, results_list))
  
  if (length(feature_ms2) == 0) {
    message("No MS2 spectra found for the selected features. Nothing exported.")
    return(NULL)
  }
  
  # Exclude inconsistent precursors before they contribute fragments to a consensus.
  feature_mz <- feature_definitions$mzmed[
    match(feature_ms2$feature_id, rownames(feature_definitions))
  ]
  compatible <- gnps2_precursor_matches(feature_ms2$precursorMz, feature_mz)
  if (any(!compatible)) {
    message("MS2 candidates excluded due to incompatible precursor m/z: ", sum(!compatible))
    feature_ms2 <- feature_ms2[compatible]
  }
  if (!length(feature_ms2)) {
    message("No MS2 spectra have a compatible precursor m/z. Nothing exported.")
    return(NULL)
  }
  
  # Diagnostics
  
  n_ms1_total <- sum(xdata_filled@featureData@data$msLevel == 1L)
  n_ms2_total <- sum(xdata_filled@featureData@data$msLevel == 2L)
  message("MS1 acquired total : ", n_ms1_total, "\n")
  message("MS2 acquired total : ", n_ms2_total, "\n")
  
  feat_ids_with_ms2 <- unique(feature_ms2$feature_id)
  message("Features with MS2 : ", length(feat_ids_with_ms2), "/",
          nrow(featureDefinitions(xdata_filled)),
          sprintf("(%.1f%%)", 100 * length(feat_ids_with_ms2) /
                    nrow(featureDefinitions(xdata_filled))), "\n")
  
  
  # Construction of a consensus spectrum per feature (merging the peaks of all candidates for the feature, across all samples)
  
  feat_factor <- factor(feature_ms2$feature_id, levels = unique(feature_ms2$feature_id))
  
  ms2_consensus <- combineSpectra(
    feature_ms2,
    f            = feat_factor,
    p            = rep(1, length(feature_ms2)),
    ppm          = MS2_export_list$ppm_value,
    peaks        = "intersect",
    minProp      = MS2_export_list$min_prop
  )
  
  # Number of fragments per spectrum
  
  n_fragments <- sapply(
    ms2_consensus@backend@peaksData,
    nrow
  )
  
  # Keep only spectra with at least 3 fragments
  
  keep <- n_fragments >= 3
  
  # Filtering the Spectra object
  
  ms2_consensus <- ms2_consensus[keep]
  if (!length(ms2_consensus)) {
    message("No consensus spectra have at least three fragments. Nothing exported.")
    return(NULL)
  }
  
  # Formatting 
  
  ms2_consensus <- formatSpectraForGNPS(ms2_consensus)
  
  # # Feature <-> scanIndex mapping table
  # 
  # feature_metadata <- as.data.frame(xcms::featureDefinitions(xdata_grouped))
  # 
  # ms2_consensus@backend@spectraData@listData$feature_id <- as.numeric(
  #   sub("^FT", "", ms2_consensus@backend@spectraData@listData$feature_id)
  # )
  # ms2_consensus@backend@spectraData@listData$acquisitionNum <- 
  #  ms2_consensus@backend@spectraData@listData$feature_id
  
  message("Spectra retained (1 per feature) : ", length(ms2_consensus), "\n")
  
  matching_table <- data.frame(
    feature_id = ms2_consensus@backend@spectraData$FEATURE_ID,
    scanIndex  = ms2_consensus@backend@spectraData$scanIndex,
    ScanUniqueIdx  = ms2_consensus@backend@spectraData$acquisitionNum, # Scan associated with its featureID so that it is unique
    dataOrigin = ms2_consensus@backend@spectraData$dataOrigin # source file name
  )
  
  
  gnps_feature_table <- NULL
  if (!is.null(gnps_feature_metadata) && !is.null(gnps_intensity_matrix)) {
    gnps_feature_table <- export_GNPS2_inputs(
      ms2_consensus, gnps_feature_metadata, gnps_intensity_matrix, data_folder
    )
  }
  
  # Export to MGF, MSP and matching table
  
  export_dir <- file.path(data_folder, "1_Pre-processing", "MS2_export")
  dir.create(export_dir, recursive = TRUE, showWarnings = FALSE)
  
  write.csv(
    matching_table,
    file.path(export_dir, "feature_scanIndex_matching.csv"),
    row.names = FALSE
  )
  
  export(
    ms2_consensus,
    backend = MsBackendMgf::MsBackendMgf(),
    file    = file.path(export_dir, "output_MS2_spectra.mgf")
  )
  message("MGF file exported : ", file.path(export_dir, "output_MS2_spectra.mgf"), "\n")
  
  export(
    ms2_consensus,
    backend = MsBackendMsp::MsBackendMsp(),
    file    = file.path(export_dir, "output_MS2_spectra.msp")
  )
  message("MSP file exported : ", file.path(export_dir, "output_MS2_spectra.msp"), "\n")
  
  # Save parameters
  
  param_dir <- file.path(param_folder, "1_Pre-processing", "MS2_export")
  dir.create(param_dir, recursive = TRUE, showWarnings = FALSE)
  
  write_json(MS2_export_list, pretty = TRUE, auto_unbox = TRUE,
             path = file.path(param_dir, "MS2_export_Param.json"))
  
  
  # Link of Online Annotation Tool
  
  
  run_annotation_links_gui <- function() {
    
    ui <- fluidPage(
      titlePanel("MS2 Export Complete - Online Annotation"),
      mainPanel(
        h4("Your MS2 spectra file(s) have been exported :"),
        br(),
        if (!is.null(gnps_feature_table)) {
          tagList(
            p("For GNPS2 FBMN, upload raw_intensity_matrix_GNPS2_XCMS.txt and",
              "output_MS2_spectra_GNPS2.mgf from 1_Pre-processing/GNPS2_export."),
            tags$a(
              href   = "https://gnps2.org",
              target = "_blank",
              class  = "btn btn-primary",
              "Open GNPS2"
            )
          )
        } else {
          p("No GNPS2 files were generated for this run.")
        },
        p("The MGF and MSP for tools such as SIRIUS are in 1_Pre-processing/MS2_export."),
        tags$a(
          href   = "https://v6.docs.sirius-ms.io/install/",
          target = "_blank",
          class  = "btn btn-info",
          "Open SIRIUS (download page)"
        ),
        br(), br(),
        actionButton("close_gui", "Close", class = "btn-secondary")
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$close_gui, {
        stopApp()
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  run_annotation_links_gui()
  
  
  
  # Return results
  
  list(
    ms2_consensus       = ms2_consensus,
    export_parameters = MS2_export_list,
    feature_scanIndex_matching = matching_table,
    gnps_feature_table = gnps_feature_table
  )
}


gnps2_precursor_matches <- function(precursor_mz, feature_mz) {
  # GNPS2 rounds XCMS feature m/z to three decimals and allows a 1 Da difference.
  is.finite(precursor_mz) & precursor_mz > 0 &
    is.finite(feature_mz) & feature_mz > 0 &
    abs(precursor_mz - round(feature_mz, 3)) <= 1 + 1e-9
}

export_GNPS2_inputs <- function(ms2_consensus, feature_metadata, intensity_matrix, data_folder) {
  spectrum_ids <- ms2_consensus$FEATURE_ID
  valid_mz <- is.finite(feature_metadata$mzmed) & round(feature_metadata$mzmed, 3) > 0
  feature_ids <- intersect(rownames(intensity_matrix), rownames(feature_metadata)[valid_mz])
  feature_ids <- intersect(feature_ids, spectrum_ids)
  if (!length(feature_ids)) {
    message("GNPS2 export skipped: no retained features have an MS/MS spectrum.")
    return(invisible(NULL))
  }
  
  metadata_columns <- c("mzmed", "mzmin", "mzmax", "rtmed", "rtmin", "rtmax")
  feature_table <- cbind(
    Row.names = feature_ids,
    feature_metadata[feature_ids, metadata_columns, drop = FALSE],
    intensity_matrix[feature_ids, , drop = FALSE]
  )
  spectra <- ms2_consensus[match(feature_ids, spectrum_ids)]
  compatible <- gnps2_precursor_matches(spectra$precursorMz, feature_table$mzmed)
  if (any(!compatible)) {
    message("GNPS2 spectra excluded due to incompatible precursor m/z: ",
            paste(feature_ids[!compatible], collapse = ", "))
  }
  if (!any(compatible)) {
    message("GNPS2 export skipped: no spectra have a compatible precursor m/z.")
    return(invisible(NULL))
  }
  
  scan_ids <- as.integer(sub("^FT", "", feature_ids))
  if (anyNA(scan_ids) || anyDuplicated(scan_ids)) {
    stop("GNPS2 feature IDs must map to unique integer scan IDs.", call. = FALSE)
  }
  spectra <- spectra[compatible]
  spectra$acquisitionNum <- scan_ids[compatible]
  
  export_dir <- file.path(data_folder, "1_Pre-processing", "GNPS2_export")
  dir.create(export_dir, recursive = TRUE, showWarnings = FALSE)
  table_file <- file.path(export_dir, "raw_intensity_matrix_GNPS2_XCMS.txt")
  mgf_file <- file.path(export_dir, "output_MS2_spectra_GNPS2.mgf")
  
  tryCatch({
    Spectra::export(spectra, backend = MsBackendMgf::MsBackendMgf(), file = mgf_file)
    write.table(feature_table, table_file, sep = "\t", quote = FALSE, row.names = FALSE)
  }, error = function(err) {
    unlink(table_file)
    stop(err)
  })
  
  message("GNPS2 feature table and MGF exported to ", export_dir)
  invisible(feature_table)
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################


#' @title Format MS2 spectra for export in GNPS-MGF format
#'
#' @description
#'
#' Re-format MS2 spectrum information for export of the data in Mgf format
#' supported by GNPS. In detail, the function replaces the acquisition number
#' of each spectrum with the feature ID (expected to be present in the
#' `"feature_id"` column of `mcols(x)`) converted to an integer by removing
#' the ID's leading `"FT"`.
#'
#' @param x `Spectra`.
#'
#' @return `Spectra` with the acquisition number replaced.
#'
#' @author Johannes Rainer, Philippine Louail
#'
#' @md
#' 


formatSpectraForGNPS <- function(x) {
  if (inherits(x, "Spectra")) {
    svs <- spectraVariables(x)
    if (!"feature_id" %in% svs) {
      stop("No 'feature_id' in spectra variables")
    }
    fid <- x$feature_id
    if ("chrom_peak_id" %in% svs) pid <- x$chrom_peak_id
    else pid <- NULL
    x <- selectSpectraVariables(
      x,
      c(
        "acquisitionNum",
        "rtime",
        "precursorMz",
        "precursorIntensity",
        "precursorCharge",
        "dataStorage",
        "dataOrigin",
        "scanIndex",
        "mz",
        "intensity"
      )
    )
    x$FEATURE_ID <- fid
    if (length(pid)) x$PEAK_ID <- pid
    x$acquisitionNum <- as.integer(sub("^FT", "", fid))
    x
  } else {
    fids <- mcols(x)$feature_id
    if (!length(fids))
      stop("No column named 'feature_id' present in 'mcols(x)'")
    fids <- as.integer(sub("^FT", "", fids))
    mendoapply(x, fids, FUN = function(z, id) {
      z@acquisitionNum <- id
      z
    })
  }
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#' Create Individual PDFs for Each Standard Visualization
#'
#' @param peak_picking_results Results from perform_peak_picking_centwave()
#' @param alignment_results Results from perform_obiwarp_alignment()
#' @param grouping_results Results from perform_feature_grouping()
#' @param chart_folder Folder to save visualizations
#' @param standards List of standards to visualize
#' @return List of paths to the generated PDF files
#' 

create_individual_standard_pdfs <- function(peak_picking_results,
                                            alignment_results,
                                            grouping_results,
                                            chart_folder,
                                            standards) {
  
  if (!length(standards)) return(list())
  
  output_dir <- file.path(chart_folder, "1_Pre-processing")
  
  pdf_paths <- list()
  
  # For each standard
  
  for (std in names(standards)) {
    
    # Create individual PDF path
    
    pdf_path <- file.path(output_dir, paste0("Standard_", std, "_Pre_Processing.pdf"))
    pdf_paths[[std]] <- pdf_path
    
    # Open PDF device
    
    pdf(pdf_path, width = 24, height = 12)
    
    tryCatch({
      # Set up 4x1 layout
      
      par(mfrow = c(3, 1), mar = c(4, 4, 6, 1))
      
      # Peak Picking plot
      
      if (!is.null(peak_picking_results$standard_plots_PP[[std]])) {
        replayPlot(peak_picking_results$standard_plots_PP[[std]])
        mtext("Peak Picking", side = 3, line = -2, cex = 0.9)
      } else {
        plot.new()
        text(0.5, 0.5, "No Peak Picking Plot", cex = 1.2, col = "gray")
      }
      
      # Alignment plot
      
      if (!is.null(alignment_results$standard_plots_align[[std]])) {
        replayPlot(alignment_results$standard_plots_align[[std]])
        mtext("Alignment", side = 3, line = -2, cex = 0.9)
      } else {
        plot.new()
        text(0.5, 0.5, "No Alignment Plot", cex = 1.2, col = "gray")
      }
      
      # Grouping plot
      
      if (!is.null(grouping_results$grouping_plots[[std]])) {
        replayPlot(grouping_results$grouping_plots[[std]])
        mtext("Grouping", side = 3, line = -2, cex = 0.9)
      } else {
        plot.new()
        text(0.5, 0.5, "No Grouping Plot", cex = 1.2, col = "gray")
      }
    }, error = function(e) {
      message(sprintf("Could not write the PDF for standard '%s': %s", std, conditionMessage(e)))
    }, finally = dev.off())
  }
  
  return(pdf_paths)
}

########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################


#' Function to filter data by retention time (RT) window
#'
#' @param raw_intensity_matrix Dataframe or matrix with intensities and 'rtmed' column (retention time in seconds) : Features * Samples
#' @param feature_metadata Feature metadata table (with rtmed column)
#' @param param_folder Folder path to save parameters
#' @param data_folder Folder path to save filtered data
#' @return List with:
#'         - `filtered_data`: Data filtered by RT window
#'         - `rt_parameters`: RT parameters used
#'         

filter_by_RT_window <- function(raw_intensity_matrix, feature_metadata, param_folder, data_folder) {
  
  # Internal function for the Shiny interface
  
  run_rt_window_gui <- function() {
    
    ui <- fluidPage(
      titlePanel("RT Filtering Parameters"),
      sidebarLayout(
        sidebarPanel(
          numericInput(
            inputId = "dead_volume_zone_min",
            label = "Dead volume zone (minutes)",
            value = 0.66,
            min = 0,
            step = 0.1
          ),
          numericInput(
            inputId = "flushing_zone_min",
            label = "Flushing zone (minutes)",
            value = 17,
            min = 0,
            step = 1
          ),
          br(),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4("Parameter description"),
          tags$b("Dead volume zone :"),
          p("Time required for a non-retained compound (which does not interact at all with the stationary phase) to pass through the column and the chromatographic system. This corresponds to the initial phase when no compounds of interest have yet been eluted."),
          
          p(tags$b("Formula : "), "t", tags$sub("0"), " = (V", tags$sub("col"), " × ε", tags$sub("tot"), ") / F"),
          tags$ul(
            tags$li(tags$b("V"), tags$sub("col"), " : Geometric column volume"),
            tags$li(tags$b("ε"), tags$sub("tot"), " : Total column porosity (internal + external volume accessible to the mobile phase)"),
            tags$li(tags$b("F"), " : Mobile phase Flow rate")
          ),
          
          p(tags$b("Calculation steps for this method (Luna Omega Polar C18, 150 × 2.1 mm, 0.4 mL/min) :")),
          tags$ol(
            tags$li("Column diameter (converted to SI) : d = 2.1 mm = ", tags$b("2.1 × 10", tags$sup("-3"), " m")),
            tags$li("Column radius : r = d / 2 = ", tags$b("1.05 × 10", tags$sup("-3"), " m")),
            tags$li("Column length (converted to SI) : L = 150 mm = ", tags$b("0.150 m")),
            tags$li("Geometric volume : V", tags$sub("col"), " = π × r² × L = π × (1.05 × 10", tags$sup("-3"), ")² × 0.150 = ", 
                    tags$b("5.20 × 10", tags$sup("-7"), " m", tags$sup("3"))),
            tags$li("Total porosity (fully porous silica particle) : ε", tags$sub("tot"), " = ", tags$b("0.6")),
            tags$li("Accessible mobile phase volume : V₀ = V", tags$sub("col"), " × ε", tags$sub("tot"), 
                    " = 5.20 × 10", tags$sup("-7"), " × 0.6 = ", tags$b("3.12 × 10", tags$sup("-7"), " m", tags$sup("3"))),
            tags$li("Flow rate (converted to SI) : F = 0.4 mL/min = (0.4 × 10", tags$sup("-6"), " m", tags$sup("3"), 
                    ") / 60 s = ", tags$b("6.67 × 10", tags$sup("-9"), " m", tags$sup("3"), " s", tags$sup("-1"))),
            tags$li("Dead volume zone (SI result) : t", tags$sub("0"), " = V₀ / F = (3.12 × 10", tags$sup("-7"), 
                    ") / (6.67 × 10", tags$sup("-9"), ") = ", tags$b("46.8 s")),
            tags$li("Converted to minutes : t", tags$sub("0"), " = 46.8 / 60 = ", tags$b("0.78 min")),
            tags$li("Safety margin (-15%, to account for the uncertainty on ε", tags$sub("tot"), 
                    ", which is an estimate and not a manufacturer-supplied value) : t", tags$sub("0"), 
                    " × 0.85 = 0.78 × 0.85 = ", tags$b("≈ 0.66 min")),
            tags$li(tags$b("Final value used for this method : ≈ 0.66 min"), " (rounded conservatively downward so that early-eluting compounds are not mistakenly excluded from the analysis window)")
          ),
          
          hr(),
          tags$b("Flushing zone :"),
          p("Time at which all compounds retained by the column are eluted, generally at the end of the elution gradient (when the mobile phase reaches its maximum organic solvent composition, e.g. 100% acetonitrile).")
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$submit, {
        dead_volume_zone <- input$dead_volume_zone_min * 60  # Convert to seconds
        flushing_zone <- input$flushing_zone_min * 60
        stopApp(list(
          dead_volume_zone = dead_volume_zone,
          flushing_zone = flushing_zone
        ))
      })
      
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  # Run the GUI and retrieve parameters
  
  RT_window_list <- run_rt_window_gui()
  
  # Check if the user canceled
  
  if (is.null(RT_window_list)) {
    message("RT filtering canceled by user.")
    return(NULL)
  }
  
  # Addition of the rtmed column
  
  raw_intensity_matrix <- raw_intensity_matrix %>%
    tibble::rownames_to_column("feature_name") %>%
    left_join(
      feature_metadata %>%
        tibble::rownames_to_column("feature_name") %>%
        select(feature_name, rtmed),
      by = "feature_name"
    ) %>%
    tibble::column_to_rownames("feature_name")
  
  # Filter data by RT window
  
  output_step1_RT_window <- raw_intensity_matrix %>%
    filter(rtmed > RT_window_list$dead_volume_zone & rtmed < RT_window_list$flushing_zone)
  
  # Remove unnecessary columns
  
  output_step1_RT_window <- output_step1_RT_window %>% dplyr::select(-rtmed)
  
  # Save parameters and data
  
  write_json(RT_window_list, pretty = TRUE, auto_unbox = TRUE,
             path = file.path(param_folder, "2_Processing", "02_RT_filter", "RT_window_Param.json"))
  
  write.csv(output_step1_RT_window,
            file = file.path(data_folder, "2_Processing", "02_RT_filter", "output_step1_RT_window.csv"),
            row.names = TRUE)
  
  # Return results
  
  list(
    filtered_data = output_step1_RT_window,
    rt_parameters = RT_window_list
  )
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#' Function to filter data by Blank Filtering
#'
#' Removes features whose signal is not sufficiently above the blank level.
#' Blanks are dropped from the output, QC samples are kept.
#'
#' @param input_data Matrix or dataframe : Features * Samples
#' @param blank_names Vector of blank sample names
#' @param sample_names Vector of biological sample names
#' @param qc_names Vector of QC sample names
#' @param param_folder Folder where applied parameters are saved as JSON
#' @param data_folder Folder where filtered data and report are saved as CSV
#' @return List : filtered data and filtering report, or NULL if skipped
#' 

filter_by_blank <- function(input_data, blank_names, sample_names, qc_names,
                            param_folder, data_folder) {
  
  ######################################  User choice  #############################
  
  # Function to ask whether blank filtering should be performed and set its parameters
  
  select_blank_filtering_gui <- function() {
    
    ui <- fluidPage(
      titlePanel("Blank Filtering Selector"),
      sidebarLayout(
        sidebarPanel(
          radioButtons("do_filter",
                       "Perform blank filtering ?",
                       choices = c("Yes" = "yes", "No" = "no"),
                       selected = "yes"),
          br(),
          
          conditionalPanel(
            condition = "input.do_filter == 'yes'",
            
            numericInput("ratio_threshold",
                         "Ratio threshold (median bio / median blank)",
                         value = 3, min = 1, step = 0.5)
          ),
          br(),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        
        mainPanel(
          h3("Parameter Description"),
          
          tabsetPanel(
            tabPanel(title = "Why might you need this filter ?",
                     br(),
                     p("Definition : Removes features whose signal is not clearly above the blank level, i.e. likely contaminants or background noise."),
                     br(),
                     
                     tags$b("Yes"),
                     p("Applies the ratio below and removes flagged features."),
                     
                     tags$b("No"),
                     p("Skips this step entirely. No features are removed based on blanks.")
            ),
            
            tabPanel(title = "Parameters",
                     br(),
                     p("Definition : Criteria used to decide whether a feature is kept."),
                     br(),
                     
                     tags$b("Ratio threshold"),
                     p("Minimum ratio between median intensity in biological samples and median intensity in blanks. A feature below this ratio is considered blank-dominated."),
                     
            )
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      
      observeEvent(input$submit, {
        
        if (input$do_filter == "no") {
          stopApp(list(do_filter = "no"))
        } else {
          stopApp(list(do_filter       = "yes",
                       ratio_threshold = input$ratio_threshold))
        }
      })
      
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  filter_choice <- select_blank_filtering_gui()
  
  # Blank filtering will not be performed if the user chooses "No"
  
  if (filter_choice$do_filter == "no") {
    return(NULL)
  }
  
  if (length(blank_names) == 0) {
    message("No Blank is available.")
    return(NULL)
  }
  
  ratio_threshold <- filter_choice$ratio_threshold
  
  ######################################  Filtering  #############################
  
  # Missing values in blanks : set to zero
  
  blank_data <- as.matrix(input_data[, blank_names, drop = FALSE])
  blank_data[is.na(blank_data)] <- 0
  
  sample_data <- as.matrix(input_data[, sample_names, drop = FALSE])
  
  # Median intensities
  
  blank_median <- apply(blank_data,
                        1,
                        median)
  
  sample_median <- apply(sample_data,
                         1,
                         median,
                         na.rm = TRUE)
  
  sample_median[is.na(sample_median)] <- 0
  
  # Detection frequency in blanks
  
  blank_freq <- rowSums(blank_data > 0) / length(blank_names)
  
  # Signal to blank ratio : Inf when the feature is absent from blanks
  
  blank_ratio <- sample_median / blank_median
  
  # Keep features clearly above blank level
  
  keep <- blank_ratio >= ratio_threshold
  keep[is.na(keep)] <- FALSE
  
  # Filtering report
  
  filter_report <- data.frame(feature       = rownames(input_data),
                              blank_median  = blank_median,
                              sample_median = sample_median,
                              blank_ratio   = blank_ratio,
                              blank_freq    = blank_freq,
                              kept          = keep,
                              row.names     = NULL)
  
  # QC samples are kept for downstream steps, blanks are dropped
  
  filtered_data <- input_data[keep, c(sample_names, qc_names), drop = FALSE]
  
  # Save applied parameters
  
  dir.create(param_folder, recursive = TRUE, showWarnings = FALSE)
  dir.create(data_folder,  recursive = TRUE, showWarnings = FALSE)
  
  applied_params <- list(step             = "blank_filtering",
                         date             = format(Sys.time(), "%Y-%m-%d %H:%M:%S"),
                         ratio_threshold  = ratio_threshold,
                         n_blanks         = length(blank_names),
                         n_samples        = length(sample_names),
                         n_qc             = length(qc_names),
                         blank_names      = blank_names,
                         n_features_input = nrow(input_data),
                         n_features_kept  = sum(keep),
                         n_features_removed = sum(!keep))
  
  write(jsonlite::toJSON(applied_params, pretty = TRUE, auto_unbox = TRUE),
        file.path(param_folder, "2_Processing", "03_Blank-based_filter", "blank_filtering_params.json"))
  
  # Save filtered data and report
  
  write.csv(filtered_data,
            file.path(data_folder, "2_Processing", "03_Blank-based_filter", "blank_filtered_data.csv"),
            row.names = TRUE)
  
  write.csv(filter_report,
            file.path(data_folder, "2_Processing", "03_Blank-based_filter", "blank_filtering_report.csv"),
            row.names = FALSE)
  
  return(list(data   = filtered_data,
              report = filter_report))
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#' Function to plot internal standard feature intensity across injection order
#'
#' @param input_data     Dataframe or matrix : Features x Samples (Rownames must follow the format "M{mzmed}T{rtmed}" (e.g. "M142.1642T200.5"))
#' @param metadata_table Dataframe with sample metadata (must contain 'SampleName', 'OrderInjection', 'Batch')
#' @param standards      Named list from get_standards()
#' @param param_folder   Folder path to save parameters
#' @param data_folder    Folder path to save results
#'
#' @return List containing:
#'         - plots      : named list of ggplot objects
#'         - data       : named list of processed dataframes
#'         - parameters : user-selected display parameters
#'         


plot_standard_intensity_injection <- function(input_data, feature_metadata, metadata_table, standards, param_folder, data_folder) {
  
  df_standards <- prepare_standard_data(input_data, feature_metadata, metadata_table, standards)
  n_standards <- length(df_standards)
  if (n_standards == 0L) return(NULL)
  
  # Shiny UI
  
  ui <- fluidPage(
    titlePanel("Quality Control : Internal Standards — Injection Order Plot"),
    sidebarLayout(
      sidebarPanel(
        h4("Display options"),
        checkboxInput("log_scale",        "Log scale (Y axis)",         TRUE),
        checkboxInput("show_batch_lines", "Show batch separator lines", FALSE),
        
        hr(),
        h4("Sample labels"),
        checkboxInput("show_labels", "Show sample labels", TRUE),
        conditionalPanel(
          condition = "input.show_labels == true",
          numericInput("label_size", "Label size", value = 3, min = 1, max = 8, step = 0.5)
        ),
        
        hr(),
        actionButton("submit", "Save & Continue", class = "btn-success")
      ),
      mainPanel(
        do.call(tabsetPanel, c(
          list(id = "std_tabs"),
          lapply(names(df_standards), function(nm) {
            tabPanel(title = nm,
                     plotOutput(outputId = paste0("std_plot_", nm), height = "80vh"))
          })
        ))
      )
    )
  )
  
  # Shiny server
  
  server <- function(input, output, session) {
    
    build_one_plot <- function(std_name, df_std) {
      
      df_std$Batch <- factor(df_std$Batch)
      df_std$Y     <- if (input$log_scale) log10(df_std$Intensity + 1) else df_std$Intensity
      y_label      <- if (input$log_scale) "log10(Intensity + 1)" else "Intensity"
      
      # Mean and ±3 SD (computed on all non-NA values)
      
      mu <- mean(df_std$Y, na.rm = TRUE)
      sigma <- sd(df_std$Y, na.rm = TRUE)
      
      
      subtitle <- sprintf(
        "Closest feature — %s  |  Delta m/z vs theo : %.4f  |  Mean : %.2f  |  SD : %.2f",
        df_std$FeatureID[[1]],
        abs(df_std$FeatureMz[[1]] - standards[[std_name]]$theo),
        mu, sigma
      )
      
      # Dynamic x and y-axis limits
      
      y_min <- mu - 5 * sigma
      y_max <- mu + 5 * sigma
      
      x_range <- range(df_std$OrderInjection, na.rm = TRUE)
      
      p <- ggplot(df_std, aes(x = OrderInjection, y = Y, shape = Batch)) +
        
        # ± 3 SD filled band
        
        annotate("rect",
                 xmin  = x_range[1] - 1, xmax  = x_range[2] + 1,
                 ymin  = mu - 3 * sigma,  ymax  = mu + 3 * sigma,
                 fill  = "#7B2D8B", alpha = 0.1) +
        
        # ± 3 SD limit lines
        
        geom_hline(yintercept = mu + 3 * sigma,
                   linetype = "dashed", color = "#7B2D8B", linewidth = 0.4) +
        geom_hline(yintercept = mu - 3 * sigma,
                   linetype = "dashed", color = "#7B2D8B", linewidth = 0.4) +
        
        # Mean line
        
        geom_hline(yintercept = mu,
                   linetype = "solid", color = "#7B2D8B", linewidth = 0.5) +
        
        # Data points (drawn on top)
        
        geom_point(size = 3, color = "grey30") +
        
        scale_shape_manual(values = seq(15, by = 1,
                                        length.out = length(unique(df_std$Batch)))) +
        scale_x_continuous(expand = expansion(add = 1)) +
        coord_cartesian(ylim = c(y_min, y_max)) +
        theme_classic(base_size = 15) +
        theme(
          plot.title        = element_text(size = 15, face = "bold"),
          plot.subtitle     = element_text(size = 12, color = "grey40"),
          axis.title        = element_text(size = 12, face = "bold"),
          axis.title.x      = element_text(margin = margin(t = 4)),
          axis.title.y      = element_text(margin = margin(r = 4)),
          axis.text         = element_text(size = 9, color = "black"),
          axis.line         = element_line(color = "black", linewidth = 0.5),
          axis.ticks        = element_line(color = "black", linewidth = 0.5),
          axis.ticks.length = unit(-3, "pt"),
          legend.title      = element_text(size = 9, face = "bold"),
          legend.text       = element_text(size = 9),
          legend.key.size   = unit(8, "pt")
        ) +
        labs(title    = std_name,
             subtitle = subtitle,
             x        = "Injection order",
             y        = y_label)
      
      # Batch separator lines
      
      if (input$show_batch_lines && length(unique(df_std$Batch)) > 1L) {
        
        batch_breaks <- df_std %>%
          dplyr::group_by(Batch) %>%
          dplyr::summarise(MaxInj = max(OrderInjection), .groups = "drop") %>%
          dplyr::arrange(Batch) %>%
          dplyr::slice(1:(n() - 1L)) %>%
          dplyr::pull(MaxInj)
        
        p <- p +
          geom_vline(xintercept = batch_breaks + 0.5,
                     linetype   = "dashed",
                     color      = "grey60",
                     linewidth  = 0.5)
      }
      
      
      if (input$show_labels) {
        p <- p +
          ggrepel::geom_text_repel(
            aes(label = SampleName),
            size         = input$label_size,
            color        = "grey20",
            max.overlaps = 20,
            show.legend  = FALSE
          )
      }
      
      p
    }
    
    plots_reactive <- reactive({
      lapply(names(df_standards), function(nm) build_one_plot(nm, df_standards[[nm]]))
    })
    
    # Render each plot — outputId matches the tab's plotOutput
    
    observe({
      plots <- plots_reactive()
      for (nm in names(df_standards)) {
        local({
          std_nm <- nm
          idx    <- which(names(df_standards) == nm)
          output[[paste0("std_plot_", std_nm)]] <- renderPlot({ plots[[idx]] })
        })
      }
    })
    
    observeEvent(input$submit, {
      
      plots  <- plots_reactive()
      
      params <- list(
        log_scale        = input$log_scale,
        show_batch_lines = input$show_batch_lines,
        show_labels      = input$show_labels,
        label_size       = input$label_size
      )
      
      write_json(
        params,
        path       = file.path(param_folder, "2_Processing", "01_Quality Control",
                               "Quality_Control_Standards_params.json"),
        pretty     = TRUE,
        auto_unbox = TRUE
      )
      
      for (nm in names(df_standards)) {
        write.csv(
          df_standards[[nm]],
          file      = file.path(data_folder, "2_Processing", "01_Quality Control",
                                sprintf("Quality_Control_Standard_%s_data.csv", nm)),
          row.names = FALSE
        )
      }
      
      n_col         <- min(2L, n_standards)
      n_row         <- ceiling(n_standards / n_col)
      combined_plot <- patchwork::wrap_plots(plots, ncol = n_col)
      
      ggsave(
        filename = file.path(chart_folder, "2_Processing", "01_Quality Control",
                             "Quality_Control_Standards.pdf"),
        plot     = combined_plot,
        width    = 14 * n_col,
        height   = 8 * n_row,
        bg       = "white"
      )
      
      stopApp(list(
        plots      = setNames(plots, names(df_standards)),
        data       = df_standards,
        parameters = params
      ))
    })
  }
  
  runApp(shinyApp(ui, server), launch.browser = TRUE)
}

# ──────────────────────────────────────────────────────────────────────────────
# PURE FUNCTION — Data preparation
# ──────────────────────────────────────────────────────────────────────────────

#' Parse mz and rt from rownames formatted as "M{mz}T{rt}"
#' then find, for each standard, the closest feature within its windows.
#'
#' @return Named list of dataframes (one per matched standard) with columns:
#'         SampleName, Intensity, FeatureID, FeatureMz, FeatureRt, OrderInjection, Batch

prepare_standard_data <- function(input_data, feature_metadata, metadata_table, standards) {
  
  if (!length(standards) || !nrow(input_data)) return(list())
  
  # Rownames : change to name_code
  
  input_data <- input_data %>%
    tibble::rownames_to_column("feature_name") %>%
    left_join(
      feature_metadata %>%
        tibble::rownames_to_column("feature_name") %>%
        select(feature_name, feat_code),
      by = "feature_name"
    ) %>%
    tibble::column_to_rownames("feat_code") %>% 
    select(-feature_name)
  
  # Parse mz and rt from rownames "M{mz}T{rt}"
  
  feat_ids <- rownames(input_data)
  
  parsed <- stringr::str_match(feat_ids, "^M([0-9.]+)T([0-9.]+)$")
  
  if (any(is.na(parsed[, 1])))
    stop("Some rownames do not match the expected 'M{mz}T{rt}' format.")
  
  feature_index <- data.frame(
    FeatureID = feat_ids,
    mz        = as.numeric(parsed[, 2]),
    rt        = as.numeric(parsed[, 3]),
    stringsAsFactors = FALSE
  )
  
  # Match each standard
  
  result <- lapply(names(standards), function(std_name) {
    
    std        <- standards[[std_name]]
    candidates <- feature_index %>%
      dplyr::filter(rt >= std$rt[1] & rt <= std$rt[2],
                    mz >= std$mz[1] & mz <= std$mz[2])
    
    if (nrow(candidates) == 0L) {
      message(sprintf("Standard '%s': no feature in the RT and m/z window. Falling back to m/z only.", std_name))
      candidates <- feature_index %>%
        dplyr::filter(mz >= std$mz[1] & mz <= std$mz[2])
    }
    
    if (nrow(candidates) == 0L) {
      message(sprintf("Standard '%s': no feature found.", std_name))
      return(NULL)
    }
    
    best <- candidates[which.min(abs(candidates$mz - std$theo)), ]
    intensities <- input_data[best$FeatureID, , drop = TRUE]
    
    data.frame(
      SampleName = names(intensities),
      Intensity  = as.numeric(intensities),
      FeatureID  = best$FeatureID,
      FeatureMz  = best$mz,
      FeatureRt  = best$rt,
      stringsAsFactors = FALSE
    ) %>%
      dplyr::left_join(
        metadata_table[, c("SampleName", "OrderInjection", "Batch")],
        by = "SampleName"
      ) %>%
      dplyr::arrange(OrderInjection)
  })
  
  names(result) <- names(standards)
  result[!vapply(result, is.null, logical(1))]
}

########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#' Function to plot total intensity across injection order (QC monitoring)
#'
#' @param input_data Dataframe or matrix with sample intensities : Features x Samples
#' @param metadata_table Dataframe with sample metadata (must contain 'SampleName', 'OrderInjection', 'Batch')
#' @param blank_names Vector of blank sample names
#' @param bio_names Vector of biological sample names
#' @param qc_names Vector of QC sample names
#' @param param_folder Folder path to save parameters 
#' @param data_folder Folder path to save results 
#' @param save_text Distinction name for multiple queries
#'
#' @return List containing:
#'         - plot       : ggplot object (final state when user clicked Save)
#'         - data       : processed dataframe used for plotting
#'         - parameters : user-selected display parameters


plot_total_intensity_injection <- function(input_data, metadata_table, blank_names, bio_names, qc_names, param_folder,
                                           data_folder, save_text = "Pre_processing") {
  
  # Data preparation
  
  df_base <- tryCatch(
    prepare_intensity_data(input_data, metadata_table,
                           blank_names, bio_names, qc_names),
    error = function(e) stop(e$message)
  )
  
  group_colors <- c(
    "Bio" = viridis::viridis(1, begin = 0.3, option = "cividis"),
    "QC"  = viridis::viridis(1, begin = 0.7, option = "turbo")
  )
  
  # Shiny UI 
  
  ui <- fluidPage(
    titlePanel("Quality Control : Injection Order Plot"),
    sidebarLayout(
      sidebarPanel(
        
        # Display options 
        
        h4("Display options"),
        checkboxInput("log_scale", "Log scale (Y axis)",          TRUE),
        checkboxInput("smooth_curve", "Add linear trend (QC only)",  TRUE),
        checkboxInput("show_batch_lines", "Show batch separator lines",  FALSE),
        
        hr(),
        
        sliderInput("y_range", "Y-axis limits :",
                    min   = round(min(log10(df_base$TotalIntensity), na.rm = TRUE) - 1, 1),
                    max   = round(max(log10(df_base$TotalIntensity), na.rm = TRUE) + 1, 1),
                    value = range(log10(df_base$TotalIntensity), na.rm = TRUE),
                    step  = 0.1),
        
        hr(),
        
        # Label options 
        
        h4("Sample labels"),
        checkboxInput("show_labels", "Show sample labels", TRUE),
        conditionalPanel(
          condition = "input.show_labels == true",
          checkboxInput("label_qc",  "Label QC samples",         TRUE),
          checkboxInput("label_bio", "Label biological samples", TRUE)
        ),
        
        hr(),
        actionButton("submit", "Save & Continue", class = "btn-success")
      ),
      
      mainPanel(
        plotOutput("qc_plot", height = "80vh")
      )
    )
  )
  
  # Shiny server 
  
  server <- function(input, output, session) {
    
    plot_reactive <- reactive({
      
      df_plot       <- df_base
      df_plot$Group <- factor(df_plot$Group, levels = names(group_colors))
      df_plot$Batch <- factor(df_plot$Batch)
      df_plot$Y     <- if (input$log_scale) log10(df_plot$TotalIntensity) else df_plot$TotalIntensity
      
      y_label <- if (input$log_scale) "log10(Total intensity)" else "Total intensity"
      
      # Y-axis range
      y_range <- range(df_plot$Y, na.rm = TRUE)
      y_lims  <- c(y_range[1] - 0.5, y_range[2] + 0.5)
      
      # Base plot
      
      p <- ggplot(df_plot, aes(x     = OrderInjection,
                               y     = Y,
                               color = Group,
                               shape = Batch)) +
        geom_point(size = 3) +
        scale_shape_manual(values = seq(15, by = 1, length.out = length(unique(df_plot$Batch)))) +
        scale_color_manual(values = group_colors) +
        coord_cartesian(ylim = input$y_range) +
        theme_classic(base_size = 15) +
        theme(
          axis.title        = element_text(size = 15, face = "bold"),
          axis.title.x      = element_text(margin = margin(t = 4)),
          axis.title.y      = element_text(margin = margin(r = 4)),
          axis.text         = element_text(size = 9, color = "black"),
          axis.line         = element_line(color = "black", linewidth = 0.5),   
          axis.ticks        = element_line(color = "black", linewidth = 0.5),  
          axis.ticks.length = unit(-3, "pt"),
          legend.title      = element_text(size = 9, face = "bold"),
          legend.text       = element_text(size = 9),
          legend.key.size   = unit(8, "pt")
        ) +
        labs(x     = "Injection order",
             y     = y_label)
      
      # Batch separator lines 
      
      if (input$show_batch_lines && length(unique(df_plot$Batch)) > 1L) {
        
        batch_breaks <- df_plot %>%
          dplyr::group_by(Batch) %>%
          dplyr::summarise(MaxInj = max(OrderInjection), .groups = "drop") %>%
          dplyr::arrange(Batch) %>%
          dplyr::slice(1:(n()-1)) %>% # the last injection from each batch, except for the last one
          dplyr::pull(MaxInj)
        
        p <- p +
          geom_vline(xintercept = batch_breaks + 0.5,
                     linetype  = "dashed",
                     color     = "grey60",
                     linewidth = 0.5)
      }
      
      # Linear trend on QC 
      
      if (input$smooth_curve) {
        
        df_qc  <- df_plot[df_plot$Group == "QC", ]
        fit_lm <- lm(Y ~ OrderInjection, data = df_qc)
        
        lm_eq <- paste0(
          "QC Linear Regression = ",
          formatC(coef(fit_lm)[2], format = "e", digits = 1),
          " x + ",
          round(coef(fit_lm)[1], 2)
        )
        
        p <- p +
          geom_smooth(data   = df_qc,
                      method = "lm",
                      se     = FALSE,
                      color  = "orange") +
          annotate("label",
                   x          = Inf, y = Inf,
                   label      = lm_eq,
                   hjust      = 1.1, vjust = 1.5,
                   size       = 4,
                   color      = "grey10",
                   fill       = "orange")
      }
      
      # Sample labels 
      
      if (input$show_labels) {
        
        df_labels <- df_plot %>%
          dplyr::filter(
            (Group == "QC"  & input$label_qc)  |
              (Group == "Bio" & input$label_bio)
          )
        
        if (nrow(df_labels) > 0L) {
          p <- p +
            ggrepel::geom_text_repel(
              data         = df_labels,
              mapping      = aes(label = SampleName),
              size         = 3,
              max.overlaps = 20,
              show.legend  = FALSE
            )
        }
      }
      
      p
    })
    
    output$qc_plot <- renderPlot({ plot_reactive() })
    
    # Save & exit 
    
    observeEvent(input$submit, {
      
      p      <- plot_reactive()
      
      params <- list(
        log_scale        = input$log_scale,
        smooth_curve     = input$smooth_curve,
        show_labels      = input$show_labels,
        label_qc         = input$label_qc,
        label_bio        = input$label_bio,
        show_batch_lines = input$show_batch_lines
      )
      
      write_json(
        params,
        path       = file.path(param_folder, "2_Processing", "01_Quality Control",
                               paste0("Quality_Control_", save_text, "_params.json")),
        pretty     = TRUE,
        auto_unbox = TRUE
      )
      
      write.csv(
        df_base,
        file      = file.path(data_folder, "2_Processing", "01_Quality Control",
                              paste0("Quality_Control_", save_text, "_data.csv")),
        row.names = FALSE
      )
      
      ggsave(
        filename = file.path(chart_folder, "2_Processing", "01_Quality Control",
                             paste0("Quality_Control_", save_text, ".pdf")),
        plot     = p,
        width    = 15, height = 12, bg = "white"
      )
      
      stopApp(list(
        plot       = p,
        data       = df_base,
        parameters = params
      ))
    })
  }
  
  runApp(shinyApp(ui, server), launch.browser = TRUE)
}

# -----------------------------------------------------------------------------
# PURE FUNCTION — Data preparation
# -----------------------------------------------------------------------------

prepare_intensity_data <- function(input_data, metadata_table, blank_names, bio_names, qc_names) {
  
  total_intensity <- colSums(input_data, na.rm = TRUE)
  
  df <- data.frame(
    SampleName     = names(total_intensity),
    TotalIntensity = as.numeric(total_intensity)
  )
  
  df$Group <- NA_character_
  df$Group[df$SampleName %in% blank_names] <- "Blank"
  df$Group[df$SampleName %in% qc_names]    <- "QC"
  df$Group[df$SampleName %in% bio_names]   <- "Bio"
  
  unassigned <- df$SampleName[is.na(df$Group)]
  if (length(unassigned) > 0L)
    stop(sprintf(
      "Some samples are not assigned to Blank / QC / Bio: %s",
      paste(unassigned, collapse = ", ")
    ))
  
  df %>%
    dplyr::left_join(
      metadata_table[, c("SampleName", "OrderInjection", "Batch")],
      by = "SampleName"
    ) %>%
    dplyr::filter(Group != "Blank") %>%
    dplyr::arrange(OrderInjection)
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################


#' Filter outlier samples based on the sum of feature intensities
#'
#' @param input_data  Dataframe with sample intensities : Features x Samples
#' @param blank_names Vector of blank sample names
#' @param bio_names   Vector of biological sample names
#' @param qc_names    Vector of QC sample names
#' @param data_folder  Folder path to save result CSV files
#' @param chart_folder Folder path to save chart PDF files
#' @param save_text Distinction name for multiple queries
#'
#' @return A named list with:
#'   - `filtered_data`        : Data without outlier samples (Features x Samples)
#'   - `outliers`             : Dataframe of excluded sample names
#'   - `outlier_chart`        : ggplot boxplot object
#'   - `lollipop_chart`       : ggplot lollipop chart object
#'   - `pca_chart`            : ggplot PCA object
#'   - `bio_without_outliers` : Updated biological sample names
#'   - `qc_without_outliers`  : Updated QC sample names


filter_sample_outliers <- function(input_data,
                                   blank_names,
                                   bio_names,
                                   qc_names,
                                   data_folder,
                                   chart_folder,
                                   save_text = "Before_Missing_Val_Filter") {
  
  
  # ── GUI 1 : Ask whether to run the filter ───────────────────────────────────
  
  .ask_run_filter <- function() {
    
    ui <- fluidPage(
      
      tags$head(tags$style(HTML("
        body { background-color: #f4f6f8; }
        .info-box {
          background: white;
          border-left: 4px solid #3498db;
          padding: 16px 20px;
          border-radius: 4px;
          margin-top: 10px;
        }
        .formula {
          font-family: monospace;
          font-size: 15px;
          color: #2c3e50;
          margin: 6px 0;
        }
      "))),
      
      titlePanel(div(paste("Sample Outlier Filter —", save_text), style = "font-weight: bold;")
      ),
      
      sidebarLayout(
        
        sidebarPanel(
          width = 4,
          checkboxInput(
            inputId = "run_filter",
            label   = strong("Enable Sample Outlier Filter"),
            value   = TRUE
          ),
          br(),
          actionButton(
            "submit", "Continue",
            class = "btn-primary btn-lg",
            icon  = icon("arrow-right"),
            width = "100%"
          )
        ),
        
        mainPanel(
          width = 8,
          div(
            class = "info-box",
            h4(icon("info-circle"), " How it works",
               style = "color: #2980b9; margin-top: 0;"),
            p("Samples are flagged as outliers when their total intensity sum
               falls outside the IQR-based bounds :"),
            div(class = "formula", "Lower Bound  =  Q1 − 1.5 × IQR"),
            div(class = "formula", "Upper Bound  =  Q3 + 1.5 × IQR"),
            br(),
            p("Auto-detected outliers are pre-selected in the next screen.
               You can review and adjust the selection before confirming.",
              style = "color: #555; font-size: 13px;")
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$submit, stopApp(input$run_filter))
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  
  # ── GUI 2 : Review charts and confirm outlier selection ────────────────────
  
  .review_outliers <- function(outlier_chart,
                               lollipop_chart,
                               pca_chart,
                               auto_outliers,
                               chart1_spec_tab) {
    
    all_samples <- chart1_spec_tab$Sample
    
    ui <- fluidPage(
      title = "Sample Outlier Filter",
      tags$head(tags$style(HTML("
        body { background-color: #f4f6f8; }
 
        .sticky-panel {
          position: sticky;
          top: 20px;
          max-height: 85vh;
          overflow-y: auto;
        }
 
        .side-card {
          background: white;
          border-radius: 6px;
          border: 1px solid #dee2e6;
          padding: 18px;
          box-shadow: 0 1px 4px rgba(0,0,0,.06);
        }
 
        .badge-count {
          display: inline-block;
          background: #e74c3c;
          color: white;
          font-size: 12px;
          padding: 2px 9px;
          border-radius: 12px;
          margin-left: 8px;
          vertical-align: middle;
        }
 
        .badge-count.zero { background: #27ae60; }
 
        .hint-text {
          color: #6c757d;
          font-size: 12px;
          margin-bottom: 12px;
        }
 
      "))),
      
      titlePanel(
        div("Sample Outlier Filter — Review & Confirm",
            style = "font-weight: bold; font-size: 20px;")
      ),
      
      br(),
      
      fluidRow(
        
        # ── Left column : sticky outlier selection panel ──────────────
        
        column(
          width = 4,
          
          div(
            class = "sticky-panel",
            div(
              class = "side-card",
              
              # Header with live counter
              h4(
                icon("triangle-exclamation"),
                " Samples to exclude",
                uiOutput("badge_count", inline = TRUE)
              ),
              
              p(class = "hint-text",
                "Auto-detected outliers are pre-selected.
                 Tick / untick any sample to adjust."),
              
              hr(),
              
              # Summary stats
              uiOutput("stats_summary"),
              
              hr(),
              
              uiOutput("outlier_checkboxes"),
              
              hr(),
              
              actionButton(
                "confirm", "Confirm & Save",
                class = "btn-success btn-lg",
                icon  = icon("check"),
                width = "100%",
                style = "margin-top: 8px;"
              )
            )
          )
        ),
        
        # ── Right column : tabset with charts ─────────────────────────
        
        column(
          width = 8,
          
          tabsetPanel(
            type = "tabs",
            id   = "chart_tabs",
            
            tabPanel(
              title = "Boxplot",
              br(),
              plotOutput("plot_boxplot", height = "80vh"),
              p(
                icon("circle-info"),
                "A box plot illustrates the distribution of values : the central box spans the 1st 
                 and 3rd quartiles (Q1–Q3), the inner line marks the median, and the whiskers
                 extend to the outliers that are not aberrant.",
                style = "color: #6c757d; font-size: 12px; margin-top: 8px;"
              )
            ),
            
            tabPanel(
              title = tagList(icon("chart-bar"), " Intensity per Sample"),
              br(),
              plotOutput("plot_lollipop", height = "80vh")
            ),
            
            tabPanel(
              title = tagList(icon("circle-dot"), " PCA"),
              br(),
              plotOutput("plot_pca", height = "80vh"),
              p(
                icon("circle-info"),
                "PCA is centred but not scaled (scale. = FALSE) to preserve
                 absolute intensity structure. A log1p transform is applied
                 before projection.",
                style = "color: #6c757d; font-size: 12px; margin-top: 8px;"
              )
            )
          )
        )
      )
    )
    
    
    server <- function(input, output, session) {
      
      # ── Render charts
      
      output$plot_boxplot  <- renderPlot({ outlier_chart })
      output$plot_lollipop <- renderPlot({ lollipop_chart })
      output$plot_pca <- renderPlot({ pca_chart })
      
      # ── Checkboxes — auto-detected samples pre-ticked
      
      output$outlier_checkboxes <- renderUI({
        checkboxGroupInput(
          inputId  = "selected_outliers",
          label    = NULL,
          choices  = all_samples,
          selected = auto_outliers$Sample,
          inline   = FALSE
        )
      })
      
      # ── Live badge counter
      
      output$badge_count <- renderUI({
        n <- length(input$selected_outliers)
        cls <- if (n == 0) "badge-count zero" else "badge-count"
        span(n, class = cls)
      })
      
      # ── Quick stats below the checkboxes
      
      output$stats_summary <- renderUI({
        sel <- input$selected_outliers
        remaining <- nrow(chart1_spec_tab) - length(sel)
        tagList(
          p(style = "font-size: 13px; margin: 0;",
            icon("users"), strong(" Total samples : "),
            nrow(chart1_spec_tab)),
          p(style = "font-size: 13px; margin: 0; color: #27ae60;",
            icon("check"), strong(" Retained : "),
            remaining),
          p(style = "font-size: 13px; margin: 0; color: #e74c3c;",
            icon("ban"), strong(" Excluded : "),
            length(sel))
        )
      })
      
      # ── Confirm → return selection
      
      observeEvent(input$confirm, {
        stopApp(input$selected_outliers)
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  
  # ════════════════════════════════════════════════════════════════════════════
  # MAIN LOGIC
  # ════════════════════════════════════════════════════════════════════════════
  
  # ── Ask whether to run ─────────────────────────────────────────────
  
  run_filter <- .ask_run_filter()
  
  if (!isTRUE(run_filter)) {
    message("[filter_sample_outliers] Outlier filtering skipped by user.")
    return(list(
      filtered_data        = input_data,
      outliers             = NULL,
      outlier_chart        = NULL,
      lollipop_chart       = NULL,
      pca_chart            = NULL,
      bio_without_outliers = bio_names,
      qc_without_outliers  = qc_names
    ))
  }
  
  
  # ── Remove blanks and compute intensity sums ──────────────────────
  
  working_data <- input_data %>%
    dplyr::select(-dplyr::any_of(blank_names))
  
  sample_sums <- working_data %>%
    dplyr::summarise(dplyr::across(where(is.numeric), ~ sum(.x, na.rm = TRUE))) %>%
    tidyr::pivot_longer(
      cols      = dplyr::everything(),
      names_to  = "Sample",
      values_to = "Sum"
    ) %>%
    dplyr::arrange(Sum) %>%
    dplyr::mutate(Sample_type = ifelse(Sample %in% qc_names, "QC", "Biological"))
  
  sample_colors <- c("Biological" = "#2c3e50", "QC" = "#e67e22")
  
  # ── IQR-based bounds ───────────────────────────────────────────────
  
  iqr_stats <- sample_sums %>%
    dplyr::summarise(
      Median      = median(Sum),
      IQR         = IQR(Sum),
      Q1          = quantile(Sum, 0.25),
      Q3          = quantile(Sum, 0.75)
    ) %>%
    dplyr::mutate(
      Lower_Bound = Q1 - 1.5 * IQR,
      Upper_Bound = Q3 + 1.5 * IQR
    )
  
  # Automatically flagged outliers
  
  auto_outliers <- sample_sums %>%
    dplyr::filter(Sum < iqr_stats$Lower_Bound | Sum > iqr_stats$Upper_Bound) %>%
    dplyr::select(Sample)
  
  
  # ── Build charts ───────────────────────────────────────────────────
  
  # ── Boxplot
  
  outlier_chart <- ggplot2::ggplot(sample_sums,
                                   ggplot2::aes(x = "", y = log10(Sum + 1))) +
    ggplot2::geom_boxplot(fill = "#aed6f1", alpha = 0.5,
                          outlier.shape = NA, width = 0.4) +
    ggplot2::geom_jitter(ggplot2::aes(color = Sample_type),
                         width = 0.08, alpha = 0.7, size = 2) +
    ggrepel::geom_text_repel(
      #data = dplyr::filter(sample_sums,
      #                     Sum < iqr_stats$Lower_Bound |
      #                       Sum > iqr_stats$Upper_Bound),
      ggplot2::aes(label = Sample),
      size = 3, color = "black",
      box.padding = 0.5, max.overlaps = 10
    ) +
    ggplot2::geom_hline(
      ggplot2::aes(yintercept = log10(iqr_stats$Lower_Bound),
                   color = "Bounds (Q1/Q3 ± 1.5×IQR)"),
      linetype = "solid", linewidth = 0.9
    ) +
    ggplot2::geom_hline(
      ggplot2::aes(yintercept = log10(iqr_stats$Upper_Bound),
                   color = "Bounds (Q1/Q3 ± 1.5×IQR)"),
      linetype = "solid", linewidth = 0.9
    ) +
    ggplot2::geom_hline(
      ggplot2::aes(yintercept = log10(iqr_stats$Median),
                   color = "Median"),
      linetype = "dotted", linewidth = 0.9
    ) +
    ggplot2::scale_color_manual(
      name   = "Samples / reference lines",
      values = c(sample_colors,
                 "Bounds (Q1/Q3 ± 1.5×IQR)" = "#e74c3c",
                 "Median" = "#27ae60")
    ) +
    ggplot2::labs(
      title    = "Sample intensity distribution",
      subtitle = "Each dot = one sample | Orange = QC | Red lines = IQR bounds",
      x        = "Samples",
      y        = "Log10 (Intensity Sum + 1)"
    ) +
    ggplot2::theme_minimal(base_size = 14) +
    ggplot2::theme(
      axis.text.x       = ggplot2::element_blank(),
      axis.ticks.x      = ggplot2::element_blank(),
      plot.title        = ggplot2::element_text(face = "bold"),
      legend.position   = "right"
    )
  
  
  # ── Lollipop chart (sorted by sum, outliers highlighted)
  
  lollipop_chart <- ggplot2::ggplot(
    sample_sums,
    ggplot2::aes(
      x     = reorder(Sample, Sum),
      y     = log10(Sum + 1),
      color = Sample_type,
      shape = Sum < iqr_stats$Lower_Bound | Sum > iqr_stats$Upper_Bound
    )
  ) +
    ggplot2::geom_segment(
      ggplot2::aes(xend = reorder(Sample, Sum), yend = min(log10(Sum)) - 0.1),
      color = "grey80", linewidth = 0.5
    ) +
    ggplot2::geom_point(size = 3.5, alpha = 0.9) +
    ggplot2::scale_color_manual(
      values = sample_colors,
      name   = "Sample type"
    ) +
    ggplot2::scale_shape_manual(
      values = c("FALSE" = 16, "TRUE" = 17),
      labels = c("FALSE" = "Within bounds", "TRUE" = "Outlier"),
      name   = "IQR status"
    ) +
    ggrepel::geom_text_repel(
      data = dplyr::filter(sample_sums,
                           Sum < iqr_stats$Lower_Bound |
                             Sum > iqr_stats$Upper_Bound),
      ggplot2::aes(label = Sample),
      size = 3, color = "#e74c3c",
      nudge_x = 0.3, box.padding = 0.4, max.overlaps = Inf
    ) +
    ggplot2::geom_hline(
      yintercept = log10(iqr_stats$Lower_Bound + 1),
      linetype = "dashed", color = "#e74c3c", linewidth = 0.8
    ) +
    ggplot2::geom_hline(
      yintercept = log10(iqr_stats$Upper_Bound + 1),
      linetype = "dashed", color = "#e74c3c", linewidth = 0.8
    ) +
    ggplot2::geom_hline(
      yintercept = log10(iqr_stats$Median + 1),
      linetype = "dotted", color = "#3498db", linewidth = 0.8
    ) +
    ggplot2::coord_flip() +
    ggplot2::labs(
      title    = "Per-sample intensity sum (sorted)",
      subtitle = "Orange = QC | Triangles = outliers | Red dashes = IQR bounds | Blue line = median",
      x        = NULL,
      y        = "Log10 (Intensity Sum + 1)"
    ) +
    ggplot2::theme_minimal(base_size = 13) +
    ggplot2::theme(
      axis.text.y        = ggplot2::element_text(size = 9),
      panel.grid.major.y = ggplot2::element_blank(),
      plot.title         = ggplot2::element_text(face = "bold"),
      legend.position    = "top"
    )
  
  
  # ── PCA
  # Log1p-transform to compress dynamic range while preserving intensity
  # structure; centred but NOT scaled so that samples with globally
  # low/high intensities still appear as outliers in the projection.
  
  pca_matrix <- working_data %>%
    dplyr::select(where(is.numeric)) %>%
    dplyr::mutate(dplyr::across(dplyr::everything(), log1p)) %>%
    as.matrix() %>%
    t()
  
  # Replace any remaining NA with half the minimum positive value
  min_val <- min(pca_matrix[pca_matrix > 0], na.rm = TRUE)
  pca_matrix[is.na(pca_matrix)] <- min_val / 2
  
  pca_result <- stats::prcomp(pca_matrix, center = TRUE, scale. = FALSE)
  
  pca_chart <- factoextra::fviz_pca_ind(
    pca_result,
    habillage   = factor(ifelse(rownames(pca_matrix) %in% qc_names, "QC", "Biological"),
                         levels = c("Biological", "QC")),
    palette     = sample_colors,
    addEllipses = TRUE,
    repel       = TRUE,
    title       = "PCA — sample overview (log1p, centred, unscaled)"
  )
  
  
  # ── Launch review GUI ──────────────────────────────────────────────
  
  confirmed_outliers <- .review_outliers(
    outlier_chart   = outlier_chart,
    lollipop_chart  = lollipop_chart,
    pca_chart       = pca_chart,
    auto_outliers   = auto_outliers,
    chart1_spec_tab = sample_sums
  )
  
  # Build the final outliers dataframe from user selection
  
  outliers <- data.frame(
    Sample = if (is.null(confirmed_outliers)) character(0) else confirmed_outliers,
    stringsAsFactors = FALSE
  )
  
  
  # ── Remove outliers and update sample name vectors ────────────────
  
  filtered_data        <- working_data %>%
    dplyr::select(-dplyr::any_of(outliers$Sample))
  
  bio_without_outliers <- bio_names[!bio_names %in% outliers$Sample]
  qc_without_outliers  <- qc_names[ !qc_names  %in% outliers$Sample]
  
  message(sprintf(
    "%d outlier(s) excluded : %s",
    nrow(outliers),
    if (nrow(outliers) == 0) "none"
    else paste(outliers$Sample, collapse = ", ")
  ))
  
  
  # ── Save outputs ───────────────────────────────────────────────────
  
  out_dir_data  <- file.path(data_folder,  "2_Processing", "04_Sample_Outlier_Exclusion", save_text)
  out_dir_chart <- file.path(chart_folder, "2_Processing", "04_Sample_Outlier_Exclusion", save_text)
  
  dir.create(out_dir_data,  recursive = TRUE, showWarnings = FALSE)
  dir.create(out_dir_chart, recursive = TRUE, showWarnings = FALSE)
  
  ggplot2::ggsave(
    file.path(out_dir_chart, "Boxplot_Outlier_Filter.pdf"),
    plot = outlier_chart, width = 12, height = 8, bg = "white"
  )
  ggplot2::ggsave(
    file.path(out_dir_chart, "Lollipop_Intensity_per_Sample.pdf"),
    plot = lollipop_chart, width = 14, height = min(45, nrow(sample_sums) * 0.25),
    bg = "white"
  )
  ggplot2::ggsave(
    file.path(out_dir_chart, "PCA_Sample_Overview.pdf"),
    plot = pca_chart, width = 12, height = 8, bg = "white"
  )
  
  utils::write.csv(
    outliers,
    file.path(out_dir_data, "outliers_excluded.csv"),
    row.names = FALSE
  )
  utils::write.csv(
    filtered_data,
    file.path(out_dir_data, "output_step1_without_outlier.csv"),
    row.names = TRUE
  )
  
  
  # ── Return ──────────────────────────────────────────────────────────────────
  
  list(
    filtered_data        = filtered_data,
    outliers             = outliers,
    outlier_chart        = outlier_chart,
    lollipop_chart       = lollipop_chart,
    pca_chart            = pca_chart,
    bio_without_outliers = bio_without_outliers,
    qc_without_outliers  = qc_without_outliers
  )
}

########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################


#' Function to filter features based on missing value thresholds
#'
#' @param input_data Dataframe or matrix with sample intensities : Features * Samples
#' @param bio_names Vector of biological sample names
#' @param qc_names Vector of QC sample names
#' @param metadata_table Dataframe with sample metadata (including Group information)
#' @param data_folder Folder path to save results
#' @param chart_folder Folder path to save charts
#' @return List with:
#'         - `filtered_data`: Data filtered by missing value thresholds
#'         - `miss_val_params`: Parameters used for filtering
#'         - `miss_val_chart`: Combined chart of missing values before/after filtering
#'         


filter_by_missing_values <- function(input_data, bio_names, qc_names, metadata_table, data_folder, chart_folder) {
  
  get_miss_val_threshold_gui <- function(zero_proportions_general, zero_proportions_BIO, zero_proportions_QC, zero_proportions_groups) {
    
    ui <- fluidPage(
      titlePanel("Missing Value Filtering : Threshold Selection"),
      p("The 'Specific' mode is highly recommended for controlling tGAM, as it is highly dependent on the QC's reliability.",
        style = "color: #3366cc; font-weight: bold;"),
      sidebarLayout(
        sidebarPanel(
          radioButtons("mode", "Mode", choices = c("General", "Specific"), selected = "Specific"),
          
          conditionalPanel(
            "input.mode=='General'",
            numericInput("V", "General threshold (BIO + QC) (0-1):", 0.2, 0, 1, 0.01)
          ),
          
          conditionalPanel(
            "input.mode=='Specific'",
            numericInput("X", "QC threshold (0-0.6):", 0.2, 0, 0.6, 0.01),
            numericInput("U", "BIO threshold (0-1):", 0.2, 0, 1, 0.01),
            numericInput("Y", "Group BIO threshold (0-1):", 0.2, 0, 1, 0.01),
            br(),
            strong("A feature is kept when :"),
            uiOutput("condition_text"),
            br()
          ),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        
        mainPanel(
          h4("Parameter Description"),
          tags$b("Thresholds :"),
          p("Thresholds are maximum proportions of missing values."),
          verbatimTextOutput("summary"),
          verbatimTextOutput("counts")
        )
      )
    )
    
    server <- function(input, output, session) {
      
      output$summary <- renderPrint({
        cat("Initial Summary of Missing Values Proportion by Feature (BIO + QC) before filtering :\n")
        summary(zero_proportions_general$Miss_Val_Proportion)
      })
      
      kept_vars <- reactive({
        vars <- as.character(zero_proportions_BIO$Variable)
        
        gen_vals <- setNames(as.numeric(zero_proportions_general$Miss_Val_Proportion), vars)
        bio_vals <- setNames(as.numeric(zero_proportions_BIO$Miss_Val_Proportion), vars)
        qc_vals <- setNames(as.numeric(zero_proportions_QC$Miss_Val_Proportion), vars)
        
        grp_df <- zero_proportions_groups
        group_matrix <- as.matrix(grp_df %>% dplyr::select(-Group))
        
        keep <- logical(length(vars))
        
        for (i in seq_along(vars)) {
          v <- vars[i]
          gen_val <- gen_vals[v]
          b_val <- bio_vals[v]
          q_val <- qc_vals[v]
          
          col_idx <- match(v, colnames(group_matrix))
          
          if (is.na(col_idx)) {
            grp_vals <- rep(NA_real_, nrow(group_matrix))
          } else {
            grp_vals <- as.numeric(group_matrix[, col_idx])
          }
          
          if (input$mode == "General") {
            keep[i] <- (!is.na(gen_val) && gen_val <= input$V)
          } else {
            keep[i] <- (!is.na(q_val) && q_val <= input$X) &
              ((!is.na(b_val) && b_val <= input$U) | any(!is.na(grp_vals) & grp_vals <= input$Y))
          }
        }
        
        tibble::tibble(Variable = vars, keep = keep)
      })
      
      output$counts <- renderText({
        df <- kept_vars()
        paste0("Initial variables : ", nrow(df),
               "\nRemaining after filtering : ", sum(df$keep, na.rm = TRUE))
      })
      
      output$condition_text <- renderUI({
        tags$div(
          style = "background-color: #f5f5f5; padding: 10px; border-radius: 5px; margin-top: 5px;",
          HTML(sprintf(
            "QC missing values ≤ <b>%.2f</b><br>
       <span style='background-color:#e74c3c; color:white; font-weight:bold; padding:2px 8px; border-radius:4px;'>AND</span><br>
       [(BIO missing values ≤ <b>%.2f</b>) <span style='background-color:#3498db; color:white; font-weight:bold; padding:2px 8px; border-radius:4px;'>OR</span> (at least 1 group ≤ <b>%.2f</b>)]",
            input$X, input$U, input$Y
          ))
        )
      })
      
      observeEvent(input$submit, {
        df <- kept_vars()
        kept_list <- df$Variable[df$keep]
        
        out <- if (input$mode == "General") {
          list(
            mode = "General",
            General_threshold = input$V,
            kept_variables = kept_list
          )
        } else {
          list(
            mode = "Specific",
            QC_threshold = input$X,
            BIO_threshold = input$U,
            Group_BIO_threshold = input$Y,
            kept_variables = kept_list
          )
        }
        
        stopApp(out)
      })
      
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  # Calculate missing value proportions
  
  zero_proportions_general <- as.data.frame(t(input_data)) %>%        # Samples * Features
    mutate(across(where(is.numeric), ~ replace_na(.x, 0))) %>%
    summarise(across(everything(), ~ mean(.x == 0, na.rm = TRUE))) %>%
    pivot_longer(everything(), names_to = "Variable", values_to = "Miss_Val_Proportion")
  
  zero_proportions_QC <- as.data.frame(input_data) %>%                # Features * Samples
    select(all_of(qc_names)) %>%
    mutate(across(where(is.numeric), ~ replace_na(.x, 0))) %>%
    t() %>%                                                           # Samples * Features
    as.data.frame() %>%
    summarise(across(everything(), ~ mean(.x == 0, na.rm = TRUE))) %>%
    pivot_longer(everything(), names_to = "Variable", values_to = "Miss_Val_Proportion")
  
  zero_proportions_BIO <- as.data.frame(input_data) %>%               # Features * Samples
    select(all_of(bio_names)) %>%
    mutate(across(where(is.numeric), ~ replace_na(.x, 0))) %>%
    t() %>%                                                           # Samples * Features                                                           
    as.data.frame() %>%
    summarise(across(everything(), ~ mean(.x == 0, na.rm = TRUE))) %>%
    pivot_longer(everything(), names_to = "Variable", values_to = "Miss_Val_Proportion")
  
  zero_proportions_groups <- as.data.frame(input_data) %>%            # Features * Samples
    select(all_of(bio_names)) %>%
    mutate(across(where(is.numeric), ~ replace_na(.x, 0))) %>%
    t() %>%                                                           # Samples * Features
    as.data.frame() %>%
    rownames_to_column("Sample") %>%
    left_join(metadata_table[, c("SampleName", "Group")], by = c("Sample" = "SampleName")) %>%
    group_by(Group) %>%
    summarise(across(where(is.numeric), ~ mean(.x == 0), .names = "{.col}")) %>%
    ungroup()
  
  # Run the GUI and retrieve parameters
  
  Miss_val_params <- get_miss_val_threshold_gui(zero_proportions_general, zero_proportions_BIO, zero_proportions_QC, zero_proportions_groups)
  
  if (is.null(Miss_val_params)) {
    message("Missing value filtering canceled by user.")
    return(list(
      filtered_data = input_data,
      miss_val_params = NULL,
      miss_val_chart = NULL
    ))
  }
  
  # Filter data based on selected variables
  
  output_step1_x_missval_exclusion <- input_data[rownames(input_data) %in% Miss_val_params$kept_variables, , drop = FALSE]
  
  # Save filtered data
  
  write.csv(output_step1_x_missval_exclusion,
            file = file.path(data_folder, "2_Processing", "05_Missing_Value_Filter", "output_step1_x_missval_exclusion.csv"),
            row.names = TRUE)
  
  # Calculate missing value proportions after filtering
  
  zero_proportions_general_after_filtering <- as.data.frame(t(output_step1_x_missval_exclusion)) %>%
    mutate(across(where(is.numeric), ~ replace_na(.x, 0))) %>%
    summarise(across(everything(), ~ mean(.x == 0, na.rm = TRUE))) %>%
    pivot_longer(everything(), names_to = "Variable", values_to = "Miss_Val_Proportion")
  
  # Determine common x-axis and y-axis limits
  
  x_min <- min(zero_proportions_general$Miss_Val_Proportion, zero_proportions_general_after_filtering$Miss_Val_Proportion)
  x_max <- max(zero_proportions_general$Miss_Val_Proportion, zero_proportions_general_after_filtering$Miss_Val_Proportion)
  
  max_count_before <- max(hist(zero_proportions_general$Miss_Val_Proportion, breaks = 30, plot = FALSE)$counts)
  max_count_after <- max(hist(zero_proportions_general_after_filtering$Miss_Val_Proportion, breaks = 30, plot = FALSE)$counts)
  y_max <- max(max_count_before, max_count_after)
  
  # Create charts
  
  combined_data <- rbind(
    data.frame(Miss_Val_Proportion = zero_proportions_general$Miss_Val_Proportion, Stage = "Before"),
    data.frame(Miss_Val_Proportion = zero_proportions_general_after_filtering$Miss_Val_Proportion, Stage = "After")
  )
  
  combined_data <- combined_data %>% mutate(Stage = factor(Stage, levels = c("Before", "After")))
  
  miss_val_combined_plot <- ggplot(combined_data, aes(x = Miss_Val_Proportion, fill = Stage)) +
    geom_density(alpha = 0.4) +
    scale_fill_manual(values = c("Before" = "salmon",
                                 "After" = "green3")) +
    labs(
      title = "Missing Value Distribution Before vs After Filtering",
      x = "Missing Value Proportion",
      y = "Density"
    ) +
    xlim(x_min, x_max)
  
  # Save charts
  
  ggsave(file.path(chart_folder, "2_Processing", "05_Missing_Value_Filter", "Missing_value_chart.pdf"),
         plot = miss_val_combined_plot, width = 20, height = 10, bg = "white")
  
  # Save parameters
  
  write_json(Miss_val_params[setdiff(names(Miss_val_params), "kept_variables")],
             pretty = TRUE, auto_unbox = TRUE,
             path = file.path(param_folder, "2_Processing", "05_Missing_Value_Filter", "Missing_values_params.json"))
  
  # Return results
  
  list(
    filtered_data = output_step1_x_missval_exclusion,
    miss_val_params = Miss_val_params[setdiff(names(Miss_val_params), "kept_variables")],
    miss_val_chart = miss_val_combined_plot
  )
  
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
######################################            Imputation           #################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################


#' Function to handle missing value imputation with multiple strategies and sigma selection
#'
#' @param input_data Dataframe or matrix with missing values : Features * Samples
#' @param qc_names Vector of QC sample names
#' @param bio_names Vector of biological sample names
#' @param param_folder Folder path to save parameters
#' @param data_folder Folder path to save results
#' @param chart_folder Folder path to save charts
#' @return List with:
#'         - `imputed_data`: Imputed data
#'         - `imputation_params`: Parameters used for imputation
#'         - `validation_results`: Validation results
#'         - `imputation_summary`: Summary of input_data (finite values only) and imputed_data (imputed values only)
#'         

# Main function 

perform_imputation <- function(input_data, qc_names, bio_names,
                               param_folder, data_folder, chart_folder) {
  
  imputation_is_ok <- FALSE
  
  while (!imputation_is_ok) {
    
    imputation_results <- impute_missing_values(
      input_data = input_data,
      qc_names = qc_names,
      bio_names = bio_names,
      param_folder = param_folder,
      data_folder = data_folder
    )
    
    # If canceled
    
    if (is.null(imputation_results$imputation_method)) {
      message("Imputation canceled.")
      return(NULL)
    }
    
    # Case : No imputation
    
    if (imputation_results$imputation_method == "No imputation") {
      
      return(list(
        imputed_data = imputation_results$imputed_data,
        imputation_params = imputation_results$imputation_params,
        validation_results = NULL,
        imputation_summary = NULL
      ))
    }
    
    # Generate summary
    
    imputation_summary <- generate_imputation_summary(
      original_data = input_data,
      imputed_data = imputation_results$imputed_data
    )
    
    # Review
    
    review_result <- review_imputation_results(
      imputed_data = imputation_results$imputed_data,
      original_data = input_data,
      validation_results = imputation_results$validation_results,
      imputation_summary = imputation_summary
    )
    
    imputation_is_ok <- review_result
    
    if (imputation_is_ok) {
      
      plot_imputation_distribution(
        original_data = input_data,
        imputation_results$imputed_data,
        save_path = file.path(chart_folder,
                              "2_Processing",
                              "06_Missing_Value_Imputation",
                              "Imputation_distribution.pdf")
      )
    }
  }
  
  # Final return (after validation loop)
  
  list(
    imputed_data = imputation_results$imputed_data,
    imputation_params = imputation_results$imputation_params,
    validation_results = imputation_results$validation_results,
    imputation_summary = imputation_summary
  )
}


#------------------------------------------------------------------------------------------------------------

# Imputation function

impute_missing_values <- function(input_data, qc_names, bio_names, param_folder, data_folder) {
  
  # Data preparation
  
  # Replace zeros with NA
  
  input_data[input_data == 0] <- NA
  
  # QC table for MAR features
  
  output_step1_x_missval_exclusion_QC <- input_data[, qc_names, drop = FALSE]
  QC_median <- apply(output_step1_x_missval_exclusion_QC, 1, function(x) median(x, na.rm = TRUE))
  
  # This table is created if you want to do some filter based on the median : here nothing is done
  
  QC_imput_table <- data.frame(
    Variable = rownames(output_step1_x_missval_exclusion_QC),
    QC_median = QC_median
  )
  
  MAR_features <- QC_imput_table$Variable
  qc_MAR_matrix <- output_step1_x_missval_exclusion_QC[rownames(output_step1_x_missval_exclusion_QC) %in% MAR_features, , drop = FALSE]
  
  
  # Imputation method selection
  
  run_imputation_method_selector <- function() {
    ui <- fluidPage(
      titlePanel("Select Imputation Method"),
      sidebarLayout(
        sidebarPanel(
          radioButtons(
            inputId = "method",
            label = "Choose the imputation method :",
            choices = c(
              "No imputation",
              "Full QRILC imputation",
              "Mixed imputation (KNN for QC, QRILC for BIO)"
            ),
            selected = "Mixed imputation (KNN for QC, QRILC for BIO)"
          ),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4("Description of methods :"),
          tags$b("No imputation :"), p("No missing values will be imputed."),
          tags$b("Full QRILC imputation :"), p("All missing values will be imputed using the QRILC method."),
          tags$b("Mixed imputation :"), p("Missing values in QC samples will be imputed using KNN, and missing values in BIO samples will be imputed using QRILC.")
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$submit, { stopApp(input$method) })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  imputation_method <- run_imputation_method_selector()
  
  
  # Handle "No imputation" case
  
  if (is.null(imputation_method) || imputation_method == "No imputation") {
    message("No imputation selected or canceled by user.")
    return(list(
      imputed_data = input_data,
      imputation_params = list(method = "No imputation"),
      validation_results = NULL,
      imputation_summary = NULL,
      review_result = TRUE,
      imputation_method = "No imputation"
    ))
  }
  
  
  # Sigma selection for QRILC
  
  run_sigma_selector <- function() {
    ui <- fluidPage(
      titlePanel("Select the tune.sigma for QRILC Imputation"),
      sidebarLayout(
        sidebarPanel(
          sliderInput("sigma", "Select tune.sigma value (0.05 to 1.2):", min = 0.05, max = 1.2, value = 0.75, step = 0.05),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4(tags$b("Guidance for sigma selection :")),
          p("Sigma corresponds to the spread of the standard deviation of the truncated normal distribution of QRILC.
            Lower sigma (0.05-0.3) is conservative, allows less variability. Higher sigma (0.6-1.2) allows more variability.
            Recommended : 0.75")
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$submit, { stopApp(input$sigma) })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  selected_sigma <- run_sigma_selector()
  if (is.null(selected_sigma)) {
    message("Sigma selection canceled by user.")
    return(list(
      imputed_data = input_data,
      imputation_params = NULL,
      validation_results = NULL,
      imputation_summary = NULL,
      review_result = FALSE,
      imputation_method = NULL
    ))
  }
  
  
  # KNN imputation for QC if mixed method selected
  
  if (imputation_method == "Mixed imputation (KNN for QC, QRILC for BIO)" && nrow(qc_MAR_matrix) > 0) {
    
    k_use <- min(10, nrow(qc_MAR_matrix) - 1)
    
    if (k_use < 2) {
      warning("Not enough features with QC values for KNN imputation. Block ignored.")
    } else {
      
      qc_MAR_imputed <- impute::impute.knn(
        as.matrix(qc_MAR_matrix),
        k = k_use
      )$data  # Features * Samples
      
      output_step1_x_missval_exclusion_QC[rownames(qc_MAR_imputed), colnames(qc_MAR_imputed)] <- qc_MAR_imputed
      input_data[rownames(output_step1_x_missval_exclusion_QC), qc_names] <- output_step1_x_missval_exclusion_QC
    }
  }
  
  # QRILC imputation
  
  log_data <- log2(input_data + 1)
  result <- imputeLCMD::impute.QRILC(log_data, tune.sigma = selected_sigma)
  imputed_data <- 2^result[[1]] - 1
  
  imputation_params <- list(
    method = imputation_method,
    sigma = selected_sigma
  )
  
  # QRILC validation
  
  data_before <- t(input_data)
  data_after <- t(imputed_data)
  n_vars <- ncol(data_after)
  
  QRILC_validation_results <- data.frame(
    Feature = colnames(data_after),
    Log2_Median_before = NA_real_,
    Log2_Median_after = NA_real_,
    Log2_FC = NA_real_,
    IQR_before = NA_real_,
    IQR_after = NA_real_,
    IQR_Ratio = NA_real_,
    stringsAsFactors = FALSE
  )
  
  for (i in seq_len(n_vars)) {
    var <- colnames(data_after)[i]
    x_orig <- data_before[, var]
    x_orig <- x_orig[!is.na(x_orig)]
    x_imp <- data_after[, var]
    
    QRILC_validation_results[i, ] <- list(
      var,
      log2(median(x_orig, na.rm = TRUE)),
      log2(median(x_imp, na.rm = TRUE)),
      log2(median(x_imp, na.rm = TRUE)) - log2(median(x_orig, na.rm = TRUE)),
      IQR(x_orig, na.rm = TRUE),
      IQR(x_imp, na.rm = TRUE),
      if(IQR(x_orig, na.rm = TRUE) == 0) NA else IQR(x_imp, na.rm = TRUE) / IQR(x_orig, na.rm = TRUE)
    )
  }
  
  validation_results <- list(
    summary = summary(QRILC_validation_results),
    results = QRILC_validation_results,
    flagged_vars = QRILC_validation_results %>%
      mutate(is_flag = ifelse(abs(Log2_FC) > 1 | IQR_Ratio > 2 | IQR_Ratio < 0.5, 1L, 0L)) %>%
      select(Feature, is_flag)
  )
  
  
  # Create imputation audit table (QC)
  
  if (imputation_method == "Mixed imputation (KNN for QC, QRILC for BIO)" && nrow(qc_MAR_matrix) > 0) {
    
    na_positions <- which(is.na(qc_MAR_matrix), arr.ind = TRUE)
    
    Imputation_audit_table_QC <- data.frame(
      Row_index = na_positions[, 1],
      Column_index = na_positions[, 2],
      Feature = rownames(qc_MAR_matrix)[na_positions[, 1]],
      Sample = colnames(qc_MAR_matrix)[na_positions[, 2]],
      Imputed_value = qc_MAR_imputed[na_positions]
    )
    
  } else {
    
    Imputation_audit_table_QC <- NULL
    
  }
  
  # Save parameters and results
  
  write_json(imputation_params, pretty = TRUE, auto_unbox = TRUE,
             path = file.path(param_folder, "2_Processing", "06_Missing_Value_Imputation", "Imputation_params.json"))
  
  if (!is.null(validation_results)) {
    
    write.csv(validation_results$results,
              file = file.path(data_folder, "2_Processing", "06_Missing_Value_Imputation", "Imputation_validation_results.csv"),
              row.names = FALSE)
    
    write.csv(validation_results$flagged_vars,
              file = file.path(data_folder, "2_Processing", "06_Missing_Value_Imputation", "Imputation_flagged_vars.csv"),
              row.names = FALSE)
  }
  
  if (!is.null(Imputation_audit_table_QC)) {
    
    write.csv(Imputation_audit_table_QC,
              file = file.path(data_folder, "2_Processing", "06_Missing_Value_Imputation", "Imputation_audit_table_QC.csv"),
              row.names = FALSE)
  }
  
  
  write.csv(imputed_data,
            file = file.path(data_folder, "2_Processing", "06_Missing_Value_Imputation", "output_step1_imputed.csv"),
            row.names = TRUE)
  
  # Return results
  
  list(
    imputed_data = imputed_data,
    imputation_params = imputation_params,
    validation_results = validation_results,
    imputation_method = imputation_method
  )
}

#------------------------------------------------------------------------------------------------------------------

# Imputation summary function

generate_imputation_summary <- function(original_data, imputed_data) {
  
  # Original values (excluding NA and 0)
  
  original_values <- original_data[!is.na(original_data) & original_data != 0]
  
  # Imputed values
  
  imputed_values <- imputed_data[is.na(original_data) | original_data == 0]
  
  summary_df <- data.frame(
    Type = c("Original (No 0 nor NA)", "Imputed values only"),
    Min = c(min(original_values), ifelse(length(imputed_values) > 0, min(imputed_values), NA)),
    Q1 = c(quantile(original_values, 0.25), ifelse(length(imputed_values) > 0, quantile(imputed_values, 0.25), NA)),
    Median = c(median(original_values), ifelse(length(imputed_values) > 0, median(imputed_values), NA)),
    Mean = c(mean(original_values), ifelse(length(imputed_values) > 0, mean(imputed_values), NA)),
    Q3 = c(quantile(original_values, 0.75), ifelse(length(imputed_values) > 0, quantile(imputed_values, 0.75), NA)),
    Max = c(max(original_values), ifelse(length(imputed_values) > 0, max(imputed_values), NA))
  )
  
  return(summary_df)
}

#------------------------------------------------------------------------------------------------------------------

# Imputation plot function

plot_imputation_distribution <- function(original_data, imputed_data, save_path = NULL) {
  
  val_before <- as.vector(as.matrix(original_data[!is.na(original_data)]))
  val_after  <- as.vector(as.matrix(imputed_data))
  
  if (!is.null(save_path)) {
    pdf(save_path, width = 7, height = 9)
  }
  
  par(mfrow = c(3,1), mar = c(4,4,2,1))
  
  hist(log10(val_before + 1), breaks = 75, col="salmon",
       main="Before Imputation", xlab="Log10 Intensity")
  
  hist(log10(val_after + 1), breaks = 75, col="green3",
       main="After Imputation", xlab="Log10 Intensity")
  
  boxplot(log10(val_before + 1), log10(val_after + 1),
          names=c("Before", "After"),
          col=c("salmon", "green3"),
          main="Distribution Comparison")
  
  if (!is.null(save_path)) {
    dev.off()
  }
}


#------------------------------------------------------------------------------------------------------------------


# Review Shiny function

review_imputation_results <- function(imputed_data, original_data, validation_results, imputation_summary) {
  
  # ── Diagnostics for the interpretation guide ──────────────────────────
  
  res <- validation_results$results
  
  median_log2fc    <- median(res$Log2_FC, na.rm = TRUE)
  pct_negative_fc  <- mean(res$Log2_FC <= 0, na.rm = TRUE) * 100
  median_iqr_ratio <- median(res$IQR_Ratio, na.rm = TRUE)
  pct_flagged      <- mean(validation_results$flagged_vars$is_flag, na.rm = TRUE) * 100
  
  # Badge 1 : shift direction (imputed values should be LOWER than observed,
  # consistent with the left-censored / MNAR assumption behind QRILC)
  
  shift_badge_color <- dplyr::case_when(
    pct_negative_fc >= 85 ~ "#1CE82C",
    pct_negative_fc >= 65 ~ "#FFC107",
    pct_negative_fc >= 50 ~ "#F58300",
    TRUE                  ~ "#F54927"
  )
  shift_badge_text <- paste0(
    round(pct_negative_fc, 1), "% of features have an imputed median lower than the observed one ",
    "(median Log2FC = ", round(median_log2fc, 2), "). ",
    if (pct_negative_fc >= 85) {
      "\u2713 Consistent with QRILC's left-censored (MNAR) assumption."
    } else if (pct_negative_fc >= 50) {
      "\u26A0 Weaker than expected \u2014 check whether missingness is really MNAR for these features."
    } else {
      "\u203C Most imputed values are NOT lower than observed \u2014 QRILC's assumption may not hold here."
    }
  )
  
  # Badge 2 : variability preserved (IQR_Ratio close to 1 is ideal)
  
  iqr_badge_color <- dplyr::case_when(
    median_iqr_ratio >= 0.7 & median_iqr_ratio <= 1.5 ~ "#1CE82C",
    median_iqr_ratio >= 0.5 & median_iqr_ratio <= 2   ~ "#FFC107",
    TRUE                                               ~ "#F54927"
  )
  iqr_badge_text <- paste0(
    "Median IQR ratio (imputed / observed) = ", round(median_iqr_ratio, 2), ". ",
    if (median_iqr_ratio >= 0.7 & median_iqr_ratio <= 1.5) {
      "\u2713 Imputed values keep a realistic spread."
    } else if (median_iqr_ratio < 0.7) {
      "\u26A0 Imputed values look too compressed \u2014 try increasing tune.sigma."
    } else {
      "\u26A0 Imputed values look too dispersed/noisy \u2014 try decreasing tune.sigma."
    }
  )
  
  # Badge 3 : proportion of flagged (aberrant) features
  
  flag_badge_color <- dplyr::case_when(
    pct_flagged < 10 ~ "#1CE82C",
    pct_flagged < 25 ~ "#FFC107",
    pct_flagged < 40 ~ "#F58300",
    TRUE              ~ "#F54927"
  )
  flag_badge_text <- paste0(
    round(pct_flagged, 1), "% of features flagged (|Log2FC| > 1 or IQR ratio outside [0.5, 2]). ",
    if (pct_flagged < 10) {
      "\u2713 Very few aberrant features."
    } else if (pct_flagged < 25) {
      "\u26A0 Acceptable, but review the flagged list."
    } else if (pct_flagged < 40) {
      "\u203C High proportion \u2014 consider re-running with a different tune.sigma."
    } else {
      "\u203C\u203C Very high proportion \u2014 the imputation is likely not reliable as configured."
    }
  )
  
  badge_style <- "padding:10px 14px;border-radius:4px;color:white;font-weight:bold;margin-bottom:8px;background:"
  
  ui <- fluidPage(
    titlePanel("Review Imputation Results"),
    sidebarLayout(
      sidebarPanel(
        actionButton("continue", "Continue with these results", class = "btn-success"),
        actionButton("re_run", "Re-run : Cancel these results", class = "btn-warning"),
        width = 3
      ),
      mainPanel(
        tabsetPanel(
          tabPanel("Summary Statistics",
                   h4("Imputation Summary"),
                   verbatimTextOutput("imputation_summary"),
                   h4("Validation Results"),
                   verbatimTextOutput("validation_results")),
          tabPanel("Flagged Variables",
                   h4(paste("Percentage of Flagged Variables :",
                            round(mean(validation_results$flagged_vars$is_flag) * 100, 1), "%")),
                   tableOutput("flagged_vars")),
          tabPanel("Distribution Comparison",
                   plotOutput("distribution_plot", height = "800px")),
          tabPanel("Interpretation Guide",
                   br(),
                   div(style = paste0(badge_style, shift_badge_color, ";"), shift_badge_text),
                   div(style = paste0(badge_style, iqr_badge_color, ";"),   iqr_badge_text),
                   div(style = paste0(badge_style, flag_badge_color, ";"), flag_badge_text),
                   hr(),
                   h4("How to judge imputation quality"),
                   tags$ul(
                     tags$li(strong("Shift direction : "),
                             "QRILC assumes missing values are low, below the detection limit (MNAR). ",
                             "Imputed values should therefore be lower than the observed values of the same ",
                             "feature in the large majority of cases (negative Log2FC)."),
                     tags$li(strong("Shift magnitude : "),
                             "a moderate negative Log2FC is expected. An extremely negative Log2FC ",
                             "(e.g. < -5) for many features can indicate a tune.sigma set too low ",
                             "(imputed values collapse toward an artificial floor)."),
                     tags$li(strong("Variability preserved (IQR ratio) : "),
                             "close to 1 is a good sign. Too low = imputed values too uniform/compressed ",
                             "(increase tune.sigma). Too high = imputed values too dispersed/noisy ",
                             "(decrease tune.sigma)."),
                     tags$li(strong("% flagged features : "),
                             "a high percentage (> 25-30%) suggests the chosen tune.sigma isn't well ",
                             "suited to the whole dataset, or that some features don't follow a MNAR ",
                             "mechanism (in which case QRILC isn't the right method for them)."),
                     tags$li(strong("'Distribution Comparison' tab : "),
                             "the green histogram (after imputation) should be shifted to the left of the ",
                             "salmon one (before), with a similar decay shape. An isolated spike at the far ",
                             "left = sign of over-imputation (sigma too low). Near-total overlap with the ",
                             "salmon distribution = sign the imputation isn't producing the expected MNAR ",
                             "effect (sigma too high).")
                   ),
                   tags$div(
                     style = "background:#F5F7FA;border-left:4px solid #4A90D9;border-radius:4px;padding:10px 14px;margin-top:10px;",
                     tags$p(strong("If the indicators look bad : "),
                            "click \u00ab Re-run \u00bb to relaunch the method/sigma selection instead of ",
                            "continuing with unreliable results.")
                   )
          )
        )
      )
    )
  )
  
  server <- function(input, output, session) {
    
    output$imputation_summary <- renderPrint({
      df <- imputation_summary
      df[ , -1] <- lapply(df[ , -1], function(x) formatC(x, format = "e", digits = 2))
      
      print(df, row.names = FALSE)
    })
    
    output$validation_results <- renderPrint({ validation_results$summary })
    
    output$flagged_vars <- renderTable({ subset(validation_results$flagged_vars, is_flag==1) })
    
    output$distribution_plot <- renderPlot({ plot_imputation_distribution(original_data, imputed_data) })
    
    observeEvent(input$continue, { stopApp(TRUE) })
    observeEvent(input$re_run, { stopApp(FALSE) })
  }
  
  runApp(shinyApp(ui, server), launch.browser = TRUE)
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################


#' Function to calculate and filter features based on Coefficient of Variation (QC only)
#'
#' @param input_data Dataframe or matrix with normalized data : Features x Samples
#' @param qc_names Vector of QC sample names
#' @param metadata_table Dataframe with sample metadata (must contain 'Batch' column)
#' @param param_folder Folder path to save parameters
#' @param data_folder Folder path to save results
#' @return List containing:
#'         - filtered_data: Dataframe with features passing CV threshold
#'         - cv_values: Dataframe with CV values for all features
#'         - cv_threshold: Selected CV threshold
#'         - non_normal_prop: Proportion rejecting normality among tested features (NULL if none)
#'         - normality_info: Counts of tested/unavailable Shapiro tests and reasons
#'         - use_robust_CV: Logical indicating if robust CV was used
#'         
#' @details The robust CV calculation uses MAD with constant = 1 (raw median absolute deviation)
#'          rather than the default 1.4826, as this provides a more appropriate measure
#'          for non-normal distributions commonly found in metabolomics data.
#'          For the permissive filter, the default CV threshold is set to 0.8 to filter noise and non reliable compounds,
#'          while the strict filter uses 0.3 to focus only on highly reproducible compounds.
#'          The choice between robust (MAD/median) and standard (SD/mean) CV is automatically suggested
#'          when >= 15% of testable features reject normality, or any QC test is unavailable.


apply_exploratory_CV_filter <- function(input_data, qc_names, metadata_table, param_folder, data_folder) {
  
  # Normality test function (Shapiro-Wilk)
  
  normality_test <- function() {
    
    if (!nrow(input_data)) stop("No features available for QC CV filtering.")
    shapiro_results <- lapply(seq_len(nrow(input_data %>% select(all_of(qc_names)))),
                              function(i) {
                                x <- na.omit(as.numeric(input_data[i, qc_names]))
                                if (length(x) < 5) return("Fewer than 5 observed values")
                                if (length(x) > 5000) return("More than 5000 observed values")
                                if (any(!is.finite(x))) return("Non-finite values")
                                if (length(unique(x)) < 2) return("Identical values")
                                p_value <- try(shapiro.test(x)$p.value, silent = TRUE)
                                if (inherits(p_value, "try-error") || !is.finite(p_value)) {
                                  return("Shapiro test failed")
                                }
                                p_value
                              })
    
    testable <- vapply(shapiro_results, is.numeric, logical(1))
    valid_pvalues <- unlist(shapiro_results[testable], use.names = FALSE)
    non_normal_prop <- if (length(valid_pvalues)) mean(valid_pvalues <= 0.05) else NULL
    normality_info <- list(
      non_normal_prop = non_normal_prop,
      n_tested = sum(testable),
      n_not_testable = sum(!testable),
      not_testable_reasons = as.list(table(unlist(shapiro_results[!testable])))
    )
    
    write_json(if (is.null(non_normal_prop)) "Not testable" else non_normal_prop,
               pretty = TRUE, auto_unbox = TRUE,
               path = file.path(param_folder, "2_Processing", "07_Permissive_CV", "Propor_non_norma_var_permissive_CV.json"))
    
    return(normality_info)
  }
  
  # Function to select CV threshold
  
  get_CV_threshold_gui <- function(normality_info) {
    
    # Any unavailable QC test selects robust CV by default; manual choice is retained.
    non_normal_prop <- normality_info$non_normal_prop
    recommend_robust <- normality_info$n_not_testable > 0 || isTRUE(non_normal_prop >= 0.15)
    
    if (recommend_robust) {
      selected_method <- "Robust CV (Median & MAD)"
    }else{
      selected_method <- "Standard CV (Mean-based)"
    }
    
    # Ui creation
    
    ui <- fluidPage(
      titlePanel("Select the exploratory CV threshold for QC features"),
      sidebarLayout(
        sidebarPanel(
          numericInput("CV_thresh", "Enter the maximum variation allowed :",
                       value = 0.3, min = 0, step = 0.1),
          
          radioButtons("selected_method", "Choosing a method for calculating the CV : ",
                       choices = c("Standard CV (Mean-based)", "Robust CV (Median & MAD)"),
                       selected = selected_method),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          
          tags$b("Objective :"),
          p("This filter aims to remove compounds with a high coefficient of variation (CV), which are likely to represent technical artefacts that should not be corrected using tGAM or normalization methods.
             The strictness of the filter can be adjusted depending on the desired balance between data retention and noise removal. A lenient setting will retain more variables but may include noisy features that are later corrected.  
             Overall, this step helps improve dataset quality by reducing variability due to artefacts. After normalization, an additional CV-based filtering step will also be available."),
          br(),
          tags$b("Coefficient of Variation"),
          br(),
          tags$ul(
            tags$li(
              tags$b("Standard CV (Mean-based) : "),
              "CV = sd(x) / mean(x). Sensitive to outliers."
            ),
            tags$li(
              tags$b("Robust CV (Median & MAD) : "),
              "rCV = MAD(x) / median(x). More robust to extreme values and skewed data."
            )
          ),
          br(),
          h4("Normality-based recommendation :"),
          verbatimTextOutput("normality_msg"),
          uiOutput("qc_warning")
        )
      )
    )
    
    server <- function(input, output, session) {
      
      output$normality_msg <- renderText({
        
        test_summary <- if (normality_info$n_tested > 0) {
          paste0(round(non_normal_prop * 100, 1),
                 " % of testable features reject normality (Shapiro p <= 0.05).\n")
        } else {
          "No feature could be tested for normality.\n"
        }
        paste0(
          test_summary,
          normality_info$n_not_testable, " feature(s) not testable.\n",
          if (normality_info$n_not_testable > 0) "Unavailable tests trigger the robust CV default.\n" else "",
          "➡ Recommendation : ", if (recommend_robust) "Robust CV" else "Standard CV"
        )
      })
      
      output$qc_warning <- renderUI({
        n_qc <- length(qc_names)
        if (n_qc < 5) {
          tags$p(
            style = "color: grey; font-size: 0.9em;",
            icon("info-circle", style = "color: grey; margin-right: 5px;"),
            sprintf("Please note : %d QC pools available. This workflow requires at least 5 observed values for Shapiro; robust CV is selected by default.", n_qc)
          )
        }
      })
      
      observeEvent(input$submit, {
        
        use_robust_CV <- input$selected_method == "Robust CV (Median & MAD)"
        
        stopApp(list(
          CV_threshold = input$CV_thresh,
          use_robust_CV = use_robust_CV
        ))
      })
      
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  
  # Function to calculate CV (traditional or robust)
  
  calculate_CV <- function(input_data = input_data, use_robust_CV = FALSE) {
    
    batches <- unique(metadata_table$Batch)
    
    CV_list <- lapply(batches, function(b) {
      
      QC_in_batch <- intersect(metadata_table$SampleName[metadata_table$Batch == b],
                               colnames(input_data[, qc_names]))
      
      data_batch <- input_data %>%
        as.data.frame() %>%
        select(all_of(QC_in_batch))
      
      if (ncol(data_batch) >= 2) {
        
        if (use_robust_CV) {
          
          median_batch <- apply(data_batch, 1, median, na.rm = TRUE)
          MAD_batch <- apply(data_batch, 1, mad, na.rm = TRUE, constant = 1)
          CV_batch <- MAD_batch / median_batch
          
        } else {
          
          mean_batch <- rowMeans(data_batch, na.rm = TRUE)
          sd_batch <- apply(data_batch, 1, sd, na.rm = TRUE)
          CV_batch <- sd_batch / mean_batch
          
        }
        
      } else {
        CV_batch <- rep(NA, nrow(input_data))
      }
      return(CV_batch)
    })
    
    CV_matrix <- do.call(cbind, CV_list)
    CV_final <- rowMedians(CV_matrix, na.rm = TRUE)
    names(CV_final) <- rownames(CV_matrix)
    
    return(CV_final)
  }
  
  # Main function logic
  
  normality_info <- normality_test()
  non_normal_prop <- normality_info$non_normal_prop
  
  # Select CV threshold
  
  CV_threshold_list <- get_CV_threshold_gui(normality_info)
  
  if (is.null(CV_threshold_list)) {
    message("CV threshold selection canceled by user.")
    return(NULL)
  }
  
  # Choose between traditional or robust CV
  
  CV_threshold <- CV_threshold_list$CV_threshold
  use_robust_CV <- CV_threshold_list$use_robust_CV
  
  # Calculate CV values
  
  CV_values <- calculate_CV(input_data, use_robust_CV = use_robust_CV)
  
  # Save parameters
  
  write_json(list(CV_threshold = CV_threshold, use_robust_CV = use_robust_CV,
                  normality = normality_info),
             pretty = TRUE, auto_unbox = TRUE, null = "null",
             path = file.path(param_folder, "2_Processing", "07_Permissive_CV", "Permissive_CV_params.json"))
  
  # Save CV values
  
  cv_df <- data.frame(
    var = names(CV_values),
    CV = CV_values
  )
  write.csv(cv_df, file = file.path(data_folder, "2_Processing", "07_Permissive_CV", "Permissive_CV_values.csv"),
            row.names = FALSE)
  
  # Filter data based on CV threshold
  
  filtered_data <- input_data %>%
    filter(rownames(.) %in% names(CV_values[CV_values <= CV_threshold]))
  
  # Save filtered data
  
  write.csv(filtered_data, file = file.path(data_folder, "2_Processing", "07_Permissive_CV", "output_step1_permissive_CV_criteria.csv"),
            row.names = TRUE)
  
  # Return results
  
  list(
    filtered_data = filtered_data,
    cv_values = cv_df,
    cv_threshold = CV_threshold,
    non_normal_prop = non_normal_prop,
    normality_info = normality_info,
    use_robust_CV = use_robust_CV
  )
}


#-------------------------------------------------------------------------------------------------------------
#-------------------------------------------------------------------------------------------------------------
#-------------------------------------------------------------------------------------------------------------
#-------------------------------------------------------------------------------------------------------------


apply_validation_CV_filter <- function(input_data, qc_names, metadata_table, param_folder, data_folder) {
  
  # Normality test function (Shapiro-Wilk)
  
  normality_test <- function() {
    
    if (!nrow(input_data)) stop("No features available for QC CV filtering.")
    shapiro_results <- lapply(seq_len(nrow(input_data %>% select(all_of(qc_names)))),
                              function(i) {
                                x <- na.omit(as.numeric(input_data[i, qc_names]))
                                if (length(x) < 5) return("Fewer than 5 observed values")
                                if (length(x) > 5000) return("More than 5000 observed values")
                                if (any(!is.finite(x))) return("Non-finite values")
                                if (length(unique(x)) < 2) return("Identical values")
                                p_value <- try(shapiro.test(x)$p.value, silent = TRUE)
                                if (inherits(p_value, "try-error") || !is.finite(p_value)) {
                                  return("Shapiro test failed")
                                }
                                p_value
                              })
    
    testable <- vapply(shapiro_results, is.numeric, logical(1))
    valid_pvalues <- unlist(shapiro_results[testable], use.names = FALSE)
    non_normal_prop <- if (length(valid_pvalues)) mean(valid_pvalues <= 0.05) else NULL
    normality_info <- list(
      non_normal_prop = non_normal_prop,
      n_tested = sum(testable),
      n_not_testable = sum(!testable),
      not_testable_reasons = as.list(table(unlist(shapiro_results[!testable])))
    )
    
    write_json(if (is.null(non_normal_prop)) "Not testable" else non_normal_prop,
               pretty = TRUE, auto_unbox = TRUE,
               path = file.path(param_folder, "2_Processing", "10_Strict_CV", "Propor_non_norma_var_strict_CV.json"))
    
    return(normality_info)
  }
  
  # Function to select CV threshold
  
  get_CV_threshold_gui <- function(normality_info) {
    
    # Any unavailable QC test selects robust CV by default; manual choice is retained.
    non_normal_prop <- normality_info$non_normal_prop
    recommend_robust <- normality_info$n_not_testable > 0 || isTRUE(non_normal_prop >= 0.15)
    
    if (recommend_robust) {
      selected_method <- "Robust CV (Median & MAD)"
    }else{
      selected_method <- "Standard CV (Mean-based)"
    }
    
    # Ui creation
    
    ui <- fluidPage(
      titlePanel("Select the validation CV threshold for QC features"),
      sidebarLayout(
        sidebarPanel(
          numericInput("CV_thresh", "Enter the maximum variation allowed :",
                       value = 0.3, step = 0.1),
          
          radioButtons("selected_method", "Choosing a method for calculating the CV : ",
                       choices = c("Standard CV (Mean-based)", "Robust CV (Median & MAD)"),
                       selected = selected_method),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          
          tags$b("Objective :"),
          p("This stringent CV filter aims to retain only highly reproducible compounds by removing features with a coefficient of variation (CV) above a defined threshold (e.g., 30 %) in QC samples. Such high-variability features are more likely to reflect technical noise rather than true biological signal. Applying this filter improves data robustness and reliability for downstream analyses by focusing on stable and well-measured compounds."),
          br(),
          tags$b("Coefficient of Variation"),
          br(),
          tags$ul(
            tags$li(
              tags$b("Standard CV (Mean-based) : "),
              "CV = sd(x) / mean(x). Sensitive to outliers."
            ),
            tags$li(
              tags$b("Robust CV (Median & MAD) : "),
              "CV = MAD(x) / median(x). More robust to extreme values and skewed data."
            )
          ),
          br(),
          h4("Normality-based recommendation :"),
          verbatimTextOutput("normality_msg"),
          uiOutput("qc_warning")
        )
      )
    )
    
    server <- function(input, output, session) {
      
      output$normality_msg <- renderText({
        
        test_summary <- if (normality_info$n_tested > 0) {
          paste0(round(non_normal_prop * 100, 1),
                 " % of testable features reject normality (Shapiro p <= 0.05).\n")
        } else {
          "No feature could be tested for normality.\n"
        }
        paste0(
          test_summary,
          normality_info$n_not_testable, " feature(s) not testable.\n",
          if (normality_info$n_not_testable > 0) "Unavailable tests trigger the robust CV default.\n" else "",
          "➡ Recommendation : ", if (recommend_robust) "Robust CV" else "Standard CV"
        )
      })
      
      output$qc_warning <- renderUI({
        n_qc <- length(qc_names)
        if (n_qc < 5) {
          tags$p(
            style = "color: grey; font-size: 0.9em;",
            icon("info-circle", style = "color: grey; margin-right: 5px;"),
            sprintf("Please note : %d QC pools available. This workflow requires at least 5 observed values for Shapiro; robust CV is selected by default.", n_qc)
          )
        }
      })
      
      observeEvent(input$submit, {
        
        use_robust_CV <- input$selected_method == "Robust CV (Median & MAD)"
        
        stopApp(list(
          CV_threshold = input$CV_thresh,
          use_robust_CV = use_robust_CV
        ))
      })
      
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  
  # Function to calculate CV (traditional or robust)
  
  calculate_CV <- function(input_data = input_data, use_robust_CV = FALSE) {
    
    batches <- unique(metadata_table$Batch)
    
    CV_list <- lapply(batches, function(b) {
      
      QC_in_batch <- intersect(metadata_table$SampleName[metadata_table$Batch == b],
                               colnames(input_data[, qc_names]))
      
      data_batch <- input_data %>%
        as.data.frame() %>%
        select(all_of(QC_in_batch))
      
      if (ncol(data_batch) >= 2) {
        
        if (use_robust_CV) {
          
          median_batch <- apply(data_batch, 1, median, na.rm = TRUE)
          MAD_batch <- apply(data_batch, 1, mad, na.rm = TRUE, constant = 1)
          CV_batch <- MAD_batch / median_batch
          
        } else {
          
          mean_batch <- rowMeans(data_batch, na.rm = TRUE)
          sd_batch <- apply(data_batch, 1, sd, na.rm = TRUE)
          CV_batch <- sd_batch / mean_batch
          
        }
        
      } else {
        CV_batch <- rep(NA, nrow(input_data))
      }
      return(CV_batch)
    })
    
    CV_matrix <- do.call(cbind, CV_list)
    CV_final <- rowMedians(CV_matrix, na.rm = TRUE)
    names(CV_final) <- rownames(CV_matrix)
    
    return(CV_final)
  }
  
  # Main function logic
  
  normality_info <- normality_test()
  non_normal_prop <- normality_info$non_normal_prop
  
  # Select CV threshold
  
  CV_threshold_list <- get_CV_threshold_gui(normality_info)
  
  if (is.null(CV_threshold_list)) {
    message("CV threshold selection canceled by user.")
    return(NULL)
  }
  
  # Choose between traditional or robust CV
  
  CV_threshold <- CV_threshold_list$CV_threshold
  use_robust_CV <- CV_threshold_list$use_robust_CV
  
  # Calculate CV values
  
  CV_values <- calculate_CV(input_data, use_robust_CV = use_robust_CV)
  
  # Save parameters
  
  write_json(list(CV_threshold = CV_threshold, use_robust_CV = use_robust_CV,
                  normality = normality_info),
             pretty = TRUE, auto_unbox = TRUE, null = "null",
             path = file.path(param_folder, "2_Processing", "10_Strict_CV", "Strict_CV_params.json"))
  
  # Save CV values
  
  cv_df <- data.frame(
    var = names(CV_values),
    CV = CV_values
  )
  write.csv(cv_df, file = file.path(data_folder, "2_Processing", "10_Strict_CV", "Strict_CV_values.csv"),
            row.names = FALSE)
  
  # Filter data based on CV threshold
  
  filtered_data <- input_data %>%
    filter(rownames(.) %in% names(CV_values[CV_values <= CV_threshold]))
  
  # Save filtered data
  
  write.csv(filtered_data, file = file.path(data_folder, "2_Processing", "10_Strict_CV", "output_step1_strict_CV_criteria.csv"),
            row.names = TRUE)
  
  # Return results
  
  list(
    filtered_data = filtered_data,
    cv_values = cv_df,
    cv_threshold = CV_threshold,
    non_normal_prop = non_normal_prop,
    normality_info = normality_info,
    use_robust_CV = use_robust_CV
  )
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################


#' Correct intra-batch drift with a Student-t GAM (Vynck et al., 2026).
#'
#' @param input_data Numeric feature-by-sample matrix or data frame. Column names
#'   identify the samples and must match `metadata_table$SampleName`.
#' @param metadata_table Sample metadata. `Batch` defines the separate fits and
#'   `OrderInjection` gives the numeric injection order within each batch.
#' @param qc_names Names of the retained QC samples used to estimate drift.
#' @param param_folder Root folder for the accepted settings and diagnostics JSON.
#' @param data_folder Root folder for the accepted corrected intensities CSV.
#' @param chart_folder Root folder for the accepted before/after QC plot PDF.
#' @param workers Maximum parallel workers requested for feature fitting.
#'   Defaults to 16 and is capped by available cores and feature count.
#' @return Corrected data, drift estimates, QC statistics and fit diagnostics.
#'
#' @details A thin-plate regression spline models the change in log10 intensity
#'   with injection order. REML selects the smoothing penalty and scaled
#'   Student-t errors reduce the influence of unusually large QC residuals.
#'   In Shiny, `k` defaults to 5 and is capped at the usable QC count minus one
#'   for each feature and batch. A Student-t straight line is tried if a spline
#'   is unavailable. The fitted drift is subtracted on the log scale and the
#'   median log intensity of the batch QCs is added before back-transformation.

apply_tgam_drift_correction <- function(input_data, metadata_table, qc_names,
                                        param_folder, data_folder, chart_folder,
                                        workers = 16L) {
  # Prepare injection orders and QC counts for the batches in the data.
  epsilon <- 1e-9
  empty_counts <- c(spline = 0L, linear = 0L, uncorrected = 0L)
  qc_valid <- intersect(colnames(input_data), qc_names)
  cancelled <- list(
    adjusted_data = input_data,
    drift_matrix = matrix(0, nrow(input_data), ncol(input_data)),
    parameters = NULL, rcv_before = NA_real_, rcv_after = NA_real_,
    skipped_batches = character(0), skip_reason = NULL, n_zeroed = 0L,
    fit_counts = empty_counts, fit_log = list()
  )
  if (!length(qc_valid)) {
    message("No QC samples available for tGAM correction.")
    message("tGAM correction cancelled by user.")
    return(cancelled)
  }
  if (!is.numeric(workers) || length(workers) != 1L || !is.finite(workers) ||
      workers < 1L || workers != floor(workers)) {
    stop("workers must be a positive whole number.")
  }
  
  data_lin <- as.matrix(input_data)
  mode(data_lin) <- "numeric"
  inj_all <- setNames(
    metadata_table$OrderInjection[match(colnames(data_lin), metadata_table$SampleName)],
    colnames(data_lin)
  )
  in_data <- metadata_table$SampleName %in% colnames(data_lin) & !is.na(metadata_table$Batch)
  batch_metadata <- unique(metadata_table[in_data, c("SampleName", "Batch"), drop = FALSE])
  batch <- factor(batch_metadata$Batch, levels = unique(as.character(batch_metadata$Batch)))
  batch_samples <- split(batch_metadata$SampleName, batch)
  usable_qc <- batch_metadata$SampleName %in% qc_valid & is.finite(inj_all[batch_metadata$SampleName])
  batch_qcs <- split(batch_metadata$SampleName[usable_qc], batch[usable_qc])
  qc_counts <- lengths(batch_qcs)
  low_qc_batches <- names(qc_counts)[qc_counts < 3L]
  qc_per_batch <- data.frame(
    Batch = names(qc_counts), N_QC = unname(qc_counts),
    Status = dplyr::case_when(
      qc_counts < 3L ~ "ERROR — correction will be skipped for all batches",
      qc_counts < 8L ~ "WARNING — low QC count (8 or more recommended)",
      TRUE ~ "OK"
    )
  )
  
  # Fit one feature on QC samples. Use a Student-t line if the spline fails.
  # The worker receives only data and settings, so it can run in a separate R process.
  fit_feature <- function(x_log, inj_order, qc_batch, k, epsilon) {
    qc_ok <- qc_batch[is.finite(x_log[qc_batch])]
    if (length(qc_ok) < 3L) return(NULL)
    qc_data <- data.frame(y = x_log[qc_ok], inj = inj_order[qc_ok])
    n_unique <- length(unique(qc_data$inj))
    if (n_unique < 2L) return(NULL)
    
    k_eff <- min(k, length(qc_ok) - 1L)
    formulas <- list(linear = y ~ inj)
    if (k_eff >= 3L && k_eff <= n_unique) {
      s <- mgcv::s
      formulas <- c(list(spline = y ~ s(inj, bs = "tp", k = k_eff)), formulas)
    }
    drift_log <- NULL
    for (model in names(formulas)) {
      prediction <- tryCatch({
        fit <- mgcv::gam(formulas[[model]], data = qc_data, family = mgcv::scat(), method = "REML")
        convergence <- fit$outer.info$conv
        if (isTRUE(fit$converged) && (is.null(convergence) || convergence == "full convergence")) {
          stats::predict(fit, newdata = data.frame(inj = inj_order), type = "response")
        }
      }, warning = identity, error = identity)
      if (is.numeric(prediction) && all(is.finite(prediction))) {
        drift_log <- prediction
        break
      }
    }
    if (is.null(drift_log)) return(NULL)
    
    # Anchor the corrected signal to the batch QC median and return to linear units.
    adjusted <- pmax(10^(x_log - drift_log + stats::median(qc_data$y)) - epsilon, 0)
    drift <- pmax(10^drift_log - epsilon, 0)
    if (any(is.infinite(adjusted)) || any(!is.finite(drift))) return(NULL)
    list(adjusted = adjusted, drift = drift, n_zeroed = sum(adjusted == 0, na.rm = TRUE),
         model = model, k_eff = if (model == "spline") k_eff else NA_integer_)
  }
  environment(fit_feature) <- asNamespace("base")
  
  # Summarize QC intensities for the initial decision.
  qc_orders <- inj_all[qc_valid]
  sum_before <- colSums(data_lin[, qc_valid, drop = FALSE], na.rm = TRUE)
  qc_overview <- data.frame(Injection = qc_orders, LogSum = log10(sum_before + epsilon))
  qc_overview <- qc_overview[is.finite(qc_overview$Injection) & is.finite(qc_overview$LogSum), , drop = FALSE]
  lm_equation <- "No QC intensities with a usable injection order."
  if (nrow(qc_overview)) {
    coefficients <- coef(lm(LogSum ~ Injection, data = qc_overview))
    lm_equation <- sprintf("Linear regression : y = %.4f x + %.4f", coefficients[2], coefficients[1])
  }
  total_rcv_before <- mad(sum_before, constant = 1, na.rm = TRUE) / median(sum_before, na.rm = TRUE)
  
  method_tab <- tabPanel(
    "Method & reference",
    htmltools::singleton(tags$head(tags$style(HTML("
      .tgam-method { max-width: 860px; padding: 18px 0; }
      .tgam-method-grid {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 12px;
      }
      .tgam-method-card {
        padding: 14px 16px;
        border: 1px solid #dce5ed;
        border-radius: 8px;
        background: #f7fafc;
      }
      .tgam-method-card h4 { margin: 0 0 8px; color: #233e55; font-size: 15px; font-weight: 600; }
      .tgam-method-card p { margin: 0; color: #34495a; line-height: 1.55; }
      .tgam-method-reference {
        display: inline-block;
        margin: 14px 0 0;
        padding: 8px 12px;
        border: 1px solid #dce5ed;
        border-radius: 6px;
      }
      @media (max-width: 767px) {
        .tgam-method-grid { grid-template-columns: 1fr; }
      }
    ")))),
    tags$div(
      class = "tgam-method",
      tags$div(
        class = "tgam-method-grid",
        tags$section(
          class = "tgam-method-card",
          h4("Spline for the drift curve"),
          p("Signal drift can change direction or speed during a run.",
            "A thin-plate spline follows gradual changes, and REML selects how smooth the curve should be.")
        ),
        tags$section(
          class = "tgam-method-card",
          h4("Student-t errors for unusual QC measurements"),
          p("The Student-t distribution allows occasional large residuals.",
            "An unusual QC measurement then has less influence on the drift curve.")
        ),
        tags$section(
          class = "tgam-method-card",
          h4("Basis dimension k and linear fallback"),
          p("For each feature and batch, k is capped at the usable QC count minus one.",
            "For example, with five usable QCs, k is at most 4.",
            "If a spline is unavailable, the code tries a straight line with Student-t errors.")
        ),
        tags$section(
          class = "tgam-method-card",
          h4("Applying the correction"),
          p("Only QC samples estimate the curve. The correction applies to all samples in the batch.",
            "On the log10 scale, it subtracts the fitted drift and adds the batch QC median.",
            "Intensities are then returned to their original units.")
        )
      ),
      p(class = "tgam-method-reference",
        tags$a("Vynck et al. (2026)", href = "https://pmc.ncbi.nlm.nih.gov/articles/PMC13295091/",
               target = "_blank", rel = "noopener noreferrer"))
    )
  )
  
  # Show QC overview and correction validation as two steps of the same Shiny app.
  ui <- fluidPage(
    conditionalPanel(
      "!input.confirm_tgam",
      titlePanel("QC Overview — tGAM Decision"),
      sidebarLayout(
        sidebarPanel(
          checkboxInput("enable_tgam", "Do you want to apply tGAM correction ?", value = TRUE),
          actionButton("confirm_tgam", "Confirm", class = "btn-success"),
          hr(), h4("rCV (sum of QC intensities):"), textOutput("rcv_text"), br(),
          helpText("The slope shows the direction of the trend with injection order.",
                   "The rCV summarizes the spread across QC injections."),
          hr(), h4("QC samples per batch:"), tableOutput("qc_batch_table"),
          helpText(
            tags$p(tags$span("\u26a0", style = "color:#ffc107;"),
                   " < 8 QC per batch : non-linear correction may be unreliable ",
                   tags$em("(Broadhurst et al. 2018, Metabolomics)"), "."),
            tags$p(tags$span("\u2716", style = "color:#dc3545;"),
                   " If a batch has fewer than 3 QC samples with valid injection order, correction is skipped for all batches.")
          )
        ),
        mainPanel(
          tabsetPanel(
            tabPanel("QC overview", br(), plotOutput("qc_overview", height = "400px"),
                     verbatimTextOutput("lm_formula")),
            method_tab
          )
        )
      )
    ),
    conditionalPanel(
      "input.confirm_tgam > 0 && input.enable_tgam",
      titlePanel("tGAM Correction Validation"),
      sidebarLayout(
        sidebarPanel(
          h4("tGAM parameters"),
          numericInput("k", "Basis dimension (k)", value = 5L, min = 3L, step = 1L),
          helpText("Default 5. Lower k limits how much the curve can bend. The number of usable QCs also caps k."),
          br(), actionButton("run_tgam", "Run / Recalculate", class = "btn-primary"), hr(),
          actionButton("random_feature", "Random feature"), br(), br(),
          uiOutput("batch_warnings"), textOutput("fit_summary"), hr(),
          h4("Median rCV per feature"), tableOutput("rcv_table"), hr(),
          p(strong("Are the corrections acceptable ?")),
          actionButton("accept", "Accept", class = "btn-success"),
          actionButton("reject", "Modify parameters and recalculate", class = "btn-warning")
        ),
        mainPanel(
          tabsetPanel(
            tabPanel("Results", br(), plotOutput("feature_plot", height = "450px"), br(),
                     plotOutput("qc_global_plot", height = "400px")),
            method_tab
          )
        )
      )
    )
  )
  
  server <- function(input, output, session) {
    # Initial QC overview and user decision.
    output$qc_overview <- renderPlot({
      ggplot(qc_overview, aes(Injection, LogSum)) +
        geom_point(color = "salmon", size = 3) +
        geom_smooth(method = "lm", se = FALSE, color = "firebrick") +
        labs(title = "QC samples — before correction", x = "Injection order",
             y = "log10(Sum of intensities)") +
        coord_cartesian(ylim = if (nrow(qc_overview)) range(qc_overview$LogSum) + c(-1, 1)) +
        theme_minimal() + theme(plot.title = element_text(hjust = 0.5))
    })
    output$lm_formula <- renderPrint({ cat(lm_equation) })
    output$rcv_text <- renderText({ sprintf("%.2f %%", total_rcv_before * 100) })
    output$qc_batch_table <- renderTable(qc_per_batch, striped = TRUE, hover = TRUE, digits = 0)
    observeEvent(input$confirm_tgam, {
      if (!isTRUE(input$enable_tgam)) stopApp(NULL)
    })
    
    # Recalculate on demand. Check all batches before fitting any feature.
    tgam_result <- eventReactive(input$run_tgam, {
      k <- input$k
      req(isTRUE(input$enable_tgam), input$confirm_tgam > 0L, length(k) == 1L,
          is.finite(k), k >= 3L, k == floor(k))
      adjusted <- data_lin
      drift <- matrix(NA_real_, nrow(data_lin), ncol(data_lin), dimnames = dimnames(data_lin))
      n_zeroed <- 0L
      fit_counts <- empty_counts
      fit_log <- list()
      n_workers <- 0L
      skipped_batches <- low_qc_batches
      skip_reason <- NULL
      
      if (length(skipped_batches)) {
        skip_reason <- "insufficient_qc"
      } else if (length(batch_samples) && nrow(data_lin)) {
        # Run feature fits in parallel and restore the caller's future plan on exit.
        n_workers <- min(workers, parallelly::availableCores(), nrow(data_lin))
        data_log <- log10(data_lin + epsilon)
        previous_plan <- if (n_workers > 1L) future::plan("list")
        apply_features <- if (n_workers > 1L) future.apply::future_lapply else lapply
        withProgress(message = "Calculating tGAM...", value = 0, {
          tryCatch({
            if (n_workers > 1L) future::plan(future.callr::callr, workers = n_workers)
            for (batch_id in names(batch_samples)) {
              samples <- batch_samples[[batch_id]]
              incProgress(1 / length(batch_samples),
                          detail = sprintf("Batch %s (%d workers)", batch_id, n_workers))
              batch_fits <- apply_features(
                asplit(data_log[, samples, drop = FALSE], 1L), fit_feature,
                inj_order = inj_all[samples], qc_batch = batch_qcs[[batch_id]],
                k = k, epsilon = epsilon
              )
              if (all(vapply(batch_fits, is.null, logical(1)))) {
                skipped_batches <- batch_id
                skip_reason <- "no_feature_fits"
                break
              }
              for (f in seq_along(batch_fits)) {
                fit <- batch_fits[[f]]
                if (is.null(fit)) {
                  fit_counts[["uncorrected"]] <- fit_counts[["uncorrected"]] + 1L
                  next
                }
                adjusted[f, samples] <- fit$adjusted
                drift[f, samples] <- fit$drift
                n_zeroed <- n_zeroed + fit$n_zeroed
                fit_counts[[fit$model]] <- fit_counts[[fit$model]] + 1L
                feature_id <- if (is.null(rownames(data_lin))) f else rownames(data_lin)[f]
                fit_log[[paste(feature_id, batch_id, sep = "|")]] <- list(model = fit$model, k_eff = fit$k_eff)
              }
            }
          }, finally = if (!is.null(previous_plan)) future::plan(previous_plan))
        })
      }
      
      # Roll back every batch if one batch could not be corrected.
      if (length(skipped_batches)) {
        adjusted <- data_lin
        drift[,] <- NA_real_
        n_zeroed <- 0L
        fit_counts <- empty_counts
        fit_log <- list()
        message(sprintf("[tGAM] Correction skipped for all batches (%s): %s.",
                        skip_reason, paste(skipped_batches, collapse = ", ")))
      } else if (n_zeroed > 0L) {
        message(sprintf("[tGAM] %d value(s) forced to 0 after back-conversion.", n_zeroed))
      }
      
      # Compare the median feature-level QC rCV before and after correction.
      rcv <- c(before = NA_real_, after = NA_real_)
      qc_data <- list(before = data_lin[, qc_valid, drop = FALSE],
                      after = adjusted[, qc_valid, drop = FALSE])
      for (step in names(qc_data)) {
        med <- matrixStats::rowMedians(qc_data[[step]], na.rm = TRUE)
        mad <- matrixStats::rowMads(qc_data[[step]], constant = 1, na.rm = TRUE)
        med[which(med == 0)] <- NA_real_
        rcv[[step]] <- median(mad / med, na.rm = TRUE)
      }
      list(
        adjusted_data = as.data.frame(adjusted), drift_matrix = as.data.frame(drift),
        parameters = list(model = "tGAM", k = k, epsilon = epsilon, workers = n_workers),
        rcv_before = rcv[["before"]], rcv_after = rcv[["after"]],
        skipped_batches = as.character(skipped_batches), skip_reason = skip_reason,
        n_zeroed = n_zeroed, fit_counts = fit_counts, fit_log = fit_log
      )
    })
    
    # QC comparison plot, also used for the PDF export.
    qc_plot <- reactive({
      result <- tgam_result()
      sum_after <- colSums(result$adjusted_data[, qc_valid, drop = FALSE], na.rm = TRUE)
      df <- data.frame(Injection = qc_orders, Before = log10(sum_before + epsilon),
                       After = log10(sum_after + epsilon)) %>%
        pivot_longer(cols = c(Before, After), names_to = "Step", values_to = "LogSum")
      df <- df[is.finite(df$Injection) & is.finite(df$LogSum), , drop = FALSE]
      title <- "QC — Sum of intensities before / after tGAM"
      if (!nrow(df)) {
        return(ggplot() + labs(title = title, subtitle = "No QC intensities with a usable injection order.") +
                 theme_minimal())
      }
      before <- coef(lm(LogSum ~ Injection, data = df, subset = Step == "Before"))
      after <- coef(lm(LogSum ~ Injection, data = df, subset = Step == "After"))
      total_rcv_after <- mad(sum_after, constant = 1, na.rm = TRUE) / median(sum_after, na.rm = TRUE)
      annotation <- sprintf("Before: y = %.1ex + %.2f\nAfter:  y = %.1ex + %.2f\nrCV before: %.2f %%\nrCV after:  %.2f %%",
                            before[2], before[1], after[2], after[1],
                            total_rcv_before * 100, total_rcv_after * 100)
      ggplot(df, aes(Injection, LogSum, color = Step)) +
        geom_point(size = 3) + geom_smooth(method = "lm", se = FALSE) +
        scale_color_manual(values = c(Before = "salmon", After = "green3")) +
        annotate("text", x = max(df$Injection) * 0.75, y = max(df$LogSum),
                 label = annotation, hjust = 0, vjust = 1, size = 3.5, color = "grey30") +
        labs(title = title, x = "Injection order", y = "log10(Sum of intensities)", color = NULL) +
        theme_minimal() + theme(plot.title = element_text(hjust = 0.5), legend.position = "bottom")
    })
    output$qc_global_plot <- renderPlot(qc_plot())
    
    # Plot the selected feature before and after correction, with the fitted drift.
    selected_feature <- reactiveVal(if (nrow(data_lin)) sample.int(nrow(data_lin), 1L))
    observeEvent(input$random_feature, {
      if (nrow(data_lin)) selected_feature(sample.int(nrow(data_lin), 1L))
    })
    output$feature_plot <- renderPlot({
      result <- tgam_result()
      f <- selected_feature()
      req(f)
      colors <- c("Bio - before" = "salmon", "Bio - after" = "skyblue", "QC - before" = "brown",
                  "QC - after" = "green3", "Estimated drift" = "black")
      shapes <- setNames(c(21, 21, 24, 24, NA), names(colors))
      df <- data.frame(
        Sample = colnames(data_lin), Before = as.numeric(data_lin[f, ]),
        After = as.numeric(result$adjusted_data[f, ]), Drift = as.numeric(result$drift_matrix[f, ]),
        Injection = inj_all
      )
      df_drift <- df[order(df$Injection), , drop = FALSE]
      df <- df %>%
        mutate(Type = ifelse(Sample %in% qc_valid, "QC", "Bio")) %>%
        pivot_longer(cols = c(Before, After), names_to = "Condition", values_to = "Intensity") %>%
        mutate(Group = paste(Type, "-", tolower(Condition)))
      ggplot(df, aes(Injection, log10(Intensity + epsilon), color = Group, shape = Group)) +
        geom_point(aes(fill = after_scale(color)), size = 3, alpha = 0.8) +
        geom_line(data = df_drift, aes(Injection, log10(Drift + epsilon), color = "Estimated drift"),
                  inherit.aes = FALSE, linewidth = 1, na.rm = TRUE) +
        scale_color_manual(values = colors, breaks = names(colors)) +
        scale_shape_manual(values = shapes, breaks = names(colors)) +
        labs(title = paste("Feature :", rownames(input_data)[f]), x = "Injection order",
             y = "log10(Intensity)", color = NULL, shape = NULL) +
        theme_minimal() + theme(plot.title = element_text(hjust = 0.5), legend.position = "bottom") +
        guides(color = guide_legend(override.aes = list(shape = unname(shapes))), shape = "none")
    })
    
    # Display fit diagnostics and wait for acceptance before exporting.
    output$rcv_table <- renderTable({
      result <- tgam_result()
      data.frame(Step = c("Before", "After"),
                 Median_rCV = sprintf("%.1f %%", c(result$rcv_before, result$rcv_after) * 100))
    }, striped = TRUE, hover = TRUE)
    output$fit_summary <- renderText({
      result <- tgam_result()
      if (length(result$skipped_batches)) return(NULL)
      counts <- result$fit_counts
      sprintf("Feature-batch fits — spline %d, linear %d, uncorrected %d (%d workers)",
              counts[["spline"]], counts[["linear"]], counts[["uncorrected"]], result$parameters$workers)
    })
    output$batch_warnings <- renderUI({
      result <- tgam_result()
      if (!length(result$skipped_batches)) return(NULL)
      reason <- if (identical(result$skip_reason, "insufficient_qc")) {
        "Fewer than 3 QC samples with valid injection order."
      } else {
        "No feature could be corrected in the affected batch."
      }
      div(
        style = "background:#fff3cd;border-left:4px solid #ffc107;padding:8px;border-radius:4px;",
        icon("triangle-exclamation"), strong(" tGAM correction skipped for all batches."),
        p(reason), tags$ul(lapply(result$skipped_batches, tags$li))
      )
    })
    observeEvent(input$accept, {
      stopApp(list(result = tgam_result(), qc_plot = qc_plot()))
    })
    observeEvent(input$reject, {
      showNotification("Adjust the parameters and check the plots until you are satisfied.",
                       type = "warning", duration = 4)
    })
  }
  
  # Export the accepted results and return them to the main script.
  validation <- runApp(shinyApp(ui, server), launch.browser = TRUE)
  if (is.null(validation)) {
    message("tGAM correction cancelled by user.")
    return(cancelled)
  }
  
  result <- validation$result
  stage <- file.path("2_Processing", "08_Intra_Batch_Drift_Correction")
  write_json(
    list(
      parameters = result$parameters,
      median_rCV_before_per_feature = result$rcv_before,
      median_rCV_after_per_feature = result$rcv_after,
      skipped_batches_less_than_3_QC = if (identical(result$skip_reason, "insufficient_qc")) {
        result$skipped_batches
      } else {
        character(0)
      },
      skipped_batches = result$skipped_batches,
      skip_reason = result$skip_reason,
      n_values_forced_to_zero = result$n_zeroed,
      feature_fit_counts = as.list(result$fit_counts)
    ),
    path = file.path(param_folder, stage, "tGAM_param.json"), pretty = TRUE, auto_unbox = TRUE
  )
  write.csv(result$adjusted_data, file.path(data_folder, stage, "output_step1_adjusted_tgam.csv"),
            row.names = TRUE)
  ggsave(file.path(chart_folder, stage, "tGAM_compar_plot_QC.pdf"), plot = validation$qc_plot,
         width = 20, height = 10, bg = "white")
  result
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#----------------------------------       Normalization Methods Functions



#' Probabilistic Quotient Normalization (PQN)
#'
#' @param input_data Matrix or dataframe : Features * Samples
#' @param qc_names Vector of QC sample names
#' @return Normalized data matrix
#' 

normalize_pqn <- function(input_data, qc_names) {
  
  qc_names <- intersect(qc_names, colnames(input_data))
  if(length(qc_names) == 0) stop("PQN requires QC samples present in the input matrix.")
  
  # Create reference spectrum from retained QCs only (one median per feature)
  
  ref_spectra <- apply(input_data[, qc_names, drop = FALSE],
                       1,
                       median,
                       na.rm = TRUE)
  
  # Calculate normalization factors
  
  coeff_matrix <- sweep(input_data,
                        1,
                        ref_spectra,
                        FUN = "/")
  
  pqn_factors <- apply(coeff_matrix,
                       2,
                       median,
                       na.rm = TRUE)
  
  # Apply normalization
  
  normalized_data <- sweep(input_data,
                           2,
                           pqn_factors,
                           FUN = "/")
  
  return(normalized_data)
}



#------------------------------------------------------------------------------------------------------------



#' Bridge Normalization (batch-specific)
#'
#' @param input_data Matrix or dataframe : Features * Samples
#' @param metadata_table Dataframe with sample metadata (must contain 'Batch' column)
#' @param qc_names Vector of QC sample names
#' @return Normalized data matrix
#' 


normalize_bridge <- function(input_data, metadata_table, qc_names) {
  
  qc_names <- intersect(qc_names, colnames(input_data))
  
  # Check all represented batches before normalizing any batch
  
  batches <- unique(metadata_table$Batch[
    metadata_table$SampleName %in% colnames(input_data)
  ])
  insufficient_qc <- character(0)
  
  for(b in batches) {
    samples_in_batch <- intersect(
      metadata_table$SampleName[metadata_table$Batch == b],
      colnames(input_data)
    )
    n_qc_batch <- length(intersect(samples_in_batch, qc_names))
    
    if(n_qc_batch < 3) {
      insufficient_qc <- c(insufficient_qc, paste0(b, " (", n_qc_batch, " QC)"))
    }
  }
  
  if(length(insufficient_qc) > 0) {
    stop("BRDG requires at least 3 QC present in the input matrix per batch. Insufficient QC: ",
         paste(insufficient_qc, collapse = ", "), ". Normalization stopped.")
  }
  
  # Shared reference: median intensity of each feature across retained QCs
  
  qc_reference <- intersect(qc_names, metadata_table$SampleName[
    metadata_table$Batch %in% batches
  ])
  med_qc_global <- apply(input_data[, qc_reference, drop = FALSE],
                         1, median, na.rm = TRUE)
  
  normalized_data <- input_data
  
  # Loop through batches
  
  for(b in batches) {
    
    samples_in_batch <- intersect(
      metadata_table$SampleName[metadata_table$Batch == b],
      colnames(input_data)
    )
    
    qc_batch <- intersect(samples_in_batch, qc_names)
    
    if(length(qc_batch) >= 3) {
      med_qc_batch <- apply(input_data[, qc_batch, drop = FALSE],
                            1,
                            median,
                            na.rm = TRUE)
      
      normalized_data[, samples_in_batch] <- sweep(
        input_data[, samples_in_batch, drop = FALSE],
        1,
        med_qc_batch / med_qc_global,
        FUN = "/"
      )
    }
  }
  
  return(normalized_data)
}



#----------------------------------       Main Function


#' Main normalization function
#'
#' @param input_data Matrix or dataframe : Features * Samples
#' @param metadata_table Dataframe with sample metadata
#' @param qc_names Vector of QC sample names
#' @param param_folder Folder path to save parameters
#' @param data_folder Folder path to save results
#' @param chart_folder Folder path to save charts
#' @return List containing normalized data and plots
#' 

perform_normalization <- function(input_data, metadata_table, qc_names,
                                  param_folder, data_folder, chart_folder) {
  
  n_batches <- length(unique(metadata_table$Batch[
    metadata_table$SampleName %in% colnames(input_data)
  ]))
  
  # Method Selection
  
  select_normalization_method <- function() {
    
    ui <- fluidPage(
      titlePanel("Select Normalization Method"),
      sidebarLayout(
        sidebarPanel(
          radioButtons(
            "method",
            "Normalization Method :",
            choices = if(n_batches > 1) {
              c("PQN (Probabilistic Quotient Normalization)",
                "BRDG (Bridge Normalization)")
            } else {
              "PQN (Probabilistic Quotient Normalization)"
            },
            selected = if(length(unique(metadata_table$Batch)) > 1) {
              "BRDG (Bridge Normalization)"
            }else {
              "PQN (Probabilistic Quotient Normalization)"
            }
          ),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4("Method Recommendation"),
          verbatimTextOutput("recommendation"),
          hr(),
          h4("PQN — one dilution factor per sample"),
          p("A reference profile is built from the median intensity of each feature across the retained QC samples. ",
            "For each sample, the median of its feature-to-reference ratios estimates a single dilution factor. ",
            "All intensities in that sample are divided by this factor, preserving their relative proportions; ",
            "this assumes that most features do not undergo a coordinated biological change."),
          p(tags$code("Corrected intensity = intensity / median(feature-to-QC ratios)")),
          h4("BRDG — one correction factor per feature and batch"),
          p("For each feature, the QC median within each batch is compared with its median across all retained QCs. ",
            "Every sample in that batch, including QCs, is multiplied by the global-to-batch QC median ratio. ",
            "This aligns batch QC medians to a shared reference while retaining an intensity scale. ",
            "At least three retained QCs per batch are required by this workflow, and the same QC pool should be used across batches."),
          p(tags$code("Corrected intensity = intensity / batch QC median × global QC median")),
          div(
            style = "
    display:flex;
    align-items:flex-start;
    gap:10px;
    background:#fffaf0;
    border:1px solid #f3dfb3;
    border-radius:8px;
    padding:12px 14px;
    margin-top:15px;
    color:#66583a;
    font-size:0.9em;
    line-height:1.5;
  ",
            
            icon("triangle-exclamation",
                 style = "color:#d4a72c; margin-top:2px; font-size:15px;"),
            
            div(
              strong("Interpretation",
                     style = "color:#6b5a2a;"),
              br(),
              "PQN may remove genuine global biological changes if they are interpreted as dilution. ",
              "BRDG corrects differences between batches, but does not estimate a separate dilution factor for each sample. ",
              "Within-batch injection-order drift is handled by the preceding tGAM step, when enabled."
            )
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      
      output$recommendation <- renderText({
        if(length(unique(metadata_table$Batch)) > 1) {
          "Multi-batch → BRDG required in this workflow"
        } else {
          "Single batch → PQN recommended"
        }
      })
      
      observeEvent(input$submit, {
        
        if(length(unique(metadata_table$Batch)) > 1 &&
           input$method != "BRDG (Bridge Normalization)") {
          showNotification("Multi-batch required Bridge Normalization.", type = "error")
          return() 
        }
        stopApp(input$method)
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  #----------------------------------------------------------------------------------------
  
  # rCV metrics function  
  
  compute_rCV <- function(data, qc_names) {
    qc_names <- intersect(colnames(data), qc_names)
    
    rCV <- function(x) {
      mad(x, constant = 1, na.rm = TRUE) / median(x, na.rm = TRUE)
    }
    
    apply(data[, qc_names, drop = FALSE], 1, rCV)
  }
  
  #----------------------------------------------------------------------------------------
  
  # Plot functions 
  
  plot_boxplot <- function(before, after, qc_names) {
    
    df <- data.frame(
      Sample = colnames(before),
      Before = colSums(before, na.rm = TRUE),
      After = colSums(after, na.rm = TRUE)
    ) %>%
      tidyr::pivot_longer(cols = c("Before", "After"),
                          names_to = "Condition",
                          values_to = "Sum") %>%
      dplyr::mutate(
        Condition = factor(Condition, levels = c("Before", "After")),
        Type = ifelse(Sample %in% qc_names, "QC", "Bio")
      )
    
    
    ggplot(df, aes(x = Type, y = log10(Sum), fill = Condition)) +
      
      geom_boxplot(
        position = position_dodge(width = 0.75), # Boxplot
        alpha = 0.4,              
        outlier.shape = NA
      ) +
      
      geom_jitter(                               # Points
        aes(color = Condition),
        position = position_jitterdodge(
          jitter.width = 0.15,
          dodge.width = 0.75
        ),
        size = 2,
        alpha = 0.8               
      ) +
      
      scale_fill_manual(values = c(
        "Before" = "salmon",
        "After"  = "green3"
      )) +
      
      scale_color_manual(values = c(
        "Before" = "red3",        
        "After"  = "darkgreen"
      )) +
      
      theme_minimal() +
      
      labs(
        y = "log10(Sum of intensities)",
        x = "",
      )
  }
  
  ###########
  
  plot_rCV <- function(before, after, qc_names, threshold = 0.3) {
    
    rcv_before <- compute_rCV(before, qc_names)
    rcv_after  <- compute_rCV(after, qc_names)
    
    df <- data.frame(
      Before = rcv_before,
      After = rcv_after
    )
    
    # Define quadrants
    
    df$quadrant <- with(df, ifelse(
      After < Before & After < threshold, "Improved & Acceptable",
      ifelse(After < Before & After >= threshold, "Improved & High CV",
             ifelse(After >= Before & After < threshold, "Degraded & Acceptable",
                    "Degraded & High CV"
             )
      )
    ))
    
    # Percentages
    
    quad_pct <- round(prop.table(table(df$quadrant)) * 100, 1)
    
    ggplot(df, aes(x = Before, y = After, color = quadrant)) +
      
      geom_point(alpha = 0.9) +
      
      # Diagonal
      
      geom_abline(slope = 1, intercept = 0, linetype = "dashed") +
      
      # QC thresholds
      
      geom_hline(yintercept = threshold, linetype = "dotted") +
      geom_vline(xintercept = threshold, linetype = "dotted") +
      
      scale_color_manual(values = c(
        "Improved & Acceptable" = "#2ECC71",
        "Improved & High CV" = "#F39C12",
        "Degraded & Acceptable" = "#3498DB",
        "Degraded & High CV" = "#E74C3C"
      )) +
      
      theme_minimal() +
      theme(plot.title = element_text(face = "bold", size = 14, hjust = 0.5)) +
      labs(
        title = paste0(paste(names(quad_pct), quad_pct, " %", collapse = " /// "), " \nQuadrant Treshold = ", threshold),
        x = "rCV Before",
        y = "rCV After",
        color = "Category"
      )
  }
  
  ############
  
  plot_rCV_hist <- function(before, after, qc_names) {
    
    rcv_before <- compute_rCV(before, qc_names)
    rcv_after  <- compute_rCV(after, qc_names)
    
    df <- data.frame(
      Before = rcv_before,
      After = rcv_after
    )
    
    # Long format
    
    df_long <- df %>% 
      pivot_longer(cols = c("Before", "After"),
                   names_to = "Condition",
                   values_to = "rCV") %>%
      mutate(Condition = factor(Condition, levels = c("Before", "After")))
    
    # Plot
    
    ggplot(df_long, aes(x = rCV, fill = Condition)) +
      geom_histogram(position = "identity", alpha = 0.5, bins = 30, color = "black") +
      scale_fill_manual(values = c("Before" = "salmon", "After" = "green3")) +
      theme_minimal(base_size = 14) +
      labs(
        x = "rCV",
        y = "Number of Features"
      ) +
      theme(
        legend.title = element_blank(),
        legend.position = "top"
      )
  }
  
  ############
  
  plot_qc_drift_global <- function(before, after, metadata, qc_names) {
    
    epsilon <- 1e-9
    
    inj <- metadata$OrderInjection[
      match(colnames(before), metadata$SampleName)
    ]
    names(inj) <- colnames(before)
    
    
    # Data
    
    
    df <- data.frame(
      Sample = colnames(before),
      Injection = inj,
      Before = log10(colSums(before, na.rm = TRUE) + epsilon),
      After  = log10(colSums(after, na.rm = TRUE) + epsilon)
    ) %>%
      tidyr::pivot_longer(cols = c("Before", "After"),
                          names_to = "Condition",
                          values_to = "Value") %>%
      dplyr::mutate(
        Condition = factor(Condition, levels = c("Before", "After")),
        Type = ifelse(Sample %in% qc_names, "QC", "Bio"),
        Group = paste(Type, Condition)
      )
    
    
    # Stats QC only
    
    
    df_qc <- df[df$Type == "QC", ]
    
    df_before_qc <- df_qc[df_qc$Condition == "Before", ]
    df_after_qc  <- df_qc[df_qc$Condition == "After", ]
    
    lm_before <- lm(Value ~ Injection, data = df_before_qc)
    lm_after  <- lm(Value ~ Injection, data = df_after_qc)
    
    eq_before <- paste0(
      "Before: y = ",
      formatC(coef(lm_before)[2], format = "e", digits = 1), " x + ",
      round(coef(lm_before)[1], 2)
    )
    
    eq_after <- paste0(
      "After: y = ",
      formatC(coef(lm_after)[2], format = "e", digits = 1), " x + ",
      round(coef(lm_after)[1], 2)
    )
    
    rCV_before <- 100 * mad(df_before_qc$Value, constant = 1, na.rm = TRUE) /
      median(df_before_qc$Value, na.rm = TRUE)
    
    rCV_after <- 100 * mad(df_after_qc$Value, constant = 1, na.rm = TRUE) /
      median(df_after_qc$Value, na.rm = TRUE)
    
    annotation_text <- paste0(
      eq_before, "\n",
      eq_after, "\n",
      "rCV QC Before (Sum of intensity) : ", round(rCV_before, 3), "%\n",
      "rCV QC After (Sum of intensity) : ", round(rCV_after, 3), "%"
    )
    
    # Color Palette
    
    color_map <- c(
      "QC Before" = "orange2",
      "QC After"  = "skyblue",
      "Bio Before" = "salmon",
      "Bio After"  = "green3"
    )
    
    # Plot
    
    ggplot(df, aes(x = Injection, y = Value)) +
      
      # BIO samples 
      
      geom_point(data = df[df$Type == "Bio", ],
                 aes(color = Group),
                 alpha = 0.4, size = 2) +
      
      # QC samples 
      
      geom_point(data = df[df$Type == "QC", ],
                 aes(color = Group),
                 size = 2.5) +
      
      # QC only
      
      geom_smooth(data = df_qc,
                  aes(color = Group),
                  method = "lm", se = FALSE, linewidth = 1.2) +
      
      scale_color_manual(values = color_map) +
      
      annotate(
        "text",
        x = max(df$Injection) * 0.4,
        y = max(df$Value),
        label = annotation_text,
        hjust = 0,
        vjust = 1,
        size = 4
      ) +
      
      theme_minimal() +
      labs(
        x = "Injection order",
        y = "log10(sum intensity)"
      )
  }
  
  
  #----------------------------------------------------------------------------------------
  
  # Main code  
  
  method <- select_normalization_method()
  
  if(is.null(method)) {
    message("Normalization canceled")
    return(NULL)
  }
  
  # Apply normalization
  
  normalized_data <- tryCatch({
    switch(method,
           "PQN (Probabilistic Quotient Normalization)" = normalize_pqn(input_data, qc_names),
           "BRDG (Bridge Normalization)" = normalize_bridge(input_data, metadata_table, qc_names))
  }, error = function(e) {
    if(method == "BRDG (Bridge Normalization)") stop(e)
    message("Error: ", e$message)
    return(NULL)
  })
  
  if(is.null(normalized_data)) return(NULL)
  
  #----------------------------------------------------------------------------------------
  
  # Chart Creation  
  
  plots <- list()
  
  plots$boxplot <- plot_boxplot(input_data, normalized_data, qc_names)
  plots$rCV     <- plot_rCV(input_data, normalized_data, qc_names)
  plots$rCV_hist <- plot_rCV_hist(input_data, normalized_data, qc_names)
  
  if(method == "BRDG (Bridge Normalization)" || method == "PQN (Probabilistic Quotient Normalization)") {
    plots$qc_drift <- plot_qc_drift_global(input_data, normalized_data,
                                           metadata_table, qc_names)
  }
  
  # User Visualisation
  
  show_plots <- function(plots) {
    
    ui <- fluidPage(
      
      titlePanel("Normalization Quality Control Visualization"),
      
      sidebarLayout(
        sidebarPanel(
          actionButton("submit", "Continue", class = "btn-success")
        ),
        
        mainPanel(
          tabsetPanel(
            
            tabPanel("Box plot : Group Dispersion",
                     plotOutput("box", height = "80vh")),
            
            tabPanel("rCV Improvement (QC features)",
                     plotOutput("rcv", height = "80vh"),
                     p(
                       icon("circle-info"),
                       "The rCV (robust Coefficient of Variation) measures the analytical
            reproducibility of each feature across QC samples — the lower, the more
            stable the measurement. Each dot represents one feature ; points below
            the diagonal have an improved rCV after normalisation. The dotted line
            (threshold = 0.30) is the standard acceptability criterion : a good
            result shows a majority of points in the green quadrant and not degraded by the normalisation.",
                       style = "color: #6c757d; font-size: 12px; margin-top: 8px;"
                     )),
            
            tabPanel("rCV Distribution (QC features)",
                     plotOutput("rcv_hist", height = "80vh"),
                     p(
                       icon("circle-info"),
                       "Distribution of rCV values before (red) and after (green) normalisation.
            A leftward shift of the peak indicates a global improvement in
            reproducibility. Ideally, the large majority of features should
            fall below 0.30 after normalisation.",
                       style = "color: #6c757d; font-size: 12px; margin-top: 8px;"
                     )),
            
            tabPanel("Overview of the study + QC Drift",
                     plotOutput("qc", height = "80vh"))
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      
      # Boxplot
      
      output$box <- renderPlot({
        req(plots$boxplot)
        plots$boxplot
      })
      
      # rCV improvement
      
      output$rcv <- renderPlot({
        req(plots$rCV)
        plots$rCV
      })
      
      # rCV histogram
      
      output$rcv_hist <- renderPlot({
        req(plots$rCV_hist)
        plots$rCV_hist
      })
      
      # QC drift plot 
      
      output$qc <- renderPlot({
        if (!is.null(plots$qc_drift)) {
          plots$qc_drift
        } else {
          plot.new()
          text(0.5, 0.5, "No QC drift plot available", col = "gray")
        }
      })
      
      # Exit app
      
      observeEvent(input$submit, {
        stopApp(TRUE)
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  
  #----------------------------------------------------------------------------------------
  
  
  # Data, Parameters, Charts save
  
  
  accept <- show_plots(plots)
  
  if(!accept) {
    message("User rejected normalization")
    return(NULL)
  }
  
  write.csv(normalized_data,
            file = file.path(data_folder, "2_Processing", "09_Normalization", "output_step2_normalized.csv"),
            row.names = TRUE)
  
  ggsave(file.path(chart_folder, "2_Processing", "09_Normalization", "Boxplot.pdf"), plots$boxplot, 
         height = 9, width = 14)
  ggsave(file.path(chart_folder, "2_Processing", "09_Normalization", "rCV.pdf"), plots$rCV, 
         height = 9, width = 14)
  ggsave(file.path(chart_folder, "2_Processing", "09_Normalization", "rCV_hist.pdf"), plots$rCV_hist, 
         height = 9, width = 14)
  
  if(!is.null(plots$qc_drift)) {
    ggsave(file.path(chart_folder, "2_Processing", "09_Normalization", "QC_drift.pdf"), plots$qc_drift, 
           height = 9, width = 14)
  }
  
  write_json(
    list(method = method),
    path = file.path(param_folder, "2_Processing", "09_Normalization", "Normalization_parameters.json"),
    pretty = TRUE, auto_unbox = TRUE
  )
  
  return(list(
    normalized_data = normalized_data,
    plots = plots,
    method = method
  ))
  
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################


#' Unified Data Transformation and Normality Analysis Function
#'
#' @param input_data Dataframe/matrix : Features x Samples
#' @param bio_names Vector of biological sample names
#' @param qc_names Vector of QC sample names
#' @param param_folder Folder path to save parameters
#' @param data_folder Folder path to save results
#' @param chart_folder Folder path to save charts
#' @param epsilon Small value to avoid log(0) (default: 1e-9)
#' @return List with transformed data and statistics
#' 

perform_data_transformation <- function(input_data, bio_names, qc_names, param_folder, data_folder, chart_folder,
                                        epsilon = 1e-9) {
  
  
  # Apply log10 transformation
  
  
  # Ask user about log10 transformation
  
  transformation_choice <- function() {
    ui <- fluidPage(
      titlePanel("Data Transformation"),
      sidebarLayout(
        sidebarPanel(
          actionButton("continue", "Continue with log10 transformation", class = "btn-success")
        ),
        mainPanel(
          h4("About log10 transformation :"),
          tags$ul(
            tags$li("Applies log10(x + ε) to all intensity values"),
            tags$li("ε (epsilon) =", epsilon, "to avoid log(0)"),
            tags$li("Helps stabilize variance and improve normality"),
            tags$li("Transforms multiplicative relationships into additive ones. 
                      Improves the performance of linear multivariate methods such as PCA and PLS by making covariance structures more reliable.")
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$continue, { stopApp("log10") })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  choice <- transformation_choice()
  
  if (is.null(choice)) {
    message("Operation canceled by user.")
    return(NULL)
  }
  
  if (choice == "log10") {
    transformed_data <- log10(input_data + epsilon)
    transformation_method <- "log10"
  }
  
  # Calculate normality statistics for BIO samples
  
  shapiro_results_BIO <- lapply(seq_len(nrow(transformed_data %>% select(all_of(bio_names)))),
                                function(i) {
                                  x <- na.omit(as.numeric(transformed_data[i, bio_names]))
                                  if (length(x) < 5) return("Fewer than 5 observed values")
                                  if (length(x) > 5000) return("More than 5000 observed values")
                                  if (any(!is.finite(x))) return("Non-finite values")
                                  if (length(unique(x)) < 2) return("Identical values")
                                  p_value <- try(shapiro.test(x)$p.value, silent = TRUE)
                                  if (inherits(p_value, "try-error") || !is.finite(p_value)) {
                                    return("Shapiro test failed")
                                  }
                                  p_value
                                })
  
  testable_BIO <- vapply(shapiro_results_BIO, is.numeric, logical(1))
  shapiro_pvalues_adjusted_BIO <- p.adjust(unlist(shapiro_results_BIO[testable_BIO], use.names = FALSE), method = "fdr")
  non_normal_prop_BIO <- if (length(shapiro_pvalues_adjusted_BIO)) mean(shapiro_pvalues_adjusted_BIO <= 0.05) else NULL
  
  write_json(if (is.null(non_normal_prop_BIO)) "Not testable" else non_normal_prop_BIO,
             pretty = TRUE, auto_unbox = TRUE,
             path = file.path(param_folder, "2_Processing", "11_Data_Transformation", "Propor_non_norma_after_data-transfo_BIO.json"))
  
  # Calculate normality statistics for QC samples 
  
  shapiro_results_QC <- lapply(seq_len(nrow(transformed_data %>% select(all_of(qc_names)))),
                               function(i) {
                                 x <- na.omit(as.numeric(transformed_data[i, qc_names]))
                                 if (length(x) < 5) return("Fewer than 5 observed values")
                                 if (length(x) > 5000) return("More than 5000 observed values")
                                 if (any(!is.finite(x))) return("Non-finite values")
                                 if (length(unique(x)) < 2) return("Identical values")
                                 p_value <- try(shapiro.test(x)$p.value, silent = TRUE)
                                 if (inherits(p_value, "try-error") || !is.finite(p_value)) {
                                   return("Shapiro test failed")
                                 }
                                 p_value
                               })
  
  testable_QC <- vapply(shapiro_results_QC, is.numeric, logical(1))
  shapiro_pvalues_adjusted_QC <- p.adjust(unlist(shapiro_results_QC[testable_QC], use.names = FALSE), method = "fdr")
  non_normal_prop_QC <- if (length(shapiro_pvalues_adjusted_QC)) mean(shapiro_pvalues_adjusted_QC <= 0.05) else NULL
  
  write_json(if (is.null(non_normal_prop_QC)) "Not testable" else non_normal_prop_QC,
             pretty = TRUE, auto_unbox = TRUE,
             path = file.path(param_folder, "2_Processing", "11_Data_Transformation", "Propor_non_norma_after_data-transfo_QC.json"))
  
  
  # Calculate skewness and kurtosis (BIO samples only)
  
  skewness_values <- apply(transformed_data[, bio_names], 1, function(x) {
    x_clean <- na.omit(x)
    if (length(x_clean) < 3) return(NA)
    e1071::skewness(x_clean)
  })
  
  kurtosis_values <- apply(transformed_data[, bio_names], 1, function(x) {
    x_clean <- na.omit(x)
    if (length(x_clean) < 3) return(NA)
    e1071::kurtosis(x_clean, type = 2)
  })
  
  # Create statistics table. Unavailable tests carry a status, not a p-value.
  # Fully testable columns remain numeric/logical; mixed columns contain the
  # explicit text "Not testable". Numerical decisions use the vectors above.
  shapiro_report_BIO <- shapiro_results_BIO
  shapiro_report_QC <- shapiro_results_QC
  shapiro_report_BIO[testable_BIO] <- as.list(shapiro_pvalues_adjusted_BIO)
  shapiro_report_QC[testable_QC] <- as.list(shapiro_pvalues_adjusted_QC)
  shapiro_report_BIO[!testable_BIO] <- "Not testable"
  shapiro_report_QC[!testable_QC] <- "Not testable"
  rejected_BIO <- rejected_QC <- rep(list("Not testable"), nrow(transformed_data))
  rejected_BIO[testable_BIO] <- as.list(shapiro_pvalues_adjusted_BIO <= 0.05)
  rejected_QC[testable_QC] <- as.list(shapiro_pvalues_adjusted_QC <= 0.05)
  
  Normality_check_table <- data.frame(
    Variable = rownames(transformed_data),
    Shapiro_pvalue_BIO = unlist(shapiro_report_BIO, use.names = FALSE),
    Shapiro_status_BIO = ifelse(testable_BIO, "Tested", unlist(shapiro_results_BIO, use.names = FALSE)),
    Shapiro_pvalue_QC = unlist(shapiro_report_QC, use.names = FALSE),
    Shapiro_status_QC = ifelse(testable_QC, "Tested", unlist(shapiro_results_QC, use.names = FALSE)),
    Skewness = skewness_values,
    Kurtosis = kurtosis_values,
    Non_Normal_Shapiro_BIO = unlist(rejected_BIO, use.names = FALSE),
    Non_Normal_Shapiro_QC = unlist(rejected_QC, use.names = FALSE),
    Extreme_Skew = abs(skewness_values) > 1,
    Extreme_Kurt = abs(kurtosis_values) > 1
  )
  
  # Create visualizations
  
  p1 <- ggplot(data.frame(skewness = skewness_values), aes(x = skewness)) +
    geom_histogram(binwidth = 0.2, fill = "yellow2", color = "black") +
    geom_vline(xintercept = c(-1, 0, 1), color = "red", linetype = "dashed") +
    labs(title = paste("Skewness Distribution (BIO) - ", transformation_method),
         x = "Skewness", y = "Count") +
    theme_minimal()
  
  p2 <- ggplot(data.frame(kurtosis = kurtosis_values), aes(x = kurtosis)) +
    geom_histogram(binwidth = 0.5, fill = "pink2", color = "black") +
    geom_vline(xintercept = c(-1, 0, 1), color = "red", linetype = "dashed") +
    labs(title = paste("Kurtosis Distribution (BIO) - ", transformation_method),
         x = "Kurtosis", y = "Count") +
    theme_minimal()
  
  skew_kurto_plot <- patchwork::wrap_plots(p1, p2, ncol = 2)
  
  
  # Save results
  
  write.csv(Normality_check_table,
            file = file.path(data_folder, "2_Processing", "11_Data_Transformation", "Normality_check_table.csv"),
            row.names = FALSE)
  
  write.csv(transformed_data,
            file = file.path(data_folder, "2_Processing", "11_Data_Transformation", "output_step4_transformed.csv"),
            row.names = TRUE)
  
  ggsave(file.path(chart_folder, "2_Processing", "11_Data_Transformation", "skew_kurto_plot.pdf"),
         plot = skew_kurto_plot, width = 15, height = 7, bg = "white")
  
  # Return results 
  
  return(list(
    transformed_data = transformed_data,
    Normality_check_table = Normality_check_table,
    non_normal_prop_BIO = non_normal_prop_BIO,
    non_normal_prop_QC = non_normal_prop_QC,
    skewness_values = skewness_values,
    kurtosis_values = kurtosis_values,
    skew_kurto_plot = skew_kurto_plot,
    transformation_method = transformation_method,
    transformation_applied = (transformation_method != "none"),
    epsilon_used = ifelse(transformation_method == "log10", epsilon, NA)
  ))
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################


#' Complete Data Scaling Function with Integrated Shiny UI
#'
#' @param input_data Dataframe/matrix : Features x Samples (transformed data)
#' @param qc_names Vector of QC sample names (will not be used for scaling parameters)
#' @param non_normal_prop_BIO Proportion of non-normal features in biological samples
#' @param non_normal_prop_QC Proportion of non-normal features in QC samples
#' @param skewness_values Vector of skewness values
#' @param kurtosis_values Vector of kurtosis values
#' @param skew_kurto_plot ggplot object showing skewness/kurtosis distributions
#' @param data_folder Folder path to save results
#' @param param_folder Folder path to save scaling parameters
#' @return List containing scaled data matrix and scaling parameters
#' 

perform_data_scaling <- function(input_data, qc_names, non_normal_prop_BIO,
                                 non_normal_prop_QC, skewness_values,
                                 kurtosis_values, skew_kurto_plot, data_folder, param_folder) {
  
  # Integrated Shiny UI for scaling method selection
  
  ui <- fluidPage(
    tags$head(
      tags$style(HTML("
        .method-card {
          border: 1px solid #e2e2e2;
          border-left: 4px solid #999;
          border-radius: 6px;
          padding: 16px 20px;
          margin-bottom: 16px;
          background-color: #fafafa;
        }
        .method-card.orange { border-left-color: #E67E22; }
        .method-card.green  { border-left-color: #27AE60; }
        .method-card h4 {
          margin-top: 0;
          margin-bottom: 10px;
          font-weight: 600;
        }
        .method-card ul {
          margin-bottom: 0;
          padding-left: 20px;
        }
        .method-card li {
          margin-bottom: 6px;
        }
        .method-tag {
          display: inline-block;
          font-size: 12px;
          font-weight: 600;
          padding: 2px 8px;
          border-radius: 10px;
          margin-left: 8px;
          vertical-align: middle;
        }
        .method-tag.orange { background-color: #FDEBD0; color: #B9770E; }
        .method-tag.green  { background-color: #D5F5E3; color: #1E8449; }
        .method-warning {
          color: #B9770E;
          font-size: 13px;
        }
        .method-good {
          color: #1E8449;
          font-size: 13px;
        }
        .intro-box {
          background-color: #f2f2f2;
          border-radius: 6px;
          padding: 14px 18px;
          margin-bottom: 20px;
        }
      "))
    ),
    
    titlePanel("Select Scaling Method"),
    sidebarLayout(
      sidebarPanel(
        selectInput(
          inputId = "scaling_choice",
          label = "Choose the Scaling Method :",
          choices = c("Robust Scaling", "Pareto Scaling", "Auto-Scaling"),
          selected = "Auto-Scaling"
        ),
        br(),
        
        actionButton("submit", "Submit", class = "btn-success")
      ),
      
      mainPanel(
        
        tabsetPanel(
          tabPanel("Methods",
                   
                   br(),
                   
                   div(class = "intro-box",
                       h4(tags$b("Scaling Methods Overview")),
                       p("Scaling is applied to adjust the importance of features before multivariate analysis (e.g., PCA, PLS-DA). The aim is to make the data comparable with one another. Without this step, data with high intensity values would have carried greater weight in the statistical models.")
                   ),
                   
                   # Auto-scaling
                   div(class = "method-card green",
                       h4("Auto-Scaling", tags$span(class = "method-tag green", "Recommended")),
                       tags$ul(
                         tags$li("Centers each feature to the mean and scales by the standard deviation."),
                         tags$li("All variables contribute equally to the analysis."),
                         tags$li("Recommended when variables have very different variances."),
                         tags$li(tags$span(class = "method-warning",
                                           "Warning : amplifies noise in low-intensity variables. The pre-processing and processing stages are important."))
                       )
                   ),
                   
                   # Pareto scaling
                   div(class = "method-card green",
                       h4("Pareto Scaling", tags$span(class = "method-tag green", "Recommended")),
                       tags$ul(
                         tags$li("Centers each feature to the mean and scales by the square root of the standard deviation."),
                         tags$li("Reduces the influence of large-intensity variables while preserving data structure. Variables with higher variance still contribute more than low-variance variables."),
                         tags$li("Commonly used in metabolomics."),
                         tags$li(tags$span(class = "method-good", "Good compromise between no scaling and auto-scaling."))
                       )
                   ),
                   
                   # Robust scaling
                   div(class = "method-card orange",
                       h4("Robust Scaling", tags$span(class = "method-tag orange", "Use with caution")),
                       tags$ul(
                         tags$li("Centers using the median and scales using the Median Absolute Deviation (MAD)."),
                         tags$li("Less sensitive to outliers than standard scaling."),
                         tags$li("Useful when data contains extreme values or non-normal distributions."),
                         tags$li(tags$span(class = "method-good", "Recommended when kurtosis is high or outliers are present.")),
                         tags$li(tags$span(class = "method-warning",
                                           "Warning : Less commonly used than Pareto scaling in metabolomics, but well-established in statistics."))
                       )
                   ),
                   
                   div(class = "intro-box",
                       h4(tags$b("Key Consideration")),
                       tags$ul(
                         tags$li("Scaling choice directly affects downstream analyses."),
                         tags$li("Interpretation of loadings depends on the scaling method used.")
                       )
                   )
          ),
          
          tabPanel("Statistical Recap",
                   verbatimTextOutput("stats"),
                   plotOutput("plot", height = "400px")
          ),
          
          tabPanel("Statistical Recap Explanations",
                   
                   # Kurtosis Section
                   
                   h4(tags$b("Kurtosis")),
                   p("Kurtosis measures how heavy the tails of a distribution are compared to a normal distribution."),
                   p("Depending on the definition, a normal distribution has a kurtosis of 3, or an excess kurtosis of 0 (our case here)."),
                   p("Imagine a mountain :"),
                   tags$ul(
                     tags$li(strong("Kurtosis ≈ normal : "), "A standard mountain with moderate slopes and few extreme values."),
                     tags$li(strong("High kurtosis : "), "A mountain with heavy tails : more extreme values (outliers), even if the peak is not necessarily sharp."),
                     tags$li(strong("Low kurtosis : "), "A flatter landscape with light tails : fewer extreme values.")
                   ),
                   
                   br(),
                   
                   # Skewness Section
                   
                   h4(tags$b("Skewness")),
                   p("Skewness measures the asymmetry of a distribution around its mean."),
                   tags$ul(
                     tags$li(strong("Skewness ≈ 0 :"), "A symmetric distribution, like a normal distribution."),
                     tags$li(strong("Skewness > 0 :"), "Positive skew (right-skewed) : a long right tail, meaning a few large values pull the distribution to the right."),
                     tags$li(strong("Skewness < 0 :"), "Negative skew (left-skewed) : a long left tail, meaning a few small values pull the distribution to the left.")
                   )
          )
        )
      )
    )
  )
  
  server <- function(input, output, session) {
    
    output$plot <- renderPlot({ skew_kurto_plot })
    
    output$stats <- renderPrint({
      
      if (length(non_normal_prop_BIO)) {
        cat("Normality not rejected among testable features (BIO, FDR > 0.05):",
            round((1 - non_normal_prop_BIO) * 100, 1), "%\n")
      } else {
        cat("Normality (BIO): no testable features.\n")
      }
      
      if (length(non_normal_prop_QC)) {
        cat("Normality not rejected among testable features (QC, FDR > 0.05):",
            round((1 - non_normal_prop_QC) * 100, 1), "%\n")
      } else {
        cat("Normality (QC): no testable features.\n")
      }
      
      cat("\nSummary: Skewness (BIO)\n")
      print(summary(skewness_values))
      
      cat("\nSummary: Kurtosis (BIO)\n")
      print(summary(kurtosis_values))
    })
    
    observeEvent(input$submit, {
      stopApp(input$scaling_choice)
    })
    
  }
  
  # Run the Shiny app and get user choice
  
  scaling_choice <- runApp(shinyApp(ui = ui, server = server), launch.browser = TRUE)
  
  if (is.null(scaling_choice)) {
    message("Scaling canceled by user.")
    return(NULL)
  }
  
  # Prepare data (QC samples will not be used for scaling parameters)
  
  pre_scaled_matrix <- as.matrix(input_data)
  bio_idx <- !(colnames(pre_scaled_matrix) %in% qc_names)
  
  # Calculate scaling parameters based on method
  
  if (scaling_choice == "Robust Scaling") {
    center <- rowMedians(pre_scaled_matrix[, bio_idx], na.rm = TRUE)
    scale <- rowMads(pre_scaled_matrix[, bio_idx], na.rm = TRUE, constant = 1)
    method_name <- "Robust Scaling"
    
  } else if (scaling_choice == "Auto-Scaling") {
    center <- rowMeans(pre_scaled_matrix[, bio_idx], na.rm = TRUE)
    scale <- rowSds(pre_scaled_matrix[, bio_idx], na.rm = TRUE)
    method_name <- "Auto-Scaling"
    
  } else if (scaling_choice == "Pareto Scaling") {
    center <- rowMeans(pre_scaled_matrix[, bio_idx], na.rm = TRUE)
    scale <- sqrt(rowSds(pre_scaled_matrix[, bio_idx], na.rm = TRUE))
    method_name <- "Pareto Scaling"
  }
  
  # Security check for zero scales
  
  scale[scale == 0] <- 1
  
  # Apply scaling to ALL samples (including QC, but using BIO parameters)
  
  scaled_data <- sweep(pre_scaled_matrix, 1, center, "-")
  scaled_data <- sweep(scaled_data, 1, scale, "/")
  
  # Save results
  
  write.csv(pre_scaled_matrix,
            file = file.path(data_folder, "2_Processing", "12_Data_Scaling", "Matrix_before_Scaling.csv"),
            row.names = TRUE)
  
  write.csv(cbind(rowid = seq_len(nrow(scaled_data)), scaled_data),
            file = file.path(data_folder, "2_Processing", "12_Data_Scaling", "Final_output.csv"),
            row.names = TRUE)
  
  # Save parameters
  
  write_json(x = list(
    method = method_name,
    center = center,
    scale = scale,
    bio_samples_used = colnames(pre_scaled_matrix)[bio_idx]
  ), 
  path = file.path(param_folder, "2_Processing", "12_Data_Scaling", "Scaling_params.json"),
  pretty = TRUE, auto_unbox = TRUE)
  
  # Return results
  
  list(
    scaled_data = scaled_data,
    scaling_parameters = list(
      method = method_name,
      center = center,
      scale = scale,
      bio_samples_used = colnames(pre_scaled_matrix)[bio_idx]
    ),
    original_data = pre_scaled_matrix,
    pre_scaled_matrix = t(pre_scaled_matrix[, !colnames(pre_scaled_matrix) %in% qc_names, drop = FALSE]),
    scaling_method = scaling_choice
  )
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

# Comparer la p-valeur au seuil avant de l'arrondir pour les figures et le rapport.
format_perm_p <- function(p, plot = FALSE, label = FALSE) {
  if (!length(p) || is.na(p)) return(p)
  if (is.numeric(p) && p > 0 && p < 0.001) p <- "< 0.001"
  if (plot) return(if (is.numeric(p)) round(p, 3) else p)
  value <- if (is.numeric(p)) format(p, digits = 12, trim = TRUE, decimal.mark = ",") else sub("[.]", ",", p)
  if (!label) return(value)
  paste(if (startsWith(value, "<")) "p" else "p =", value)
}

#' PCA on QC samples for post-scaling quality control
#'
#' @param input_data Input data matrix : Features x Samples 
#' @param metadata_table Dataframe with sample metadata (must contain 'SampleName')
#' @param qc_names Vector of QC sample names
#' @param bio_names Vector of biological sample names
#' @param data_folder Folder path to save results
#' @param param_folder File path to save parameters
#' @param chart_folder File path to save charts
#' @return List containing:
#'         - model      : pcaMethods PCA model
#'         - plot       : ggplot object (final state when user clicked Save)
#'         - tab_pca    : dataframe of PCA scores with group info
#'         - stats      : PERMANOVA results (f_value, p_value, r_squared, n_permutations)
#'         - parameters : user-selected GUI parameters


run_pca_qc <- function(input_data, metadata_table, qc_names, bio_names, data_folder, param_folder, chart_folder) {
  
  # Group Preparation
  
  all_qc_bio <- c(
    setNames(rep("QC",  length(qc_names)),  qc_names),
    setNames(rep("Bio", length(bio_names)), bio_names)
  )
  
  sample_groups <- all_qc_bio[colnames(input_data)]
  
  unassigned <- colnames(input_data)[is.na(sample_groups)]
  if (length(unassigned) > 0L)
    warning(sprintf(
      "%d sample(s) excluded (neither QC nor Bio) : %s",
      length(unassigned), paste(unassigned, collapse = ", ")
    ))
  
  input_filtered <- input_data[, !is.na(sample_groups), drop = FALSE]
  sample_groups  <- sample_groups[colnames(input_filtered)]
  
  # UI
  
  ui <- fluidPage(
    titlePanel("QC PCA — Post-scaling quality control"),
    sidebarLayout(
      sidebarPanel(
        h4("PCA parameters"),
        selectInput("scale", "Scaling (only if you do not have scaled your data): ",
                    choices  = c("None" = "none", "Auto-Scaling" = "uv", "Pareto" = "pareto"),
                    selected = "none"),
        checkboxInput("center", "Center data", value = FALSE),
        hr(),
        h4("Display options"),
        
        checkboxInput("show_ellipses", "Confidence ellipses (95%)", value = TRUE),
        conditionalPanel(condition = 'input.show_ellipses == true',
                         sliderInput(inputId = "alpha", label = "Transparency of ellipses",
                                     value = 0.15, min = 0.05, max = 0.8, step = 0.05)),
        
        checkboxInput("show_labels", "Show labels", value = FALSE),
        
        conditionalPanel(condition = "input.show_labels == true",
                         checkboxInput("show_labels_QC", "QC labels", value = TRUE),
                         checkboxInput("show_labels_BIO", "Sample labels", value = FALSE)),
        
        checkboxInput("show_shape", "Distinguish QC/Bio by shape", value = TRUE),
        hr(),
        actionButton("save", "Save & Continue", class = "btn-success")
      ),
      mainPanel(plotOutput("pca_plot", height = "75vh"))
    )
  )
  
  # Server
  
  server <- function(input, output, session) {
    
    observeEvent(input$scale, {
      if (input$scale != "none") {
        updateCheckboxInput(session, "center", value = TRUE)
      }
    }, ignoreInit = FALSE)
    
    # PCA
    
    pca_result <- reactive({
      
      samples_matrix <- t(input_filtered)
      
      res_quality <- pcaMethods::pca(
        samples_matrix,
        method = if (any(is.na(samples_matrix))) "rnipals" else "svd",
        nPcs   = min(10L, ncol(samples_matrix) - 1L),
        cv     = "q2", scale = input$scale, center = input$center
      )
      
      pcaMethods::pca(
        samples_matrix,
        method = if (any(is.na(samples_matrix))) "rnipals" else "svd",
        nPcs   = pmax(which.max(res_quality@cvstat), 2L),
        scale  = input$scale, center = input$center
      )
    })
    
    # Scores
    
    tab_pca <- reactive({
      scores_m <- pcaMethods::scores(pca_result())
      data.frame(
        PC1    = scores_m[, 1],
        PC2    = scores_m[, 2],
        Sample = rownames(scores_m),
        Group  = sample_groups[rownames(scores_m)]
      )
    })
    
    # PERMANOVA
    
    permanova_stats <- reactive({
      
      scores_m <- pcaMethods::scores(pca_result())
      groups   <- sample_groups[rownames(scores_m)]
      
      if (length(unique(groups)) < 2L || any(table(groups) < 2L))
        return(NULL)
      
      res <- vegan::adonis2(
        vegan::vegdist(scores_m, method = "euclidean") ~ groups,
        permutations = 1000
      )
      
      list(f_value = res$F[1], p_value = res$`Pr(>F)`[1], r_squared = res$R2[1],
           n_permutations = NROW(attr(res, "F.perm")))
    })
    
    # Plot
    
    plot_reactive <- reactive({
      
      res     <- pca_result()
      df_plot <- tab_pca()
      stats   <- permanova_stats()
      
      group_colors <- c("QC" = viridis(1, begin = 0.7, option = "turbo"), "Bio" = "grey40")
      group_shapes <- c("QC" = 24, "Bio" = 21)
      df_plot$Group <- factor(df_plot$Group, levels = names(group_colors))
      
      base_aes <- if (input$show_shape) {
        aes(x = PC1, y = PC2, fill = Group, shape = Group)
      } else {
        aes(x = PC1, y = PC2, fill = Group)
      }
      
      p <- ggplot(df_plot, base_aes) +
        geom_point(size = 4.5, stroke = 1.2, alpha = 0.9, colour = "black", shape = if (!input$show_shape) 21 else NA) +
        
        scale_fill_manual(values = group_colors) +
        
        { if (input$show_shape) scale_shape_manual(values = group_shapes) } +
        
        geom_point(size = 4.5, stroke = 1.2, alpha = 0.9, colour = "black") +
        labs(
          x     = paste0("PC 1 (", round(res@R2[1] * 100, 1), "%)"),
          y     = paste0("PC 2 (", round(res@R2[2] * 100, 1), "%)"),
          fill  = "", shape = ""
        ) +
        theme_classic() +
        theme(
          legend.key.size      = unit(0.4, "cm"),
          plot.margin          = margin(10, 10, 10, 10),
          legend.position      = c(0.97, 0.99),
          legend.justification = c(1, 1),
          legend.text          = element_text(size = 14),
          axis.title.x         = element_text(size = 18, face = "bold", margin = margin(t = 12)),
          axis.title.y         = element_text(size = 18, face = "bold", margin = margin(r = 12)),
          axis.text            = element_text(size = 13),
          panel.grid.major     = element_blank(),
          panel.grid.minor     = element_blank(),
          panel.border         = element_rect(color = "black", fill = NA, linewidth = 0.8),
          axis.line            = element_blank(),
          axis.ticks        = element_line(color = "black", linewidth = 0.8),  
          axis.ticks.length = unit(-6, "pt")
        ) +
        coord_cartesian(clip = "off")
      
      
      if (input$show_ellipses)
        p <- p + stat_ellipse(
          aes(group = Group), level = 0.95,
          linetype = "solid", linewidth = 0.8, alpha = input$alpha, geom = "polygon"
        )
      
      if (input$show_labels) {
        
        df_labels <- df_plot %>%
          dplyr::filter(
            (Group == "QC"  & input$show_labels_QC) |
              (Group == "Bio" & input$show_labels_BIO)
          )
        
        p <- p + ggrepel::geom_text_repel(
          data         = df_labels,
          aes(label    = Sample),
          size         = 3,
          max.overlaps = 10,
          show.legend  = FALSE
        )
      }
      
      if (!is.null(stats))
        p <- p + annotate(
          "label", x = Inf, y = -Inf, hjust = 1.05, vjust = -0.3,
          label = paste0(
            "F-value : ", round(stats$f_value,   3), "\n",
            "R2      : ", round(stats$r_squared, 3), "\n",
            "p-value : ", format_perm_p(stats$p_value, plot = TRUE)
          ),
          size = 4.5, fill = alpha("white", 0.6)
        )
      p
    })
    
    output$pca_plot <- renderPlot({ plot_reactive() })
    
    # Save & exit
    
    observeEvent(input$save, {
      
      p      <- plot_reactive()
      res    <- pca_result()
      params <- list(
        scale         = input$scale,
        center        = input$center,
        n_permutations = permanova_stats()$n_permutations,
        show_ellipses = input$show_ellipses,
        show_labels   = input$show_labels
      )
      
      ggsave(file.path(chart_folder, "2_Processing", "12_Data_Scaling", "PCA_QC.pdf"),
             plot = p, width  = 10, height = 10, bg = "white")
      
      saveRDS(res, file.path(data_folder, "2_Processing", "12_Data_Scaling", "PCA_QC_model.rds"))
      write.csv(tab_pca(), file.path(data_folder, "2_Processing", "12_Data_Scaling", "PCA_QC_df.csv"), row.names = TRUE)
      write_json(c(params, list(permanova = permanova_stats())), file.path(param_folder, "2_Processing", "12_Data_Scaling", "PCA_QC_params.json"),
                 digits = NA, pretty = TRUE, auto_unbox = TRUE)
      
      stopApp(list(
        model      = res,
        plot       = p,
        tab_pca    = tab_pca(),
        stats      = permanova_stats(),
        parameters = params
      ))
    })
  }
  
  runApp(shinyApp(ui, server), launch.browser = TRUE)
}




########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################

#' Function to annotate MS2 features against an in-house spectral library
#'
#' @param ms2_consensus Spectra object with one representative MS2 spectrum per feature
#'                     (output of export_MS2_spectra)
#' @param param_folder Folder path to save parameters
#' @param data_folder Folder to save the annotation results
#' @return Data frame with the annotation results (only matches passing the score
#'         threshold), or NULL if the step was skipped/canceled by the user
#'
#' @details This function assumes the following packages are already attached in the session :
#'          shiny, Spectra, MsBackendMgf, MsBackendMsp, MsCoreUtils, future, future.apply,
#'          future.callr, parallelly, jsonlite

annotate_inhouse <- function(ms2_consensus, param_folder, data_folder) {
  
  # Internal function for the Shiny interface
  
  run_inhouse_annotation_gui <- function() {
    
    ui <- fluidPage(
      titlePanel("MS2 annotation against an in-house library"),
      sidebarLayout(
        sidebarPanel(
          checkboxInput(
            inputId = "do_annotation",
            label   = "Do you want to annotate your features against an in-house library ?",
            value   = FALSE
          ),
          conditionalPanel(
            condition = "input.do_annotation == true",
            br(),
            fileInput(
              inputId = "lib_file",
              label   = "In-house library (.msp or .mgf)",
              accept  = c(".msp", ".mgf")
            ),
            numericInput("ppm_prec", "Precursor tolerance (ppm)", value = 7, min = 0, step = 1),
            numericInput("ppm_frag", "Fragment tolerance (ppm)", value = 7, min = 0, step = 1),
            numericInput("rt_tol", "RT tolerance (seconds)", value = 30, min = 0, step = 5),
            numericInput("score_thr", "Score threshold (ndotproduct)", value = 0.7, min = 0, max = 1, step = 0.05)
          ),
          br(),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4("Why annotate against an in-house library ?"),
          p("An in-house library contains reference MS2 spectra acquired internally, ",
            "on the same type of instrument and under conditions close to your samples. ",
            "It provides more reliable annotation than public databases for compounds already ",
            "characterized in the lab (standards, recurring compounds of interest), with direct ",
            "control over reference spectra quality and the ability to also compare retention time, ",
            "not just the MS2 spectrum."),
          p(strong("Limitation : "), "this annotation only covers compounds already present in your ",
            "library. It should be complemented by an annotation against a public database for ",
            "compounds not yet referenced."),
          br(),
          conditionalPanel(
            condition = "input.do_annotation == true",
            h4("Parameter description"),
            tags$b("Precursor / fragment tolerance (ppm) :"),
            p("Mass accuracy tolerance used to match precursor m/z between query features and library ",
              "entries, and to match fragment peaks when scoring spectral similarity."),
            br(),
            tags$b("RT tolerance (seconds) :"),
            p("Maximum retention time difference allowed between a query feature and a library entry ",
              "for the pair to be considered a possible match. This restricts, for each feature, the ",
              "library candidates that get scored to those eluting at a compatible retention time."),
            br(),
            tags$b("Score threshold (ndotproduct) :"),
            p("Minimum spectral similarity score (normalized dot product) required to keep a match in ",
              "the final results.")
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$submit, {
        if (!isTRUE(input$do_annotation)) {
          stopApp(list(do_annotation = FALSE))
        } else {
          req(input$lib_file)
          lib_ext  <- tools::file_ext(input$lib_file$name)
          lib_path <- file.path(tempdir(), paste0("inhouse_library_", lib_ext))
          file.copy(input$lib_file$datapath, lib_path, overwrite = TRUE)
          
          stopApp(list(
            do_annotation    = TRUE,
            lib_path         = lib_path,
            lib_ext          = lib_ext,
            ppm_precursor    = input$ppm_prec,
            ppm_fragment     = input$ppm_frag,
            rt_tolerance_sec = input$rt_tol,
            score_threshold  = input$score_thr
          ))
        }
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  # Run the GUI and retrieve parameters
  
  annotation_params <- run_inhouse_annotation_gui()
  
  # Check if the user canceled
  
  if (is.null(annotation_params)) {
    message("In-house annotation canceled by user.")
    return(NULL)
  }
  
  # Check if the user chose to skip the annotation
  
  if (!isTRUE(annotation_params$do_annotation)) {
    message("In-house annotation skipped by user.")
    return(NULL)
  }
  
  
  # Load library spectra
  
  backend_lib <- if (tolower(annotation_params$lib_ext) == "msp") MsBackendMsp() else MsBackendMgf()
  ref_spectra <- Spectra(annotation_params$lib_path, source = backend_lib)
  
  # Library RT is assumed to be in minutes -> convert to seconds once,
  # to be compared against ms2_consensus$rtime (seconds)
  
  ref_precursor_mz <- as.numeric(ref_spectra$PrecursorMz)
  ref_rt_sec <- as.numeric(ref_spectra$RetentionTime) * 60
  n_query    <- length(ms2_consensus)
  
  ppm_precursor    <- annotation_params$ppm_precursor
  ppm_fragment     <- annotation_params$ppm_fragment
  rt_tolerance_sec <- annotation_params$rt_tolerance_sec
  score_threshold  <- annotation_params$score_threshold
  
  
  # Parallel backend setup
  
  
  n_workers <- min(10L, parallelly::availableCores(omit = 4L))
  cat("Workers requested :", n_workers, "\n")
  
  plan(callr, workers = n_workers)   # no sockets, no admin rights needed
  
  cat("Active future plan   :", class(plan())[1], "\n")
  cat("Future workers       :", nbrOfWorkers(), "\n")
  
  
  # Spectral matching (parallelized across query features)
  
  if (nbrOfWorkers() == 1L) {
    chunks <- list(seq_len(n_query))
  } else {
    chunks <- split(seq_len(n_query), cut(seq_len(n_query), breaks = nbrOfWorkers(), labels = FALSE))
  }
  
  cat("Total features :", n_query, "| Chunks :", length(chunks),
      "| ~", ceiling(n_query / nbrOfWorkers()), "features/worker\n")
  
  chunk_scores <- future_lapply(
    chunks,
    function(idx) {
      
      query_batch <- ms2_consensus[idx]
      score_mat   <- matrix(0, nrow = length(idx), ncol = length(ref_spectra))
      
      for (i in seq_along(idx)) {
        
        mz_tol    <- query_batch$precursorMz[i] * ppm_precursor * 1e-6
        match_idx <- which(
          abs(ref_precursor_mz - query_batch$precursorMz[i]) <= mz_tol &
            abs(ref_rt_sec - query_batch$rtime[i]) <= rt_tolerance_sec
        )
        
        if (length(match_idx) == 0) next
        score_mat[i, match_idx] <- compareSpectra(
          query_batch[i], ref_spectra[match_idx],
          FUN = MsCoreUtils::ndotproduct, ppm = ppm_fragment
        )
      }
      
      score_mat
      
    },
    future.globals = list(ms2_consensus = ms2_consensus, ref_spectra = ref_spectra,
                          ref_precursor_mz = ref_precursor_mz, ref_rt_sec = ref_rt_sec,
                          ppm_precursor = ppm_precursor, ppm_fragment = ppm_fragment,
                          rt_tolerance_sec = rt_tolerance_sec),
    
    future.packages = c("Spectra", "MsCoreUtils")
  )
  
  score_matrix <- do.call(rbind, chunk_scores)
  rownames(score_matrix) <- ms2_consensus$FEATURE_ID
  colnames(score_matrix) <- ref_spectra$Name
  
  
  # Best match per feature
  
  best_col      <- apply(score_matrix, 1, function(x) if (all(x == 0)) NA_integer_ else which.max(x))
  best_score    <- apply(score_matrix, 1, function(x) if (all(x == 0)) NA_real_ else max(x))
  has_match     <- !is.na(best_col)
  best_col_safe <- ifelse(has_match, best_col, 1L)
  
  q_peaks <- peaksData(ms2_consensus)
  r_peaks <- peaksData(ref_spectra)[best_col_safe]
  
  n_peaks_query <- sapply(q_peaks, nrow)
  n_peaks_ref   <- sapply(r_peaks, nrow)
  
  # Index the m/z column [,1] only -> joinPeaks() returns 2-column matrices
  # (mz, intensity) ; without [,1] each match would be counted twice.
  
  match_stats <- mapply(
    function(q, r, valid) {
      if (!valid || nrow(q) == 0 || nrow(r) == 0) {
        return(c(n_matched = NA_integer_, Iexplained_exp = NA_real_, Iexplained_ref = NA_real_))
      }
      jp <- joinPeaks(q, r, ppm = ppm_fragment, type = "inner")
      c(
        n_matched     = nrow(jp$x),
        Iexplained_exp = sum(jp$x[, 2]) / sum(q[, 2]),
        Iexplained_ref = sum(jp$y[, 2]) / sum(r[, 2])
      )
    },
    q_peaks, r_peaks, has_match
  )
  
  # Extract vectors from match_stats once
  
  n_matched     <- match_stats["n_matched", ]
  Iexplained_exp <- match_stats["Iexplained_exp", ]
  Iexplained_ref <- match_stats["Iexplained_ref", ]
  
  
  # Name everything by feature_id, so downstream indexing is done by name
  # (safe against filtering / reordering) rather than by position
  
  names(q_peaks)          <- ms2_consensus$FEATURE_ID
  names(r_peaks)          <- ms2_consensus$FEATURE_ID
  names(best_col_safe)    <- ms2_consensus$FEATURE_ID
  colnames(match_stats)   <- ms2_consensus$FEATURE_ID
  
  
  # NA for features with no match at all (redundant with mapply's internal NA,
  # kept as a safety net in case has_match/valid logic changes)
  
  n_peaks_ref[!has_match] <- NA_integer_
  n_matched[!has_match]   <- NA_integer_
  
  
  # Annotation results
  
  result <- data.frame(
    feature_id        = rownames(score_matrix),
    best_match        = colnames(score_matrix)[best_col],
    precur_exp_mz     = round(ms2_consensus$precursorMz, 5),
    precur_ref_mz     = round(ref_precursor_mz[best_col], 5),
    precur_exp_rt     = round(ms2_consensus$rtime, 5),
    precur_ref_rt     = round(ref_rt_sec[best_col], 5),
    precur_delta_ppm  = round(abs(ms2_consensus$precursorMz - ref_precursor_mz[best_col]) /
                                ref_precursor_mz[best_col] * 1e6, 2),
    rt_delta_sec      = round(abs(ms2_consensus$rtime - ref_rt_sec[best_col]), 2),
    score_ndotproduct = best_score,
    n_peaks_exp       = n_peaks_query,
    n_peaks_ref       = n_peaks_ref,
    n_matched_peaks   = n_matched,
    pct_exp_matched   = round(n_matched / n_peaks_query * 100, 1),
    pct_ref_matched   = round(n_matched / n_peaks_ref * 100, 1),
    Iexplained_exp     = round(Iexplained_exp * 100, 1),
    Iexplained_ref     = round(Iexplained_ref * 100, 1),
    stringsAsFactors  = FALSE
  )
  
  result <- result[!is.na(result$score_ndotproduct) & result$score_ndotproduct >= score_threshold, ]
  
  message("Features annotated : ", nrow(result), "/", n_query,
          sprintf(" (%.1f%%)", 100 * nrow(result) / n_query), "\n")
  
  
  # Export results and parameters
  
  export_dir <- file.path(data_folder, "3_Annotation", "InHouse_annotation")
  dir.create(export_dir, recursive = TRUE, showWarnings = FALSE)
  
  write.csv(result, file.path(export_dir, "In_house_annotation.csv"), row.names = FALSE)
  message("Annotation results exported : ", file.path(export_dir, "In_house_annotation.csv"), "\n")
  
  param_dir <- file.path(param_folder, "3_Annotation", "InHouse_annotation")
  dir.create(param_dir, recursive = TRUE, showWarnings = FALSE)
  
  write_json(
    annotation_params[c("do_annotation", "ppm_precursor", "ppm_fragment",
                        "rt_tolerance_sec", "score_threshold")],
    pretty = TRUE, auto_unbox = TRUE,
    path = file.path(param_dir, "InHouse_annotation_Param.json")
  )
  
  
  # Return results
  
  list(annotation_results = result,
       ms2_peaks = q_peaks,
       ref_peaks = r_peaks,
       match_peaks_stats = match_stats)
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################


#' Function to filter the "feature_based_molecular_networking_workflow" GNPS2 result file and select
#'  the best hit per scan
#'
#' @param param_folder Folder path to save parameters
#' @param data_folder  Folder to save the filtered annotation table
#' @return Data frame with the filtered GNPS annotations (1 row / scan, renamed to "feature_id"),
#'         or NULL if the step was skipped/canceled by the user, or if nothing passed filtering.
#'

annotate_GNPS_FBMNW <- function(param_folder, data_folder) {
  
  # Internal function for the Shiny interface
  
  run_annotation_gui <- function() {
    
    ui <- fluidPage(
      titlePanel("GNPS Feature Based Molecular Networking Workflow Result Filtering"),
      sidebarLayout(
        sidebarPanel(
          checkboxInput(
            inputId = "do_annotation",
            label   = "Do you want to annotate your feature with the GNPS FBMNW result file ?",
            value   = FALSE
          ),
          conditionalPanel(
            condition = "input.do_annotation == true",
            br(),
            fileInput(
              inputId = "gnps_file",
              label   = "Upload the GNPS result file (.tsv, .csv or .xlsx)",
              accept  = c(".tsv", ".txt", ".csv", ".xlsx", ".xls")
            ),
            numericInput(
              inputId = "min_mqscore",
              label   = "Minimum MQScore",
              value   = 0.7,
              min     = 0,
              max     = 1,
              step    = 0.01
            ),
            numericInput(
              inputId = "max_ppm_error",
              label   = "Maximum |MZErrorPPM| allowed",
              value   = 10,
              min     = 0,
              step    = 1
            )
          ),
          br(),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4("Why filter your GNPS result file ?"),
          p("Once your exported MS2 spectra (.mgf/.msp) have been submitted to GNPS ",
            "(Feature-Based Molecular Networking), GNPS returns a result table listing (merged_results_with_gnps.tsv), for every ",
            "MS2 scan submitted, the candidate spectral library match(es) found (one or several hits ",
            "per scan). This step selects, for each scan, the single best candidate annotation."),
          br(),
          conditionalPanel(
            condition = "input.do_annotation == true",
            h4("Selection logic"),
            p("When several library hits are available for the same scan, hits without a compound ",
              "name are discarded, and the hit with the highest MQScore is kept."),
            br(),
            tags$b("Minimum MQScore :"),
            p("Hits with a MQScore below this threshold are discarded before selection."),
            br(),
            tags$b("Maximum |MZErrorPPM| :"),
            p("Hits with an absolute mass error (ppm) above this threshold are discarded before selection.")
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$submit, {
        
        if (!isTRUE(input$do_annotation)) {
          stopApp(list(do_annotation = FALSE))
        } else {
          if (is.null(input$gnps_file)) {
            showNotification("Please upload a GNPS result file first.", type = "error")
            return(NULL)
          }
          stopApp(list(
            do_annotation = TRUE,
            file_path     = input$gnps_file$datapath,
            file_name     = input$gnps_file$name,
            min_mqscore   = input$min_mqscore,
            max_ppm_error = input$max_ppm_error
          ))
        }
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  # Run the GUI and retrieve parameters
  
  annot_list <- run_annotation_gui()
  
  # Check if the user canceled
  
  if (is.null(annot_list)) {
    message("GNPS filtering canceled by user.")
    return(NULL)
  }
  
  # Check if the user chose to skip the filtering
  
  if (!isTRUE(annot_list$do_annotation)) {
    message("GNPS filtering skipped by user.")
    return(NULL)
  }
  
  
  # Read the GNPS result file
  
  ext <- tolower(tools::file_ext(annot_list$file_name))
  
  gnps_raw <- switch(
    ext,
    "xlsx" = readxl::read_excel(annot_list$file_path),
    "xls"  = readxl::read_excel(annot_list$file_path),
    "tsv"  = read.delim(annot_list$file_path, sep = "\t", check.names = FALSE, stringsAsFactors = FALSE),
    "txt"  = read.delim(annot_list$file_path, sep = "\t", check.names = FALSE, stringsAsFactors = FALSE),
    "csv"  = read.csv(annot_list$file_path, check.names = FALSE, stringsAsFactors = FALSE),
    stop("Unsupported file extension for the GNPS result file : ", ext)
  )
  gnps_raw <- as.data.frame(gnps_raw)
  
  required_cols <- c("#Scan#", "MQScore", "MZErrorPPM", "Compound_Name")
  missing_cols  <- setdiff(required_cols, colnames(gnps_raw))
  
  if (length(missing_cols) > 0) {
    stop("The uploaded file is missing expected GNPS columns : ", paste(missing_cols, collapse = ", "))
  }
  
  gnps_raw <- gnps_raw %>% dplyr::rename(feature_id = `#Scan#`)
  gnps_raw$feature_id <- as.integer(gnps_raw$feature_id)
  gnps_raw$MQScore    <- as.numeric(gnps_raw$MQScore)
  gnps_raw$MZErrorPPM <- as.numeric(gnps_raw$MZErrorPPM)
  
  message("GNPS result rows loaded : ", nrow(gnps_raw),
          "| Unique scans : ", length(unique(gnps_raw$feature_id)), "\n")
  
  
  # Filter out low-confidence / unnamed hits
  
  gnps_filtered <- gnps_raw %>%
    dplyr::filter(
      !is.na(Compound_Name), trimws(Compound_Name) != "",
      MQScore >= annot_list$min_mqscore,
      abs(MZErrorPPM) <= annot_list$max_ppm_error
    )
  
  if (nrow(gnps_filtered) == 0) {
    message("No GNPS hit passed the filtering thresholds. Nothing retained.")
    return(NULL)
  }
  
  
  # Select the single best hit per scan (highest MQScore)
  
  gnps_best <- gnps_filtered %>%
    dplyr::group_by(feature_id) %>%
    dplyr::arrange(dplyr::desc(MQScore), .by_group = TRUE) %>%
    dplyr::slice(1) %>%
    dplyr::ungroup()
  
  message("Scans with >=1 valid GNPS hit : ", length(unique(gnps_filtered$feature_id)), "\n")
  message("Scans retained (best hit kept) : ", nrow(gnps_best), "\n")
  
  
  # Export : filtered annotation table
  
  export_dir <- file.path(data_folder, "3_Annotation", "GNPS_FBMNW_annotation")
  dir.create(export_dir, recursive = TRUE, showWarnings = FALSE)
  
  write.csv(gnps_best, file.path(export_dir, "GNPS_FBMNW_annotation_table.csv"), row.names = FALSE)
  message("Annotation table exported : ", file.path(export_dir, "GNPS_FBMNW_annotation_table.csv"), "\n")
  
  
  # Save parameters
  
  param_dir <- file.path(param_folder, "3_Annotation", "GNPS_FBMNW_annotation")
  dir.create(param_dir, recursive = TRUE, showWarnings = FALSE)
  
  write_json(
    list(
      do_annotation = TRUE,
      gnps_file     = annot_list$file_name,
      min_mqscore   = annot_list$min_mqscore,
      max_ppm_error = annot_list$max_ppm_error
    ),
    pretty = TRUE, auto_unbox = TRUE,
    path = file.path(param_dir, "GNPS_FBMNW_annotation_Param.json")
  )
  
  
  # Return results
  
  gnps_best
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################


#' Function to filter the "Everything Bagel" GNPS2 result file and select
#'  the best hit per scan
#'
#' @param param_folder Folder path to save parameters
#' @param data_folder  Folder to save the filtered annotation table
#' @return Data frame with the filtered GNPS annotations (1 row / scan, renamed to "feature_id"),
#'         or NULL if the step was skipped/canceled by the user, or if nothing passed filtering.
#'

annotate_GNPS_EB <- function(param_folder, data_folder) {
  
  # Internal function for the Shiny interface
  
  run_annotation_gui <- function() {
    
    ui <- fluidPage(
      titlePanel("GNPS Everything Bagel Result Filtering"),
      sidebarLayout(
        sidebarPanel(
          checkboxInput(
            inputId = "do_annotation",
            label   = "Do you want to annotate your feature with the GNPS Everything Bagel result file ?",
            value   = FALSE
          ),
          conditionalPanel(
            condition = "input.do_annotation == true",
            br(),
            fileInput(
              inputId = "gnps_file",
              label   = "Upload the GNPS Everything Bagel (library_matches.tsv)",
              accept  = c(".tsv", ".txt", ".csv", ".xlsx", ".xls")
            ),
            numericInput(
              inputId = "min_cosine",
              label   = "Minimum cosine",
              value   = 0.7,
              min     = 0,
              max     = 1,
              step    = 0.01
            ),
            numericInput(
              inputId = "max_ppm_error",
              label   = "Maximum absolute precursor mass error (ppm)",
              value   = 10,
              min     = 0,
              step    = 1
            )
          ),
          br(),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          h4("Why filter your GNPS Everything Bagel result file ?"),
          p("Once your exported MS2 spectra (.mgf/.msp) have been submitted to GNPS2 ",
            "(Everything Bagel search), GNPS2 returns a result table listing (library_matches.tsv)), for every ",
            "MS2 scan submitted, the candidate spectral library match(es) found (one or several hits ",
            "per scan). This step selects, for each scan, the single best candidate annotation."),
          br(),
          conditionalPanel(
            condition = "input.do_annotation == true",
            h4("Selection logic"),
            p("When several library hits are available for the same scan, hits without a compound ",
              "name are discarded, and the hit with the highest cosine is kept."),
            br(),
            tags$b("Minimum cosine :"),
            p("Hits with a cosine below this threshold are discarded before selection."),
            br(),
            tags$b("Maximum absolute precursor mass error (ppm) :"),
            p("Hits with an absolute precursor mass error (ppm) above this threshold are discarded before selection. ",
              "The error is calculated relative to the library precursor m/z. The input delta_mz column is in Da.")
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      observeEvent(input$submit, {
        
        if (!isTRUE(input$do_annotation)) {
          stopApp(list(do_annotation = FALSE))
        } else {
          if (is.null(input$gnps_file)) {
            showNotification("Please upload a GNPS Everything Bagel result file first.", type = "error")
            return(NULL)
          }
          stopApp(list(
            do_annotation = TRUE,
            file_path     = input$gnps_file$datapath,
            file_name     = input$gnps_file$name,
            min_cosine    = input$min_cosine,
            max_ppm_error = input$max_ppm_error
          ))
        }
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  # Run the GUI and retrieve parameters
  
  annot_list <- run_annotation_gui()
  
  # Check if the user canceled
  
  if (is.null(annot_list)) {
    message("GNPS Everything Bagel filtering canceled by user.")
    return(NULL)
  }
  
  # Check if the user chose to skip the filtering
  
  if (!isTRUE(annot_list$do_annotation)) {
    message("GNPS Everything Bagel filtering skipped by user.")
    return(NULL)
  }
  
  
  # Read the GNPS result file
  
  ext <- tolower(tools::file_ext(annot_list$file_name))
  
  gnps_raw <- switch(
    ext,
    "xlsx" = readxl::read_excel(annot_list$file_path),
    "xls"  = readxl::read_excel(annot_list$file_path),
    "tsv"  = read.delim(annot_list$file_path, sep = "\t", check.names = FALSE, stringsAsFactors = FALSE),
    "txt"  = read.delim(annot_list$file_path, sep = "\t", check.names = FALSE, stringsAsFactors = FALSE),
    "csv"  = read.csv(annot_list$file_path, check.names = FALSE, stringsAsFactors = FALSE),
    stop("Unsupported file extension for the GNPS Everything Bagel result file : ", ext)
  )
  gnps_raw <- as.data.frame(gnps_raw)
  
  # Harmonize alternative column name
  
  if ("COMPOUND_NAME" %in% colnames(gnps_raw) && !"NAME" %in% colnames(gnps_raw)) {
    gnps_raw <- dplyr::rename(gnps_raw, NAME = COMPOUND_NAME)
  }
  
  required_cols <- c("query_scan", "cosine", "delta_mz", "NAME",
                     "query_precursor_mz", "library_precursor_mz")
  missing_cols  <- setdiff(required_cols, colnames(gnps_raw))
  
  if (length(missing_cols) > 0) {
    missing_cols[missing_cols == "NAME"] <- "COMPOUND_NAME (or NAME)"
    stop("The uploaded file is missing expected GNPS columns : ", paste(missing_cols, collapse = ", "))
  }
  
  gnps_raw <- gnps_raw %>% dplyr::rename(feature_id = query_scan, Compound_Name = NAME)
  gnps_raw$feature_id <- as.integer(gnps_raw$feature_id)
  gnps_raw$cosine     <- as.numeric(gnps_raw$cosine)
  gnps_raw$delta_mz   <- as.numeric(gnps_raw$delta_mz)
  gnps_raw$query_precursor_mz   <- suppressWarnings(as.numeric(gnps_raw$query_precursor_mz))
  gnps_raw$library_precursor_mz <- suppressWarnings(as.numeric(gnps_raw$library_precursor_mz))
  
  # Check precursor masses before calculating the mass error in ppm
  
  invalid_mz <- !is.finite(gnps_raw$query_precursor_mz) | gnps_raw$query_precursor_mz <= 0 |
    !is.finite(gnps_raw$library_precursor_mz) | gnps_raw$library_precursor_mz <= 0
  
  if (any(invalid_mz)) {
    stop("Invalid precursor m/z in ", sum(invalid_mz), " row(s). ",
         "Columns query_precursor_mz and library_precursor_mz must contain finite, positive numeric values.")
  }
  
  # delta_mz is in Da. Recompute ppm from the precursor masses without using the rounded delta_mz.
  
  gnps_raw$mass_error_ppm <- 1e6 *
    (gnps_raw$query_precursor_mz - gnps_raw$library_precursor_mz) /
    gnps_raw$library_precursor_mz
  
  message("GNPS Everything Bagel result rows loaded : ", nrow(gnps_raw),
          "| Unique scans : ", length(unique(gnps_raw$feature_id)), "\n")
  
  
  # Filter out low-confidence / unnamed hits
  
  gnps_filtered <- gnps_raw %>%
    dplyr::filter(
      !is.na(Compound_Name), trimws(Compound_Name) != "",
      cosine >= annot_list$min_cosine,
      abs(mass_error_ppm) <= annot_list$max_ppm_error
    )
  
  if (nrow(gnps_filtered) == 0) {
    message("No GNPS Everything Bagel hit passed the filtering thresholds. Nothing retained.")
    return(NULL)
  }
  
  
  # Select the single best hit per scan (highest cosine)
  
  gnps_best <- gnps_filtered %>%
    dplyr::group_by(feature_id) %>%
    dplyr::arrange(dplyr::desc(cosine), .by_group = TRUE) %>%
    dplyr::slice(1) %>%
    dplyr::ungroup()
  
  message("Scans with >=1 valid GNPS hit : ", length(unique(gnps_filtered$feature_id)), "\n")
  message("Scans retained (best hit kept) : ", nrow(gnps_best), "\n")
  
  
  # Export : filtered annotation table
  
  export_dir <- file.path(data_folder, "3_Annotation", "GNPS_EB_annotation")
  dir.create(export_dir, recursive = TRUE, showWarnings = FALSE)
  
  write.csv(gnps_best, file.path(export_dir, "GNPS_EB_annotation_table.csv"), row.names = FALSE)
  message("Annotation table exported : ", file.path(export_dir, "GNPS_EB_annotation_table.csv"), "\n")
  
  
  # Save parameters
  
  param_dir <- file.path(param_folder, "3_Annotation", "GNPS_EB_annotation")
  dir.create(param_dir, recursive = TRUE, showWarnings = FALSE)
  
  write_json(
    list(
      do_annotation = TRUE,
      gnps_file     = annot_list$file_name,
      min_cosine    = annot_list$min_cosine,
      max_ppm_error = annot_list$max_ppm_error,
      mass_error_formula = "1e6 * (query_precursor_mz - library_precursor_mz) / library_precursor_mz"
    ),
    pretty = TRUE, auto_unbox = TRUE,
    path = file.path(param_dir, "GNPS_EB_annotation_Param.json")
  )
  
  
  # Return results
  
  gnps_best
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################


#' Complete Annotation Pipeline Function
#'
#' @param data_folder Folder path to save results
#' @param param_folder Folder path to save parameters
#' @return List containing the annotated table results and parameters
#' 

perform_annotation_Compound_Discoverer <- function(feature_metadata, data_folder, param_folder) {
  
  options(shiny.maxRequestSize = 100 * 1024^2)  # 100 MB
  
  # Single Shiny UI gathering the annotation choice, file upload and all parameters
  
  ui <- fluidPage(
    titlePanel("Compound Discoverer Annotation"),
    sidebarLayout(
      sidebarPanel(
        checkboxInput("run_annotation", "Run Annotation ?", value = FALSE),
        
        conditionalPanel(
          condition = "input.run_annotation == true",
          fileInput("file", "Upload CSV or Excel file", accept = c(".csv", ".xlsx", ".xls")),
          helpText("The file must have those columns with the exact following names : Name, `Annot. Source: Predicted Compositions`, `Annot. Source: mzCloud Search`, `Annot. Source: mzVault Search`, `Annot. DeltaMass [ppm]`, `m/z`, `RT [min]`, MS2, `Reference Ion`"),
          numericInput("ppm", "Instrument resolution (ppm) :", value = 7, min = 0.1, step = 1),
          numericInput("mz_tol_ppm", "Maximum permitted m/z tolerance (ppm) :", value = 7, min = 1, step = 1),
          numericInput("rt_tol_sec", "Maximum permitted RT tolerance (sec) :", value = 30, min = 1, step = 1)
        ),
        br(),
        actionButton("submit", "Submit", class = "btn-success")
      ),
      
      mainPanel(
        h4("How annotations are transferred"),
        p("Compound Discoverer and this workflow perform feature detection and alignment independently. ",
          "Their feature identifiers therefore do not provide an exact one-to-one correspondence. ",
          "Annotations are transferred using proximity in m/z and retention time within the selected tolerances, ",
          "with the closest feature selected for each Compound Discoverer entry."),
        p("The script uses the annotation evidence exported by Compound Discoverer; ",
          "it does not compare MS/MS spectra again during this transfer. ",
          "Close or co-eluting features may remain ambiguous, so a transferred name is not an independent confirmation of identity."),
        hr(),
        conditionalPanel(
          condition = "!input.run_annotation",
          h4(tags$b("Annotation :")),
          p("Metabolomics annotation is the process of assigning putative or confirmed chemical identities to detected features based on spectral data, databases, and matching criteria.")
        ),
        conditionalPanel(
          condition = "input.run_annotation == true",
          h4("Preview of uploaded table :"),
          reactableOutput("preview"),
          hr(),
          h4("Parameter description"),
          tags$b("Instrument resolution (ppm)"),
          p("Resolution of your instrument in ppm."),
          tags$b("Maximum permitted m/z tolerance"),
          p("Allowed difference between the m/z values of your feature_metadata and the Compound Discoverer annotation."),
          tags$b("Maximum permitted RT tolerance"),
          p("Allowed difference in retention time (RT) between your feature_metadata and the Compound Discoverer annotation.")
        )
      )
    )
  )
  
  server <- function(input, output, session) {
    
    data_compound_table <- reactive({
      req(input$file)
      ext <- tools::file_ext(input$file$name)
      
      if (ext == "csv") {
        df <- read.csv(input$file$datapath, check.names = FALSE, stringsAsFactors = FALSE)
      } else if (ext %in% c("xlsx", "xls")) {
        df <- read_excel(input$file$datapath)
      } else {
        showNotification("Invalid file type. Please upload CSV or Excel.", type = "error")
        return(NULL)
      }
      
      required_cols <- c(
        "Name",
        "Annot. Source: Predicted Compositions",
        "Annot. Source: mzCloud Search",
        "Annot. Source: mzVault Search",
        "Annot. DeltaMass [ppm]",
        "m/z",
        "RT [min]",
        "MS2",
        "Reference Ion"
      )
      
      missing_cols <- setdiff(required_cols, colnames(df))
      
      if (length(missing_cols) > 0) {
        showNotification(
          paste("One or more requested columns are missing. Missing columns :", paste(missing_cols, collapse = " ; ")),
          type = "error"
        )
        return(NULL)
      }
      
      df[, required_cols, drop = FALSE]
    })
    
    output$preview <- reactable::renderReactable({
      req(data_compound_table())
      reactable(
        data_compound_table(),
        searchable = TRUE,
        sortable = TRUE,
        defaultPageSize = 15,
        highlight = TRUE,
        bordered = TRUE,
        rownames = FALSE
      )
    })
    
    observeEvent(input$submit, {
      
      if (!input$run_annotation) {
        stopApp(list(run_annotation = FALSE))
        return(invisible())
      }
      
      req(data_compound_table())
      
      stopApp(list(
        run_annotation = TRUE,
        data_compound   = data_compound_table(),
        ppm             = input$ppm,
        mz_tol_ppm      = input$mz_tol_ppm,
        rt_tol_sec      = input$rt_tol_sec
      ))
    })
    
  }
  
  annotation_inputs <- runApp(shinyApp(ui, server), launch.browser = TRUE)
  
  if (!annotation_inputs$run_annotation) {
    message("Annotation skipped by the user.")
    return(NULL)
  }
  
  data_compound        <- annotation_inputs$data_compound
  instrument_res       <- list(ppm = annotation_inputs$ppm)
  annotation_windows_params <- list(
    mz_tol_ppm = annotation_inputs$mz_tol_ppm,
    rt_tol_sec = annotation_inputs$rt_tol_sec
  )
  
  # Select useful columns
  
  data_compound <- data_compound %>%
    dplyr::filter(!is.na(Name), trimws(Name) != "", Name != "NA")
  
  # Filter by instrument resolution
  
  data_compound <- data_compound %>%
    filter(abs(`Annot. DeltaMass [ppm]`) <= instrument_res$ppm)
  
  # Filter on MS2
  
  data_compound <- data_compound %>%
    filter(MS2 == "DDA for preferred ion" |
             (MS2 == "DDA for other ion" & !is.na(`Reference Ion`) & `Reference Ion` != "[M+H]+1"))
  
  # Filter on annotation source
  
  data_compound <- data_compound %>%
    filter(rowSums(across(c(`Annot. Source: Predicted Compositions`, `Annot. Source: mzCloud Search`,
                            `Annot. Source: mzVault Search`), ~ .x == "Full match"), na.rm = TRUE) >= 1)
  
  # Add confidence level
  
  data_compound <- data_compound %>%
    mutate(Confidence_level = case_when(
      `Annot. Source: mzVault Search` == "Full match" ~ 1,
      `Annot. Source: mzCloud Search` == "Full match" ~ 2,
      `Annot. Source: Predicted Compositions` == "Full match" ~ 3,
      TRUE ~ NA_real_
    ))
  
  # Perform annotation matching
  
  mz_tol_ppm <- annotation_windows_params$mz_tol_ppm
  rt_tol_sec <- annotation_windows_params$rt_tol_sec
  
  # Prepare feature table
  
  feature_table <- feature_metadata[, c("feat_code", "mzmed", "rtmed")] %>%
    rownames_to_column(var = "feature_name") %>%
    transmute(
      Feature_name = feature_name,
      Feature_name_code = feat_code,
      mz = mzmed,
      rt_sec = rtmed
    )
  
  feature_table$Distance <- NA_real_
  feature_table$Matched_metabolite <- NA_character_
  feature_table$Confidence_level <- NA_real_
  feature_table$All_candidates <- vector("list", nrow(feature_table))
  
  # Match features to compounds
  
  for(i in seq_len(nrow(data_compound))) {
    
    Metabolite <- data_compound$Name[i]
    mz0 <- data_compound$`m/z`[i]
    rt0 <- data_compound$`RT [min]`[i] * 60  # in seconds
    conf_new <- data_compound$Confidence_level[i]
    
    mz_tol_abs <- mz0 * mz_tol_ppm / 1e6
    
    candidates <- which(
      abs(feature_table$mz - mz0) <= mz_tol_abs &
        abs(feature_table$rt_sec - rt0) <= rt_tol_sec
    )
    
    if(length(candidates) > 0) {
      
      # Add the annotated name to all candidate features
      
      for(cand in candidates) {
        feature_table$All_candidates[[cand]] <- c(feature_table$All_candidates[[cand]], Metabolite)
      }
      
      # Find the nearest match
      
      dist <- sqrt((abs(feature_table$mz[candidates] - mz0) / mz_tol_abs)^2 +
                     (abs(feature_table$rt_sec[candidates] - rt0) / rt_tol_sec)^2)
      
      nearest_index_in_candidates <- which.min(dist)
      nearest <- candidates[nearest_index_in_candidates]
      dnew <- dist[nearest_index_in_candidates]
      
      # Update feature table if better match
      
      if(is.na(feature_table$Distance[nearest]) ||
         conf_new < feature_table$Confidence_level[nearest] ||
         (conf_new == feature_table$Confidence_level[nearest] && dnew < feature_table$Distance[nearest])) {
        
        feature_table$Matched_metabolite[nearest] <- Metabolite
        feature_table$Distance[nearest] <- dnew
        feature_table$Confidence_level[nearest] <- conf_new
      }
    }
  }
  
  # Filter out non-annotated features
  
  feature_table <- feature_table %>% filter(!is.na(Matched_metabolite))
  
  
  # Prepare feature table for export
  
  feature_table_export <- feature_table
  feature_table_export$All_candidates <- sapply(feature_table_export$All_candidates, toString)
  
  # Save all results
  
  output_dir <- file.path(data_folder, "3_Annotation", "Compound_Discoverer_annotation")
  param_dir  <- file.path(param_folder, "3_Annotation", "Compound_Discoverer_annotation")
  
  dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
  dir.create(param_dir, recursive = TRUE, showWarnings = FALSE)
  
  
  write.csv(
    feature_table_export,
    file = file.path(output_dir, "CD_annotation.csv"),
    row.names = FALSE
  )
  
  # Save parameters
  
  write_json(
    list(
      instrument_res = instrument_res,
      annotation_windows = annotation_windows_params
    ),
    pretty = TRUE,
    auto_unbox = TRUE,
    path = file.path(param_dir, "CD_Annotation_parameters.json")
  )
  
  # Return results
  
  Annotation_results = list(
    Compound_Discoverer_annotation_results = feature_table_export,
    parameters = list(
      instrument_resolution = instrument_res$ppm,
      mz_tolerance = annotation_windows_params$mz_tol_ppm,
      rt_tolerance = annotation_windows_params$rt_tol_sec
    )
  )
  
  return(Annotation_results)
}


########################################################################################################################
########################################################################################################################
########################################################################################################################
########################################################################################################################
####################         STATISTICAL FUNCTIONS : Modules functions + Methods functions        ######################
########################################################################################################################
########################################################################################################################
######################################################################################################################## 


#' Main function to analyze all hypotheses
#' @param metadata_table Your metadata table with columns ("SampleNames", Hypothesis..., "PairedID)
#' @param pre_scaled_matrix Data Matrix without scaling (usually log transformed) : Samples * Features
#' @param Final_output Data matrix : without annotation (Features * Samples)
#' @param Final_output_annotated Data matrix : only with annotated features (Features * Samples)
#' @param Final_output_annotated_complete Data matrix : With both annotated and non-annotated features (Features * Samples)
#' @param Annotation_summary_table Annotation table (optional)
#' @param chart_folder File path to save charts
#' @param data_folder File path to save data files
#' @param param_folder File path to save parameters
#' @param outliers List of outlier samples to exclude
#' @param feature_metadata Feature metadata with native row IDs and a feat_code column, for M...T... display names
#' @param scaling_method Scaling choice returned by perform_data_scaling()
#' 


# Base structure

run_all_hypotheses <- function(metadata_table, pre_scaled_matrix, Final_output, Final_output_annotated = NULL, 
                               Final_output_annotated_complete = NULL, Annotation_summary_table = NULL,
                               chart_folder, data_folder, param_folder, outliers, feature_metadata = NULL,
                               scaling_method) {
  
  # Identify hypothesis columns
  
  hypo_cols <- grep("^Hypothesis", colnames(metadata_table), value = TRUE)
  
  
  select_hypotheses_gui <- function(hypotheses_vec) { 
    
    ui <- fluidPage(
      titlePanel("Select which hypotheses you want to be analyze :"),
      sidebarLayout(
        sidebarPanel(
          checkboxGroupInput(
            inputId = "selected_hypotheses",
            label = "Check the hypotheses to analyze :",
            choices = hypotheses_vec
          ),
          br(),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel()
      )
    )
    
    server <- function(input, output, session) {
      
      observeEvent(input$submit, {
        
        if(length(input$selected_hypotheses) == 0){
          showNotification("Please select at least one hypothesis.", type = "error")
          return()
        }
        
        stopApp(input$selected_hypotheses)
      })
      
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  selected_hypotheses <- select_hypotheses_gui(hypo_cols)
  
  if (is.null(selected_hypotheses)) {
    stop(paste("Operator canceled the hypothesis selector."))
  }
  
  # Main loop through each hypothesis
  
  for(hypo_name in selected_hypotheses) {
    
    
    message(paste("2_Processing hypothesis :", hypo_name))
    
    # Prepare data for this hypothesis
    
    hypo_data <- prepare_hypothesis_data(
      metadata_table = metadata_table,
      Final_output = Final_output,
      Final_output_annotated = Final_output_annotated,
      Final_output_annotated_complete = Final_output_annotated_complete,
      hypo_name = hypo_name,
      outliers = outliers,
      chart_folder = chart_folder,
      data_folder = data_folder,
      param_folder = param_folder,
      feature_metadata = feature_metadata
    )
    
    if (is.null(hypo_data)) {
      message(paste("Skipping hypothesis :", hypo_name))
      next
    }
    
    # Run all analyses for this hypothesis
    
    Hypothesis_Result <- run_hypothesis_analyses(hypo_data, pre_scaled_matrix, Annotation_summary_table,
                                                 chart_folder, data_folder, param_folder, scaling_method)
    
    # Global Statistical Summary
    
    run_global_stats_dashboard(Hypothesis_Result, Annotation_summary_table,
                               filename_hypo = hypo_data$filename_hypo,
                               data_folder = data_folder)
    
    # Data save
    
    if (!dir.exists(file.path(data_folder, "Hypothesis_RDS"))) {
      dir.create(file.path(data_folder, "Hypothesis_RDS"), recursive = TRUE)
    }
    
    pkgs <- intersect(c("xcms","pcaMethods","vegan","FactoMineR","ropls","ranger","ggplot2","ComplexHeatmap"),
                      loadedNamespaces())
    Hypothesis_Result$report_info <- list(
      hypo_name = hypo_data$hypo_name, matrix_choice = hypo_data$matrix_choice,
      versions = c(list(R = as.character(getRversion())), stats::setNames(
        lapply(pkgs, function(p) as.character(getNamespaceVersion(p))), pkgs)))
    
    saveRDS(object = Hypothesis_Result, file = file.path(data_folder, "Hypothesis_RDS",
                                                         paste0(hypo_data$filename_hypo,".rds")),
            compress = "xz")
    
    message(paste("Completed analysis for hypothesis :", hypo_name))
    
    
  }
}

#-------------------------------------------------------------------------------------------

# File paths creation

create_output_dirs <- function(chart_folder, data_folder, param_folder, filename_hypo) {
  
  # Create all necessary directories
  
  dirs <- list(
    unsup_chart = file.path(chart_folder, "4_Unsupervised_analyses", filename_hypo),
    unsup_data = file.path(data_folder, "4_Unsupervised_analyses", filename_hypo),
    unsup_param = file.path(param_folder, "4_Unsupervised_analyses", filename_hypo),
    sup_chart = file.path(chart_folder, "5_Supervised_analyses", filename_hypo),
    sup_data = file.path(data_folder, "5_Supervised_analyses", filename_hypo),
    sup_param = file.path(param_folder, "5_Supervised_analyses", filename_hypo)
  )
  
  # Create directories if they don't exist
  
  for(dir in dirs) {
    if(!dir.exists(dir)) {
      dir.create(dir, recursive = TRUE)
    }
  }
  
  # Subfolders
  
  unsupervised_sub <- c("PCA", "HCPC", "Heatmap")
  supervised_sub <- c("OPLS-DA", "PLS-DA", "Random_Forest", "Volcano_Plot")
  
  # Create unsupervised subfolders
  
  for(sub in unsupervised_sub){
    for(base in c(dirs$unsup_chart, dirs$unsup_data, dirs$unsup_param)){
      sub_path <- file.path(base, sub)
      if(!dir.exists(sub_path)){
        dir.create(sub_path)
      }
    }
  }
  
  # Create supervised subfolders
  
  for(sub in supervised_sub){
    for(base in c(dirs$sup_chart, dirs$sup_data, dirs$sup_param)){
      sub_path <- file.path(base, sub)
      if(!dir.exists(sub_path)){
        dir.create(sub_path)
      }
    }
  }
  
  return(dirs)
}


#-------------------------------------------------------------------------------------------

# Data preparation

prepare_hypothesis_data <- function(metadata_table, Final_output, Final_output_annotated = NULL,
                                    Final_output_annotated_complete = NULL, hypo_name, outliers, chart_folder,
                                    data_folder, param_folder, feature_metadata = NULL) {
  
  # Filter out NA values, and empty cases for this hypothesis
  
  metadata_hypo <- metadata_table[!is.na(metadata_table[[hypo_name]]) & base::trimws(metadata_table[[hypo_name]]) != "", ]
  
  # Create a readable folder name and group names
  
  
  get_filename_and_names_gui <- function(hypo_name, metadata_table) {
    
    if (!hypo_name %in% colnames(metadata_table)) {
      stop(paste0("Column '", hypo_name, "' not found in metadata_table"))
    }
    
    unique_vals <- sort(unique(metadata_table[[hypo_name]]))
    unique_vals <- as.character(unique_vals)
    
    # ---- Styles CSS ---------------------------------------------------
    app_css <- "
    body {
      background-color: #f7f8fa;
      font-family: -apple-system, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
    }
    .app-title {
      padding-bottom: 14px;
      margin-bottom: 20px;
      border-bottom: 2px solid #e1e5ea;
    }
    .app-title h2 {
      margin: 0;
      font-weight: 600;
      color: #2c3e50;
      font-size: 22px;
    }
    .well {
      background-color: #ffffff;
      border: 1px solid #e3e6e9;
      border-radius: 6px;
      box-shadow: none;
      padding: 18px;
    }
    .instructions-box {
      background-color: #ffffff;
      border: 1px solid #e3e6e9;
      border-radius: 6px;
      padding: 18px 22px;
    }
    h4 {
      color: #34495e;
      font-weight: 600;
      margin-top: 14px;
    }
    .group-badge {
      display: inline-block;
      background-color: #f1f3f5;
      color: #495057;
      border: 1px solid #dfe3e6;
      border-radius: 4px;
      padding: 3px 10px;
      margin: 3px 5px 3px 0;
      font-family: monospace;
      font-size: 13px;
    }
    #submit {
      width: 100%;
      font-weight: 500;
      padding: 8px;
      border-radius: 4px;
      margin-top: 8px;
    }
  "
    
    ui <- fluidPage(
      
      title = paste0(hypo_name),
      tags$head(tags$style(HTML(app_css))),
      
      div(class = "app-title",
          h2(paste0(hypo_name))
      ),
      
      sidebarLayout(
        
        sidebarPanel(
          width = 5,
          
          textInput("filename",
                    "File name :",
                    value = "Healthy_Treated"),
          
          tags$hr(),
          
          h4("New group names :"),
          
          uiOutput("rename_ui"),
          
          br(),
          
          actionButton("submit", "Submit", icon = icon("check"), class = "btn-success")
        ),
        
        mainPanel(
          width = 7,
          
          div(class = "instructions-box",
              
              h4("Instructions"),
              
              p("Please fill in the two fields on the left :"),
              
              tags$ul(
                tags$li(tags$b("File name :"), " name of the file where the statistical results will be saved (e.g. Healthy_Treated). Minimum 3 characters."),
                tags$li(tags$b("New group names :"), " display names for each group of the variable ", tags$b(hypo_name), " that will appear on your figures. You are under no obligation to change them.")
              ),
              
              tags$hr(),
              
              h4(paste0("Groups detected in '", hypo_name, "' :")),
              
              div(
                lapply(unique_vals, function(v) tags$span(class = "group-badge", v))
              )
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      
      output$rename_ui <- renderUI({
        tagList(
          lapply(seq_along(unique_vals), function(i) {
            textInput(
              inputId = paste0("rename_", i),
              label   = paste0(unique_vals[i], " \u2192"),
              value   = unique_vals[i]
            )
          })
        )
      })
      
      observeEvent(input$submit, {
        
        new_names <- vapply(seq_along(unique_vals), function(i) input[[paste0("rename_", i)]], character(1))
        
        if (nchar(input$filename) < 3) {
          showNotification("Please enter a filename containing at least 3 characters.", type = "error")
          return()
        }
        
        if (any(nchar(new_names) == 0)) {
          showNotification("Please fill in all group names (at least 1 character each).", type = "error")
          return()
        }
        
        stopApp(list(
          filename = input$filename,
          names    = new_names
        ))
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  filename_and_names <- get_filename_and_names_gui(hypo_name, metadata_hypo)
  if (is.null(filename_and_names)) return(NULL)
  
  # File name
  
  filename_hypo <- filename_and_names$filename
  
  # New Group Names
  
  old_g_names <- sort(unique(metadata_hypo[[hypo_name]]))
  new_g_names <- filename_and_names$names
  
  metadata_hypo[[hypo_name]] <- as.character(new_g_names[match(metadata_hypo[[hypo_name]], old_g_names)])
  
  # Sub-folders creation
  
  paths <- create_output_dirs(chart_folder, data_folder, param_folder, filename_hypo)
  
  # Matrix that will be used for statistical analysis
  
  run_stats_matrix_choice_gui <- function(hypo_name, Final_output, Final_output_annotated = NULL,
                                          Final_output_annotated_complete = NULL) {
    
    ui <- fluidPage(
      
      titlePanel(paste0("Select which matrix you want to use for your Statistical Analysis (Hypothesis : ", hypo_name, ")")),
      
      sidebarLayout(
        sidebarPanel(
          selectInput(
            inputId = "matrix_choice",
            label = "Choose the Matrix :",
            choices = c(
              "Without Annotation" = "Final_output",
              
              "With Annotation (Sub-matrix)" =
                "Final_output_annotated",
              
              "With Annotation (Complete matrix)" =
                "Final_output_annotated_complete"
            ),
            
            selected = "Final_output_annotated_complete"
          ),
          br(),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        
        mainPanel(
          h4("Matrix Description"),
          
          tags$b("Without Annotation"),
          p("Complete matrix with name code : M...T..."),
          
          tags$b("With Annotation (Sub-matrix)"),
          p("Sub-matrix only with features that had a match."),
          
          tags$b("With Annotation (Complete matrix)"),
          p("Complete matrix with features that had a match and name code without a match."))
      )
    )
    
    server <- function(input, output, session) {
      
      available_matrices <- list(
        Final_output = Final_output,
        Final_output_annotated = Final_output_annotated,
        Final_output_annotated_complete = Final_output_annotated_complete
      )
      
      observeEvent(input$submit, {
        if (is.null(available_matrices[[input$matrix_choice]])) {
          showNotification("The Selected matrix is not available.", type = "error")
        } else {
          stopApp(input$matrix_choice)
        }
      })
      
    }
    
    runApp(shinyApp(ui = ui, server = server), launch.browser = TRUE)
  }
  
  matrix_choice <- run_stats_matrix_choice_gui(hypo_name, Final_output, Final_output_annotated, Final_output_annotated_complete)
  if (is.null(matrix_choice)) return(NULL)
  
  # Matrix selection
  
  if (matrix_choice == "Final_output") {
    
    stats_matrix <- Final_output
    
  } else if (matrix_choice == "Final_output_annotated") {
    
    stats_matrix <- Final_output_annotated
    
  } else if (matrix_choice == "Final_output_annotated_complete") {
    
    stats_matrix <- Final_output_annotated_complete
    
  }
  
  # Preserve native IDs and the exact display names of the selected matrix
  
  if (matrix_choice == "Final_output") {
    feature_ids <- rownames(stats_matrix)
    if (is.null(feature_metadata) || !"feat_code" %in% colnames(feature_metadata)) {
      stop("Without Annotation requires feature_metadata with native row IDs and a feat_code column.")
    }
    feature_labels <- make.unique(as.character(feature_metadata$feat_code[
      match(feature_ids, rownames(feature_metadata))
    ]), sep = "_#")
  } else {
    if (!"feature_id" %in% colnames(stats_matrix)) {
      stop("The selected annotation matrix has no feature_id column. Recreate the annotation matrices.")
    }
    feature_ids <- as.character(stats_matrix[, "feature_id"])
    feature_labels <- rownames(stats_matrix)
  }
  
  feature_map <- data.frame(
    feature_id = feature_ids,
    feature_label = feature_labels,
    stringsAsFactors = FALSE
  )
  
  if (nrow(feature_map) == 0 || anyNA(feature_map) ||
      any(!nzchar(trimws(feature_map$feature_id))) ||
      any(!nzchar(trimws(feature_map$feature_label))) ||
      anyDuplicated(feature_map$feature_id) || anyDuplicated(feature_map$feature_label)) {
    stop("Feature mapping requires non-empty, unique native IDs and display names.")
  }
  
  rownames(stats_matrix) <- feature_map$feature_label
  
  # Filter matrix to keep only relevant samples
  
  hypothesis_groups <- unique(metadata_hypo[[hypo_name]])
  samples_to_keep <- intersect(colnames(stats_matrix),
                               setdiff(metadata_hypo$SampleName, outliers$Sample))
  metadata_hypo <- metadata_hypo[match(samples_to_keep, metadata_hypo$SampleName), , drop = FALSE]
  
  # Check actual sample counts after exclusions and matrix selection
  
  group_counts <- table(factor(metadata_hypo[[hypo_name]], levels = hypothesis_groups))
  
  if(nrow(metadata_hypo) < 6 || any(group_counts < 3)) {
    warning(paste0("Skipping hypothesis : ", hypo_name,
                   " - at least 6 samples in total and 3 per group are required after exclusions. Retained : ",
                   nrow(metadata_hypo), " total; ",
                   paste(names(group_counts), group_counts, sep = " = ", collapse = ", ")))
    return(NULL)
  }
  
  # Unsupervised Matrix
  
  stats_matrix <- stats_matrix[, samples_to_keep, drop = FALSE]
  stats_matrix <- t(stats_matrix) # Samples * Features
  stats_matrix_unsup <- stats_matrix
  
  # Supervised Matrix : Adding Group identification
  
  stats_matrix_sup <- as.data.frame(stats_matrix, check.names = FALSE) %>%
    rownames_to_column(var = "Sample") %>%
    left_join(metadata_hypo[, c("SampleName", hypo_name)], by = c("Sample" = "SampleName")) %>%
    column_to_rownames(var = "Sample")
  
  stats_matrix_sup <- stats_matrix_sup[!is.na(stats_matrix_sup[[hypo_name]]) &
                                         base::trimws(stats_matrix_sup[[hypo_name]]) != "", ]   # NA removing and empty cases
  
  
  return(list(
    hypo_name = hypo_name,
    metadata_hypo = metadata_hypo,
    groups = unique(metadata_hypo[[hypo_name]]),
    stats_matrix_unsup = stats_matrix_unsup,
    stats_matrix_sup = stats_matrix_sup,
    paths = paths,
    matrix_choice = matrix_choice,
    feature_map = feature_map,
    filename_hypo = filename_hypo
  ))
}

#-------------------------------------------------------------------------------------------

# Analysis Function

run_hypothesis_analyses <- function(hypo_data, pre_scaled_matrix, Annotation_summary_table, chart_folder,
                                    data_folder, param_folder, scaling_method) {
  
  # Unpack data
  
  hypo_name <- hypo_data$hypo_name
  metadata_hypo <- hypo_data$metadata_hypo
  groups <- hypo_data$groups
  stats_matrix_unsup <- hypo_data$stats_matrix_unsup
  stats_matrix_sup <- hypo_data$stats_matrix_sup
  matrix_choice <- hypo_data$matrix_choice
  paths <- hypo_data$paths
  
  
  # Align non-scaled values once, using native IDs rather than rounded labels
  
  feature_map <- hypo_data$feature_map
  
  if (is.null(feature_map) ||
      !all(c("feature_id", "feature_label") %in% colnames(feature_map)) ||
      nrow(feature_map) == 0 || anyNA(feature_map) ||
      any(!nzchar(trimws(feature_map$feature_id))) ||
      any(!nzchar(trimws(feature_map$feature_label))) ||
      anyDuplicated(feature_map$feature_id) || anyDuplicated(feature_map$feature_label) ||
      !identical(feature_map$feature_label, colnames(stats_matrix_unsup))) {
    stop("Missing or inconsistent feature mapping. Prepare the hypothesis data again.")
  }
  
  feature_positions <- match(feature_map$feature_id, colnames(pre_scaled_matrix))
  
  if (anyDuplicated(colnames(pre_scaled_matrix)) || anyNA(feature_positions)) {
    stop("Cannot match selected features to unique native IDs in pre_scaled_matrix. Recreate annotations from the matrices before annotation.")
  }
  
  pre_scaled_matrix <- pre_scaled_matrix[, feature_positions, drop = FALSE]
  colnames(pre_scaled_matrix) <- feature_map$feature_label
  
  # PLS/OPLS learn scaling within each training set, using the selected method.
  stats_matrix_pls <- as.data.frame(
    pre_scaled_matrix[rownames(stats_matrix_sup), , drop = FALSE], check.names = FALSE
  )
  stats_matrix_pls[[hypo_name]] <- stats_matrix_sup[[hypo_name]]
  
  # Function to choose the color palette for the groups
  
  get_pca_palette <- function(groups, n_palette_steps = 50) {
    
    groups <- groups
    
    ui <- fluidPage(
      titlePanel("Color selector :"),
      
      sidebarLayout(
        sidebarPanel(
          selectInput("palette", "Viridis Palette :",
                      choices = c("viridis","turbo","magma","plasma",
                                  "inferno","cividis","rocket","mako"),
                      selected = "turbo"),
          br(),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        
        mainPanel(
          h4("Palette preview :"),
          uiOutput("palette_preview"),
          hr(),
          h4("Assign colors to groups :"),
          uiOutput("color_inputs")
        )
      )
    )
    
    server <- function(input, output, session) {
      
      # Reactive Palette
      
      palette_colors <- reactive({
        viridisLite::viridis(
          n = n_palette_steps,
          option = input$palette
        )
      })
      
      # Full palette with labels shown below
      
      output$palette_preview <- renderUI({
        cols <- palette_colors()
        tagList(
          div(
            style="display:flex;flex-wrap:wrap;align-items:flex-end;",
            lapply(seq_along(cols), function(i) {
              div(
                style="display:flex;flex-direction:column;align-items:center;margin:1px;",
                div(
                  style=paste0(
                    "width:25px;height:25px;background:", cols[i],
                    ";margin:1px;border-radius:5px;"
                  )
                ),
                span(style="font-size:12px;", i)
              )
            })
          )
        )
      })
      
      # Inputs per group
      
      output$color_inputs <- renderUI({
        
        cols <- palette_colors()
        default_idx <- round(seq(1, n_palette_steps, length.out = length(groups)))
        
        tagList(
          lapply(seq_along(groups), function(i) {
            fluidRow(
              column(
                6,
                selectInput(
                  inputId = paste0("col_", i),
                  label = groups[i],
                  choices = seq_along(cols),       
                  selected = default_idx[i]
                )
              ),
              column(
                6,
                uiOutput(paste0("preview_", i))
              )
            )
          })
        )
      })
      
      # Individual Preview per group
      
      for (i in seq_along(groups)) {
        local({
          i_local <- i
          output[[paste0("preview_", i_local)]] <- renderUI({
            idx <- as.numeric(input[[paste0("col_", i_local)]])
            cols <- palette_colors()
            col <- cols[idx]
            div(
              style = paste0(
                "width:40px;height:25px;background:", col,
                ";border:1px solid #333;border-radius:4px;margin-top:25px;"
              )
            )
          })
        })
      }
      
      # Submit
      
      observeEvent(input$submit, {
        selected_idx <- sapply(seq_along(groups), function(i) {
          as.numeric(input[[paste0("col_", i)]])
        })
        cols <- palette_colors()
        selected_colors <- cols[selected_idx]
        names(selected_colors) <- groups
        
        stopApp(selected_colors)  
        
      })
      
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  chosen_color <- get_pca_palette(groups, 100)      
  
  #---------------------------- Unsupervised analyses
  
  PCA_res <- run_pca_analysis(stats_matrix_unsup, metadata_hypo, hypo_name, paths, chosen_color)
  
  HCPC_res <- run_hcpc_analysis(stats_matrix_unsup, hypo_name, paths, chosen_color, PCA_res$Hypo_coords, PCA_res$tab_pca)
  
  HEATMAP_res <- run_heatmap_analysis(stats_matrix_unsup, metadata_hypo, hypo_name, paths, chosen_color)
  
  
  #-------------------------- Supervised analyses
  
  # Function to choose the VIP score treshold
  
  get_VIP_score_threshold <- function() {
    
    ui <- fluidPage(
      titlePanel("Selecting the minimum score for a variable to be considered as a VIP (OPLS-DA and PLS-DA)"),
      
      sidebarLayout(
        sidebarPanel(
          
          numericInput(
            inputId = "VIP_threshold",
            label = "Choose the VIP-score threshold :",
            value = 2,
            min = 0,
            max = 5,
            step = 0.5
          ),
          
          br(),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        
        mainPanel(
          
          h4("VIP Score Threshold — Usage & Impact on the Volcano Plot"),
          
          wellPanel(
            style = "background-color: #f0f7ff; border-left: 4px solid #2196F3; padding: 15px;",
            
            h4(icon("info-circle"), " What is a VIP score?",
               style = "color: #1565C0; margin-top: 0;"),
            
            p("The", strong("Variable Importance in Projection (VIP)"), "score quantifies the contribution
       of each feature to the group discrimination captured by the",
              strong("PLS-DA and OPLS-DA"), "predictive component.",
              "A VIP ≥ 1 is conventionally considered relevant ; a threshold of",
              strong("≥ 2"), "is more conservative and selects only the most discriminant features.")
          ),
          
          hr(),
          
          h4(icon("chart-bar"), " Two complementary Volcano Plot strategies"),
          
          p("The statistical testing pipeline runs two parallel analyses on the same dataset :"),
          
          fluidRow(
            
            column(6,
                   wellPanel(
                     style = "border-left: 4px solid #4CAF50;",
                     h5(icon("check-circle"), strong(" All features — Global univariate analysis"),
                        style = "color: #2E7D32;"),
                     p("Statistical tests (Linear Mixed Model: paired data / Wilcoxon: non-paired data) are applied to ",
                       strong("all detected features"),
                       ". P-values are then adjusted using the Benjamini-Hochberg (BH) multiple testing correction across the full feature set."),
                     tags$ul(
                       tags$li("All features tested without VIP pre-selection"),
                       tags$li("Higher multiple testing penalty"),
                       tags$li("BH correction across the full tested feature set")
                     )
                   )
            ),
            
            column(6,
                   wellPanel(
                     style = "border-left: 4px solid #FF9800;",
                     h5(icon("filter"), strong(" VIP pre-filtered — Exploratory"),
                        style = "color: #E65100;"),
                     p("Tests are restricted to features with",
                       strong("VIP ≥ selected threshold"),
                       "from PLS-DA and/or OPLS-DA, then BH correction is applied within this reduced set."),
                     tags$ul(
                       tags$li("Reduced multiple testing burden"),
                       tags$li("Fewer tests → less stringent BH correction → more features reach significance"),
                       tags$li(strong("Risk of false positives"), 
                               " inflated by the feature pre-selection bias (double-dipping)"),
                     )
                   )
            )
          ),
          
          hr(),
          
          wellPanel(
            style = "background-color: #fff8e1; border-left: 4px solid #FFC107;",
            h5(icon("exclamation-triangle"), strong(" Interpretation guidance"),
               style = "color: #F57F17; margin-top: 0;"),
            tags$ul(
              tags$li(strong("Significant in both strategies → "),
                      "candidate supported by both analyses of the same dataset."),
              tags$li(strong("Significant in exploratory only → "),
                      "weak signal, requires independent validation before any biological conclusion."),
              tags$li(strong("Significant in global univariate analysis only → "),
                      "feature associated with the group comparison, not selected by the VIP threshold.")
            )
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      
      # Return the value when Submit is clicked
      
      observeEvent(input$submit, {
        stopApp(input$VIP_threshold)
      })
    }
    
    # Launch Shiny app
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
    
  }
  
  VIP_score_threshold <- get_VIP_score_threshold()
  
  PLSDA_res <- run_plsda_analysis(stats_matrix_pls, hypo_name, paths, chosen_color,
                                  VIP_score_threshold, scaling_method)
  
  OPLSDA_res <- run_oplsda_analysis(stats_matrix_pls, hypo_name, paths, chosen_color,
                                    VIP_score_threshold, scaling_method)
  
  RF_res <- run_RF_analysis(stats_matrix_sup, hypo_name, paths)
  
  VOLCANO_res <- run_volcano_analysis(pre_scaled_matrix, matrix_choice, metadata_hypo, hypo_name,
                                      paths, PLSDA_res$vip, OPLSDA_res$vip, Annotation_summary_table)
  
  VIP_plot_res <- run_vip_summary_plot(
    pre_scaled_matrix, matrix_choice, metadata_hypo, hypo_name,
    paths, chosen_color, PLSDA_res$all_vip, OPLSDA_res$all_vip, Annotation_summary_table)
  
  VIP_boxplot_res <- run_vip_boxplot(pre_scaled_matrix, matrix_choice, metadata_hypo, hypo_name,
                                     paths, chosen_color, PLSDA_res$all_vip, OPLSDA_res$all_vip,
                                     Annotation_summary_table, VOLCANO_res)
  
  VIP_heatmap_res <- run_vip_heatmap(stats_matrix_sup, matrix_choice, metadata_hypo, hypo_name,
                                     paths, chosen_color, PLSDA_res$all_vip, OPLSDA_res$all_vip,
                                     Annotation_summary_table, VOLCANO_res)
  
  
  # Return list
  
  return(list(
    PCA = PCA_res,
    HCPC = HCPC_res,
    HEATMAP = HEATMAP_res,
    PLSDA = PLSDA_res,
    OPLSDA = OPLSDA_res,
    VIP_plot = VIP_plot_res,
    VIP_boxplot = VIP_boxplot_res,
    VIP_heatmap = VIP_heatmap_res,
    RF = RF_res,
    VOLCANO = VOLCANO_res,
    colors = chosen_color
  ))
}


#-------------------------------------------------------------------------------------------


########################################################################################################################
######################          STATISTICAL FUNCTIONS : UNSUPERVISED ANALYSIS              #############################
########################################################################################################################


#-------------------------------------------------------------------------------------------

#' Perform Principal Component Analysis (PCA) 
#'
#' @param stats_matrix Input data matrix centered and scaled : Samples * Features
#' @param metadata_hypo Metadata table containing sample information : columns ("SampleName", hypo_name)
#' @param hypo_name Name of the hypothesis currently being analysed (chr)
#' @param paths Output paths for saving results (list of chr)
#' @param chosen_color Colours associated with each group name in the hypothesis currently being tested (Named chr)
#' @return List containing PCA results and plot


run_pca_analysis <- function(stats_matrix, metadata_hypo, hypo_name, paths, chosen_color) {
  
  # --- Remove near-zero variance -------------------------------------------
  
  nzv <- nearZeroVar(stats_matrix, names = TRUE)
  if (length(nzv) > 0) {
    message(sprintf("PCA — %d feature(s) removed due to near-zero variance.", length(nzv)))
    stats_matrix <- stats_matrix[, !colnames(stats_matrix) %in% nzv]
  }
  
  # Join metadata once
  
  group_vec <- setNames(
    metadata_hypo[[hypo_name]][match(rownames(stats_matrix), metadata_hypo$SampleName)],
    rownames(stats_matrix)
  )
  
  samples_with_group <- rownames(stats_matrix)[!is.na(group_vec)]
  matrix_filtered    <- stats_matrix[samples_with_group, , drop = FALSE]
  group_filtered     <- as.factor(group_vec[samples_with_group])
  
  # ── UI ────────────────────────────────────────────────────────────────────
  
  ui <- fluidPage(
    titlePanel(paste0("PCA — ", hypo_name)),
    sidebarLayout(
      sidebarPanel(
        
        h4("Axes"),
        uiOutput("axis_selectors"),
        
        hr(),
        h4("Display options"),
        # Toggle display of the PERMANOVA stats annotation (F-value/R2/p-value) on the plot
        checkboxInput("show_stats",    "Show metrics (F-value/R²/p-value)", value = TRUE),
        checkboxInput("show_ellipses", "Confidence ellipses (95%)", value = TRUE),
        checkboxInput("show_labels",   "Sample labels",             value = FALSE),
        
        hr(),
        h4("Export"),
        # Custom filename : if left empty, the automatic name is used instead
        textInput("fig_name", "File name (without extension)", value = ""),
        actionButton("export_fig", "Save figure", class = "btn-primary"),
        textOutput("export_status"),
        hr(),
        actionButton("save", "Continue", class = "btn-success")
      ),
      mainPanel(plotOutput("pca_plot", height = "75vh"))
    )
  )
  
  # ── Server ────────────────────────────────────────────────────────────────
  
  server <- function(input, output, session) {
    
    # Exportation safety
    
    fig_exported <- reactiveVal(FALSE)
    export_msg   <- reactiveVal("")
    
    # Select the number of components using the existing cross-validation.
    pca_result <- reactive({
      res_quality <- pcaMethods::pca(
        matrix_filtered,
        method = if (any(is.na(matrix_filtered))) "rnipals" else "svd",
        nPcs   = min(10L, ncol(matrix_filtered) - 1L),
        cv     = "q2", scale = "none", center = FALSE
      )
      
      pcaMethods::pca(
        matrix_filtered,
        method = if (any(is.na(matrix_filtered))) "rnipals" else "svd",
        nPcs   = pmax(which.max(res_quality@cvstat), 2L),
        scale  = "none", center = FALSE
      )
    })
    
    # Axis selectors — updated dynamically based on number of components
    
    output$axis_selectors <- renderUI({
      n_pcs      <- ncol(pcaMethods::scores(pca_result()))
      pc_choices <- setNames(seq_len(n_pcs), paste0("PC", seq_len(n_pcs)))
      tagList(
        selectInput("pc_x", "X axis :", choices = pc_choices, selected = 1),
        selectInput("pc_y", "Y axis :", choices = pc_choices, selected = 2)
      )
    })
    
    # Scores + group info
    
    tab_pca <- reactive({
      
      req(input$pc_x, input$pc_y)
      
      scores_m <- pcaMethods::scores(pca_result())
      pc_x     <- as.integer(input$pc_x)
      pc_y     <- as.integer(input$pc_y)
      
      data.frame(
        PCx    = scores_m[, pc_x],
        PCy    = scores_m[, pc_y],
        Sample = rownames(scores_m),
        Group  = group_filtered[rownames(scores_m)]
      )
    })
    
    # PERMANOVA
    
    permanova_stats <- reactive({
      
      req(input$pc_x, input$pc_y)
      
      scores_m <- pcaMethods::scores(pca_result())
      groups   <- group_filtered[rownames(scores_m)]
      
      if (length(unique(groups)) < 2L || any(table(groups) < 2L))
        return(NULL)
      
      res <- vegan::adonis2(
        vegan::vegdist(scores_m, method = "euclidean") ~ groups,
        permutations = 1000
      )
      
      list(f_value = res$F[1], p_value = res$`Pr(>F)`[1], r_squared = res$R2[1],
           n_permutations = NROW(attr(res, "F.perm")))
      # R2      : proportion of total variance in dissimilarity explained by the factor.
      # p-value : probability of observing such clustering by chance if groups had no effect.
    })
    
    # ── Plot Creation ────────────────────────────────────────────────────────
    
    plot_reactive <- reactive({
      
      req(input$pc_x, input$pc_y)
      
      res     <- pca_result()
      df_plot <- tab_pca()
      stats   <- permanova_stats()
      pc_x    <- as.integer(input$pc_x)
      pc_y    <- as.integer(input$pc_y)
      
      df_plot$Group <- factor(df_plot$Group, levels = names(chosen_color))
      
      p <- ggplot(df_plot, aes(x = PCx, y = PCy, fill = Group, colour = Group)) +
        geom_point(size = 4.5, shape = 21, stroke = 1.2, alpha = 0.9, colour = "black") +
        scale_fill_manual(values   = chosen_color) +
        scale_colour_manual(values = chosen_color) +
        labs(
          x      = paste0("PC", pc_x, " (", round(res@R2[pc_x] * 100, 1), "%)"),
          y      = paste0("PC", pc_y, " (", round(res@R2[pc_y] * 100, 1), "%)"),
          fill   = "", colour = ""
        ) +
        theme_classic() +
        theme(
          legend.key.size      = unit(0.4, "cm"),
          plot.margin          = margin(10, 10, 10, 10),
          legend.position      = c(0.97, 0.99),
          legend.justification = c(1, 1),
          legend.text          = element_text(size = 14),
          axis.title.x         = element_text(size = 18, face = "bold", margin = margin(t = 12)),
          axis.title.y         = element_text(size = 18, face = "bold", margin = margin(r = 12)),
          axis.text            = element_text(size = 13),
          panel.grid.major     = element_blank(),
          panel.grid.minor     = element_blank(),
          panel.border         = element_rect(color = "black", fill = NA, linewidth = 0.8),
          axis.line            = element_blank(),
          axis.ticks           = element_line(color = "black", linewidth = 0.8),
          axis.ticks.length    = unit(-6, "pt")
        ) +
        coord_cartesian(clip = "off")
      
      if (input$show_ellipses)
        p <- p + stat_ellipse(
          aes(group = Group), level = 0.95,
          linetype = "solid", linewidth = 0.8, alpha = 0.05,
          geom = "polygon", show.legend = FALSE
        )
      
      if (input$show_labels)
        p <- p + ggrepel::geom_text_repel(
          aes(label = Sample), size = 3, max.overlaps = 30, show.legend = FALSE
        )
      
      # Stats annotation is optional : lets the operator export a clean figure
      # without metrics for publication purposes
      if (!is.null(stats) && isTRUE(input$show_stats))
        p <- p + annotate(
          "label", x = Inf, y = -Inf, hjust = 1.05, vjust = -0.3,
          label = paste0(
            "F-value : ", round(stats$f_value,   3), "\n",
            "R²      : ", round(stats$r_squared, 3), "\n",
            "p-value : ", format_perm_p(stats$p_value, plot = TRUE)
          ),
          size = 4.5, fill = alpha("white", 0.6)
        )
      p
    })
    
    output$pca_plot      <- renderPlot({ plot_reactive() })
    output$export_status <- renderText({ export_msg() })
    
    # ── Export figure ────────────────────────────────────────────────────────
    
    observeEvent(input$export_fig, {
      
      req(input$pc_x, input$pc_y)
      
      pc_x <- as.integer(input$pc_x)
      pc_y <- as.integer(input$pc_y)
      
      # ── Add suffix if sample labels are displayed ─────────────────────────
      label_suffix <- if (isTRUE(input$show_labels)) "_labelled" else ""
      
      # ── Filename : the one typed by the operator, otherwise the automatic name ─
      custom_name <- trimws(input$fig_name)
      
      if (nzchar(custom_name)) {
        # Strip a possible ".pdf" extension already typed by the user
        custom_name <- sub("\\.pdf$", "", custom_name, ignore.case = TRUE)
        fig_name <- paste0(custom_name, ".pdf")
      } else {
        fig_name <- paste0("PCA_", hypo_name, "_PC", pc_x, "vsPC", pc_y, label_suffix, ".pdf")
      }
      
      fig_path <- file.path(paths$unsup_chart, "PCA", fig_name)
      
      ggsave(fig_path, plot = plot_reactive(), width = 10, height = 10, bg = "white")
      
      fig_exported(TRUE)
      export_msg(paste0("✔ Saved : ", fig_name))
    })
    
    # ── Continue & exit ──────────────────────────────────────────────────────
    
    observeEvent(input$save, {
      
      # Safety : at least one figure must have been exported
      
      if (!fig_exported()) {
        showNotification(
          "⚠ Please export at least one figure before continuing.",
          type     = "warning",
          duration = 4
        )
        return()
      }
      
      p        <- plot_reactive()
      res      <- pca_result()
      scores_m <- pcaMethods::scores(res)
      
      params <- list(
        pc_x          = as.integer(input$pc_x),
        pc_y          = as.integer(input$pc_y),
        n_permutations = permanova_stats()$n_permutations,
        show_stats    = input$show_stats,
        show_ellipses = input$show_ellipses,
        show_labels   = input$show_labels
      )
      
      saveRDS(res, file.path(paths$unsup_data, "PCA", paste0("PCA_model_", hypo_name, ".rds")))
      
      write.csv(
        tab_pca(),
        file.path(paths$unsup_data, "PCA", paste0("PCA_", hypo_name, "_df.csv")),
        row.names = TRUE
      )
      
      jsonlite::write_json(
        params,
        file.path(paths$unsup_data, "PCA", paste0("PCA_", hypo_name, "_params.json")),
        pretty = TRUE, auto_unbox = TRUE
      )
      
      stopApp(list(
        model       = res,
        plot        = p,
        tab_pca     = tab_pca(),
        Hypo_coords = scores_m[tab_pca()$Sample, , drop = FALSE],
        stats       = permanova_stats(),
        parameters  = params
      ))
    })
  }
  
  runApp(shinyApp(ui, server), launch.browser = TRUE)
}

#-------------------------------------------------------------------------------------------

#' Perform Hierarchical Clustering on Principal Components (HCPC) 
#'
#' @param hypo_name Name of the hypothesis currently being analysed (chr)
#' @param paths Output paths for saving results (list of chr)
#' @param chosen_color Colours associated with each group name in the hypothesis currently being tested (Named chr)
#' @param coords Coordinates of the PCA components for the samples in the hypothesis under test 
#' @param tab_PCA Coordinates of the PCA components for the samples in the hypothesis under test + 1 column with Group identification
#' @return List containing HCPC results and plot
#' 

run_hcpc_analysis <- function(stats_matrix, hypo_name, paths, chosen_color, coords, tab_pca){
  
  # HCPC will not be performed if NA in data
  
  if(any(is.na(stats_matrix))){
    # NULL return 
    return(NULL)
  }
  
  ######################################  Clustering  #############################
  
  # Function to determine the distance and clustering methods for the HCPC
  
  select_HCPC_methods_gui <- function() {
    
    ui <- fluidPage(
      titlePanel("Clustering Parameters Selector for the HCPC"),
      sidebarLayout(
        sidebarPanel(
          selectInput("dist_method",
                      "Distance method (dist)",
                      choices = c("euclidean", "manhattan", "maximum", "canberra", "minkowski"),
                      selected = "euclidean"),
          br(),
          
          selectInput("hclust_method",
                      "Hierarchical clustering method (hclust)",
                      choices = c("ward.D", "ward.D2", "complete", "average", "single", "centroid"),
                      selected = "ward.D2"),
          br(),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        
        mainPanel(
          h3("Parameter Description"),
          
          tabsetPanel(
            tabPanel(title = "Distance method",
                     br(),
                     p("Definition : Defines how dissimilarity between samples is computed."),
                     br(),
                     
                     tags$b("Euclidean"),
                     p("Standard geometric distance. Sensitive to scale and large values."),
                     
                     tags$b("Manhattan"),
                     p("Sum of absolute differences. More robust to outliers than Euclidean distance."),
                     
                     tags$b("Maximum"),
                     p("Uses the largest absolute difference across variables. Focuses on the most divergent feature."),
                     
                     tags$b("Canberra"),
                     p("Weighted distance giving more importance to small values. Sensitive to noise and zeros."),
                     
                     tags$b("Minkowski"),
                     p("Generalized distance including Euclidean and Manhattan as special cases.")
            ),
            
            tabPanel(title = "Hierarchical clustering method",
                     br(),
                     p("Definition : Defines how clusters are merged during hierarchical clustering."),
                     br(),
                     
                     tags$b("Ward.D2"),
                     p("Minimizes the increase in within-cluster variance. Recommended for quantitative data and compatible with Euclidean distance."),
                     
                     tags$b("Ward.D"),
                     p("Older implementation of Ward criterion. Less consistent than Ward.D2 and generally not recommended."),
                     
                     tags$b("Complete"),
                     p("Uses the maximum distance between clusters. Produces compact and well-separated clusters."),
                     
                     tags$b("Average"),
                     p("Uses the average distance between all pairs of observations. Provides balanced clustering."),
                     
                     tags$b("Single"),
                     p("Uses the minimum distance between clusters. Sensitive to chaining effects."),
                     
                     tags$b("Centroid"),
                     p("Uses the distance between cluster centroids. Can lead to inversions in dendrogram structure.")
                     
            )
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      
      observeEvent(input$submit, {
        
        if (input$hclust_method == "ward.D2" && input$dist_method != "euclidean") {
          showNotification("Ward.D2 requires euclidean distance", type = "error")
          return()
        }
        
        stopApp(list(
          dist_method = input$dist_method,
          hclust_method = input$hclust_method
        ))
      })
      
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  HCPC_methods <- select_HCPC_methods_gui()
  
  # Distance Calculation
  
  dist_matrix <- dist(coords, method = HCPC_methods$dist_method)
  
  # Euclidean: The most common distance, measures the length of a straight line segment between two points; suitable for continuous and well-balanced data.
  # Manhattan️: Sum of absolute differences on each dimension (grid movements, such as in a city); useful if the variables have different scales.
  # Minkowski: Generalisation of the previous two with a power parameter p, adjusts between Euclidean (p=2) and Manhattan (p=1).
  
  # Hierarchical Clustering
  
  hclust_res <- hclust(dist_matrix, method = HCPC_methods$hclust_method)
  
  # ward.D️: Minimises intra-cluster variance at each merger ; produces compact and balanced clusters.
  # complete: Distance between two clusters = maximum distance between their points; favours well-separated clusters.
  # single: Minimum distance between two clusters; forms chains of points (risk of ‘snake’ effect).
  # average: Average distance between all points in both clusters; balance between complete and single.
  
  ############################## HCPC Creation ###########################################
  
  # Extracting data from the dendrogram
  
  dendro <- dendro_data(hclust_res)
  
  # Labelling
  
  dendro_labels <- dendro$labels
  
  # Add group information to labels
  
  dendro_labels <- dendro_labels %>%
    left_join(tab_pca[, c("Sample", "Group")], by = c("label" = "Sample"))
  
  dendro_labels <- dendro_labels %>% filter(!is.na(Group))
  
  # HCPC
  
  HCPC_chart <- ggplot() +
    geom_segment(data = dendro$segments, aes(x = x, y = y, xend = xend, yend = yend)) + # Plotting the branches of the dendrogram
    geom_text(data = dendro_labels,
              aes(x = x, y = y, label = label, color = Group),
              hjust = 1, angle = 90, size = 5) +
    labs(x = "Samples",
         y = paste0("Distance (", HCPC_methods$dist_method,")")) +
    scale_color_manual(values = chosen_color) +
    theme_minimal() +
    theme(plot.title = element_blank()) +
    theme(legend.title = element_text(size = 16, face = "bold"),
          legend.text = element_text(size = 14)) +
    theme(axis.title.x = element_text(size = 20, margin = margin(t = 20))) +
    theme(axis.title.y = element_text(size = 20, margin = margin(r = 20))) +
    theme(plot.background = element_rect(fill = "white", color = NA)) +
    theme(plot.margin = margin(10, 10, 10, 10)) +  # Increases the bottom margin
    theme(panel.grid = element_blank()) +
    coord_cartesian(ylim = c(-30, max(dendro$segments$yend)))
  
  # Chart and Parameters save 
  
  write_json(HCPC_methods, pretty = TRUE, auto_unbox = TRUE,
             path = file.path(paths$unsup_param, "HCPC", paste0("HCPC_", hypo_name,"_methods.json")))
  
  ggsave(file.path(paths$unsup_chart, "HCPC", paste0("HCPC_", hypo_name, "_chart.pdf")),
         plot = HCPC_chart, width = 21, height = 7, bg = "white")
  
  # Return list
  
  return(list(
    hcpc_model = hclust_res,
    plot = HCPC_chart,
    dist_matrix = dist_matrix,
    methods = HCPC_methods
  ))
  
}


#-------------------------------------------------------------------------------------------


#' Perform Heatmap analysis
#' 
#' @param stats_matrix Input data matrix : Samples * Features
#' @param metadata_hypo Metadata table containing sample information : columns ("SampleName", hypo_name)
#' @param hypo_name Name of the hypothesis currently being analysed (chr)
#' @param paths Output paths for saving results (list of chr)
#' @param chosen_color Colours associated with each group name in the hypothesis currently being tested (Named chr)
#' @return List containing Heatmap parameters and plot
#' 

run_heatmap_analysis <- function(stats_matrix, metadata_hypo, hypo_name, paths, chosen_color){
  
  # Heatmap will not be performed if NA in data
  
  if(any(is.na(stats_matrix))){
    # NULL return 
    return(NULL)
  }
  
  # ComplexHeatmap::Heatmap needs a matrix : Features * Samples
  
  stats_matrix <- base::t(stats_matrix)
  
  # Creating annotations
  
  annotations <- data.frame(
    Sample = metadata_hypo$SampleName,
    Group  = metadata_hypo[[hypo_name]]
  )
  
  annotations$Group <- factor(annotations$Group, levels = unique(annotations$Group))
  annotations <- tibble::column_to_rownames(annotations, var = "Sample")
  
  # Alignment
  
  common_samples <- intersect(colnames(stats_matrix), rownames(annotations))
  stats_matrix <- stats_matrix[, common_samples, drop = FALSE]
  annotations <- annotations[common_samples, , drop = FALSE]
  
  annotations <- annotations[colnames(stats_matrix), , drop = FALSE] 
  
  # Creating the colour annotation
  
  col_ann <- HeatmapAnnotation(
    df = annotations,
    col = list(Group = chosen_color)
  )
  
  # Custom order : samples ordered by Group
  
  column_custom_order <- rownames(annotations)[order(annotations$Group)]
  
  # Optional : provide column_split to draw group blocks automatically
  
  column_split_vec <- annotations$Group
  
  # Optimal number of clusters calculation (on row clustering)
  
  set.seed(31)
  
  gap <- clusGap(
    stats_matrix,
    FUN = function(x, k) kmeans(x, centers = k, nstart = 25),
    K.max = 8,
    B = 25
  )
  
  suggested_k <- maxSE(
    gap$Tab[, "gap"],
    gap$Tab[, "SE.sim"],
    method = "firstSEmax"
  )
  
  # Heatmap Creation
  
  heatmap_builder <- function(stats_matrix, col_ann, column_custom_order, column_split_vec, suggested_k){
    
    ui <- fluidPage(
      titlePanel("Heatmap Builder"),
      
      sidebarLayout(
        sidebarPanel(
          
          numericInput("row_km", paste0("Row k-means clusters (suggested number of cluster according to the Gap Statistic method = ", suggested_k, ")"),
                       value = suggested_k, min = 1, max = nrow(stats_matrix), step = 1),
          
          checkboxInput("cluster_rows", "Cluster rows", TRUE),
          
          checkboxInput("cluster_columns", "Cluster columns", TRUE),
          
          selectInput("clustering_distance_rows", "Row clustering distance",
                      choices = c("euclidean","manhattan","maximum","canberra","binary","minkowski"),
                      selected = "euclidean"),
          
          selectInput("clustering_distance_columns", "Column clustering distance",
                      choices = c("euclidean","manhattan","maximum","canberra","binary","minkowski"),
                      selected = "euclidean"),
          
          selectInput("clustering_method_rows", "Row clustering method",
                      choices = c("ward.D","ward.D2","complete","average","single","centroid"),
                      selected = "ward.D2"),
          
          selectInput("clustering_method_columns", "Column clustering method",
                      choices = c("ward.D","ward.D2","complete","average","single","centroid"),
                      selected = "ward.D2"),
          
          sliderInput("row_dend_width", "Row dendrogram width (cm)", 0.5, 10, 2, 0.5),
          
          sliderInput("column_dend_height", "Column dendrogram height (cm)", 0.5, 10, 3, 0.5),
          
          sliderInput("row_gap", "row_gap (cm)", 0, 2, 0.5, 0.1),
          
          checkboxInput("show_row_names", "Show row names", FALSE),
          
          checkboxInput("show_row_dend", "Show row dendrogram", TRUE),
          
          checkboxInput("show_parent_dend_line", "Show parent dendrogram lines", TRUE),
          
          checkboxInput("use_column_split", "Use column split", TRUE),
          
          checkboxInput("use_column_order", "Use custom column order", TRUE),
          
          actionButton("submit", "Submit", class = "btn-success")
          
        ),
        
        mainPanel(
          tabsetPanel(
            tabPanel("Parameter Description",
                     
                     hr(),
                     tags$b("Row k-means clustering"),
                     p("Apply k-means clustering on rows. If > 1, heatmap rows are split by k-means."),
                     
                     tags$b("Cluster rows"),
                     p("Enable hierarchical clustering on rows."),
                     
                     tags$b("Cluster columns"),
                     p("Enable hierarchical clustering on columns."),
                     
                     tags$b("Row clustering distance"),
                     p("Distance metric used for hierarchical clustering of rows."),
                     
                     tags$b("Column clustering distance"),
                     p("Distance metric used for hierarchical clustering of columns."),
                     
                     tags$b("Row clustering method"),
                     p("Agglomeration method used for row hierarchical clustering."),
                     
                     tags$b("Column clustering method"),
                     p("Agglomeration method used for column hierarchical clustering."),
                     
                     tags$b("Row dendrogram width"),
                     p("Adjusts the width of the row dendrogram lines."),
                     
                     tags$b("Column dendrogram height"),
                     p("Height of the column dendrogram."),
                     
                     tags$b("Row gap"),
                     p("Adds a space between feature clusters."),
                     
                     tags$b("Show row names"),
                     p("Display feature names on the heatmap rows."),
                     
                     tags$b("Show row dendrogram"),
                     p("Displays the hierarchical clustering dendrogram for rows."),
                     
                     tags$b("Show parent dendrogram lines"),
                     p("Adds lines to mark the manual splits in the dendrogram."),
                     
                     tags$b("Use column split"),
                     p("Split heatmap columns by group to create visual blocks of samples."),
                     
                     tags$b("Use column order"),
                     p("Apply a predefined custom order to columns. When enabled, the heatmap ignores the original column order. Note: this option is ignored if column clustering is activated.")),
            
            
            tabPanel("Reactive Heatmap",
                     plotOutput("heatmap_plot", height = "80vh"))
            
          )
        )
      )
    )
    
    server <- function(input, output, session){
      
      heatmap_reactive <- reactive({
        ComplexHeatmap::Heatmap(stats_matrix,
                                name = "Value",
                                top_annotation = col_ann,
                                show_row_names = input$show_row_names,
                                column_title = "Samples",
                                row_title = "Features",
                                row_names_side = "left",
                                cluster_columns = input$cluster_columns,
                                cluster_rows = input$cluster_rows,
                                clustering_method_columns = input$clustering_method_columns,
                                clustering_method_rows = input$clustering_method_rows,
                                clustering_distance_columns = input$clustering_distance_columns,
                                clustering_distance_rows = input$clustering_distance_rows,
                                column_order = if(input$use_column_order && !input$cluster_columns) {
                                  column_custom_order
                                } else {
                                  NULL
                                },
                                column_split = if(input$use_column_split && !input$cluster_columns) column_split_vec else NULL,
                                col = turbo(256),
                                show_row_dend = input$show_row_dend,
                                row_dend_width = unit(input$row_dend_width, "cm"),
                                column_dend_height = unit(input$column_dend_height, "cm"),
                                row_dend_gp = gpar(col = "black", lwd = 1),
                                row_gap = unit(input$row_gap, "cm"),
                                row_km = input$row_km,
                                show_parent_dend_line = input$show_parent_dend_line
        )
      })
      
      observe({
        if(input$cluster_columns){
          updateCheckboxInput(session, "use_column_order", value = FALSE)
          updateCheckboxInput(session, "use_column_split", value = FALSE)
        }
      })
      
      output$heatmap_plot <- renderPlot({
        draw(heatmap_reactive())
      })
      
      observeEvent(input$submit,{
        
        
        if (input$clustering_method_rows == "ward.D2" && input$clustering_distance_rows != "euclidean") {
          showNotification("Row clustering : Ward.D2 requires euclidean distance", type = "error")
          return()
        }
        
        if (input$clustering_method_columns == "ward.D2" && input$clustering_distance_columns != "euclidean") {
          showNotification("Column clustering : Ward.D2 requires euclidean distance", type = "error")
          return()
        }
        
        stopApp(list(
          Heatmap = heatmap_reactive(),
          Parameters = list(name = "Value",
                            top_annotation = col_ann,
                            show_row_names = input$show_row_names,
                            column_title = "Samples",
                            row_title = "Features",
                            row_names_side = "left",
                            cluster_columns = input$cluster_columns,
                            cluster_rows = input$cluster_rows,
                            clustering_method_columns = input$clustering_method_columns,
                            clustering_method_rows = input$clustering_method_rows,
                            clustering_distance_columns = input$clustering_distance_columns,
                            clustering_distance_rows = input$clustering_distance_rows,
                            column_order = if(input$use_column_order && !input$cluster_columns) {
                              column_custom_order
                            } else {
                              NULL
                            },
                            column_split = if(input$use_column_split) column_split_vec else NULL,
                            col = turbo(256),
                            show_row_dend = input$show_row_dend,
                            row_dend_width = input$row_dend_width,
                            column_dend_height = input$column_dend_height,
                            row_dend_gp = gpar(col = "black", lwd = 1),
                            row_gap = input$row_gap,
                            row_km = input$row_km,
                            show_parent_dend_line = input$show_parent_dend_line)
        ))
      })
      
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
    
  }
  
  Heatmap_obj <- heatmap_builder(stats_matrix, col_ann, column_custom_order, column_split_vec, suggested_k) 
  
  
  # Chart save 
  
  n_features <- nrow(stats_matrix)
  n_samples  <- ncol(stats_matrix)
  
  pdf_width <- min(
    max(10, 0.35 * n_samples + 4),
    30
  )
  
  pdf_height <- min(
    max(8, 0.25 * n_features + 4),
    30
  )
  
  pdf(
    file.path(
      paths$unsup_chart,
      "Heatmap",
      paste0("Heatmap_", hypo_name, ".pdf")
    ),
    width = pdf_width,
    height = pdf_height
  )
  
  draw(Heatmap_obj$Heatmap)
  
  dev.off()
  
  # Parameters
  
  saveRDS(Heatmap_obj$Parameters, file = file.path(paths$unsup_data, "Heatmap", paste0("Heatmap_", hypo_name,"_parameters.rds")))
  
  # Return list
  
  return(list(
    plot = Heatmap_obj$Heatmap,
    params = Heatmap_obj$Parameters
  ))
  
}



########################################################################################################################
##########################          STATISTICAL FUNCTIONS : SUPERVISED ANALYSIS              ###########################
########################################################################################################################


#-------------------------------------------------------------------------------------------

#' Scale a PLS/OPLS training set and apply its parameters to the test set.
#' Uses the same definitions as perform_data_scaling(), including MAD constant = 1.
scale_plsda_split <- function(X_train, scaling_method, X_test = NULL) {
  X_train <- as.matrix(X_train)
  keep <- setdiff(seq_len(ncol(X_train)), caret::nearZeroVar(X_train))
  X_train <- X_train[, keep, drop = FALSE]
  
  center <- if (scaling_method == "Robust Scaling") {
    apply(X_train, 2, median, na.rm = TRUE)
  } else {
    colMeans(X_train, na.rm = TRUE)
  }
  divisor <- switch(scaling_method,
                    "Auto-Scaling" = apply(X_train, 2, sd, na.rm = TRUE),
                    "Pareto Scaling" = sqrt(apply(X_train, 2, sd, na.rm = TRUE)),
                    "Robust Scaling" = apply(X_train, 2, mad, na.rm = TRUE, constant = 1),
                    stop("Unknown scaling method: ", scaling_method)
  )
  divisor[divisor == 0] <- 1
  
  list(
    train = scale(X_train, center = center, scale = divisor),
    test = if (!is.null(X_test)) {
      scale(as.matrix(X_test)[, keep, drop = FALSE], center = center, scale = divisor)
    } else NULL,
    parameters = list(method = scaling_method, features = colnames(X_train),
                      center = center, scale = divisor)
  )
}

#' Repeated stratified train/test validation and VIP selection frequency.
#' Component selection and feature filtering use only the training samples.
validate_plsda <- function(X, Y, scaling_method, VIP_score_threshold,
                           opls = FALSE, n_resamples = 100L, train_fraction = 0.8,
                           seed = 31L) {
  classes <- levels(Y)
  ba_vec <- rep(NA_real_, n_resamples)
  vip_count <- setNames(integer(ncol(X)), colnames(X))
  
  # Generate all splits first: PLS and OPLS use identical samples regardless
  # of any random numbers consumed while fitting their models.
  set.seed(seed)
  train_sets <- lapply(seq_len(n_resamples), function(b) {
    unlist(lapply(classes, function(cl) {
      idx <- which(Y == cl)
      sample(idx, max(1L, floor(train_fraction * length(idx))), replace = FALSE)
    }), use.names = FALSE)
  })
  
  for (b in seq_len(n_resamples)) {
    train_idx <- train_sets[[b]]
    test_idx <- setdiff(seq_len(nrow(X)), train_idx)
    
    tryCatch({
      scaled <- scale_plsda_split(X[train_idx, , drop = FALSE], scaling_method,
                                  X[test_idx, , drop = FALSE])
      n_train <- length(train_idx)
      folds <- min(if (n_train >= 100L) 10L else 5L, n_train)
      
      m <- ropls::opls(scaled$train, Y[train_idx],
                       predI = if (opls) 1L else NA,
                       orthoI = if (opls) NA else 0L,
                       scaleC = "none", crossvalI = folds, permI = 0L,
                       algoC = "nipals", fig.pdfC = "none", info.txtC = "none")
      
      # Keep the same minimum-component fallback as the displayed model,
      # but decide it separately within each training set.
      if ((opls && ncol(m@orthoScoreMN) == 0L) ||
          (!opls && ncol(m@scoreMN) < 2L)) {
        m <- ropls::opls(scaled$train, Y[train_idx],
                         predI = if (opls) 1L else 2L,
                         orthoI = if (opls) 1L else 0L,
                         scaleC = "none", crossvalI = folds, permI = 0L,
                         algoC = "nipals", fig.pdfC = "none", info.txtC = "none")
      }
      
      pred <- ropls::predict(m, scaled$test)
      true <- Y[test_idx]
      ba <- mean(vapply(classes, function(cl) {
        mean(pred[true == cl] == cl)
      }, numeric(1)))
      if (!is.finite(ba)) next
      
      vip <- ropls::getVipVn(m)
      selected <- names(vip)[!is.na(vip) & vip >= VIP_score_threshold]
      vip_count[selected] <- vip_count[selected] + 1L
      ba_vec[b] <- ba
    }, error = function(e) NULL)
  }
  
  ba_vec <- ba_vec[is.finite(ba_vec)]
  n_valid <- length(ba_vec)
  list(
    metrics = list(
      method = "Repeated stratified train/test",
      BA_mean = if (n_valid) round(mean(ba_vec), 3) else NA_real_,
      BA_median = if (n_valid) round(median(ba_vec), 3) else NA_real_,
      BA_sd = round(sd(ba_vec), 3),
      n_valid = n_valid, n_resamples = n_resamples,
      train_fraction = train_fraction, seed = seed,
      scaling_method = scaling_method, VIP_score_threshold = VIP_score_threshold
    ),
    # A feature filtered out in a valid training split counts as not selected.
    vip_stability = data.frame(
      feature = names(vip_count),
      vip_stability_pct = if (n_valid) round(100 * vip_count / n_valid, 1) else NA_real_,
      row.names = NULL
    )
  )
}


#' Perform OPLS-DA analysis
#'
#' @param stats_matrix Input data before scaling : Samples * Features + 1 class column
#' @param scaling_method Scaling choice returned by perform_data_scaling()
#' @param seed Random seed for permutations and repeated train/test splits
#' @param n_resamples Number of repeated stratified train/test splits
#' @param permI Number of permutations for the full model
#' @param hypo_name Name of the hypothesis currently being analysed (chr)
#' @param paths Output paths for saving results (list of chr)
#' @param chosen_color Colours associated with each group name in the hypothesis currently being tested (Named chr)
#' @param VIP_score_threshold Threshold for VIP scores to filter important features (numeric)
#' @return List containing OPLS-DA results and plots


run_oplsda_analysis <- function(stats_matrix, hypo_name, paths, chosen_color, VIP_score_threshold,
                                scaling_method, seed = 31L, n_resamples = 100L, permI = 1000L) {
  
  if (length(unique(stats_matrix[[hypo_name]])) != 2) return(NULL)
  
  # ── Preprocessing ─────────────────────────────────────────────────────────
  
  X_raw <- as.matrix(stats_matrix[, colnames(stats_matrix) != hypo_name, drop = FALSE])
  Y <- droplevels(as.factor(stats_matrix[, hypo_name]))
  
  scaled <- scale_plsda_split(X_raw, scaling_method)
  X <- scaled$train
  
  n <- nrow(X)
  
  # ── K selection for internal ropls CV ─────────────────────────────────────
  
  # Internal CV selects components; held-out BA is estimated separately.
  
  crossval_fold <- dplyr::case_when(
    n >= 100 ~ 10L,
    TRUE     ~ 5L
  )
  
  # ── Main model fitting ────────────────────────────────────────────────────
  
  # orthoI = NA  : ropls selects the optimal number of orthogonal components
  #               automatically using crossval_fold internal CV.
  # permI controls the permutation test on the full model (default: 1000).
  
  set.seed(seed)
  model <- ropls::opls(X, Y, predI = 1L, orthoI = NA, scaleC = "none",
                       crossvalI = crossval_fold, permI = permI, algoC = "nipals")
  
  # Number of predictive components
  npred_comp <- ncol(model@scoreMN)
  
  # Number of orthogonal components selected by internal CV
  n_ortho <- ncol(model@orthoScoreMN)
  
  # Safety 
  
  if (n_ortho == 0) {
    
    warning(
      "[OPLS-DA] No significant component found by cross-validation. ",
      "Forcing orthoI = 1 for exploratory purposes. ",
      "Interpret results with caution — model is not statistically validated."
    )
    
    model <- ropls::opls(X, Y,
                         predI     = 1,
                         orthoI    = 1,
                         scaleC    = "none",
                         crossvalI = crossval_fold,
                         permI     = permI,
                         algoC     = "nipals")
    
    # Re-check : ropls may STILL return an empty object even with orthoI = 1
    n_ortho <- ncol(model@orthoScoreMN)
    
    if (n_ortho == 0) {
      warning(
        "[OPLS-DA] Model could not be built even with orthoI = 1. ",
        "This usually means X and Y are completely unrelated, or the data ",
        "has too few samples / too much noise. Returning NULL."
      )
      return(NULL)
    }
  } 
  
  # ── Repeated train/test validation and VIP stability ───────────────────────
  
  validation <- validate_plsda(X_raw, Y, scaling_method, VIP_score_threshold,
                               opls = TRUE, n_resamples = n_resamples, seed = seed)
  # Keep the existing result key for downstream code; metrics record the method.
  boot_results <- validation$metrics
  
  # ── Permutation p-value ───────────────────────────────────────────────────
  
  perm_vals        <- model@suppLs$permMN
  ref_Q2           <- perm_vals[1, "Q2(cum)"]
  perm_df          <- data.frame(Q2 = perm_vals[-1, "Q2(cum)"])
  permutation_pval <- (sum(perm_df$Q2 >= ref_Q2) + 1) / (nrow(perm_df) + 1)
  
  # ── Permutation plot ──────────────────────────────────────────────────────
  
  perm_plot <- ggplot(perm_df, aes(Q2)) +
    geom_histogram(bins = 30, fill = "lightblue", color = "black") +
    geom_vline(xintercept = ref_Q2, color = "red", linewidth = 1.2) +
    labs(title = paste0("Internal Q2 permutation test — ",
                        if (isTRUE(permutation_pval < 0.001)) "p < 0.001" else
                          paste0("p = ", round(permutation_pval * 100, 2), " %")),
         x = "Permuted internal Q2", y = "Count") +
    theme_minimal() +
    theme(plot.title = element_text(hjust = 0.5))
  
  # ── Scores ────────────────────────────────────────────────────────────────
  
  ortho_mat <- model@orthoScoreMN
  has_ortho <- !is.null(ortho_mat) && ncol(ortho_mat) > 0
  
  score_df <- as.data.frame(
    if (has_ortho) cbind(model@scoreMN, ortho_mat) else model@scoreMN
  ) %>%
    setNames(c("t1", if (has_ortho) paste0("to", seq_len(ncol(ortho_mat))) else character(0))) %>%
    tibble::rownames_to_column("Sample") %>%
    dplyr::left_join(
      stats_matrix %>% tibble::rownames_to_column("Sample") %>%
        dplyr::select(Sample, !!rlang::sym(hypo_name)),
      by = "Sample"
    ) %>%
    tibble::column_to_rownames("Sample") %>%
    dplyr::mutate(across(!!rlang::sym(hypo_name), ~ droplevels(as.factor(.))))
  
  ortho_cols <- grep("^to", colnames(score_df), value = TRUE)
  groups     <- levels(score_df[[hypo_name]])
  shape_pool <- c(21L, 24L, 22L, 25L, 23L)
  
  # ── VIP ───────────────────────────────────────────────────────────────────
  
  vip_df <- data.frame(feature = names(model@vipVn), vip_score = model@vipVn) %>%
    dplyr::left_join(validation$vip_stability, by = "feature") %>%
    dplyr::arrange(dplyr::desc(vip_score))
  
  # ── Stats label ───────────────────────────────────────────────────────────
  
  n_groups <- length(levels(Y))
  chance_BA <- 1 / n_groups
  
  stats_label <- paste0(
    "R2X : ", round(model@summaryDF$`R2X(cum)`, 3),
    "\nR2Y : ", round(model@summaryDF$`R2Y(cum)`, 3),
    "\nInternal Q2 : ", round(model@summaryDF$`Q2(cum)`, 3),
    "\n── Repeated train/test (", boot_results$n_valid,
    "/", boot_results$n_resamples, " valid) ──",
    "\nTest BA (mean ± SD) : ", round(boot_results$BA_mean * 100, 1),
    " ± ", round(boot_results$BA_sd * 100, 1), " %",
    "\n(random chance = ", round(chance_BA * 100, 1), "%)",
    "\n── Q2 permutation test ──",
    "\np(perm Q2) : ", format_perm_p(permutation_pval, plot = TRUE)
  )
  
  # ── UI ────────────────────────────────────────────────────────────────────
  
  ui <- fluidPage(
    titlePanel(paste0("OPLS-DA — ", hypo_name)),
    sidebarLayout(
      sidebarPanel(
        
        if (length(ortho_cols) >= 1) {
          tagList(
            h4("Components"),
            radioButtons("ortho_comp", "Orthogonal component (Y-axis)",
                         choices = ortho_cols, selected = ortho_cols[1], inline = TRUE),
            hr()
          )
        },
        
        h4("Display options"),
        checkboxInput("show_stats", "Show metrics (R2X/R2Y/internal Q2/test BA/p Q2)", value = TRUE),
        checkboxInput("show_ellipse", "Confidence ellipses (95%)", value = TRUE),
        
        conditionalPanel(
          condition = "input.show_ellipse == true",
          selectInput("ellipse_type", "Ellipse type",
                      c("Normal" = "norm", "Student t" = "t")),
          sliderInput("ellipse_alpha", "Fill opacity",
                      value = 0.15, min = 0.05, max = 0.8, step = 0.05)
        ),
        
        hr(),
        h4("Group shapes"),
        uiOutput("shape_ui"),
        
        hr(),
        checkboxInput("show_labels", "Sample labels", value = FALSE),
        
        conditionalPanel(
          condition = "input.show_labels == true",
          sliderInput("label_size", "Label size", value = 4, min = 0.5, max = 6, step = 0.5)
        ),
        
        hr(),
        h4("Export"),
        textInput("fig_name", "File name (without extension)", value = ""),
        actionButton("export_fig", "Save figure", class = "btn-primary"),
        textOutput("export_status"),
        hr(),
        actionButton("save", "Continue", class = "btn-success")
      ),
      mainPanel(
        tabsetPanel(
          tabPanel("Score plot",   plotOutput("plot",      height = "75vh")),
          tabPanel("Permutations", plotOutput("perm_plot", height = "75vh")),
          tabPanel("VIP table",
                   helpText("VIP stability (%): percentage of valid training splits with VIP >= the selected threshold."),
                   DT::dataTableOutput("vip_table"))
        )
      )
    )
  )
  
  # ── Server ────────────────────────────────────────────────────────────────
  
  server <- function(input, output, session) {
    
    # Exportation safety
    
    fig_exported <- reactiveVal(FALSE)
    export_msg   <- reactiveVal("")
    
    # Shape mapping
    
    shape_choices <- c(
      "Circle"        = 21,
      "Triangle up"   = 24,
      "Square"        = 22,
      "Triangle down" = 25,
      "Diamond"       = 23
    )
    
    output$shape_ui <- renderUI({
      lapply(seq_along(groups), function(i) {
        selectInput(
          inputId  = paste0("shape_", i),
          label    = paste("Shape —", groups[i]),
          choices  = shape_choices,
          selected = shape_pool[i]
        )
      })
    })
    
    shape_map_reactive <- reactive({
      shapes <- sapply(seq_along(groups), function(i) {
        val <- input[[paste0("shape_", i)]]
        if (is.null(val)) shape_pool[(i - 1L) %% length(shape_pool) + 1L] else as.integer(val)
      })
      setNames(shapes, groups)
    })
    
    # ── Plot Creation ────────────────────────────────────────────────────────
    
    no_ortho <- length(ortho_cols) == 0
    
    ortho_comp_rv <- reactive({
      if (no_ortho) return(NA_character_)
      if (is.null(input$ortho_comp)) ortho_cols[1] else input$ortho_comp
    })
    
    plot_reactive <- reactive({
      
      ortho <- ortho_comp_rv()
      
      if (no_ortho || is.na(ortho)) {
        y_var <- rep(0, nrow(score_df))
        y_lab <- "No orthogonal component"
        
      } else {
        
        idx_o <- as.integer(sub("to", "", ortho))
        y_var <- score_df[[ortho]]
        y_lab <- paste0(
          "Orthogonal component ", ortho,
          " (", round(model@modelDF$R2X[idx_o + 1] * 100, 1), " %)"
        )
      }
      
      p <- ggplot(score_df, aes(t1, y_var,
                                fill  = .data[[hypo_name]],
                                shape = .data[[hypo_name]])) +
        geom_hline(yintercept = 0, linetype = "dashed", color = "grey70", linewidth = 0.4) +
        geom_vline(xintercept = 0, linetype = "dashed", color = "grey70", linewidth = 0.4) +
        geom_point(size = 5, stroke = 1.2, alpha = 0.9, colour = "black") +
        scale_fill_manual(values  = chosen_color) +
        scale_color_manual(values = chosen_color, guide = "none") +
        scale_shape_manual(values = shape_map_reactive()) +
        guides(fill  = guide_legend(title = NULL, override.aes = list(size = 5)),
               shape = guide_legend(title = NULL)) +
        labs(
          x = paste0("Predictive component t1 (", round(model@modelDF$R2X[1] * 100, 1), " %)"),
          y = y_lab
        ) +
        coord_cartesian(clip = "on") +
        theme_classic() +
        theme(
          legend.key.size      = unit(0.4, "cm"),
          plot.margin          = margin(10, 10, 10, 10),
          legend.position      = c(0.97, 0.99),
          legend.justification = c(1, 1),
          legend.text          = element_text(size = 14),
          axis.title.x         = element_text(size = 18, face = "bold", margin = margin(t = 12)),
          axis.title.y         = element_text(size = 18, face = "bold", margin = margin(r = 12)),
          axis.text            = element_text(size = 13),
          panel.grid.major     = element_blank(),
          panel.grid.minor     = element_blank(),
          panel.border         = element_rect(color = "black", fill = NA, linewidth = 0.8),
          axis.line            = element_blank(),
          axis.ticks        = element_line(color = "black", linewidth = 0.8),
          axis.ticks.length = unit(-6, "pt")
        )
      
      if (isTRUE(input$show_stats))
        p <- p + annotate("label", x = Inf, y = -Inf, hjust = 1, vjust = 0, size = 4.5,
                          fill = scales::alpha("white", 0.6), label.padding = unit(0.4, "lines"),
                          label = stats_label)
      
      if (isTRUE(input$show_ellipse) && min(table(score_df[[hypo_name]])) > 2)
        p <- p + stat_ellipse(
          aes(color = .data[[hypo_name]]),
          type      = input$ellipse_type,
          level     = 0.95,
          linewidth = 0.8,
          alpha     = input$ellipse_alpha,
          geom      = "polygon",
          show.legend = FALSE
        )
      
      if (isTRUE(input$show_labels))
        p <- p + ggrepel::geom_text_repel(
          aes(label = rownames(score_df)),
          size          = input$label_size,
          color         = "black",
          segment.color = "grey50",
          max.overlaps  = 5
        )
      p
    })
    
    output$plot      <- renderPlot({ plot_reactive() })
    output$perm_plot <- renderPlot({ perm_plot })
    
    output$vip_table <- DT::renderDataTable(
      DT::datatable(vip_df, rownames = FALSE,
                    options = list(pageLength = 20, searchHighlight = TRUE)) %>%
        DT::formatRound(c("vip_score", "vip_stability_pct"), 2)
    )
    
    output$export_status <- renderText({ export_msg() })
    
    # ── Export figure ────────────────────────────────────────────────────────
    
    observeEvent(input$export_fig, {
      
      ortho    <- ortho_comp_rv()
      y_label  <- if (no_ortho || is.na(ortho)) "noOrtho" else ortho
      
      # ── Add suffix if sample labels are displayed ─────────────────────────
      label_suffix <- if (isTRUE(input$show_labels)) "_labelled" else ""
      
      # ── File name: the name entered by the operator, otherwise an automatic name ─
      custom_name <- trimws(input$fig_name)
      
      if (nzchar(custom_name)) {
        # Remove any .pdf extension that the user may have already entered
        custom_name <- sub("\\.pdf$", "", custom_name, ignore.case = TRUE)
        fig_name <- paste0(custom_name, ".pdf")
      } else {
        fig_name <- paste0("OPLS-DA_", hypo_name, "_t1vs", y_label, label_suffix, ".pdf")
      }
      
      fig_path <- file.path(paths$sup_chart, "OPLS-DA", fig_name)
      
      ggsave(fig_path, plot = plot_reactive(), width = 13, height = 13, bg = "white")
      
      fig_exported(TRUE)
      export_msg(paste0("✔ Saved : ", fig_name))
    })
    
    # ── Continue & exit ───────────────────────────────────────────────────────
    
    observeEvent(input$save, {
      
      # Safety : at least one figure must have been exported
      
      if (!fig_exported()) {
        showNotification(
          "⚠ Please export at least one figure before continuing.",
          type     = "warning",
          duration = 4
        )
        return()
      }
      
      p      <- plot_reactive()
      params <- list(ortho_comp    = ortho_comp_rv(),
                     show_stats    = input$show_stats,
                     show_ellipse  = input$show_ellipse,
                     ellipse_type  = input$ellipse_type,
                     ellipse_alpha = input$ellipse_alpha,
                     show_labels   = input$show_labels,
                     scaling_method = scaling_method,
                     seed = seed, n_resamples = n_resamples,
                     train_fraction = boot_results$train_fraction,
                     n_permutations = permI,
                     VIP_score_threshold = VIP_score_threshold)
      
      ggsave(file.path(paths$sup_chart, "OPLS-DA", paste0("OPLS-DA_Permutation_", hypo_name, ".pdf")),
             plot = perm_plot, width = 15, height = 10, bg = "white")
      
      write.csv(vip_df,
                file.path(paths$sup_data, "OPLS-DA", paste0("OPLS-DA_All_VIP_", hypo_name, ".csv")),
                row.names = FALSE)
      write.csv(dplyr::filter(vip_df, vip_score >= VIP_score_threshold),
                file.path(paths$sup_data, "OPLS-DA", paste0("OPLS-DA_Top_VIP_", hypo_name, ".csv")),
                row.names = FALSE)
      write.csv(score_df,
                file.path(paths$sup_data, "OPLS-DA", paste0("Component_scores_", hypo_name, ".csv")),
                row.names = TRUE)
      
      jsonlite::write_json(params,
                           file.path(paths$sup_param, "OPLS-DA", paste0("OPLS-DA_", hypo_name, "_params.json")),
                           pretty = TRUE, auto_unbox = TRUE)
      
      jsonlite::write_json(boot_results,
                           file.path(paths$sup_data, "OPLS-DA", paste0("OPLS-DA_", hypo_name, "_validation_result.json")),
                           pretty = TRUE, auto_unbox = TRUE)
      
      stopApp(list(
        model            = model,
        preprocessing    = scaled$parameters,
        plot             = p,
        scores           = score_df,
        vip              = dplyr::filter(vip_df, vip_score >= VIP_score_threshold),
        all_vip          = vip_df,
        R2X              = round(model@summaryDF$`R2X(cum)`, 3),
        R2Y              = round(model@summaryDF$`R2Y(cum)`, 3),
        Q2               = round(model@summaryDF$`Q2(cum)`, 3),
        permutation_pval = permutation_pval,
        bootstrap_cv     = boot_results,
        params           = params
      ))
    })
  }
  
  runApp(shinyApp(ui, server), launch.browser = TRUE)
}

#-------------------------------------------------------------------------------------------



#' Perform PLS-DA analysis
#'
#' @param stats_matrix Input data before scaling : Samples * Features + 1 class column
#' @param scaling_method Scaling choice returned by perform_data_scaling()
#' @param seed Random seed for permutations and repeated train/test splits
#' @param n_resamples Number of repeated stratified train/test splits
#' @param permI Number of permutations for the full model
#' @param hypo_name Name of the hypothesis currently being analysed (chr)
#' @param paths Output paths for saving results (list of chr)
#' @param chosen_color Colours associated with each group name in the hypothesis currently being tested (Named chr)
#' @param VIP_score_threshold Threshold for VIP scores to filter important features (numeric)
#' @return List containing PLS-DA results and plots

run_plsda_analysis <- function(stats_matrix, hypo_name, paths, chosen_color, VIP_score_threshold,
                               scaling_method, seed = 31L, n_resamples = 100L, permI = 1000L) {
  
  # ── Preprocessing ─────────────────────────────────────────────────────────
  
  X_raw <- as.matrix(stats_matrix[, colnames(stats_matrix) != hypo_name, drop = FALSE])
  Y <- droplevels(as.factor(stats_matrix[, hypo_name]))
  
  scaled <- scale_plsda_split(X_raw, scaling_method)
  X <- scaled$train
  
  n <- nrow(X)
  
  # ── K selection for internal ropls CV ─────────────────────────────────────
  
  # Internal CV selects components; held-out BA is estimated separately.
  
  crossval_fold <- dplyr::case_when(
    n >= 100 ~ 10L,
    TRUE     ~ 5L
  )
  
  # ── Main model fitting ────────────────────────────────────────────────────
  
  # predI = NA  : ropls selects the optimal number of predictive components
  #               automatically using crossval_fold internal CV.
  # permI controls the permutation test on the full model (default: 1000).
  
  set.seed(seed)
  model <- ropls::opls(X, Y, predI = NA, orthoI = 0, scaleC = "none",
                       crossvalI = crossval_fold, permI = permI, algoC = "nipals")
  
  # Number of predictive components
  n_comp <- ncol(model@scoreMN)
  
  # Safety 
  
  if (n_comp < 2) {
    
    warning(
      "[PLS-DA] No significant component found by cross-validation. ",
      "Forcing predI = 2 for exploratory purposes. ",
      "Interpret results with caution — model is not statistically validated."
    )
    
    model <- ropls::opls(X, Y,
                         predI     = 2,
                         orthoI    = 0,
                         scaleC    = "none",
                         crossvalI = crossval_fold,
                         permI     = permI,
                         algoC     = "nipals")
    
    # Re-check : ropls may STILL return an empty object even with predI = 2
    n_comp <- ncol(model@scoreMN)
    
    if (n_comp == 0) {
      warning(
        "[PLS-DA] Model could not be built even with predI = 2. ",
        "This usually means X and Y are completely unrelated, or the data ",
        "has too few samples / too much noise. Returning NULL."
      )
      return(NULL)
    }
  } 
  
  # ── Repeated train/test validation and VIP stability ───────────────────────
  
  validation <- validate_plsda(X_raw, Y, scaling_method, VIP_score_threshold,
                               opls = FALSE, n_resamples = n_resamples, seed = seed)
  # Keep the existing result key for downstream code; metrics record the method.
  boot_results <- validation$metrics
  
  # ── Permutation p-value ───────────────────────────────────────────────────
  
  perm_vals        <- model@suppLs$permMN
  ref_Q2           <- perm_vals[1, "Q2(cum)"]
  perm_df          <- data.frame(Q2 = perm_vals[-1, "Q2(cum)"])
  permutation_pval <- (sum(perm_df$Q2 >= ref_Q2) + 1) / (nrow(perm_df) + 1) # p-value = proportion of permuted Q2 values >= observed Q2.
  
  # ── Permutation plot ───────────────────────────────────────────────────────
  
  perm_plot <- ggplot(perm_df, aes(Q2)) +
    geom_histogram(bins = 30, fill = "lightblue", color = "black") +
    geom_vline(xintercept = ref_Q2, color = "red", linewidth = 1.2) +
    labs(title = paste0("Internal Q2 permutation test — ",
                        if (isTRUE(permutation_pval < 0.001)) "p < 0.001" else
                          paste0("p = ", round(permutation_pval * 100, 2), " %")),
         x = "Permuted internal Q2", y = "Count") +
    theme_minimal() +
    theme(plot.title = element_text(hjust = 0.5))
  
  # ── Scores ────────────────────────────────────────────────────────────────
  
  score_df <- as.data.frame(model@scoreMN) %>%
    setNames(paste0("p", seq_len(n_comp))) %>%
    tibble::rownames_to_column("Sample") %>%
    dplyr::left_join(
      stats_matrix %>%
        tibble::rownames_to_column("Sample") %>%
        dplyr::select(Sample, !!rlang::sym(hypo_name)),
      by = "Sample"
    ) %>%
    tibble::column_to_rownames("Sample") %>%
    dplyr::mutate(across(!!rlang::sym(hypo_name), ~ droplevels(as.factor(.))))
  
  groups  <- levels(score_df[[hypo_name]])
  pc_cols <- paste0("p", seq_len(n_comp))
  
  shape_pool <- c(21L, 24L, 22L, 25L, 23L)
  
  # ── VIP ───────────────────────────────────────────────────────────────────
  
  vip_df <- data.frame(feature = names(model@vipVn), vip_score = model@vipVn) %>%
    dplyr::left_join(validation$vip_stability, by = "feature") %>%
    dplyr::arrange(dplyr::desc(vip_score))
  
  # ── Stats label ───────────────────────────────────────────────────────────
  
  n_groups <- length(levels(Y))
  chance_BA <- 1 / n_groups
  
  stats_label <- paste0(
    "R2X : ", round(model@summaryDF$`R2X(cum)`, 3),
    "\nR2Y : ", round(model@summaryDF$`R2Y(cum)`, 3),
    "\nInternal Q2 : ", round(model@summaryDF$`Q2(cum)`, 3),
    "\n── Repeated train/test (", boot_results$n_valid,
    "/", boot_results$n_resamples, " valid) ──",
    "\nTest BA (mean ± SD) : ", round(boot_results$BA_mean * 100, 1),
    " ± ", round(boot_results$BA_sd * 100, 1), " %",
    "\n(random chance = ", round(chance_BA * 100, 1), "%)",
    "\n── Q2 permutation test ──",
    "\np(perm Q2) : ", format_perm_p(permutation_pval, plot = TRUE)
  )
  
  # ── UI ────────────────────────────────────────────────────────────────────
  
  ui <- fluidPage(
    titlePanel(paste0("PLS-DA — ", hypo_name)),
    sidebarLayout(
      sidebarPanel(
        
        h4("Components"),
        selectInput("pc_x", "X axis", choices = setNames(pc_cols, pc_cols), selected = pc_cols[1]),
        selectInput("pc_y", "Y axis", choices = setNames(pc_cols, pc_cols), selected = pc_cols[min(2, n_comp)]),
        
        hr(),
        h4("Display options"),
        # Toggle display of the stats annotation (R2X/R2Y/Q2/BA/p) on the score plot
        checkboxInput("show_stats", "Show metrics (R2X/R2Y/internal Q2/test BA/p Q2)", value = TRUE),
        checkboxInput("show_ellipse", "Confidence ellipses (95%)", value = TRUE),
        
        conditionalPanel(
          condition = "input.show_ellipse == true",
          selectInput("ellipse_type", "Ellipse type",
                      c("Normal" = "norm", "Student t" = "t")),
          sliderInput("ellipse_alpha", "Fill opacity",
                      value = 0.15, min = 0.05, max = 0.8, step = 0.05)
        ),
        
        hr(),
        h4("Group shapes"),
        uiOutput("shape_ui"),
        
        checkboxInput("show_labels", "Sample labels", value = FALSE),
        
        conditionalPanel(
          condition = "input.show_labels == true",
          sliderInput("label_size", "Label size", value = 4, min = 0.5, max = 6, step = 0.5)
        ),
        
        hr(),
        h4("Export"),
        # Custom filename : if left empty, the automatic name is used instead
        textInput("fig_name", "File name (without extension)", value = ""),
        actionButton("export_fig", "Save figure", class = "btn-primary"),
        textOutput("export_status"),
        hr(),
        actionButton("save", "Continue", class = "btn-success")
      ),
      mainPanel(
        tabsetPanel(
          tabPanel("Score plot",   plotOutput("plot",      height = "75vh")),
          tabPanel("Permutations", plotOutput("perm_plot", height = "75vh")),
          tabPanel("VIP table",
                   helpText("VIP stability (%): percentage of valid training splits with VIP >= the selected threshold."),
                   DT::dataTableOutput("vip_table"))
        )
      )
    )
  )
  
  # ── Server ────────────────────────────────────────────────────────────────
  
  server <- function(input, output, session) {
    
    # Exportation safety
    
    fig_exported <- reactiveVal(FALSE)
    export_msg <- reactiveVal("")
    
    # Shape mapping
    
    shape_choices <- c(
      "Circle"        = 21,
      "Triangle up"   = 24,
      "Square"        = 22,
      "Triangle down" = 25,
      "Diamond"       = 23
    )
    
    output$shape_ui <- renderUI({
      lapply(seq_along(groups), function(i) {
        selectInput(
          inputId  = paste0("shape_", i),
          label    = paste("Shape —", groups[i]),
          choices  = shape_choices,
          selected = shape_pool[i]
        )
      })
    })
    
    shape_map_reactive <- reactive({
      shapes <- sapply(seq_along(groups), function(i) {
        val <- input[[paste0("shape_", i)]]
        if (is.null(val)) shape_pool[(i - 1L) %% length(shape_pool) + 1L] else as.integer(val)
      })
      setNames(shapes, groups)
    })
    
    
    # ── Plot Creation ───────────────────────────────────────────────────────
    
    plot_reactive <- reactive({
      
      pc_x <- if (is.null(input$pc_x)) "p1" else input$pc_x
      pc_y <- input$pc_y %||% pc_cols[min(2, n_comp)]
      
      
      idx_x <- as.integer(sub("p", "", pc_x))
      idx_y <- as.integer(sub("p", "", pc_y))
      
      # Single-component model : force flat Y axis
      
      if (n_comp == 1) {
        x_var <- score_df[[pc_x]]
        y_var <- rep(0, nrow(score_df))
        x_lab <- paste0("Predictive component ", pc_x,
                        " (", round(model@modelDF$R2X[idx_x] * 100, 1), " %)")
        y_lab <- "Only 1 predictive component"
        
      } else {
        
        x_var <- score_df[[pc_x]]
        y_var <- score_df[[pc_y]]
        x_lab <- paste0("Predictive component ", pc_x,
                        " (", round(model@modelDF$R2X[idx_x] * 100, 1), " %)")
        y_lab <- paste0("Predictive component ", pc_y,
                        " (", round(model@modelDF$R2X[idx_y] * 100, 1), " %)")
      }
      
      p <- ggplot(score_df, aes(x_var, y_var,
                                fill  = .data[[hypo_name]],
                                shape = .data[[hypo_name]])) +
        geom_hline(yintercept = 0, linetype = "dashed", color = "grey70", linewidth = 0.4) +
        geom_vline(xintercept = 0, linetype = "dashed", color = "grey70", linewidth = 0.4) +
        geom_point(size = 5, stroke = 1.2, alpha = 0.9, colour = "black") +
        scale_fill_manual(values = chosen_color) +
        scale_color_manual(values = chosen_color, guide = "none") +
        scale_shape_manual(values = shape_map_reactive()) +
        guides(fill  = guide_legend(title = NULL, override.aes = list(size = 5)),
               shape = guide_legend(title = NULL)) +
        labs(
          x = x_lab,
          y = y_lab
        ) +
        coord_cartesian(clip = "on") +
        theme_classic() +
        theme(
          legend.key.size      = unit(0.4, "cm"),
          plot.margin          = margin(10, 10, 10, 10),
          legend.position      = c(0.97, 0.99),
          legend.justification = c(1, 1),
          legend.text          = element_text(size = 14),
          axis.title.x         = element_text(size = 18, face = "bold", margin = margin(t = 12)),
          axis.title.y         = element_text(size = 18, face = "bold", margin = margin(r = 12)),
          axis.text            = element_text(size = 13),
          panel.grid.major     = element_blank(),
          panel.grid.minor     = element_blank(),
          panel.border         = element_rect(color = "black", fill = NA, linewidth = 0.8),
          axis.line            = element_blank(),
          axis.ticks        = element_line(color = "black", linewidth = 0.8),  
          axis.ticks.length = unit(-6, "pt")
        )
      
      # Stats annotation is optional : lets the operator export a clean figure
      # without metrics for publication purposes
      
      if (isTRUE(input$show_stats))
        p <- p + annotate("label", x = Inf, y = -Inf, hjust = 1, vjust = 0, size = 4.5,
                          fill = scales::alpha("white", 0.6), label.padding = unit(0.4, "lines"),
                          label = stats_label)
      
      if (isTRUE(input$show_ellipse) && min(table(score_df[[hypo_name]])) > 2)
        p <- p +
        stat_ellipse(aes(color = .data[[hypo_name]]), type = input$ellipse_type,
                     level = 0.95, linewidth = 0.8, alpha = input$ellipse_alpha,
                     geom = "polygon",
                     show.legend = FALSE)
      
      if (isTRUE(input$show_labels))
        p <- p + ggrepel::geom_text_repel(aes(label = rownames(score_df)),
                                          size = input$label_size, color = "black",
                                          segment.color = "grey50", max.overlaps = 5)
      p
    })
    
    
    output$plot      <- renderPlot({ plot_reactive() })
    output$perm_plot <- renderPlot({ perm_plot })
    
    output$vip_table <- DT::renderDataTable(
      DT::datatable(vip_df, rownames = FALSE,
                    options = list(pageLength = 20, searchHighlight = TRUE)) %>%
        DT::formatRound(c("vip_score", "vip_stability_pct"), 2)
    )
    
    output$export_status <- renderText({ export_msg() })
    
    # ── Save & exit ───────────────────────────────────────────────────────
    
    observeEvent(input$export_fig, {
      
      pc_x <- if (is.null(input$pc_x)) "p1" else input$pc_x
      pc_y <- if (is.null(input$pc_y)) pc_cols[min(2, n_comp)] else input$pc_y
      
      # ── Add suffix if sample labels are displayed ─────────────────────────
      label_suffix <- if (isTRUE(input$show_labels)) "_labelled" else ""
      
      # ── Filename : the one typed by the operator, otherwise the automatic name ─
      custom_name <- trimws(input$fig_name)
      
      if (nzchar(custom_name)) {
        # Strip a possible ".pdf" extension already typed by the user
        custom_name <- sub("\\.pdf$", "", custom_name, ignore.case = TRUE)
        fig_name <- paste0(custom_name, ".pdf")
      } else {
        fig_name <- paste0("PLS-DA_", hypo_name, "_", pc_x, "vs", pc_y, label_suffix, ".pdf")
      }
      
      fig_path <- file.path(paths$sup_chart, "PLS-DA", fig_name)
      
      ggsave(fig_path, plot = plot_reactive(), width = 13, height = 13, bg = "white")
      
      fig_exported(TRUE) # At least one exportation : OK
      
      export_msg(paste0("✔ Saved : ", fig_name))
    })
    
    
    observeEvent(input$save, {
      
      # Safety export : at least one
      
      if (!fig_exported()) {
        showNotification(
          "⚠ Please export at least one figure before continuing.",
          type     = "warning",
          duration = 4
        )
        return()  
      }
      
      
      p      <- plot_reactive()
      params <- list(pc_x          = input$pc_x,
                     pc_y          = input$pc_y,
                     show_stats    = input$show_stats,
                     show_ellipse  = input$show_ellipse,
                     ellipse_type  = input$ellipse_type,
                     ellipse_alpha = input$ellipse_alpha,
                     show_labels   = input$show_labels,
                     scaling_method = scaling_method,
                     seed = seed, n_resamples = n_resamples,
                     train_fraction = boot_results$train_fraction,
                     n_permutations = permI,
                     VIP_score_threshold = VIP_score_threshold)
      
      ggsave(file.path(paths$sup_chart, "PLS-DA", paste0("PLS-DA_Permutation_", hypo_name, ".pdf")),
             plot = perm_plot, width = 15, height = 10, bg = "white")
      
      write.csv(vip_df,
                file.path(paths$sup_data, "PLS-DA", paste0("PLS-DA_All_VIP_", hypo_name, ".csv")),
                row.names = FALSE)
      write.csv(dplyr::filter(vip_df, vip_score >= VIP_score_threshold),
                file.path(paths$sup_data, "PLS-DA", paste0("PLS-DA_Top_VIP_", hypo_name, ".csv")),
                row.names = FALSE)
      write.csv(score_df,
                file.path(paths$sup_data, "PLS-DA", paste0("Component_scores_", hypo_name, ".csv")),
                row.names = TRUE)
      
      jsonlite::write_json(params,
                           file.path(paths$sup_param, "PLS-DA", paste0("PLS-DA_", hypo_name, "_params.json")),
                           pretty = TRUE, auto_unbox = TRUE)
      
      jsonlite::write_json(boot_results, file.path(paths$sup_data, "PLS-DA", paste0("PLS-DA_", hypo_name, "_validation_result.json")),
                           pretty = TRUE, auto_unbox = TRUE)
      
      stopApp(list(
        model            = model,
        preprocessing    = scaled$parameters,
        plot             = p,
        scores           = score_df,
        vip              = dplyr::filter(vip_df, vip_score >= VIP_score_threshold),
        all_vip          = vip_df,
        R2X              = round(model@summaryDF$`R2X(cum)`, 3),
        R2Y              = round(model@summaryDF$`R2Y(cum)`, 3),
        Q2               = round(model@summaryDF$`Q2(cum)`, 3),
        permutation_pval = permutation_pval,
        bootstrap_cv     = boot_results,  
        params           = params
      ))
    })
  }
  
  runApp(shinyApp(ui, server), launch.browser = TRUE)
}


#-------------------------------------------------------------------------------------------------------------------


#' Generate a VIP score summary plot (dot plot + group intensity heatmap)
#'
#' @param pre_scaled_matrix Log-transformed, non-scaled matrix : Samples x Features, aligned to the selected statistical matrix
#' #' @param matrix_choice  Choice of matrix made at an early stage :  unannotated features / annotated features / features with and without annotations
#' @param metadata_hypo Metadata table containing sample information : columns ("SampleName", hypo_name)
#' @param hypo_name Name of the hypothesis currently being analysed (chr)
#' @param paths Output paths for saving results (list of chr)
#' @param chosen_color Colours associated with each group name (Named chr)
#' @param plsda_vip data.frame (feature, vip_score) from run_plsda_analysis()$all_vip, or NULL
#' @param oplsda_vip data.frame (feature, vip_score) from run_oplsda_analysis()$all_vip, or NULL
#' @return List containing the plot, underlying data and export params. NULL if no VIP table available.

run_vip_summary_plot <- function(pre_scaled_matrix, matrix_choice, metadata_hypo, 
                                 hypo_name, paths, chosen_color,
                                 plsda_vip = NULL, oplsda_vip = NULL, Annotation_summary_table = NULL) {
  
  # ── Guards ─────────────────────────────────────────────────────────────
  
  if (is.null(plsda_vip) && is.null(oplsda_vip)) {
    warning("[VIP summary] No VIP table available. Returning NULL.")
    return(NULL)
  }
  
  vip_sources <- list("PLS-DA" = plsda_vip, "OPLS-DA" = oplsda_vip)
  vip_sources <- vip_sources[!sapply(vip_sources, is.null)]
  
  
  # ══════════════════════════════════════════════════════════════════════════
  # DATA PREPARATION
  # ══════════════════════════════════════════════════════════════════════════
  
  X <- pre_scaled_matrix
  
  # Native IDs and display names were aligned in run_hypothesis_analyses.
  
  # ── Attach Sample column ──────────────────────────────────────────────────
  
  X <- data.frame(Sample = rownames(X), X, row.names = NULL, check.names = FALSE)
  
  # ── Join metadata ─────────────────────────────────────────────────────────
  
  pre_scaled_matrix <- X %>%
    dplyr::left_join(
      metadata_hypo[, c("SampleName", hypo_name)],
      by = c("Sample" = "SampleName")
    ) %>%
    dplyr::filter(!is.na(.data[[hypo_name]]))
  
  
  
  groups <- levels(droplevels(as.factor(pre_scaled_matrix[[hypo_name]])))
  
  if (length(groups) < 2) {
    warning("[VIP summary] Fewer than 2 groups found. Returning NULL.")
    return(NULL)
  }
  
  max_n <- max(sapply(vip_sources, nrow))
  
  # ── UI ─────────────────────────────────────────────────────────────────
  
  ui <- fluidPage(
    titlePanel(paste0("\U0001F4C8 VIP plots — ", hypo_name)),
    sidebarLayout(
      sidebarPanel(
        radioButtons("vip_source", "VIP source", choices = names(vip_sources)),
        sliderInput("top_n", "Number of features", value = min(max_n, 20), min = 1, max = max_n, step = 1),
        hr(),
        textInput("fig_name", "File name (without extension)", value = ""),
        actionButton("export_fig", "Save figure", class = "btn-primary"),
        textOutput("export_status"),
        hr(),
        actionButton("save", "Continue", class = "btn-success")
      ),
      mainPanel(plotOutput("plot", height = "80vh"))
    )
  )
  
  # ── Server ────────────────────────────────────────────────────────────
  
  server <- function(input, output, session) {
    
    fig_exported <- reactiveValues()
    for (nm in names(vip_sources)) fig_exported[[nm]] <- FALSE
    export_msg   <- reactiveVal("")
    
    # Top-N VIP features, sorted ascending so the highest VIP ends up at the
    # top of the plot (ggplot draws the first factor level at the bottom).
    
    vip_df <- reactive({
      vip_sources[[input$vip_source]] %>%
        dplyr::arrange(dplyr::desc(vip_score)) %>%
        dplyr::slice_head(n = input$top_n) %>%
        dplyr::arrange(vip_score) %>%
        dplyr::mutate(feature = factor(feature, levels = feature))
    })
    
    # Group means per feature, then row-scaled 0-1 (blue = low, red = high),
    # computed on the pre-scaled matrix 
    
    heat_df <- reactive({
      
      feats <- as.character(vip_df()$feature)
      
      medians_long <- pre_scaled_matrix %>%
        dplyr::select(dplyr::all_of(c(hypo_name, feats))) %>%
        dplyr::group_by(.data[[hypo_name]]) %>%
        dplyr::summarise(dplyr::across(everything(), ~ median(.x, na.rm = TRUE)), .groups = "drop") %>%
        tidyr::pivot_longer(-dplyr::all_of(hypo_name), names_to = "feature", values_to = "value") %>%
        dplyr::group_by(feature) %>%
        dplyr::mutate(scaled = if (diff(range(value, na.rm = TRUE)) == 0) 0.5
                      else (value - min(value)) / diff(range(value))) %>%
        dplyr::ungroup()
      
      medians_long$feature         <- factor(medians_long$feature, levels = levels(vip_df()$feature))
      medians_long[[hypo_name]]    <- factor(medians_long[[hypo_name]], levels = groups)
      medians_long
    })
    
    plot_reactive <- reactive({
      
      p_dot <- ggplot(vip_df(), aes(vip_score, feature)) +
        geom_segment(aes(x = min(vip_score)-0.5, xend = vip_score, yend = feature),
                     color = "grey85", linetype = "dotted") +
        geom_point(size = 3.5, shape = 21, fill = "grey20", color = "black") +
        labs(x = "VIP scores", y = NULL) +
        theme_classic()
      
      p_heat <- ggplot(heat_df(), aes(.data[[hypo_name]], feature, fill = scaled)) +
        geom_tile(color = "white") +
        scale_fill_gradientn(colors = c("#2166AC", "white", "#B2182B"), limits = c(0, 1),
                             breaks = c(0, 1), labels = c("Decrease", "Increase"), name = NULL) +
        scale_x_discrete(position = "top") +
        labs(x = NULL, y = NULL) +
        theme_minimal() +
        theme(axis.text.y = element_blank(), axis.ticks = element_blank(), panel.grid = element_blank(),
              axis.text.x = ggtext::element_markdown(angle = 0, hjust = 0, vjust = 0))
      
      patchwork::wrap_plots(p_dot, p_heat, widths = c(3, 1))
    })
    
    output$plot           <- renderPlot({ plot_reactive() })
    output$export_status  <- renderText({ export_msg() })
    
    observeEvent(input$export_fig, {
      
      name <- trimws(input$fig_name)
      fig_name <- if (nzchar(name)) paste0(sub("\\.pdf$", "", name), ".pdf")
      else paste0("VIP_plot_", hypo_name, "_", input$vip_source, ".pdf")
      
      fig_path <- file.path(paths$sup_chart, "VIP_plots", fig_name)
      dir.create(dirname(fig_path), recursive = TRUE, showWarnings = FALSE)
      ggsave(fig_path, plot_reactive(), width = 14, height = 10, bg = "white")
      
      fig_exported[[input$vip_source]] <- TRUE
      export_msg(paste0("✔ Saved : ", fig_name))
    })
    
    observeEvent(input$save, {
      
      missing_sr <- names(vip_sources)[!sapply(names(vip_sources), function(s) fig_exported[[s]])]
      
      if (length(missing_sr) > 0) {
        showNotification(
          paste("⚠ Don’t forget to save :", paste(missing_sr, collapse = ", "), " \U0001F40B"),
          type = "warning"
        )
        return()
      }
      
      out_data  <- file.path(paths$sup_data,  "VIP_plots")
      out_param <- file.path(paths$sup_param, "VIP_plots")
      dir.create(out_data,  recursive = TRUE, showWarnings = FALSE)
      dir.create(out_param, recursive = TRUE, showWarnings = FALSE)
      
      final_table <- heat_df() %>%
        tidyr::pivot_wider(names_from = dplyr::all_of(hypo_name), values_from = scaled,
                           names_prefix = "scaled_") %>%
        dplyr::left_join(as.data.frame(vip_df()), by = "feature")
      
      write.csv(final_table, file.path(out_data, paste0("VIP_plot_table", hypo_name,
                                                        input$vip_source,".csv")), row.names = FALSE)
      
      params <- list(vip_source = input$vip_source, top_n = input$top_n)
      jsonlite::write_json(params, file.path(out_param, paste0("VIP_plots_", hypo_name,
                                                               input$vip_source, "_params.json")),
                           pretty = TRUE, auto_unbox = TRUE)
      
      stopApp(list(plot = plot_reactive(), data = final_table, params = params))
    })
  }
  
  runApp(shinyApp(ui, server), launch.browser = TRUE)
}


#-------------------------------------------------------------------------------------------------------------------


#' Generate a VIP score boxplot summary (one panel per feature)
#'
#' @param pre_scaled_matrix Log-transformed, non-scaled matrix : Samples x Features, aligned to the selected statistical matrix
#' @param matrix_choice  Choice of matrix made at an early stage :  unannotated features / annotated features / features with and without annotations
#' @param metadata_hypo Metadata table containing sample information : columns ("SampleName", hypo_name)
#' @param hypo_name Name of the hypothesis currently being analysed (chr)
#' @param paths Output paths for saving results (list of chr)
#' @param chosen_color Colours associated with each group name (Named chr)
#' @param plsda_vip data.frame (feature, vip_score) from run_plsda_analysis()$all_vip, or NULL
#' @param oplsda_vip data.frame (feature, vip_score) from run_oplsda_analysis()$all_vip, or NULL
#' @param Volcano_res Full return value of run_volcano_analysis() for this hypothesis, or NULL.
#'   Only used when the hypothesis has exactly 2 groups, via Volcano_res$global_univariate$volcano_stats
#'   (columns feature, padj).
#' @return List containing the plot, underlying data and export params. NULL if no VIP table available.


run_vip_boxplot <- function(pre_scaled_matrix, matrix_choice, metadata_hypo, 
                            hypo_name, paths, chosen_color,
                            plsda_vip = NULL, oplsda_vip = NULL, Annotation_summary_table = NULL,
                            Volcano_res = NULL) {
  
  # ── Guards ─────────────────────────────────────────────────────────────
  
  if (is.null(plsda_vip) && is.null(oplsda_vip)) {
    warning("[VIP summary] No VIP table available. Returning NULL.")
    return(NULL)
  }
  
  vip_sources <- list("PLS-DA" = plsda_vip, "OPLS-DA" = oplsda_vip)
  vip_sources <- vip_sources[!sapply(vip_sources, is.null)]
  
  
  # ══════════════════════════════════════════════════════════════════════════
  # DATA PREPARATION
  # ══════════════════════════════════════════════════════════════════════════
  
  X <- pre_scaled_matrix
  
  # Native IDs and display names were aligned in run_hypothesis_analyses.
  
  # ── Attach Sample column ──────────────────────────────────────────────────
  
  X <- data.frame(Sample = rownames(X), X, row.names = NULL, check.names = FALSE)
  
  # ── Join metadata ─────────────────────────────────────────────────────────
  
  pre_scaled_matrix <- X %>%
    dplyr::left_join(
      metadata_hypo[, c("SampleName", hypo_name)],
      by = c("Sample" = "SampleName")
    ) %>%
    dplyr::filter(!is.na(.data[[hypo_name]]))
  
  
  
  groups <- levels(droplevels(as.factor(pre_scaled_matrix[[hypo_name]])))
  
  if (length(groups) < 2) {
    warning("[VIP summary] Fewer than 2 groups found. Returning NULL.")
    return(NULL)
  }
  
  # ── Reorder groups : reference on the left, comparison on the right ──────
  # (Only when exactly 2 groups and Volcano_res carries ref_group/comp_group
  # matching this hypothesis — otherwise the natural/alphabetical order is kept)
  
  if (length(groups) == 2 && !is.null(Volcano_res) && !is.null(Volcano_res$parameters)) {
    
    ref_group  <- Volcano_res$parameters$ref_group
    comp_group <- Volcano_res$parameters$comp_group
    
    if (all(c(ref_group, comp_group) %in% groups)) {
      groups <- c(ref_group, comp_group)
    }
  }
  
  max_n <- max(sapply(vip_sources, nrow))
  
  # ── Significance stars (2-group hypotheses only, reusing volcano padj) ────
  
  padj_table <- if (length(groups) == 2 && !is.null(Volcano_res) && !is.null(Volcano_res$global_univariate)) {
    Volcano_res$global_univariate$volcano_stats %>%
      dplyr::select(feature, padj) %>%
      dplyr::mutate(stars = dplyr::case_when(
        padj < 0.001 ~ "***",
        padj < 0.01  ~ "**",
        padj < 0.05  ~ "*",
        TRUE         ~ "NS"
      ))
  } else {
    NULL
  }
  
  # ── UI ─────────────────────────────────────────────────────────────────
  
  ui <- fluidPage(
    titlePanel(paste0("\U0001F4C8 VIP boxplots — ", hypo_name)),
    sidebarLayout(
      sidebarPanel(
        radioButtons("vip_source", "VIP source", choices = names(vip_sources)),
        sliderInput("top_n", "Number of features", value = min(max_n, 20), min = 1, max = max_n, step = 1),
        hr(),
        uiOutput("feature_picker"),
        hr(),
        textInput("folder_name", "Export folder name (optional)", value = ""),
        actionButton("export_fig", "Save all boxplots", class = "btn-primary"),
        textOutput("export_status"),
        hr(),
        actionButton("save", "Continue", class = "btn-success")
      ),
      mainPanel(plotOutput("plot", height = "80vh"))
    )
  )
  
  # ── Server ────────────────────────────────────────────────────────────
  
  server <- function(input, output, session) {
    
    fig_exported <- reactiveValues()
    for (nm in names(vip_sources)) fig_exported[[nm]] <- FALSE
    export_msg   <- reactiveVal("")
    
    # Top-N VIP features, sorted descending
    
    vip_df <- reactive({
      vip_sources[[input$vip_source]] %>%
        dplyr::arrange(dplyr::desc(vip_score)) %>%
        dplyr::slice_head(n = input$top_n) %>%
        dplyr::mutate(feature = factor(feature, levels = feature))
    })
    
    # Long-format table (log-transformed, non-scaled values) for boxplots
    
    box_df <- reactive({
      
      feats <- as.character(vip_df()$feature)
      
      pre_scaled_matrix %>%
        dplyr::select(dplyr::all_of(c("Sample", hypo_name, feats))) %>%
        tidyr::pivot_longer(
          -dplyr::all_of(c("Sample", hypo_name)),
          names_to = "feature",
          values_to = "value"
        ) %>%
        dplyr::mutate(
          feature = factor(feature, levels = levels(vip_df()$feature)),
          !!hypo_name := factor(.data[[hypo_name]], levels = groups)
        )
    })
    
    # Single-feature boxplot, reused for on-screen preview and export
    
    single_plot <- function(feat) {
      
      df <- dplyr::filter(box_df(), feature == feat)
      
      # Group labels with sample size
      
      n_labels <- df %>%
        dplyr::count(.data[[hypo_name]]) %>%
        dplyr::mutate(label = paste0(.data[[hypo_name]], "\n(n=", n, ")"))
      
      # Plot
      
      p <- ggplot(df, aes(x = .data[[hypo_name]], y = value, fill = .data[[hypo_name]])) +
        geom_boxplot(outlier.shape = NA, alpha = 0.8) +
        geom_jitter(width = 0.15, size = 1.8, alpha = 0.8, shape = 21,
                    fill = "black", color = "white", stroke = 0.4) +
        scale_fill_manual(values = chosen_color) +
        scale_x_discrete(labels = n_labels$label) +
        labs(x = NULL, y = "Log10 intensity", title = feat, fill = NULL) +
        theme_classic() +
        theme(axis.text.x = element_text(angle = 45, hjust = 1),
              plot.title = element_text(face = "bold", hjust = 0.5))
      
      # Significance stars from the global_univariate volcano padj (2-group hypotheses only)
      
      if (!is.null(padj_table) && feat %in% padj_table$feature) {
        
        stars_lab <- padj_table$stars[padj_table$feature == feat]
        
        p <- p +
          scale_y_continuous(expand = expansion(mult = c(0.05, 0.15))) +
          ggsignif::geom_signif(comparisons = list(groups),
                                annotations = stars_lab,
                                y_position  = max(df$value, na.rm = TRUE) * 1.05,
                                tip_length  = 0.01)
      }
      
      p
    }
    
    output$feature_picker <- renderUI({
      selectInput("feature_pick", "Preview feature", choices = levels(vip_df()$feature))
    })
    
    output$plot <- renderPlot({
      req(input$feature_pick)
      single_plot(input$feature_pick)
    })
    
    output$export_status  <- renderText({ export_msg() })
    
    observeEvent(input$export_fig, {
      
      folder_name <- trimws(input$folder_name)
      folder_name <- if (nzchar(folder_name)) folder_name
      else paste0("VIP_boxplots_", hypo_name, "_", input$vip_source)
      
      out_dir <- file.path(paths$sup_chart, "VIP_boxplot", folder_name)
      dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
      
      # One ggsave per feature -> one PDF per VIP, saved automatically
      
      for (feat in levels(vip_df()$feature)) {
        safe_name <- gsub("[/\\:*?\"<>|]", "_", feat)
        tryCatch(
          ggsave(file.path(out_dir, paste0(safe_name, ".pdf")), single_plot(feat),
                 width = 7, height = 6, bg = "white"),
          error = function(e) warning("[VIP boxplot] Skipped '", feat, "' : ", conditionMessage(e))
        )
      }
      
      fig_exported[[input$vip_source]] <- TRUE
      export_msg(paste0("✔ ", input$top_n, " boxplots saved in : ", folder_name))
    })
    
    observeEvent(input$save, {
      
      missing_sr <- names(vip_sources)[!sapply(names(vip_sources), function(s) fig_exported[[s]])]
      
      if (length(missing_sr) > 0) {
        showNotification(
          paste("⚠ Don’t forget to save :", paste(missing_sr, collapse = ", "), " \U0001F40B"),
          type = "warning"
        )
        return()
      }
      
      out_data  <- file.path(paths$sup_data,  "VIP_boxplot")
      out_param <- file.path(paths$sup_param, "VIP_boxplot")
      dir.create(out_data,  recursive = TRUE, showWarnings = FALSE)
      dir.create(out_param, recursive = TRUE, showWarnings = FALSE)
      
      final_table <- box_df() %>%
        dplyr::left_join(as.data.frame(vip_df()), by = "feature")
      
      if (!is.null(padj_table)) {
        final_table <- final_table %>%
          dplyr::left_join(padj_table, by = "feature")
      }
      
      write.csv(final_table, file.path(out_data, paste0("VIP_boxplot_table_", hypo_name, "_",
                                                        input$vip_source, ".csv")), row.names = FALSE)
      
      params <- list(vip_source = input$vip_source, top_n = input$top_n)
      jsonlite::write_json(params, file.path(out_param, paste0("VIP_boxplots_", hypo_name, "_",
                                                               input$vip_source, "_params.json")),
                           pretty = TRUE, auto_unbox = TRUE)
      
      stopApp(list(data = final_table, params = params))
    })
  }
  
  runApp(shinyApp(ui, server), launch.browser = TRUE)
}


#-------------------------------------------------------------------------------------------------------------------


#' Generate a VIP heatmap
#'
#' @param stats_matrix Input data matrix : Samples * Features + 1 class column
#' @param matrix_choice  Choice of matrix made at an early stage :  unannotated features / annotated features / features with and without annotations
#' @param metadata_hypo Metadata table containing sample information : columns ("SampleName", hypo_name)
#' @param hypo_name Name of the hypothesis currently being analysed (chr)
#' @param paths Output paths for saving results (list of chr)
#' @param chosen_color Colours associated with each group name (Named chr)
#' @param plsda_vip data.frame (feature, vip_score) from run_plsda_analysis()$all_vip, or NULL
#' @param oplsda_vip data.frame (feature, vip_score) from run_oplsda_analysis()$all_vip, or NULL
#' @param Volcano_res Full return value of run_volcano_analysis() for this hypothesis, or NULL.
#'   Only used when the hypothesis has exactly 2 groups, via Volcano_res$global_univariate$volcano_stats
#'   (columns feature, padj).
#' @return List containing the plot, underlying data and export params. NULL if no VIP table available.
#' 

run_vip_heatmap <- function(stats_matrix, matrix_choice, metadata_hypo,
                            hypo_name, paths, chosen_color,
                            plsda_vip = NULL, oplsda_vip = NULL, Annotation_summary_table = NULL,
                            Volcano_res = NULL) {
  
  # ── Guards ─────────────────────────────────────────────────────────────
  
  if (is.null(plsda_vip) && is.null(oplsda_vip)) {
    warning("[VIP heatmap] No VIP table available. Returning NULL.")
    return(NULL)
  }
  
  vip_sources <- list("PLS-DA" = plsda_vip, "OPLS-DA" = oplsda_vip)
  vip_sources <- vip_sources[!sapply(vip_sources, is.null)]
  vip_sources <- vip_sources[vapply(vip_sources, nrow, integer(1)) > 0L]
  if (length(vip_sources) == 0L) {
    warning("[VIP heatmap] All VIP tables are empty. Returning NULL.")
    return(NULL)
  }
  
  groups <- levels(droplevels(as.factor(metadata_hypo[[hypo_name]])))
  
  if (length(groups) < 2) {
    warning("[VIP heatmap] Fewer than 2 groups found. Returning NULL.")
    return(NULL)
  }
  
  # ── Reorder groups : reference on the left, comparison on the right ──────
  
  if (length(groups) == 2 && !is.null(Volcano_res) && !is.null(Volcano_res$parameters)) {
    
    ref_group  <- Volcano_res$parameters$ref_group
    comp_group <- Volcano_res$parameters$comp_group
    
    if (all(c(ref_group, comp_group) %in% groups)) {
      groups <- c(ref_group, comp_group)
    }
  }
  
  max_n <- max(sapply(vip_sources, nrow))
  
  # ── Significance stars (2-group hypotheses only, reusing volcano padj) ────
  
  padj_table <- if (length(groups) == 2 && !is.null(Volcano_res) && !is.null(Volcano_res$global_univariate)) {
    Volcano_res$global_univariate$volcano_stats %>%
      dplyr::select(feature, padj) %>%
      dplyr::mutate(stars = dplyr::case_when(
        padj < 0.001 ~ "***",
        padj < 0.01  ~ "**",
        padj < 0.05  ~ "*",
        TRUE         ~ "NS"
      ))
  } else {
    NULL
  }
  
  # ── Sample / Group annotation ────────────────────────────────────────────
  # Built once : it only depends on samples (metadata_hypo), never on which
  # features/VIP source is selected, so it is shared by every VIP source.
  
  annotations_full <- data.frame(
    Sample = metadata_hypo$SampleName,
    Group  = metadata_hypo[[hypo_name]]
  )
  annotations_full$Group <- factor(annotations_full$Group, levels = groups)
  annotations_full <- tibble::column_to_rownames(annotations_full, var = "Sample")
  
  sample_order <- rownames(stats_matrix)[rownames(stats_matrix) %in% rownames(annotations_full)]
  if (length(sample_order) < 2L) {
    warning("[VIP heatmap] Fewer than 2 matching samples. Returning NULL.")
    return(NULL)
  }
  annotations  <- annotations_full[sample_order, , drop = FALSE]
  
  col_ann             <- HeatmapAnnotation(df = annotations, col = list(Group = chosen_color))
  column_custom_order <- rownames(annotations)[order(annotations$Group)]
  column_split_vec    <- annotations$Group
  
  # ── Feature selection + Gap statistic for a given VIP source ─────────────
  
  build_features <- function(vip_source, top_n) {
    top_n <- as.integer(top_n)
    
    feats <- vip_sources[[vip_source]] %>%
      dplyr::arrange(dplyr::desc(vip_score)) %>%
      dplyr::slice_head(n = top_n)
    
    valid_feats <- intersect(as.character(feats$feature), colnames(stats_matrix))
    if (length(valid_feats) < nrow(feats)) {
      warning("[VIP heatmap] ", nrow(feats) - length(valid_feats),
              " VIP feature(s) not found in stats_matrix and were dropped.")
    }
    feats <- feats[as.character(feats$feature) %in% valid_feats, , drop = FALSE]
    feats <- feats[!duplicated(as.character(feats$feature)), , drop = FALSE]
    
    # Check columns BEFORE as.matrix(): one character column would coerce
    # the entire matrix to character and kmeans() would create NA values.
    values <- as.data.frame(stats_matrix[sample_order, as.character(feats$feature),
                                         drop = FALSE], check.names = FALSE)
    numeric_features <- vapply(values, is.numeric, logical(1))
    if (any(!numeric_features)) {
      warning("[VIP heatmap] ", vip_source, ": non-numeric feature(s) excluded: ",
              paste(names(values)[!numeric_features], collapse = ", "), call. = FALSE)
    }
    values <- values[, numeric_features, drop = FALSE]
    if (ncol(values) == 0L) {
      warning("[VIP heatmap] ", vip_source, ": no matching numeric VIP features. Skipping heatmap.",
              call. = FALSE)
      return(NULL)
    }
    
    mat <- t(as.matrix(values))
    finite_features <- rowSums(!is.finite(mat)) == 0L
    if (any(!finite_features)) {
      warning("[VIP heatmap] ", vip_source, ": ", sum(!finite_features),
              " feature(s) with NA/NaN/Inf excluded from this heatmap: ",
              paste(rownames(mat)[!finite_features], collapse = ", "), call. = FALSE)
    }
    mat <- mat[finite_features, , drop = FALSE]
    # Preserve exact alignment between matrix rows, labels and VIP bars.
    feats <- feats[match(rownames(mat), as.character(feats$feature)), , drop = FALSE]
    finite_vip <- is.finite(feats$vip_score)
    if (any(!finite_vip)) {
      warning("[VIP heatmap] ", vip_source, ": non-finite VIP score(s) excluded: ",
              paste(as.character(feats$feature[!finite_vip]), collapse = ", "), call. = FALSE)
    }
    mat <- mat[finite_vip, , drop = FALSE]
    feats <- feats[finite_vip, , drop = FALSE]
    if (nrow(mat) == 0L) {
      warning("[VIP heatmap] ", vip_source, ": no finite VIP features remain. Skipping heatmap.",
              call. = FALSE)
      return(NULL)
    }
    
    row_labels <- rownames(mat)
    if (!is.null(padj_table)) {
      stars <- padj_table$stars[match(row_labels, padj_table$feature)]
      stars[is.na(stars)] <- ""
      row_labels <- trimws(paste0(row_labels, " (", stars,")"))
    }
    
    # clusGap requires K.max >= 2. Keep k below the number of distinct
    # profiles, otherwise within-cluster dispersion can be zero (log(0)).
    k_max <- min(8L, nrow(mat) - 1L, nrow(unique(mat)) - 1L)
    suggested_k <- 1L
    gap_note <- "Gap unavailable: fewer than 3 distinct feature profiles; using 1 cluster."
    if (k_max >= 2L) {
      set.seed(31)
      gap_result <- tryCatch({
        gap <- cluster::clusGap(
          mat,
          FUNcluster = function(x, k) stats::kmeans(x, centers = k, nstart = 15),
          K.max = k_max,
          B = 25,
          verbose = FALSE
        )
        if (any(!is.finite(gap$Tab[, c("gap", "SE.sim")]))) {
          stop("non-finite Gap statistic or standard error")
        }
        cluster::maxSE(gap$Tab[, "gap"], gap$Tab[, "SE.sim"], method = "firstSEmax")
      }, error = function(e) {
        warning("[VIP heatmap] ", vip_source, ": Gap statistic unavailable (",
                conditionMessage(e), "); using 1 row cluster.", call. = FALSE)
        NULL
      })
      if (!is.null(gap_result)) {
        suggested_k <- gap_result
        gap_note <- "Gap statistic computed."
      } else {
        gap_note <- "Gap unavailable: numerical failure; using 1 cluster."
      }
    }
    
    list(
      stats_matrix = mat,
      row_labels   = row_labels,
      vip_scores   = round(feats$vip_score, 2),
      suggested_k  = suggested_k,
      gap_note     = gap_note
    )
  }
  
  # The preview and each exported VIP source can retain different row counts.
  bounded_row_km <- function(mat, k) {
    max_k <- max(1L, min(nrow(mat) - 1L, nrow(unique(mat))))
    if (length(k) != 1L || !is.finite(k)) return(1L)
    as.integer(max(1L, min(floor(k), max_k)))
  }
  
  # ── Heatmap object from a feature set + a set of display options ─────────
  # Same builder used for the live Shiny preview and for the final save loop.
  
  make_heatmap <- function(mat, row_labels, vip_scores, opts) {
    ComplexHeatmap::Heatmap(
      mat,
      name = "Scaled value",
      top_annotation = col_ann,
      right_annotation = if (opts$show_vip_bars) {
        rowAnnotation(
          `VIP score` = anno_barplot(
            vip_scores,
            baseline = 0,
            border = TRUE,
            bar_width = 0.7,
            gp = gpar(
              fill = "grey40",
              col = NA
            ),
            ylim = c(0, max(vip_scores, na.rm = TRUE) * 1.05),
            extend = 0,
            axis = TRUE,
            background = FALSE,
            width = unit(3, "cm")
          )
        )
      } else NULL,
      row_labels = row_labels,
      show_row_names = opts$show_row_names,
      column_title = "Samples",
      row_title = "Features",
      row_names_side = "left",
      cluster_columns = opts$cluster_columns && ncol(mat) > 1L,
      cluster_rows = opts$cluster_rows && nrow(mat) > 1L,
      clustering_method_columns = opts$clustering_method_columns,
      clustering_method_rows = opts$clustering_method_rows,
      clustering_distance_columns = opts$clustering_distance_columns,
      clustering_distance_rows = opts$clustering_distance_rows,
      column_order = opts$column_order,
      column_split = opts$column_split,
      col = circlize::colorRamp2(c(-2, 0, 2), c("#2166AC", "white", "#B2182B")),
      show_row_dend = opts$show_row_dend,
      row_dend_width = unit(opts$row_dend_width, "cm"),
      column_dend_height = unit(opts$column_dend_height, "cm"),
      row_dend_gp = gpar(col = "black", lwd = 1),
      row_gap = unit(opts$row_gap, "cm"),
      row_km = bounded_row_km(mat, opts$row_km),
      show_parent_dend_line = opts$show_parent_dend_line
    )
  }
  
  # ══════════════════════════════════════════════════════════════════════════
  # SHINY APP — used only to tune display options. Feature selection (VIP
  # source / top N) drives the live preview, but on Submit only the display
  # options are returned : every available VIP source is then rendered and
  # saved with those same options (see save loop below).
  # ══════════════════════════════════════════════════════════════════════════
  
  run_shiny_builder <- function() {
    
    ui <- fluidPage(
      titlePanel(paste0("\U0001F3C5 VIP heatmap — ", hypo_name)),
      
      sidebarLayout(
        sidebarPanel(
          
          radioButtons("vip_source", "VIP source (preview only)", choices = names(vip_sources)),
          
          numericInput("top_n", "Number of features", value = min(max_n, 25), min = 1, max = max_n, step = 1),
          
          actionButton("update_features", "Update features", class = "btn-secondary"),
          
          textOutput("suggested_k_text"),
          
          hr(),
          
          numericInput("row_km", "Row k-means clusters", value = 1, min = 1, max = max_n, step = 1),
          
          checkboxInput("cluster_rows", "Cluster rows", TRUE),
          
          checkboxInput("cluster_columns", "Cluster columns", TRUE),
          
          selectInput("clustering_distance_rows", "Row clustering distance",
                      choices = c("euclidean","manhattan","maximum","canberra","binary","minkowski"),
                      selected = "euclidean"),
          
          selectInput("clustering_distance_columns", "Column clustering distance",
                      choices = c("euclidean","manhattan","maximum","canberra","binary","minkowski"),
                      selected = "euclidean"),
          
          selectInput("clustering_method_rows", "Row clustering method",
                      choices = c("ward.D","ward.D2","complete","average","single","centroid"),
                      selected = "ward.D2"),
          
          selectInput("clustering_method_columns", "Column clustering method",
                      choices = c("ward.D","ward.D2","complete","average","single","centroid"),
                      selected = "ward.D2"),
          
          sliderInput("row_dend_width", "Row dendrogram width (cm)", 0.5, 10, 2, 0.5),
          
          sliderInput("column_dend_height", "Column dendrogram height (cm)", 0.5, 10, 3, 0.5),
          
          sliderInput("row_gap", "row_gap (cm)", 0, 2, 0.5, 0.1),
          
          checkboxInput("show_row_names", "Show row names", TRUE),
          
          checkboxInput("show_row_dend", "Show row dendrogram", TRUE),
          
          checkboxInput("show_parent_dend_line", "Show parent dendrogram lines", TRUE),
          
          checkboxInput("use_column_split", "Use column split", TRUE),
          
          checkboxInput("use_column_order", "Use custom column order", TRUE),
          
          checkboxInput("show_vip_bars", "Show VIP score bars", TRUE),
          
          helpText("On Submit, these display settings are applied to save one heatmap ",
                   "per available VIP source (PLS-DA / OPLS-DA)."),
          
          actionButton("submit", "Submit", class = "btn-success")
        ),
        
        mainPanel(
          tabsetPanel(
            tabPanel("Parameter Description",
                     
                     hr(),
                     tags$b("VIP source"),
                     p("Which VIP table (PLS-DA / OPLS-DA) drives the live preview. Both are saved regardless of this choice."),
                     
                     tags$b("Number of features"),
                     p("Top-N features ranked by VIP score."),
                     
                     tags$b("Update features"),
                     p("Rebuilds the preview matrix and recomputes the Gap statistic for the selected VIP source and top N."),
                     
                     tags$b("Row k-means clustering"),
                     p("Apply k-means clustering on rows. If > 1, heatmap rows are split by k-means."),
                     
                     tags$b("Cluster rows"),
                     p("Enable hierarchical clustering on rows."),
                     
                     tags$b("Cluster columns"),
                     p("Enable hierarchical clustering on columns."),
                     
                     tags$b("Row / Column clustering distance"),
                     p("Distance metric used for hierarchical clustering."),
                     
                     tags$b("Row / Column clustering method"),
                     p("Agglomeration method used for hierarchical clustering."),
                     
                     tags$b("Row dendrogram width / Column dendrogram height"),
                     p("Adjusts dendrogram line size."),
                     
                     tags$b("Row gap"),
                     p("Adds a space between feature clusters."),
                     
                     tags$b("Show row names"),
                     p("Display feature names (with significance stars, if available) on the heatmap rows."),
                     
                     tags$b("Show row dendrogram / parent dendrogram lines"),
                     p("Displays the hierarchical clustering dendrogram / manual split lines."),
                     
                     tags$b("Use column split / column order"),
                     p("Split / order heatmap columns by group. Ignored if column clustering is activated."),
                     
                     tags$b("Show VIP score bars"),
                     p("Adds a right-side bar plot of the VIP score for each feature.")),
            
            tabPanel("Reactive Heatmap",
                     plotOutput("heatmap_plot", height = "80vh"))
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      
      feat_data <- reactiveValues(stats_matrix = NULL, row_labels = NULL, vip_scores = NULL,
                                  suggested_k = 1, gap_note = "")
      
      update_feat_data <- function(vip_source, top_n) {
        feat <- build_features(vip_source, top_n)
        if (is.null(feat)) {
          feat_data$stats_matrix <- NULL
          feat_data$row_labels <- NULL
          feat_data$vip_scores <- NULL
          feat_data$suggested_k <- 1L
          feat_data$gap_note <- "No valid VIP features for this selection."
          showNotification("No valid VIP features for this selection.", type = "warning")
          updateNumericInput(session, "row_km", value = 1, min = 1, max = 1)
          return(invisible(NULL))
        }
        feat_data$stats_matrix <- feat$stats_matrix
        feat_data$row_labels   <- feat$row_labels
        feat_data$vip_scores   <- feat$vip_scores
        feat_data$suggested_k  <- feat$suggested_k
        feat_data$gap_note     <- feat$gap_note
        max_k <- max(1L, min(nrow(feat$stats_matrix) - 1L, nrow(unique(feat$stats_matrix))))
        updateNumericInput(session, "row_km", value = feat$suggested_k, min = 1, max = max_k)
      }
      
      # Eager initial computation : ensures feat_data is populated BEFORE
      # the first render, instead of relying on reactive execution order.
      update_feat_data(names(vip_sources)[1], min(max_n, 25))
      
      observeEvent(input$update_features, {
        req(is.finite(input$top_n), input$top_n >= 1)
        update_feat_data(input$vip_source, input$top_n)
      })
      
      output$suggested_k_text <- renderText({
        req(feat_data$suggested_k)
        paste0("Suggested row clusters: ", feat_data$suggested_k, ". ", feat_data$gap_note)
      })
      
      current_opts <- reactive({
        list(
          show_row_names = input$show_row_names,
          cluster_columns = input$cluster_columns,
          cluster_rows = input$cluster_rows,
          clustering_method_columns = input$clustering_method_columns,
          clustering_method_rows = input$clustering_method_rows,
          clustering_distance_columns = input$clustering_distance_columns,
          clustering_distance_rows = input$clustering_distance_rows,
          column_order = if (input$use_column_order && !input$cluster_columns) column_custom_order else NULL,
          column_split = if (input$use_column_split && !input$cluster_columns) column_split_vec else NULL,
          show_row_dend = input$show_row_dend,
          row_dend_width = input$row_dend_width,
          column_dend_height = input$column_dend_height,
          row_gap = input$row_gap,
          row_km = input$row_km,
          show_parent_dend_line = input$show_parent_dend_line,
          show_vip_bars = input$show_vip_bars
        )
      })
      
      heatmap_reactive <- reactive({
        req(feat_data$stats_matrix)
        make_heatmap(feat_data$stats_matrix, feat_data$row_labels, feat_data$vip_scores, current_opts())
      })
      
      output$heatmap_plot <- renderPlot({
        draw(heatmap_reactive())
      })
      
      observe({
        if (input$cluster_columns) {
          updateCheckboxInput(session, "use_column_order", value = FALSE)
          updateCheckboxInput(session, "use_column_split", value = FALSE)
        }
      })
      
      observeEvent(input$submit, {
        req(input$top_n)
        req(is.finite(input$top_n), input$top_n >= 1)
        if (input$clustering_method_rows == "ward.D2" && input$clustering_distance_rows != "euclidean") {
          showNotification("Row clustering : Ward.D2 requires euclidean distance", type = "error")
          return()
        }
        
        if (input$clustering_method_columns == "ward.D2" && input$clustering_distance_columns != "euclidean") {
          showNotification("Column clustering : Ward.D2 requires euclidean distance", type = "error")
          return()
        }
        
        stopApp(modifyList(current_opts(), list(top_n = input$top_n)))
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  Parameters <- run_shiny_builder()
  if (is.null(Parameters$top_n)) {
    message("[VIP heatmap] No feature count returned. Heatmap export skipped.")
    return(NULL)
  }
  
  # ── Save one heatmap per available VIP source ────────────────────────────
  
  out_chart <- file.path(paths$sup_chart, "VIP_heatmap")
  out_data  <- file.path(paths$sup_data, "VIP_heatmap")
  dir.create(out_chart, recursive = TRUE, showWarnings = FALSE)
  dir.create(out_data,  recursive = TRUE, showWarnings = FALSE)
  
  results <- list()
  
  for (src in names(vip_sources)) {
    
    feat <- build_features(src, Parameters$top_n)
    if (is.null(feat)) next
    opts_src <- modifyList(Parameters, list(row_km = bounded_row_km(feat$stats_matrix, Parameters$row_km)))
    hm   <- make_heatmap(feat$stats_matrix, feat$row_labels, feat$vip_scores, opts_src)
    
    params_src <- modifyList(opts_src, list(
      vip_source = src,
      features   = rownames(feat$stats_matrix),
      suggested_k = feat$suggested_k,
      gap_note = feat$gap_note,
      name = "Scaled value",
      column_title = "Samples",
      row_title = "Features",
      row_names_side = "left"
    ))
    
    n_features <- nrow(feat$stats_matrix)
    n_samples  <- ncol(feat$stats_matrix)
    
    pdf_width <- min(
      max(10, 0.35 * n_samples + 4),
      30
    )
    
    pdf_height <- min(
      max(8, 0.25 * n_features + 4),
      30
    )
    
    pdf(
      file.path(
        out_chart,
        paste0("VIP_heatmap_", hypo_name, "_", src, ".pdf")
      ),
      width = pdf_width,
      height = pdf_height
    )
    
    draw(hm)
    dev.off()
    
    saveRDS(params_src,
            file = file.path(out_data, paste0("VIP_heatmap_", hypo_name, "_", src, "_parameters.rds")))
    
    results[[src]] <- list(plot = hm, params = params_src)
  }
  
  return(results)
}


#-------------------------------------------------------------------------------------------------------------------


#' Perform Random Forest analysis
#'
#' @param stats_matrix Input data matrix : Samples * Features + 1 class column
#' @param hypo_name Name of the hypothesis currently being analysed (chr)
#' @param paths Output paths for saving results (list of chr)
#' @return List containing RF results and plots


run_RF_analysis <- function(stats_matrix, hypo_name, paths){
  
  
  # Explanatory variables without class column
  
  X <- stats_matrix[, colnames(stats_matrix) != hypo_name]
  
  # Categorical variable (groups)
  
  Y <- as.factor(stats_matrix[, hypo_name])
  
  # Function for selecting Random forest parameters
  
  get_RF_params_gui <- function(defaults = list(), X = NULL) {
    
    `%||%` <- function(a, b) if (!is.null(a)) a else b
    
    ui <- fluidPage(
      
      tags$head(
        tags$style(HTML("
      .param-section-title {
        margin-top: 26px;
        margin-bottom: 10px;
        padding-left: 10px;
        border-left: 4px solid #2C7BE5;
        font-weight: 600;
        font-size: 15px;
        letter-spacing: 0.4px;
        text-transform: uppercase;
        color: #2c3e50;
      }
      .param-section-title:first-of-type { margin-top: 4px; }

      .param-hint {
        font-size: 12.5px;
        color: #8a93a0;
        margin-bottom: 18px;
      }

      details.param-card {
        background: #fbfcfd;
        border: 1px solid #e3e7ec;
        border-radius: 8px;
        margin-bottom: 8px;
        overflow: hidden;
      }

      details.param-card summary {
        cursor: pointer;
        list-style: none;
        padding: 10px 14px;
        font-size: 14px;
        font-weight: 600;
        color: #1f2d3d;
        background: #f1f4f8;
        display: flex;
        align-items: center;
      }
      details.param-card summary::-webkit-details-marker { display: none; }
      details.param-card summary::before {
        content: '\u25B8';
        color: #2C7BE5;
        margin-right: 8px;
        display: inline-block;
        transition: transform 0.15s ease;
      }
      details.param-card[open] summary::before { transform: rotate(90deg); }
      details.param-card[open] summary { border-bottom: 1px solid #e3e7ec; }

      .param-card-body {
        padding: 12px 16px;
        font-size: 13.5px;
        line-height: 1.55;
        color: #3a3f44;
      }
      .param-card-body ul { margin: 6px 0 0 18px; padding: 0; }
      .param-card-body li { margin-bottom: 4px; }
    "))
      ),
      
      titlePanel("\U0001F333 Random Forest Parameters"),
      
      sidebarLayout(
        sidebarPanel(
          
          numericInput("num.trees", "Number of trees",
                       value = defaults$num.trees %||% 1000, min = 10, step = 50),
          
          numericInput("mtry", "mtry",
                       value = defaults$mtry %||% floor(sqrt(ncol(X))), min = 1, step = 1),
          
          selectInput("importance", "Variable importance",
                      choices = c("impurity", "impurity_corrected", "permutation"),
                      selected = defaults$importance %||% "permutation"),
          
          checkboxInput("scale.permutation.importance", "Scale permutation importance",
                        value = defaults$scale.permutation.importance %||% TRUE),
          
          checkboxInput("write.forest", "Keep forest",
                        value = defaults$write.forest %||% TRUE),
          
          checkboxInput("probability", "Probability forest",
                        value = defaults$probability %||% FALSE),
          
          checkboxInput("classification", "Classification",
                        value = defaults$classification %||% TRUE),
          
          numericInput("min.node.size", "Minimum node size",
                       value = defaults$min.node.size %||% 1, min = 1, step = 1),
          
          checkboxInput("replace", "Bootstrap (replace)",
                        value = defaults$replace %||% TRUE),
          
          checkboxInput("oob.error", "Compute OOB error",
                        value = defaults$oob.error %||% TRUE),
          
          checkboxInput("keep.inbag", "Keep inbag",
                        value = defaults$keep.inbag %||% TRUE),
          
          numericInput("num.threads", "Threads",
                       value = defaults$num.threads %||% 8, min = 1, step = 4),
          
          numericInput("seed", "Seed",
                       value = defaults$seed %||% 31, min = 1, step = 1),
          
          selectInput("splitrule", "Split rule",
                      choices = c("gini", "extratrees", "hellinger"),
                      selected = defaults$splitrule %||% "gini"),
          
          actionButton("submit", "Submit", class = "btn-success")
          
        ),
        
        mainPanel(
          
          h4("Parameter Description"),
          p(class = "param-hint", "Click a parameter below to expand its detailed explanation."),
          
          # ── Forest Structure ─────────────────────────────────────────────────
          
          div(class = "param-section-title", "Forest Structure"),
          
          tags$details(class = "param-card",
                       tags$summary("Number of trees"),
                       div(class = "param-card-body",
                           p("Controls the number of trees grown in the forest. Higher values improve stability but increase computation time.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Mtry — It is not recommended to change this value"),
                       div(class = "param-card-body",
                           p("Defines the number of variables tested at each split. Lower values increase randomness while higher values reduce bias.", br(),
                             "This value has been calculated by : floor(sqrt(ncol(X))) ")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Minimum node size"),
                       div(class = "param-card-body",
                           p("Controls the minimum size of terminal nodes. Smaller values produce more complex trees.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Split rule"),
                       div(class = "param-card-body",
                           p("Defines the criterion used to split nodes. Gini is the standard for classification tasks.")
                       )
          ),
          
          # ── Sampling & Validation ────────────────────────────────────────────
          
          div(class = "param-section-title", "Sampling & Validation"),
          
          tags$details(class = "param-card",
                       tags$summary("Bootstrap sampling"),
                       div(class = "param-card-body",
                           p("Indicates whether sampling is done with replacement. This is the standard random forest approach.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("OOB error"),
                       div(class = "param-card-body",
                           p("Enables the computation of out-of-bag error, which provides an internal estimate of model performance.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Keep inbag"),
                       div(class = "param-card-body",
                           p("Stores information about which samples were used in each tree. Useful for stability analysis.")
                       )
          ),
          
          # ── Variable Importance ──────────────────────────────────────────────
          
          div(class = "param-section-title", "Variable Importance"),
          
          tags$details(class = "param-card",
                       tags$summary("Variable importance"),
                       div(class = "param-card-body",
                           p("Specifies how the importance of variables is computed. Permutation importance is more reliable for biological interpretation.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Scale permutation importance"),
                       div(class = "param-card-body",
                           p("Normalizes permutation importance by its variability to reduce the impact of noisy variables.")
                       )
          ),
          
          # ── Output & Reproducibility ─────────────────────────────────────────
          
          div(class = "param-section-title", "Output & Reproducibility"),
          
          tags$details(class = "param-card",
                       tags$summary("Classification"),
                       div(class = "param-card-body",
                           p("Defines whether the model is a classification or regression forest. Must be TRUE for categorical outcomes.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Probability forest"),
                       div(class = "param-card-body",
                           p("If enabled, the model outputs class probabilities instead of only class labels.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Keep forest"),
                       div(class = "param-card-body",
                           p("Determines whether the trained forest is stored for future predictions.")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Threads"),
                       div(class = "param-card-body",
                           p("Defines the number of CPU cores used for parallel computation ",
                             tags$span("(adjust according to your device)", style = "color:#FD7E14;"), ".")
                       )
          ),
          
          tags$details(class = "param-card",
                       tags$summary("Seed"),
                       div(class = "param-card-body",
                           p("Ensures reproducibility of the results.")
                       )
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      
      observeEvent(input$submit, {
        
        chosen_mtry <- if (is.na(input$mtry)) NULL else input$mtry
        
        stopApp(list(
          num.trees = input$num.trees,
          mtry = chosen_mtry,
          importance = input$importance,
          write.forest = input$write.forest,
          probability = input$probability,
          classification = input$classification,
          min.node.size = input$min.node.size,
          replace = input$replace,
          oob.error = input$oob.error,
          keep.inbag = input$keep.inbag,
          num.threads = input$num.threads,
          seed = input$seed,
          scale.permutation.importance = input$scale.permutation.importance,
          splitrule = input$splitrule
        ))
        
      })
      
    }
    
    shiny::runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  RF_params <- get_RF_params_gui(X = X)
  
  # RF Model creation 
  
  rf_model <- ranger(
    x = X,                                   # Matrix of explanatory variables : Samples x Features
    y = Y,                                   # Response : must be a factor for classification
    num.trees = RF_params$num.trees,         # Number of trees ; higher = more stable, slower
    mtry = RF_params$mtry,                   # Number of candidate variables at each split
    importance = RF_params$importance,       # How the importance is calculated
    write.forest = RF_params$write.forest,   # Saves the forest for subsequent predictions
    probability = RF_params$probability,     # TRUE only if you want probabilities per class
    min.node.size = RF_params$min.node.size, # Small leaves = more flexible trees
    replace = RF_params$replace,             # Classic bootstrap for the random forest
    oob.error = RF_params$oob.error,         # Calculates the OOB error
    keep.inbag = RF_params$keep.inbag,       # Useful for stability analyses / advanced OOB
    num.threads = RF_params$num.threads,     # Number of threads used for Parallelisation 
    verbose = TRUE,                          # Displays progress
    seed = RF_params$seed,                   # Reproducibility
    scale.permutation.importance = RF_params$scale.permutation.importance, # Permutation importance scaling
    splitrule = RF_params$splitrule,         # Defines the criterion used to split nodes.
    na.action = "na.learn"                   # Learns to handle missing values without imputation, by determining the optimal direction at each node
  )
  
  # RF Variable Importance
  
  var_imp <- as.data.frame(rf_model$variable.importance)
  var_imp$feature <- rownames(var_imp)
  colnames(var_imp)[1] <- "RF_Importance"
  
  var_imp <- var_imp[order(-var_imp$RF_Importance), ] # Importance Reordering
  
  var_imp <- var_imp %>%
    select(feature, RF_Importance) # Column Reordering
  
  # OOB error
  
  OOB_error <- rf_model$prediction.error
  
  # Confusion matrix
  
  Confusion_mat <- rf_model$confusion.matrix
  
  # Data save
  
  saveRDS(object = rf_model, file = file.path(paths$sup_data, "Random_Forest", paste0("RF_Model_", hypo_name,".rds")))
  write.csv(Confusion_mat,
            file = file.path(paths$sup_data, "Random_Forest", paste0("RF_Confusion_matrix_", hypo_name,".csv")),
            row.names = FALSE)
  write.csv(OOB_error,
            file = file.path(paths$sup_data, "Random_Forest", paste0("RF_OOB_error_", hypo_name,".csv")),
            row.names = FALSE)
  write.csv(var_imp, file = file.path(paths$sup_data, "Random_Forest", paste0("VIP_RF_", hypo_name,".csv")),
            row.names = FALSE)
  
  # Return list
  
  return(list(
    model = rf_model,
    all_vip = var_imp,
    Confusion_mat = Confusion_mat,
    OOB_error = OOB_error
  ))
  
}  



#-------------------------------------------------------------------------------------------------------------------


#' Perform Volcano Plot Analysis — Dual strategy (global_univariate + exploratory)
#'
#' Runs two parallel volcano analyses on the same dataset:
#'   - Global univariate analysis : all detected features + BH correction across the full set
#'   - Exploratory  : VIP pre-filtered features (PLS-DA / OPLS-DA) + BH correction
#'                    within the reduced set. Results are hypothesis-generating only
#'                    (feature selection and testing share the same data).
#'
#' @param pre_scaled_matrix Log-transformed, non-scaled matrix : Samples x Features, aligned to the selected statistical matrix
#' @param matrix_choice             Choice of matrix made at an early stage :  unannotated features / annotated features / features with and without annotations
#' @param metadata_hypo             Metadata table : columns ("SampleName", hypo_name, "PairedID")
#' @param hypo_name                 Name of the hypothesis currently being analysed (chr)
#' @param paths                     Output paths for saving results (list of chr)
#' @param PLSDA_VIP                 PLS-DA VIP data frame : columns feature + vip_score
#' @param OPLSDA_VIP                OPLS-DA VIP data frame : columns feature + vip_score (optional)
#' @param Annotation_summary_table             Annotation table (optional)
#'
#' @return List with two slots :
#'   $global_univariate : list(volcano_stats, plot)
#'   $exploratory  : list(volcano_stats, plot) or NULL if no VIP features
#'   $parameters   : list(pval_thresh, logfc_thresh, is_paired, ref_group, comp_group)


run_volcano_analysis <- function(pre_scaled_matrix, 
                                 matrix_choice,
                                 metadata_hypo,
                                 hypo_name,
                                 paths,
                                 PLSDA_VIP,
                                 OPLSDA_VIP   = NULL,
                                 Annotation_summary_table = NULL) {
  
  
  # SHARED SHINY THEME  (reused by every UI screen of this function)
  
  app_css <- "
    body {
      background-color:#F4F6F9;
      font-family:'Segoe UI','Helvetica Neue',Arial,sans-serif;
      color:#1A2C42;
    }
    .app-title {
      color:#1A2C42; font-weight:700; font-size:23px;
      padding:16px 4px 2px 4px; letter-spacing:0.2px;
    }
    .app-subtitle {
      color:#6B7686; font-size:13px; padding:0 4px 18px 4px;
    }
    .well {
      background:#FFFFFF; border:none; border-radius:12px;
      box-shadow:0 2px 12px rgba(24,39,75,0.08); padding:22px;
    }
    .example-box {
      background: #F5F7FA;
      border-left: 4px solid #4A90D9;
      border-radius: 4px;
      padding: 10px 14px;
      margin: 10px 0;
      font-size: 13px;
      line-height: 1.5;
    }
    .section-card {
      background:#FFFFFF; border-radius:12px;
      box-shadow:0 2px 12px rgba(24,39,75,0.08);
      padding:20px 24px; margin-bottom:16px;
    }
    h3, h4 { color:#1A2C42; font-weight:600; }
    h4 { margin-top:4px; }
    hr { border-top:1px solid #E3E7ED; margin:16px 0; }
    p, li { color:#3A4657; font-size:13.5px; line-height:1.55; }
    .btn-success {
      background-color:#2C7BE5; border-color:#2C7BE5;
      border-radius:7px; font-weight:600; padding:9px 26px;
      transition:all .15s ease; box-shadow:0 2px 6px rgba(44,123,229,0.35);
    }
    .btn-success:hover {
      background-color:#1B5FC0; border-color:#1B5FC0; transform:translateY(-1px);
    }
    .info-badge {
      padding:10px 14px; border-radius:8px; margin-bottom:14px;
      font-weight:600; font-size:12.5px; color:#FFFFFF;
    }
    .form-control, .selectize-input {
      border-radius:7px !important; border:1px solid #DCE1E9 !important;
    }
    .irs-bar, .irs-bar-edge { background:#2C7BE5 !important; border-color:#2C7BE5 !important; }
    .checkbox label, .radio label { font-size:13.5px; }
    .shiny-input-container { margin-bottom:10px; }
  "
  
  page_header <- function(title, subtitle = NULL) {
    tagList(
      div(class = "app-title", title),
      if (!is.null(subtitle)) div(class = "app-subtitle", subtitle)
    )
  }
  
  # ══════════════════════════════════════════════════════════════════════════
  # DATA PREPARATION
  # ══════════════════════════════════════════════════════════════════════════
  
  X <- pre_scaled_matrix
  
  # Native IDs and display names were aligned in run_hypothesis_analyses.
  
  # ── Attach Sample column ──────────────────────────────────────────────────
  
  X <- data.frame(Sample = rownames(X), X, row.names = NULL, check.names = FALSE)
  
  # ── Join metadata ─────────────────────────────────────────────────────────
  
  volcano_df <- X %>%
    dplyr::left_join(
      metadata_hypo[, c("SampleName", hypo_name, "PairedID", "Longitudinal_TimePoint")],
      by = c("Sample" = "SampleName")
    ) %>%
    dplyr::filter(!is.na(.data[[hypo_name]]))
  
  # ── Guard : exactly 2 groups required ────────────────────────────────────
  
  n_groups <- length(unique(volcano_df[[hypo_name]]))
  
  if (n_groups != 2) {
    
    message("=== VOLCANO DEBUG ===")
    message("nrow volcano_df   : ", nrow(volcano_df))
    message("unique groups     : ", n_groups)
    message("group values      : ", paste(unique(volcano_df[[hypo_name]]), collapse = " | "))
    message("match brut        : ", sum(X$Sample %in% metadata_hypo$SampleName))
    message("match trimws      : ", sum(trimws(X$Sample) %in% trimws(metadata_hypo$SampleName)))
    message("=====================")
    message("Volcano plot cannot be performed : requires exactly 2 groups.")
    return(NULL)
  }
  
  # ── All features (global_univariate set) ───────────────────────────────────────
  
  all_features <- setdiff(colnames(volcano_df), c("Sample", hypo_name, "PairedID", "Longitudinal_TimePoint"))
  
  # ── VIP features (exploratory set) ───────────────────────────────────────
  
  vip_pls  <- if (!is.null(PLSDA_VIP))  PLSDA_VIP$feature  else character(0)
  vip_opls <- if (!is.null(OPLSDA_VIP)) OPLSDA_VIP$feature else character(0)
  
  vip_features <- intersect(union(vip_pls, vip_opls), all_features)
  
  if (length(vip_features) == 0) {
    message("No VIP features found — exploratory analysis will be skipped.")
  }
  
  # ══════════════════════════════════════════════════════════════════════════
  # SHARED USER INPUTS  (asked once, applied to both analyses)
  # ══════════════════════════════════════════════════════════════════════════
  
  # ── Reference / comparison groups ─────────────────────────────────────────
  
  get_reference_comparison <- function() {
    
    ui <- fluidPage(
      title = paste0("Define Reference and Comparison Groups"),
      tags$head(tags$style(HTML(app_css))),
      page_header("🎯 Define Reference and Comparison Groups",
                  paste0("Hypothesis : ", hypo_name)),
      sidebarLayout(
        sidebarPanel(
          selectInput("ref_group",  "Reference Group :",
                      choices = unique(volcano_df[[hypo_name]])),
          selectInput("comp_group", "Comparison Group :",
                      choices = unique(volcano_df[[hypo_name]])),
          br(),
          helpText("What has increased or decreased in the Comparison Group vs the Reference Group ?"),
          br(),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          div(class = "section-card",
              h4("Current selections :"),
              verbatimTextOutput("current_selections")
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      
      output$current_selections <- renderText({
        paste0("Reference  : ", input$ref_group,  "\n",
               "Comparison : ", input$comp_group)
      })
      
      observeEvent(input$submit, {
        if (input$ref_group == input$comp_group) {
          showNotification(
            "Error : Reference and Comparison groups must be different.",
            type = "error", duration = 5
          )
        } else {
          stopApp(list(ref_group  = input$ref_group,
                       comp_group = input$comp_group))
        }
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  group_selection <- get_reference_comparison()
  ref_group       <- group_selection$ref_group
  comp_group      <- group_selection$comp_group
  
  # ── Paired data + longitudinal covariate ──────────────────────────────────
  #
  # Both questions live in the SAME Shiny app : whether to enable the
  # paired (subject-level) statistical model, and — only if paired is
  # enabled and the data actually support it — whether to also model the
  # Longitudinal_TimePoint column as a fixed-effect covariate.
  
  design_choice_ui <- function(hypo_name) {
    
    # ── Guard : PairedID column not entirely empty ───────────────────────
    
    pairedID_is_empty <- all(is.na(volcano_df$PairedID))
    
    # ── Count valid pairs (skipped if PairedID is empty) ─────────────────
    
    valid_paired_df <- if (pairedID_is_empty) {
      volcano_df[0, ]
    } else {
      volcano_df %>%
        dplyr::filter(stats::complete.cases(dplyr::select(., c("Sample", hypo_name, "PairedID")))) %>%
        dplyr::group_by(PairedID) %>%
        dplyr::filter(dplyr::n_distinct(.data[[hypo_name]]) == 2) %>%
        dplyr::ungroup()
    }
    
    n_valid_pairs <- if (pairedID_is_empty) {
      0L
    } else {
      length(unique(valid_paired_df$PairedID))
    }
    
    pair_badge_color <- dplyr::case_when(
      n_valid_pairs >= 10 ~ "#1CE82C",
      n_valid_pairs >=  5 ~ "#FFC107",
      n_valid_pairs >=  3 ~ "#F58300",
      TRUE                ~ "#F54927"
    )
    
    pair_badge_text <- dplyr::case_when(
      n_valid_pairs >= 10 ~ paste0("\u2713 ", n_valid_pairs, " complete pairs \u2014 Paired analysis allowed"),
      n_valid_pairs >=  5 ~ paste0("\u26A0 ", n_valid_pairs, " pairs \u2014 Allowed but low power"),
      n_valid_pairs >=  3 ~ paste0("\u203C ", n_valid_pairs, " pair(s) \u2014 The volcano plot will be generated, 
                           but the statistics will have very little statistical power 
                           (for generating hypotheses only)."),
      TRUE                ~ paste0("\u203C ", n_valid_pairs, " pair(s) \u2014 The volcano plot will not be produced,
                           as the statistics would not be reliable.")
    )
    
    # ── Guard : Longitudinal_TimePoint has >= 2 distinct values among the
    #            valid pairs (only meaningful once paired data is possible) ──
    
    longitudinal_is_empty <- all(is.na(volcano_df$Longitudinal_TimePoint))
    
    n_timepoints <- if (pairedID_is_empty || longitudinal_is_empty) {
      0L
    } else {
      valid_paired_df %>%
        dplyr::filter(!is.na(Longitudinal_TimePoint)) %>%
        dplyr::pull(Longitudinal_TimePoint) %>%
        unique() %>%
        length()
    }
    
    longitudinal_available <- n_timepoints > 2
    
    longitudinal_badge_color <- if (longitudinal_available) "#1CE82C" else "#9AA3B1"
    longitudinal_badge_text <- if (longitudinal_available) {
      paste0("\u2713 ", n_timepoints, " distinct time points detected \u2014 covariate available")
    } else if (n_timepoints == 2) {
      paste0("\u26D4 Only 2 distinct time points detected (", n_timepoints,
             ") \u2014 this is a simple before/after design, covariate not applicable")
    } else {
      "\u26D4 Longitudinal covariate unavailable (column empty or fewer than 3 time points among valid pairs)"
    }
    
    ui <- fluidPage(
      title = paste0("Volcano Stat - Study Design"),
      tags$head(tags$style(HTML(app_css))),
      page_header(paste0("\U0001F52C Study Design \u2014 ", hypo_name),
                  "Pairing and longitudinal-time settings apply to both the global univariate and exploratory analyses."),
      sidebarLayout(
        sidebarPanel(
          checkboxInput("is_paired",
                        "Are the data paired for the current hypothesis ?",
                        value = FALSE),
          uiOutput("paired_error_banner"),
          uiOutput("paired_badge"),
          
          hr(),
          
          conditionalPanel(
            condition = "input.is_paired == true",
            tags$b("Include the longitudinal time covariate ?"),
            br(), br(),
            uiOutput("longitudinal_badge"),
            radioButtons("use_longitudinal", NULL,
                         choices  = c("No" = "no", "Yes" = "yes"),
                         selected = "no", inline = TRUE)
          ),
          
          br(),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          div(class = "section-card",
              tags$b("Paired data"),
              p("Each observation in one group is linked to a specific observation in
        another group (e.g. same subject measured twice). When enabled, a
        subject-level random effect is added to the model (Linear Mixed Model
        instead of Mann-Whitney).")
          ),
          div(class = "section-card",
              tags$b("Longitudinal time covariate"),
              p("Use this when subjects were measured at ", strong("three or more repeated time points"),
                " (e.g. Day 0 / Day 7 / Day 30). Time itself often creates a natural trend, ",
                "independent of your groups (drift, seasonality, regression to the mean...). ",
                "This option tells the model to isolate that trend, so it doesn't get ",
                "mixed up with the group effect you actually want to measure."),
              
              tags$div(class = "example-box",
                       tags$p(strong("Yes \u2014 use it:"),
                              " Glucose measured at Day 0/14/28/60 in a drug vs placebo trial. ",
                              "Glucose naturally drifts over 2 months regardless of treatment. ",
                              "Separating time from group avoids over- or under-estimating the drug effect.")
              ),
              tags$div(class = "example-box",
                       tags$p(strong("No \u2014 simple before/after:"),
                              " Weight measured before and after a 2-week diet. With only 2 time points, ",
                              "\u2018time\u2019 and \u2018group\u2019 (before vs after) are the same thing \u2014 ",
                              "there's nothing left to separate.")
              ),
              tags$div(class = "example-box",
                       tags$p(strong("No \u2014 sparse/unbalanced follow-up:"),
                              " 4 time points planned, but subjects were actually measured on very ",
                              "different days. Not enough shared structure to estimate a reliable time trend.")
              ),
              
              tags$ul(
                tags$li(strong("Yes"), " if: \u2265 3 shared time points across subjects, and time ",
                        "could plausibly confound the group effect."),
                tags$li(strong("No"), " if: only 2 time points, or time points too irregular/sparse ",
                        "to estimate a trend reliably.")
              ),
              
              p(em("This option only appears once \u2018paired\u2019 is enabled, and can only be set ",
                   "to \u2018Yes\u2019 when at least three distinct time points exist in the data."))
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      
      # ── Force checkbox back to FALSE if PairedID is empty ─────────────────
      
      observeEvent(input$is_paired, {
        if (pairedID_is_empty && isTRUE(input$is_paired)) {
          updateCheckboxInput(session, "is_paired", value = FALSE)
          showNotification(
            "\u26D4 Cannot enable paired analysis : PairedID column is empty.",
            type = "error", duration = 5
          )
        }
      })
      
      # ── Force longitudinal choice back to "no" if unavailable ─────────────
      
      observeEvent(input$use_longitudinal, {
        if (!longitudinal_available && identical(input$use_longitudinal, "yes")) {
          updateRadioButtons(session, "use_longitudinal", selected = "no")
          showNotification(
            "\u26D4 Longitudinal covariate unavailable for this hypothesis.",
            type = "error", duration = 5
          )
        }
      }, ignoreInit = TRUE)
      
      output$paired_error_banner <- renderUI({
        if (pairedID_is_empty) {
          div(class = "info-badge", style = "background:#F54927;",
              "\u26D4 Paired analysis is not available : the PairedID column is empty.",
              tags$br(),
              tags$span(
                style = "font-weight:normal;font-size:12px;",
                "Please fill in PairedID in your metadata if your data are paired."
              )
          )
        }
      })
      
      output$paired_badge <- renderUI({
        if (!pairedID_is_empty) {
          div(class = "info-badge", style = paste0("background:", pair_badge_color, ";"),
              pair_badge_text)
        }
      })
      
      output$longitudinal_badge <- renderUI({
        div(class = "info-badge", style = paste0("background:", longitudinal_badge_color, ";"),
            longitudinal_badge_text)
      })
      
      observeEvent(input$submit, {
        stopApp(list(
          is_paired        = isTRUE(input$is_paired),
          use_longitudinal = isTRUE(input$is_paired) &&
            longitudinal_available &&
            identical(input$use_longitudinal, "yes")
        ))
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  design_choice    <- design_choice_ui(hypo_name)
  is_paired        <- design_choice$is_paired
  use_longitudinal <- design_choice$use_longitudinal
  
  # ── Apply paired filtering once ───────────────────────────────────────────
  
  if (is_paired) {
    
    volcano_df <- volcano_df %>%
      dplyr::filter(stats::complete.cases(dplyr::select(., c("Sample", hypo_name, "PairedID")))) %>%
      dplyr::group_by(PairedID) %>%
      dplyr::filter(dplyr::n_distinct(.data[[hypo_name]]) == 2) %>%
      dplyr::ungroup()
    
    
    # Statistical Safety (Gomes, Dylan G. E. 2022.): A minimum of 3 complete pairs is required by this pipeline
    # because estimation of random-effects variance becomes unreliable with very few subjects.
    # Results obtained with 5–9 pairs should be considered exploratory and hypothesis-generating.
    
    if (length(unique(volcano_df$PairedID)) < 3) {
      warning("Less than 3 complete pairs for hypothesis : ", hypo_name)
      return(list(
        global_univariate = NULL,
        exploratory  = NULL,
        skip_reason  = paste0("Paired analysis requested but only ",
                              length(unique(volcano_df$PairedID)),
                              " complete pairs available (minimum : 3).")
      ))
    }
  } else {
    use_longitudinal <- FALSE
  }
  
  # ── Significance thresholds ────────────────────────────────────────────────
  
  get_Volcano_threshold <- function() {
    
    ui <- fluidPage(
      title = paste0("Volcano Plot - Select Thresholds"),
      tags$head(tags$style(HTML(app_css))),
      page_header("\U0001F30B Volcano Plot \u2014 Select Thresholds",
                  paste0("Hypothesis : ", hypo_name)),
      sidebarLayout(
        sidebarPanel(
          numericInput("pval_thresh",
                       "Error risk α (0–1) :",
                       value = 0.05, min = 0, max = 1, step = 0.01),
          br(),
          numericInput("logfc_thresh",
                       "Minimum |log10FC| for biological significance :",
                       value = log10(2), min = 0.0001, step = 0.01),
          p("Recommended alternatives : Low FC = log10(1.2) ≈ 0.079 ; Medium FC = log10(1.5) ≈ 0.176"),
          br(),
          actionButton("submit", "Submit", class = "btn-success")
        ),
        mainPanel(
          div(class = "section-card",
              h3("What is a Volcano Plot ?"),
              p("A ", strong("Volcano Plot"), " is a scatter plot used in differential analysis (e.g. proteomics, transcriptomics, metabolomics)
              to simultaneously visualise the ", strong("statistical significance"), " and the ",
                strong("magnitude of change"), " for each feature (protein, gene, metabolite etc.).
              Each point represents one feature :"),
              tags$ul(
                tags$li("The ", strong("X-axis"), " shows the log", tags$sub("10"), "(Fold Change) — how much the feature changes between conditions. (Comparison Group vs Reference Group)"),
                tags$li("The ", strong("Y-axis"), " shows −log", tags$sub("10"), "(p-value) — how statistically significant that change is.")
              ),
              p("Points that are both ", em("far from the centre"), " (large |log FC|) and ", em("high up"), " (low p-value)
              appear in the upper corners of the plot, forming the characteristic volcano shape.
              These are the features considered ", strong("statistically and biologically significant.")),
          ),
          div(class = "section-card",
              h4(tags$span("📐", style="margin-right:6px"), "log", tags$sub("10"), "(FC) Threshold — Biological Significance"),
              p("The ", strong("Fold Change (FC)"), " is the ratio of median peak areas between 
              two conditions (e.g. FC = 2 means the feature's peak area is twice as large 
              in the Comparison Group than in the Reference Group)."),
              p("We use the ", strong("log"), tags$sub("10"), " transformation so that increases 
              and decreases in peak area are symmetric around 0 
              (e.g. log₁₀(2) ≈ 0.301 for a 2× increase, log₁₀(0.5) ≈ −0.301 for a 2× decrease)."),
              p("The threshold defines the ", strong("minimum magnitude of change"), " required to consider a
              feature biologically meaningful, independently of statistical significance.
              Features with |log₁₀(FC)| below this threshold are considered negligible even if statistically significant."),
          ),
          div(class = "section-card",
              h4(tags$span("📊", style="margin-right:6px"), "p-value Threshold — Statistical Significance"),
              p("The ", strong("p-value"), " is the probability, assuming H0 were true (i.e. if there were
                in fact no difference between the groups), of observing a difference as large as or larger than the
                one actually measured, purely by chance. A low p-value merely indicates that the difference is unlikely
                to be due to chance — it provides no information on the biological significance of this difference,
                hence the usefulness of combining it with the log₁₀(FC) threshold."),
              p("The threshold α (typically 0.05) is the ", strong("maximum acceptable risk of false positives"),
                " (Type I error). A feature with p < α is considered statistically significant, meaning
              the observed difference is unlikely to be due to chance alone."),
              p("On the volcano plot, this threshold is represented by a ", strong("horizontal dashed line"),
                " at −log₁₀(α). Features above this line pass the significance criterion."),
          )
        )
      )
    )
    
    server <- function(input, output, session) {
      
      observeEvent(input$submit, {
        stopApp(list(pval_thresh  = input$pval_thresh,
                     logfc_thresh = input$logfc_thresh))
      })
    }
    
    runApp(shinyApp(ui, server), launch.browser = TRUE)
  }
  
  thresholds   <- get_Volcano_threshold()
  pval_thresh  <- thresholds$pval_thresh
  logfc_thresh <- thresholds$logfc_thresh
  
  # ══════════════════════════════════════════════════════════════════════════
  # CORE COMPUTATION FUNCTION
  # ══════════════════════════════════════════════════════════════════════════
  
  #' @param features_set Character vector of features to test
  #' @param label        "global_univariate" or "exploratory" — used for file naming
  
  compute_volcano <- function(features_set, label) {
    
    if (length(features_set) == 0) {
      message("compute_volcano (", label, ") : empty feature set — skipped.")
      return(NULL)
    }
    
    df <- volcano_df[, c("Sample", hypo_name, "PairedID", "Longitudinal_TimePoint", features_set), drop = FALSE]
    
    # ── Statistical tests ─────────────────────────────────────────────────
    
    volcano_stats <- data.frame(
      feature              = character(),
      test                 = character(),
      reference_group      = character(),
      comparison_group     = character(),
      logFC                = numeric(),
      p.value              = numeric(),
      shapiro_pval_resid   = numeric(),
      stringsAsFactors     = FALSE
    )
    
    for (f in features_set) {
      
      vals   <- as.numeric(df[[f]])
      groups <- df[[hypo_name]]
      time <- factor(df[["Longitudinal_TimePoint"]])
      
      if (is_paired) {
        
        subjects <- as.factor(df$PairedID)
        model_df <- data.frame(value   = vals,
                               group   = factor(groups, levels = c(ref_group, comp_group)),
                               subject = subjects,
                               time = time)
        
        
        # Statistical Safety 
        if (length(unique(model_df$subject)) < 3) next
        
        # Include time as a covariate only if the operator explicitly opted in
        # (use_longitudinal, chosen once in the shared Shiny screen) — the
        # column being technically available is not sufficient on its own.
        
        if (use_longitudinal) {
          
          lmm <- tryCatch(
            lmerTest::lmer(value ~ group + time + (1 | subject), data = model_df),
            error = function(e) NULL
          )
          test_used <- "Linear Mixed Model (+ time covariate)"
          
        } else {
          lmm <- tryCatch(
            lmerTest::lmer(value ~ group + (1 | subject), data = model_df),
            error = function(e) NULL
          )
          test_used <- "Linear Mixed Model"
        }
        
        if (is.null(lmm) || lme4::isSingular(lmm)) next
        
        coef_mat <- summary(lmm)$coefficients
        p_val    <- coef_mat[2, "Pr(>|t|)"]
        logFC    <- coef_mat[2, "Estimate"]
        
        # Normality of LMM residuals
        resid_vals   <- stats::residuals(lmm)
        sw_test      <- tryCatch(stats::shapiro.test(resid_vals), error = function(e) NULL)
        sw_pval      <- if (!is.null(sw_test)) sw_test$p.value else NA_real_
        
        
      } else { # Unpaired model
        
        ref_vals  <- stats::na.omit(vals[groups == ref_group])
        comp_vals <- stats::na.omit(vals[groups == comp_group])
        
        if (length(ref_vals) < 5 || length(comp_vals) < 5) next
        
        test_res <- tryCatch(
          stats::wilcox.test(ref_vals, comp_vals, paired = FALSE),
          error = function(e) NULL
        )
        
        if (is.null(test_res)) next
        
        p_val     <- test_res$p.value
        logFC     <- median(comp_vals) - median(ref_vals)
        test_used <- "Mann-Whitney"
        sw_pval      <- NA_real_  
      }
      
      volcano_stats <- rbind(
        volcano_stats,
        data.frame(
          feature              = f,
          test                 = test_used,
          reference_group      = ref_group,
          comparison_group     = comp_group,
          logFC                = logFC,
          p.value              = p_val,
          shapiro_pval_resid   = sw_pval,       # Shapiro p-value on the residuals
          stringsAsFactors     = FALSE
        )
      )
    }
    
    if (nrow(volcano_stats) == 0) {
      message("compute_volcano (", label, ") : no features passed the statistical tests.")
      return(NULL)
    }
    
    # ── BH correction ──────────────────────────────────────────────────────
    
    volcano_stats <- volcano_stats %>%
      dplyr::mutate(
        padj = stats::p.adjust(p.value, method = "BH"),
        shapiro_padj_resid  = dplyr::if_else(
          !is.na(shapiro_pval_resid),
          stats::p.adjust(shapiro_pval_resid, method = "BH"),
          NA_real_
        ),
        residuals_normal = dplyr::case_when(
          is.na(shapiro_padj_resid) ~ NA,
          shapiro_padj_resid >= pval_thresh ~ TRUE,
          TRUE ~ FALSE
        )
      )
    
    # ── Significance labelling ─────────────────────────────────────────────
    
    volcano_stats$Significance <- "Non_Significant"
    volcano_stats$Significance[
      volcano_stats$padj < pval_thresh & volcano_stats$logFC >  logfc_thresh] <- "Increase"
    volcano_stats$Significance[
      volcano_stats$padj < pval_thresh & volcano_stats$logFC < -logfc_thresh] <- "Decrease"
    
    
    # ── Ranking ────────────────────────────────────────────────────────────
    
    volcano_stats <- volcano_stats %>%
      dplyr::arrange(padj)
    
    # ── Subtitle reflecting the strategy ──────────────────────────────────
    
    power_txt <- if (is_paired) {
      n_pairs <- length(unique(volcano_df$PairedID))
      
      base_txt <- if (n_pairs < 5) {  
        paste0(" ⚠⚠ n = ", n_pairs, " — VERY LOW POWER (exploratory only)")
      } else if (n_pairs < 10) {
        paste0(" ⚠ n = ", n_pairs, " pairs — low power, hypothesis-generating")
      } else {
        paste0(" n = ", n_pairs, " pairs")
      }
      
      if (use_longitudinal) paste0(base_txt, " + time covariate") else base_txt
      
    } else {
      ""
    }
    
    subtitle_txt <- if (label == "global_univariate") {
      paste0("Global univariate analysis — all ", length(features_set),
             " features, BH correction across full set",
             power_txt)
    } else {
      paste0("Exploratory — ", length(features_set),
             " VIP pre-selected features (PLS-DA / OPLS-DA)",
             power_txt)
    }
    
    # ── Volcano plot ───────────────────────────────────────────────────────
    
    colors_plot <- c("Non_Significant" = "grey70",
                     "Increase"        = "red",
                     "Decrease"        = "blue")
    
    Volcano_plot <- ggplot2::ggplot(
      volcano_stats,
      ggplot2::aes(x = logFC, y = -log10(padj), color = Significance)
    ) +
      ggplot2::geom_point(size = 3, alpha = 0.7) +
      ggplot2::scale_color_manual(values = colors_plot) +
      ggplot2::geom_hline(yintercept = -log10(pval_thresh),
                          linetype = "dashed", color = "black") +
      ggplot2::geom_vline(xintercept = c(-logfc_thresh, logfc_thresh),
                          linetype = "dashed", color = "black") +
      ggrepel::geom_text_repel(
        data          = dplyr::filter(volcano_stats, Significance != "Non_Significant"),
        ggplot2::aes(label = feature),
        size          = 3,
        max.overlaps  = 20,
        box.padding   = 0.4,
        point.padding = 0.3,
        segment.color = "grey50"
      ) +
      ggplot2::labs(
        x        = paste0("log10 Fold Change  (", comp_group, " vs ", ref_group, ")"),
        y        = "-log10(adj p-value)",
        color    = "Significance",
        subtitle = subtitle_txt
      ) +
      ggplot2::theme_classic(base_size = 12) +
      ggplot2::theme(
        plot.subtitle        = ggplot2::element_text(size = 9, color = "grey40",
                                                     face = "italic", hjust = 0.5),
        axis.title.x         = ggplot2::element_text(size = 11, face = "bold",
                                                     margin = ggplot2::margin(t = 8)),
        axis.title.y         = ggplot2::element_text(size = 11, face = "bold",
                                                     margin = ggplot2::margin(r = 8)),
        axis.text            = ggplot2::element_text(size = 9, color = "black"),
        axis.ticks           = ggplot2::element_line(color = "black", linewidth = 0.8),
        axis.ticks.length    = ggplot2::unit(-6, "pt"),
        axis.text.x          = ggplot2::element_text(margin = ggplot2::margin(t = 6)),
        axis.text.y          = ggplot2::element_text(margin = ggplot2::margin(r = 6)),
        panel.border         = ggplot2::element_rect(color = "black", fill = NA,
                                                     linewidth = 0.8),
        axis.line            = ggplot2::element_blank(),
        panel.grid           = ggplot2::element_blank(),
        legend.position      = c(0.97, 0.97),
        legend.justification = c(1, 1),
        legend.text          = ggplot2::element_text(size = 9),
        legend.key.size      = ggplot2::unit(0.35, "cm"),
        legend.background    = ggplot2::element_rect(fill = "white", color = "black",
                                                     linewidth = 0.4),
        legend.spacing.y     = ggplot2::unit(0.15, "cm"),
        plot.margin          = ggplot2::margin(8, 8, 8, 8)
      ) +
      ggplot2::coord_cartesian(clip = "off")
    
    # ── Save ───────────────────────────────────────────────────────────────
    
    ggplot2::ggsave(
      filename = file.path(paths$sup_chart, "Volcano_Plot",
                           paste0("Volcano_plot_", label, "_", hypo_name, ".pdf")),
      plot     = Volcano_plot,
      width    = 10, height = 10, bg = "white"
    )
    
    write.csv(
      volcano_stats,
      file      = file.path(paths$sup_data, "Volcano_Plot",
                            paste0("Volcano_stats_", label, "_", hypo_name, ".csv")),
      row.names = FALSE
    )
    
    list(
      volcano_stats = volcano_stats,
      plot          = Volcano_plot,
      label         = label
    )
  }
  
  # ══════════════════════════════════════════════════════════════════════════
  # RUN BOTH ANALYSES
  # ══════════════════════════════════════════════════════════════════════════
  
  message("── Running global univariate analysis (all ", length(all_features), " features) ──")
  
  result_global_univariate <- compute_volcano(all_features, label = "global_univariate")
  result_exploratory <- NULL
  
  if (length(vip_features) > 0) {
    message("── Running exploratory analysis (", length(vip_features), " VIP features) ──")
    result_exploratory <- compute_volcano(vip_features, label = "exploratory")
  } else {
    message("── Exploratory analysis skipped : no VIP features available. ──")
  }
  
  # ══════════════════════════════════════════════════════════════════════════
  # RETURN
  # ══════════════════════════════════════════════════════════════════════════
  
  return(list(
    global_univariate = result_global_univariate,
    exploratory  = result_exploratory,
    parameters   = list(
      pval_thresh      = pval_thresh,
      logfc_thresh     = logfc_thresh,
      is_paired        = is_paired,
      use_longitudinal = use_longitudinal,
      ref_group        = ref_group,
      comp_group       = comp_group
    )
  ))
}



########################################################################################################################
####################################          GLOBAL STATISTICAL  SUMMARY              #################################
########################################################################################################################

#' @param results Results list from run_hypothesis_analyses()
#' @param Annotation_summary_table Annotation table (optional)
#' @param filename_hypo Hypothesis name used for report exports
#' @param data_folder Folder path to save cross-method reports

run_global_stats_dashboard <- function(results, Annotation_summary_table = NULL, filename_hypo, data_folder) {
  
  if (is.null(results) || !all(c("PLSDA", "RF") %in% names(results))) {
    stop("The 'results' object must contain at least 'PLSDA' and 'RF'.")
  }
  
  ui <- fluidPage(
    titlePanel("Global Statistical Summary Dashboard"),
    
    tabsetPanel(
      
      # ── Unsupervised ────────────────────────────────────────────────────────
      
      tabPanel("Unsupervised Analysis",
               tabsetPanel(
                 tabPanel("PCA",     uiOutput("pca_plot_ui")),
                 tabPanel("HCPC",    uiOutput("hcpc_plot_ui")),
                 tabPanel("Heatmap", uiOutput("heatmap_plot_ui"))
               )
      ),
      
      # ── Supervised ──────────────────────────────────────────────────────────
      
      tabPanel("Supervised Analysis",
               tabsetPanel(
                 tabPanel("PLS-DA",  uiOutput("plsda_plot_ui")),
                 tabPanel("OPLS-DA", uiOutput("oplsda_plot_ui")),
                 
                 # Volcano : two sub-tabs
                 tabPanel("Volcano Plot",
                          tabsetPanel(
                            tabPanel("Global univariate analysis (all features)", uiOutput("volcano_plot_global_univariate_ui")),
                            tabPanel("Exploratory (VIP pre-filtered)", uiOutput("volcano_plot_exploratory_ui"))
                          )
                 )
               )
      ),
      
      # ── VIP Summaries ────────────────────────────────────────────────────────
      
      tabPanel("VIP Summaries",
               tabsetPanel(
                 tabPanel("PLS-DA VIP",               uiOutput("plsda_vip_ui")),
                 tabPanel("OPLS-DA VIP",              uiOutput("oplsda_vip_ui")),
                 tabPanel("Random Forest (Importance)", uiOutput("rf_vip_ui")),
                 
                 # Volcano stats : two sub-tabs
                 tabPanel("Volcano Statistics",
                          tabsetPanel(
                            tabPanel("Global univariate analysis (all features)",   uiOutput("volcano_stats_global_univariate_ui")),
                            tabPanel("Exploratory (VIP pre-filtered)", uiOutput("volcano_stats_exploratory_ui"))
                          )
                 ),
                 
                 tabPanel("Cross-method summary", uiOutput("cross_vip_ui"))
               )
      )
    ),
    
    br(),
    div(style = "text-align: center;",
        actionButton("submit", "Close & Continue", class = "btn-success"))
  )
  
  
  server <- function(input, output, session) {
    
    # ══════════════════════════════════════════════════════════════════════════
    # UNSUPERVISED
    # ══════════════════════════════════════════════════════════════════════════
    
    output$pca_plot_ui <- renderUI({
      if (is.null(results$PCA) || is.null(results$PCA$plot))
        div(style = "color:red;text-align:center;padding:20px;", "PCA was not performed for this hypothesis.")
      else plotOutput("pca_plot", height = "75vh")
    })
    output$pca_plot <- renderPlot({ print(results$PCA$plot) })
    
    output$hcpc_plot_ui <- renderUI({
      if (is.null(results$HCPC) || is.null(results$HCPC$plot))
        div(style = "color:red;text-align:center;padding:20px;", "HCPC was not performed for this hypothesis.")
      else plotOutput("hcpc_plot", height = "75vh")
    })
    output$hcpc_plot <- renderPlot({ print(results$HCPC$plot) })
    
    output$heatmap_plot_ui <- renderUI({
      if (is.null(results$HEATMAP) || is.null(results$HEATMAP$plot))
        div(style = "color:red;text-align:center;padding:20px;", "HEATMAP was not performed for this hypothesis.")
      else plotOutput("heatmap_plot", height = "75vh")
    })
    output$heatmap_plot <- renderPlot({ print(results$HEATMAP$plot) })
    
    
    # ══════════════════════════════════════════════════════════════════════════
    # SUPERVISED PLOTS
    # ══════════════════════════════════════════════════════════════════════════
    
    # ── PLS-DA ────────────────────────────────────────────────────────────────
    
    output$plsda_plot_ui <- renderUI({
      if (is.null(results$PLSDA) || is.null(results$PLSDA$plot))
        div(style = "color:red;text-align:center;padding:20px;", "PLS-DA was not performed for this hypothesis.")
      else plotOutput("plsda_plot", height = "75vh")
    })
    output$plsda_plot <- renderPlot({ print(results$PLSDA$plot) })
    
    # ── OPLS-DA ───────────────────────────────────────────────────────────────
    
    output$oplsda_plot_ui <- renderUI({
      if (is.null(results$OPLSDA) || is.null(results$OPLSDA$plot)) {
        msg <- if (!is.null(results$OPLSDA$skip_reason))
          paste0("OPLS-DA not built : ", results$OPLSDA$skip_reason,
                 "  (Internal Q2 = ", results$OPLSDA$Q2, ")")
        else
          "OPLS-DA was not performed for this hypothesis."
        div(style = "color:orange;text-align:center;padding:20px;", msg)
      } else {
        plotOutput("oplsda_plot", height = "75vh")
      }
    })
    output$oplsda_plot <- renderPlot({ print(results$OPLSDA$plot) })
    
    # ── Volcano — Global univariate analysis ────────────────────────────────────────────────
    
    output$volcano_plot_global_univariate_ui <- renderUI({
      if (is.null(results$VOLCANO) || is.null(results$VOLCANO$global_univariate) ||
          is.null(results$VOLCANO$global_univariate$plot)) {
        div(style = "color:red;text-align:center;padding:20px;",
            if (!is.null(results$VOLCANO$skip_reason)) {
              paste0("Volcano analysis not performed : ", results$VOLCANO$skip_reason)
            } else {
              "Volcano analysis was not performed for this hypothesis."
            })
      } else {
        tagList(
          div(style = "color:#555;font-style:italic;text-align:center;padding:8px;",
              icon("info-circle"),
              " All detected features tested — BH correction applied across the full feature set."),
          plotOutput("volcano_plot_global_univariate", height = "75vh")
        )
      }
    })
    output$volcano_plot_global_univariate <- renderPlot({
      print(results$VOLCANO$global_univariate$plot)
    })
    
    # ── Volcano — Exploratory ─────────────────────────────────────────────────
    
    output$volcano_plot_exploratory_ui <- renderUI({
      if (is.null(results$VOLCANO) || is.null(results$VOLCANO$exploratory) ||
          is.null(results$VOLCANO$exploratory$plot)) {
        div(style = "color:orange;text-align:center;padding:20px;",
            icon("exclamation-triangle"),
            if (!is.null(results$VOLCANO$skip_reason))
              paste0("Volcano analysis not performed : ", results$VOLCANO$skip_reason)
            else
              "Exploratory volcano analysis was not performed (no VIP features available or OPLS-DA/PLS-DA not significant).")
      } else {
        tagList(
          div(style = "color:#E65100;font-style:italic;text-align:center;padding:8px;",
              icon("exclamation-triangle"),
              " VIP pre-filtered features only — hypothesis-generating, VIP selection uses the same data (double-dipping)."),
          plotOutput("volcano_plot_exploratory", height = "75vh")
        )
      }
    })
    output$volcano_plot_exploratory <- renderPlot({
      print(results$VOLCANO$exploratory$plot)
    })
    
    
    # ══════════════════════════════════════════════════════════════════════════
    # VIP TABLES
    # ══════════════════════════════════════════════════════════════════════════
    
    # ── PLS-DA ────────────────────────────────────────────────────────────────
    
    output$plsda_vip_ui <- renderUI({
      if (is.null(results$PLSDA$all_vip) || nrow(results$PLSDA$all_vip) == 0) {
        div(style = "color:red;text-align:center;padding:20px;",
            "No VIP score exceeded the expected threshold.")
      } else {
        fluidRow(
          column(8, reactable::reactableOutput("plsda_vip")),
          column(4, wellPanel(
            h4("Model Metrics"),
            p(strong("R2X : "), results$PLSDA$R2X),
            p(strong("R2Y : "), results$PLSDA$R2Y),
            p(strong("Internal Q2 : "),  results$PLSDA$Q2),
            hr(),
            h4(paste0("Repeated train/test (", results$PLSDA$bootstrap_cv$n_valid,
                      "/", results$PLSDA$bootstrap_cv$n_resamples, " valid)")),
            p(strong("Test BA (mean ± SD) : "),
              paste0(results$PLSDA$bootstrap_cv$BA_mean, " ± ", results$PLSDA$bootstrap_cv$BA_sd)),
            p(style = "font-size:12px;color:#6B7686;font-style:italic;",
              "BA = Balanced Accuracy: the average per-class classification accuracy, ",
              "calculated on the held-out samples at each resampling iteration. ",
              "Unlike overall accuracy, Balanced Accuracy gives equal weight to each class ",
              "regardless of its size, preventing models that always predict the majority ",
              "class from achieving artificially inflated performance. SD describes variation across splits, not a confidence interval."),
            hr(),
            h4("Internal Q2 permutation test"),
            p(strong("Q2 permutation p-value : "), round(results$PLSDA$permutation_pval, 3)),
            p(style = "font-size:12px;color:#6B7686;font-style:italic;",
              "This permutation test evaluates internal Q2, not repeated-test BA.")
          ))
        )
      }
    })
    output$plsda_vip <- reactable::renderReactable({
      reactable::reactable(results$PLSDA$all_vip,
                           searchable = TRUE, sortable = TRUE,
                           defaultPageSize = 15, highlight = TRUE,
                           bordered = TRUE, rownames = FALSE)
    })
    
    # ── OPLS-DA ───────────────────────────────────────────────────────────────
    
    output$oplsda_vip_ui <- renderUI({
      if (is.null(results$OPLSDA)) {
        return(div(style = "color:red;text-align:center;padding:20px;",
                   "OPLS-DA was not performed for this hypothesis."))
      }
      if (isTRUE(results$OPLSDA$skipped)) {
        return(div(style = "color:orange;text-align:center;padding:20px;",
                   icon("exclamation-triangle"),
                   strong(" OPLS-DA skipped — "), results$OPLSDA$skip_reason, br(),
                   paste0("Internal Q2 = ", results$OPLSDA$Q2,
                          "  |  R2Y = ", results$OPLSDA$R2Y,
                          "  |  R2X = ", results$OPLSDA$R2X)))
      }
      if (is.null(results$OPLSDA$all_vip) || nrow(results$OPLSDA$all_vip) == 0) {
        return(div(style = "color:red;text-align:center;padding:20px;",
                   "No VIP data available."))
      }
      fluidRow(
        column(8, reactable::reactableOutput("oplsda_vip")),
        column(4, wellPanel(
          h4("Model Metrics"),
          p(strong("R2X : "), results$OPLSDA$R2X),
          p(strong("R2Y : "), results$OPLSDA$R2Y),
          p(strong("Internal Q2 : "),  results$OPLSDA$Q2),
          hr(),
          h4(paste0("Repeated train/test (", results$OPLSDA$bootstrap_cv$n_valid,
                    "/", results$OPLSDA$bootstrap_cv$n_resamples, " valid)")),
          p(strong("Test BA (mean ± SD) : "),
            paste0(results$OPLSDA$bootstrap_cv$BA_mean, " ± ", results$OPLSDA$bootstrap_cv$BA_sd)),
          p(style = "font-size:12px;color:#6B7686;font-style:italic;",
            "BA = Balanced Accuracy: the average per-class classification accuracy, ",
            "calculated on the held-out samples at each resampling iteration. ",
            "Unlike overall accuracy, Balanced Accuracy gives equal weight to each class ",
            "regardless of its size, preventing models that always predict the majority ",
            "class from achieving artificially inflated performance. SD describes variation across splits, not a confidence interval."),
          hr(),
          h4("Internal Q2 permutation test"),
          p(strong("Q2 permutation p-value : "), round(results$OPLSDA$permutation_pval, 3)),
          p(style = "font-size:12px;color:#6B7686;font-style:italic;",
            "This permutation test evaluates internal Q2, not repeated-test BA.")
        ))
      )
    })
    output$oplsda_vip <- reactable::renderReactable({
      reactable::reactable(results$OPLSDA$all_vip,
                           searchable = TRUE, sortable = TRUE,
                           defaultPageSize = 15, highlight = TRUE,
                           bordered = TRUE, rownames = FALSE)
    })
    
    # ── Random Forest ─────────────────────────────────────────────────────────
    
    output$rf_vip_ui <- renderUI({
      if (is.null(results$RF$all_vip) || nrow(results$RF$all_vip) == 0) {
        div(style = "color:red;text-align:center;padding:20px;",
            "No Random Forest VIP data available.")
      } else {
        fluidRow(
          column(8, reactable::reactableOutput("rf_vip")),
          column(4, wellPanel(
            h4("Model Metrics"),
            p(strong("OOB Error : "),
              paste0(round(results$RF$OOB_error * 100, 2), " %")),
            br(),
            h5("Confusion Matrix"),
            tableOutput("rf_conf_mat")
          ))
        )
      }
    })
    output$rf_vip <- reactable::renderReactable({
      reactable::reactable(results$RF$all_vip,
                           searchable = TRUE, sortable = TRUE,
                           defaultPageSize = 15, highlight = TRUE,
                           bordered = TRUE, rownames = FALSE)
    })
    output$rf_conf_mat <- renderTable({ results$RF$Confusion_mat })
    
    
    # ── Volcano stats — helper UI builder ─────────────────────────────────────
    
    # Factored out to avoid duplication between global_univariate and exploratory
    
    make_volcano_stats_ui <- function(slot_name, output_id, badge_color, badge_text) {
      
      
      if (is.null(results$VOLCANO)) {
        return(div(style = paste0("color:", badge_color, ";text-align:center;padding:20px;"),
                   paste0(badge_text, " volcano analysis was not performed for this hypothesis.")))
      }
      
      slot <- results$VOLCANO[[slot_name]]
      
      if (is.null(slot) || is.null(slot$volcano_stats) || nrow(slot$volcano_stats) == 0) {
        msg <- if (!is.null(results$VOLCANO$skip_reason))
          paste0(badge_text, " — ", results$VOLCANO$skip_reason)
        else
          paste0(badge_text, " volcano analysis was not performed for this hypothesis.")
        
        return(div(style = paste0("color:", badge_color, ";text-align:center;padding:20px;"), msg))
      }
      
      params <- results$VOLCANO$parameters
      
      n_sig <- sum(slot$volcano_stats$Significance != "Non_Significant", na.rm = TRUE)
      n_inc <- sum(slot$volcano_stats$Significance == "Increase", na.rm = TRUE)
      n_dec <- sum(slot$volcano_stats$Significance == "Decrease", na.rm = TRUE)
      
      fluidRow(
        
        # Table (left)
        column(9, reactable::reactableOutput(output_id)),
        
        # Info panel (right)
        column(3, wellPanel(
          
          div(style = paste0("background:", badge_color,
                             ";color:white;padding:6px 10px;border-radius:4px;",
                             "text-align:center;margin-bottom:12px;font-weight:bold;"),
              badge_text),
          
          h4("Parameters"),
          p(strong("Features tested : "), nrow(slot$volcano_stats)),
          p(strong("p-value threshold : "), params$pval_thresh),
          p(strong("log10FC threshold : "), round(params$logfc_thresh, 3)),
          p(strong("Paired data : "), ifelse(params$is_paired, "Yes", "No")),
          p(strong("Reference group : "), params$ref_group),
          p(strong("Comparison group : "), params$comp_group),
          
          hr(),
          h4("Significant features"),
          p(strong("Total : "), n_sig),
          p(strong("Increase : "), tags$span(style = "color:red;",  n_inc)),
          p(strong("Decrease : "), tags$span(style = "color:blue;", n_dec)),
          
          hr(),
          h4("Metrics guide"),
          
          if (params$is_paired) {
            p(strong("Residuals normality (shapiro_padj_resid / residuals_normal) :"),
              " The LMM decomposes each observation into a fixed group effect, a subject-level",
              " random effect, and a residual. Shapiro-Wilk tests whether these residuals follow",
              " a normal distribution — a core assumption of the LMM t-test used to compute p-values —",
              " and the reported p-value is BH-adjusted across all tested features.",
              " residuals_normal is TRUE if shapiro_padj_resid ≥ ", params$pval_thresh, " (normality not rejected),",
              " FALSE if the assumption appears violated, and NA if the test could not be reliable.",
              " A FALSE flag does not invalidate the result — LMMs are moderately robust to mild",
              " departures from normality — but warrants caution, especially for features with",
              " small sample sizes.")
          }
          
        ))
      )
    }
    
    # ── Volcano stats — Global univariate analysis ──────────────────────────────────────────
    
    output$volcano_stats_global_univariate_ui <- renderUI({
      make_volcano_stats_ui("global_univariate", "volcano_stats_global_univariate",
                            badge_color = "red",
                            badge_text  = "Global univariate analysis — All features")
    })
    
    output$volcano_stats_global_univariate <- reactable::renderReactable({
      
      req(!is.null(results$VOLCANO$global_univariate$volcano_stats))
      reactable::reactable(
        results$VOLCANO$global_univariate$volcano_stats,
        searchable = TRUE, sortable = TRUE,
        defaultPageSize = 10, highlight = TRUE,
        bordered = TRUE, rownames = FALSE,
        columns = list(
          logFC     = reactable::colDef(format = reactable::colFormat(digits = 3)),
          p.value   = reactable::colDef(cell = function(v) if (is.na(v)) "" else formatC(v, format = "e", digits = 1)),
          padj      = reactable::colDef(cell = function(v) if (is.na(v)) "" else formatC(v, format = "e", digits = 1))
        )
      )
    })
    
    # ── Volcano stats — Exploratory ───────────────────────────────────────────
    
    output$volcano_stats_exploratory_ui <- renderUI({
      make_volcano_stats_ui("exploratory", "volcano_stats_exploratory",
                            badge_color = "#E65100",
                            badge_text  = "Exploratory — VIP pre-filtered")
    })
    
    output$volcano_stats_exploratory <- reactable::renderReactable({
      
      req(!is.null(results$VOLCANO$exploratory$volcano_stats)) 
      reactable::reactable(
        results$VOLCANO$exploratory$volcano_stats,
        searchable = TRUE, sortable = TRUE,
        defaultPageSize = 10, highlight = TRUE,
        bordered = TRUE, rownames = FALSE,
        columns = list(
          logFC     = reactable::colDef(format = reactable::colFormat(digits = 3)),
          p.value   = reactable::colDef(cell = function(v) if (is.na(v)) "" else formatC(v, format = "e", digits = 1)),
          padj      = reactable::colDef(cell = function(v) if (is.na(v)) "" else formatC(v, format = "e", digits = 1))
        )
      )
    })
    
    
    # ══════════════════════════════════════════════════════════════════════════
    # CROSS-METHOD SUMMARY
    # ══════════════════════════════════════════════════════════════════════════
    
    output$cross_vip_ui <- renderUI({
      
      tables <- list()
      if (!is.null(results$PLSDA$all_vip) && nrow(results$PLSDA$all_vip)  > 0) tables$plsda <- results$PLSDA$all_vip
      if (!is.null(results$RF$all_vip) && nrow(results$RF$all_vip) > 0) tables$rf <- results$RF$all_vip
      if (!is.null(results$OPLSDA) && !isTRUE(results$OPLSDA$skipped) && !is.null(results$OPLSDA$all_vip) &&
          nrow(results$OPLSDA$all_vip) > 0) tables$oplsda <- results$OPLSDA$all_vip
      
      if (length(tables) == 0)
        div(style = "color:red;text-align:center;padding:20px;",
            "No results available to build cross-method table.")
      else
        reactable::reactableOutput("cross_vip")
    })
    
    output$cross_vip <- reactable::renderReactable({
      
      tables <- list()
      
      # PLS-DA ranks
      if (!is.null(results$PLSDA$all_vip) && nrow(results$PLSDA$all_vip) > 0) {
        tables$plsda <- results$PLSDA$all_vip %>%
          dplyr::arrange(dplyr::desc(vip_score)) %>%
          dplyr::mutate(rank_PLSDA = dplyr::row_number()) %>%
          dplyr::select(feature, rank_PLSDA)
      }
      
      # RF ranks
      if (!is.null(results$RF$all_vip) && nrow(results$RF$all_vip) > 0) {
        tables$rf <- results$RF$all_vip %>%
          dplyr::arrange(dplyr::desc(RF_Importance)) %>%
          dplyr::mutate(rank_RF = dplyr::row_number()) %>%
          dplyr::select(feature, rank_RF)
      }
      
      # OPLS-DA ranks (only if model was built)
      if (!is.null(results$OPLSDA) && !isTRUE(results$OPLSDA$skipped) &&
          !is.null(results$OPLSDA$all_vip) && nrow(results$OPLSDA$all_vip) > 0) {
        tables$oplsda <- results$OPLSDA$all_vip %>%
          dplyr::arrange(dplyr::desc(vip_score)) %>%
          dplyr::mutate(rank_OPLSDA = dplyr::row_number()) %>%
          dplyr::select(feature, rank_OPLSDA)
      }
      
      # Volcano global_univariate significance flag
      # Uses the global_univariate slot (all features, without VIP pre-selection)
      if (!is.null(results$VOLCANO$global_univariate$volcano_stats) &&
          nrow(results$VOLCANO$global_univariate$volcano_stats) > 0) {
        tables$volcano <- results$VOLCANO$global_univariate$volcano_stats %>%
          dplyr::select(feature, logFC, Significance) %>%
          dplyr::rename(
            Volcano_Significance  = Significance
          )
      }
      
      # # Feature annotation
      # if (!is.null(Annotation_summary_table)) {
      #   tables$Annotation_summary_table <- Annotation_summary_table %>%
      #     dplyr::select(Matched_metabolite, Confidence_level) %>%
      #     dplyr::rename(feature = Matched_metabolite)
      # }
      
      # Safety filter
      tables <- Filter(function(x)
        !is.null(x) && is.data.frame(x) && nrow(x) > 0 && "feature" %in% colnames(x),
        tables)
      
      if (length(tables) == 0) return(NULL)
      
      # Merge all tables
      cross_table <- Reduce(function(x, y) dplyr::full_join(x, y, by = "feature"), tables)
      
      # Median rank across multivariate methods
      rank_cols <- grep("^rank_", names(cross_table), value = TRUE)
      
      cross_table <- cross_table %>%
        dplyr::mutate(
          median_rank = if (length(rank_cols) > 0)
            apply(dplyr::select(., dplyr::all_of(rank_cols)), 1,
                  function(x) median(x, na.rm = TRUE))
          else NA_real_
        ) %>%
        dplyr::arrange(median_rank)
      
      if ("Confidence_level" %in% colnames(cross_table)) {
        cross_table <- cross_table %>%
          dplyr::arrange(median_rank, Confidence_level)
      }
      
      # Data save
      
      out_dir <- file.path(data_folder, "Cross_method", filename_hypo)
      if (!dir.exists(out_dir)) dir.create(out_dir, recursive = TRUE)
      
      write.csv(cross_table, file = file.path(out_dir, "cross_method_summary.csv"), row.names = FALSE)
      
      # Reactable
      
      col_defs <- list()
      
      if ("Volcano_Significance" %in% colnames(cross_table)) {
        col_defs[["Volcano_Significance"]] <- reactable::colDef(
          cell = function(v) {
            if (is.na(v) || v == "Non_Significant") return(v)
            color <- if (v == "Increase") "#c0392b" else "#2980b9"
            htmltools::span(style = paste0("color:", color, ";font-weight:bold;"), v)
          }
        )
      }
      
      reactable::reactable(
        cross_table,
        searchable      = TRUE,
        sortable        = TRUE,
        defaultPageSize = 10,
        highlight       = TRUE,
        bordered        = TRUE,
        rownames        = FALSE,
        width           = "90%",
        columns         = col_defs
      )
      
    })
    
    
    # ══════════════════════════════════════════════════════════════════════════
    # SUBMIT
    # ══════════════════════════════════════════════════════════════════════════
    
    observeEvent(input$submit, { stopApp() })
  }
  
  runApp(shinyApp(ui, server), launch.browser = TRUE)
  
}


########################################################################################################################
####################################          SELECT THE DESIRED SCENARIO VIEW              ############################
########################################################################################################################

#' @param folder_path Path to access the RDS for the various hypothesis ; the RDS contain the results list from run_hypothesis_analyses()
#' 

select_and_run_dashboard <- function(folder_path) {
  
  # Check folder
  
  if (!dir.exists(folder_path)) {
    stop("The provided folder does not exist.")
  }
  
  # List RDS files
  
  rds_files <- list.files(folder_path, pattern = "\\.rds$", full.names = TRUE)
  
  if (length(rds_files) == 0) {
    stop("No .rds files found in the folder.")
  }
  
  # Extract file names for UI
  
  file_names <- basename(rds_files)
  
  # 4. Shiny UI
  
  ui <- fluidPage(
    titlePanel("Select RDS file to analyze"),
    
    sidebarLayout(
      sidebarPanel(
        selectInput(
          inputId = "file_choice",
          label = "Available RDS files :",
          choices = file_names
        ),
        
        actionButton("submit", "Run the Statistical results dashboard", class = "btn-success")
      ),
      
      mainPanel(
        h4("Selected file will be loaded and processed"),
        verbatimTextOutput("info")
      )
    )
  )
  
  # Server
  server <- function(input, output, session) {
    
    output$info <- renderText({
      paste("Selected file :", input$file_choice)
    })
    
    observeEvent(input$submit, {
      
      selected_file <- rds_files[file_names == input$file_choice]
      
      stopApp(list(
        results = readRDS(selected_file),
        filename_hypo = tools::file_path_sans_ext(basename(selected_file))
      ))
      
    })
  }
  
  # Run app
  res <- runApp(shinyApp(ui, server), launch.browser = TRUE)
}


##########################################################################################################
#####################################    GLOBAL PDF REPORT    ############################################
##########################################################################################################

# Modèle intégré. Les fichiers de travail sont limités au dossier temporaire.
# engine = "auto" privilégie XeLaTeX, puis le rendu natif. Aucun logiciel n'est installé.
# generate_global_report(engine = "r") conserve Shiny et force le rendu sans programme externe.
# engine = "r" intègre les PDF produits par R et Cairo, y compris les exports multipages.
# engine = "xelatex" impose la composition vectorielle et le sommaire cliquable.
# Pour ouvrir une étude existante dans RStudio, charger Modules.R puis appeler generate_global_report().
# Pour un rendu automatisé, appeler generate_global_report(main_folder, config = list()).
# config = NULL ouvre Shiny. Une liste (même vide) permet un rendu sans écran.
generate_global_report <- function(main_folder = NULL,
                                   data_folder = file.path(main_folder, "Results", "Data"),
                                   chart_folder = file.path(main_folder, "Results", "Charts"),
                                   param_folder = file.path(main_folder, "Results", "Parameters"),
                                   config = NULL, engine = "auto") {
  
  if (is.null(main_folder)) {
    prompt <- "Choisir le dossier de l’étude qui contient Results"
    main_folder <- if (interactive() && .Platform$OS.type == "windows") {
      utils::choose.dir(caption = prompt)
    } else if (interactive() && requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
      rstudioapi::selectDirectory(caption = prompt)
    } else {
      stop("Indiquer le dossier de l’étude avec generate_global_report(main_folder).")
    }
    if (!length(main_folder) || is.na(main_folder) || !nzchar(main_folder)) return(invisible(NULL))
  }
  
  deps <- c("ggplot2", "jsonlite", if (is.null(config)) "shiny")
  absent <- deps[!vapply(deps, requireNamespace, logical(1), quietly = TRUE)]
  if (length(absent)) stop("Packages manquants : ", paste(absent, collapse = ", "))
  if (!is.null(config) && !is.list(config)) stop("config doit être une liste.")
  if (!is.null(config$engine)) engine <- config$engine
  engine <- match.arg(engine, c("auto","xelatex","r"))
  xe <- if (engine == "r") "" else unname(Sys.which("xelatex"))
  if (engine == "xelatex" && !nzchar(xe)) stop("XeLaTeX introuvable. Le mode auto permet le rendu avec R.")
  converter <- if (engine == "auto") unname(Sys.which("pdftocairo")) else ""
  if (!requireNamespace("png", quietly = TRUE)) converter <- ""
  mode <- if (nzchar(xe)) "XeLaTeX · PDF vectoriels et sommaire cliquable" else
    "R · intégration directe des PDF de R et Cairo, sommaire cliquable"
  path <- function(x) normalizePath(x, winslash = "/", mustWork = FALSE)
  roots <- lapply(list(data = data_folder, charts = chart_folder, params = param_folder), path)
  dest <- file.path(path(main_folder), "Results")
  scratch <- tempfile("lcms_")
  if (!dir.create(scratch)) stop("Impossible de créer le répertoire temporaire.")
  on.exit(unlink(scratch, recursive = TRUE), add = TRUE)
  
  # Les noms des dossiers statistiques sont les noms des RDS, sans extension.
  rds <- list.files(file.path(roots$data, "Hypothesis_RDS"), "\\.rds$", full.names = TRUE, ignore.case = TRUE)
  names(rds) <- tools::file_path_sans_ext(basename(rds))
  if (anyDuplicated(names(rds))) stop("Deux RDS portent le même nom d’hypothèse.")
  files <- function(root, pattern) list.files(root, pattern, recursive = TRUE, ignore.case = TRUE)
  pdfs <- files(roots$charts, "\\.pdf$")
  # Filtrer les figures avant la sélection Shiny et le rendu, sans toucher aux exports.
  pdfs <- pdfs[!grepl("^2_Processing/05_Missing_Value_Filter/Missing_value_chart[.]pdf$",pdfs,ignore.case=TRUE)]
  pdfs <- pdfs[!grepl("^5_Supervised_analyses/[^/]+/VIP_boxplots?/",pdfs,ignore.case=TRUE)]
  folders <- c("1_Pre-processing", "2_Processing", "3_Annotation",
               "4_Unsupervised_analyses", "5_Supervised_analyses")
  pdfs <- pdfs[sub("/.*", "", pdfs) %in% folders]
  in_scope <- function(x, h) {
    parts <- strsplit(x, "/", fixed = TRUE)
    vapply(parts, function(p) p[1] %in% folders[1:3] ||
             (p[1] %in% folders[4:5] && p[2] %in% h), logical(1))
  }
  present <- unique(sub("/.*", "", c(pdfs, files(roots$data, "\\.(csv|rds|mgf)$"),
                                     files(roots$params, "\\.json$"))))
  sections <- c("Synthèse exécutive" = "overview", "Prétraitement" = "pre",
                "Traitement et qualité" = "qc", "Annotation" = "ann",
                "Résultats par hypothèse" = "stats", "Comparaison des hypothèses" = "compare")
  sections <- sections[c(TRUE, folders[1:3] %in% present, length(rds) > 0, length(rds) > 1)]
  if (length(sections) == 1L) stop("Aucun résultat exploitable dans les répertoires indiqués.")
  all_h <- names(rds)
  defaults <- list(engine = engine, title = "Profil métabolomique", study = basename(path(main_folder)),
                   author = "", lab = "", date = format(Sys.Date(), "%d/%m/%Y"), description = "",
                   logo = "", filename = "Rapport_global.pdf", hypotheses = all_h,
                   sections = unname(sections), figures = pdfs, n = 10L, comments = TRUE,
                   details = TRUE, summaries = TRUE, annex = FALSE, counts = TRUE,
                   flow = TRUE, coverage = TRUE, fallback = TRUE, raw = "auto")
  
  if (is.null(config)) {
    # Shiny est chargé localement, sans attacher le package à la session de l'étude.
    ui <- local({
      tag <- shiny::tags
      txt <- function(id, label) shiny::textInput(id, label, defaults[[id]], width = "100%")
      flag <- function(id, label) shiny::checkboxInput(id, label, defaults[[id]], width = "100%")
      shiny::fluidPage(
        tag$head(tag$style(shiny::HTML("
          body {background:#f4f6f9;color:#1a2c42;font:15px/1.45 'Segoe UI',Arial,sans-serif}
          .report {max-width:1120px;margin:32px auto;padding:0 12px}
          .report h2 {font-weight:650;margin:6px 0 24px}
          .report h4 {font-weight:600;margin:0 0 20px}
          .sheet {background:white;border:1px solid #dfe6ee;border-radius:12px;padding:24px;margin-bottom:16px}
          .btn-primary {background:#2469c6;border-color:#2469c6}
          .report .btn {padding:8px 14px;margin:4px 6px 2px 0}
          .kicker {letter-spacing:2px;color:#2163b6;font-size:12px;font-weight:bold}
          .report .form-control {border:1px solid #cbd6e2;box-shadow:none}
          .scroll {overflow:auto;max-height:215px;overflow-wrap:anywhere}
          .scroll .checkbox label {font-size:14px}
          .report .shiny-input-container {width:100%}
          input[type=checkbox]{accent-color:#2469c6}
        "))),
        tag$div(class = "report", tag$div(class = "kicker", "MÉTABOLOMIQUE   /   LC-MS/MS"),
                tag$h2("Préparer le rapport PDF"),
                tag$p(style = "margin:-12px 0 22px;color:#425b72", mode),
                shiny::fluidRow(shiny::column(5,
                                              tag$div(class = "sheet", tag$h4("Identification"),
                                                      txt("title","Titre du rapport"), txt("study","Étude"),
                                                      txt("author","Auteur"), txt("lab","Laboratoire ou institution"),
                                                      txt("date","Date (jj/mm/aaaa)"),
                                                      shiny::textAreaInput("description","Présentation succincte", rows = 3, width = "100%"),
                                                      shiny::fileInput("logo","Logo facultatif", accept = c(".png",".jpg",".jpeg",".pdf"),
                                                                       buttonLabel = "Parcourir", placeholder = "PNG, JPEG ou PDF"),
                                                      txt("filename","Fichier PDF dans Results")),
                                              tag$div(class = "sheet", tag$h4("Présentation"),
                                                      shiny::numericInput("n","Variables par tableau", 10, min = 1, step = 1),
                                                      flag("comments","Commentaires chiffrés"),
                                                      flag("details","Paramètres méthodologiques détaillés"),
                                                      flag("summaries","Tableaux de synthèse"),
                                                      flag("annex","Annexes et traçabilité"))),
                                shiny::column(7,
                                              tag$div(class = "sheet", tag$h4("Contenu du rapport"),
                                                      shiny::actionButton("all","Tout sélectionner"),
                                                      shiny::actionButton("none","Tout désélectionner"), tag$hr(),
                                                      shiny::checkboxGroupInput("sections","Sections", sections, selected = defaults$sections),
                                                      if (!length(rds)) tag$p("Aucune hypothèse au format .rds dans Results/Data/Hypothesis_RDS."),
                                                      if (length(rds)) tag$div(class = "scroll",
                                                                               shiny::checkboxGroupInput("hypotheses","Hypothèses", all_h, selected = all_h)),
                                                      if (all(file.exists(file.path(roots$data, folders[1], paste0("raw_intensity_matrix_", c("XCMS","EB"),".csv")))))
                                                        shiny::selectInput("raw","Deux matrices initiales présentes. Choisir la référence.",
                                                                           c("Ne pas en déduire la référence" = "auto","XCMS","EB")),
                                                      tag$hr(), flag("counts","Dénombrements descriptifs sur les exports"),
                                                      shiny::conditionalPanel("input.counts",
                                                                              flag("flow","Évolution du nombre de features"),
                                                                              flag("coverage","Couverture des annotations")),
                                                      flag("fallback","Utiliser la figure du RDS si le PDF ne peut pas être intégré")),
                                              tag$div(class = "sheet", tag$h4("Figures originales"),
                                                      tag$div(class = "scroll",
                                                              shiny::checkboxGroupInput("figures",NULL, pdfs[in_scope(pdfs, all_h)],
                                                                                        selected = pdfs[in_scope(pdfs, all_h)])),
                                                      if (!length(pdfs)) tag$p("Aucun PDF exporté dans Charts.")),
                                              shiny::actionButton("go","Générer le rapport",class = "btn-primary"),
                                              shiny::actionButton("cancel","Annuler")))))
    })
    server <- function(input, output, session) {
      # Une fermeture de fenêtre annule le rendu. Un bouton transmet sa décision une seule fois.
      unregister_close <- session$onSessionEnded(function() shiny::stopApp(NULL))
      finish <- function(value) {
        unregister_close()
        shiny::stopApp(value)
      }
      shown <- shiny::reactive(pdfs[in_scope(pdfs, input$hypotheses)])
      last <- pdfs[in_scope(pdfs, all_h)]
      shiny::observeEvent(input$hypotheses, {
        now <- shown()
        shiny::updateCheckboxGroupInput(session, "figures", choices = now,
                                        selected = intersect(now, union(input$figures, setdiff(now, last))))
        last <<- now
      }, ignoreNULL = FALSE, ignoreInit = TRUE)
      toggle <- function(on) {
        for (k in c("sections","hypotheses","figures"))
          shiny::updateCheckboxGroupInput(session, k, selected = if (on) defaults[[k]] else character())
        for (k in names(defaults)[vapply(defaults, is.logical, logical(1))])
          shiny::updateCheckboxInput(session, k, value = on)
      }
      shiny::observeEvent(input$all, toggle(TRUE))
      shiny::observeEvent(input$none, toggle(FALSE))
      shiny::observeEvent(input$cancel, finish(NULL))
      shiny::observeEvent(input$go, {
        x <- shiny::reactiveValuesToList(input)
        if (!length(x$sections) && !isTRUE(x$annex))
          return(shiny::showNotification("Sélectionnez une section ou les annexes.", type = "error"))
        if (!isTRUE(is.finite(x$n) && x$n >= 1) || is.na(as.Date(x$date,"%d/%m/%Y")) ||
            !nzchar(trimws(x$title)) || !nzchar(trimws(x$study)) || !nzchar(trimws(x$filename)))
          return(shiny::showNotification("Vérifiez le titre, l’étude, la date, le fichier et le nombre de variables.", type = "error"))
        if (!length(x$hypotheses) && any(x$sections %in% c("stats","compare")))
          return(shiny::showNotification("Choisissez une hypothèse ou décochez les résultats statistiques.", type = "error"))
        x$date <- format(as.Date(x$date,"%d/%m/%Y"), "%d/%m/%Y")
        if (is.null(x$logo)) x$logo <- "" else {
          local_logo <- file.path(scratch, paste0("upload.", tools::file_ext(x$logo$name)))
          if (file.copy(x$logo$datapath, local_logo)) x$logo <- local_logo else x$logo <- ""
        }
        for (k in c("sections","hypotheses","figures")) x[[k]] <- as.character(x[[k]])
        finish(x[intersect(names(x), names(defaults))])
      })
    }
    config <- shiny::runApp(shiny::shinyApp(ui,server), launch.browser = getOption("shiny.launch.browser", interactive()))
    if (is.null(config)) return(invisible(NULL))
  }
  
  bad <- setdiff(names(config), names(defaults))
  if (length(bad)) stop("Option inconnue : ",paste(bad,collapse=", "))
  cfg <- utils::modifyList(defaults, config[!vapply(config,is.null,logical(1))])
  if (!all(vapply(cfg[vapply(defaults,is.logical,logical(1))],
                  function(x) is.logical(x) && length(x)==1L && !is.na(x), logical(1))))
    stop("Les options d’affichage doivent être TRUE ou FALSE.")
  if (any(!cfg$hypotheses %in% names(rds))) stop("Un fichier RDS sélectionné est introuvable.")
  if (length(cfg$n) != 1L || !is.finite(cfg$n) || cfg$n < 1) stop("Nombre de variables invalide.")
  cfg$n <- as.integer(cfg$n)
  cfg$hypotheses <- unique(cfg$hypotheses)
  cfg$figures <- intersect(cfg$figures, pdfs[in_scope(pdfs, cfg$hypotheses)])
  cfg$sections <- intersect(cfg$sections, unname(sections))
  if (length(cfg$hypotheses) < 2L || !isTRUE(cfg$summaries)) cfg$sections <- setdiff(cfg$sections, "compare")
  paths <- c("pre","qc","ann","stats","stats")
  cfg$figures <- cfg$figures[paths[match(sub("/.*", "", cfg$figures),folders)] %in% cfg$sections]
  if (!length(cfg$sections) && !isTRUE(cfg$annex)) stop("Aucune section disponible dans la sélection.")
  cfg$flow <- isTRUE(cfg$counts) && isTRUE(cfg$flow)
  cfg$coverage <- isTRUE(cfg$counts) && isTRUE(cfg$coverage)
  ext <- tolower(tools::file_ext(cfg$logo))
  if (nzchar(cfg$logo)) {
    if (!ext %in% c("png","jpg","jpeg","pdf") || !file.copy(cfg$logo, file.path(scratch,paste0("logo.",ext))))
      stop("Logo illisible. Utiliser un fichier PNG, JPEG ou PDF.")
    cfg$logo <- paste0("logo.",ext)
  }
  stem <- trimws(sub("\\.pdf$", "", cfg$filename, ignore.case = TRUE))
  if (!nzchar(stem) || grepl('[[:cntrl:]<>:"/\\\\|?*]',stem) ||
      grepl("^(CON|AUX|PRN|NUL|COM[1-9]|LPT[1-9])($|\\.)",toupper(stem)))
    stop("Choisir un nom de PDF simple sans chemin ni caractère réservé.")
  if (!dir.exists(dest) && !dir.create(dest,recursive = TRUE)) stop("Création de Results impossible.")
  output <- file.path(dest, paste0(stem, ".pdf"))
  i <- 1L
  while (file.exists(output)) {
    i <- i + 1L
    output <- file.path(dest, paste0(stem,"_",i,".pdf"))
  }
  
  spec <- list(cfg = cfg, roots = roots, rds = rds[cfg$hypotheses], pdfs = pdfs, folders = folders)
  old <- setwd(scratch)
  on.exit(setwd(old),add=TRUE,after=FALSE)
  # Interdire notamment les téléchargements automatiques à la volée de MiKTeX.
  compile <- function(file) {
    log <- suppressWarnings(system2(xe,c(safe_flags,"-interaction=nonstopmode","-halt-on-error",file),
                                    stdout=TRUE,stderr=TRUE))
    if (!is.null(attr(log,"status")) && attr(log,"status")!=0L)
      stop("Échec de la compilation de ",file,". ", paste(utils::tail(log,14),collapse="\n"))
    log
  }
  pages_pdf <- function(files) {
    stopifnot(all(grepl("^[A-Za-z0-9]+[.]pdf$",files)))
    writeLines(c("\\documentclass{article}","\\begin{document}",
                 sprintf('\\count200=\\XeTeXpdfpagecount "%s"\\relax\\typeout{NBP=\\the\\count200}',files),
                 "\\end{document}"),"pages.tex")
    info <- grep("^NBP=",compile("pages.tex"),value=TRUE)
    stopifnot(length(info)==length(files))
    as.integer(sub("^NBP=","",info))
  }
  header <- r"----(\documentclass[11pt,a4paper]{article}
\usepackage{fontspec}
\usepackage[left=21mm,right=21mm,top=23mm,bottom=22mm,headheight=16pt,headsep=8mm]{geometry}
\usepackage{graphicx,xcolor,booktabs,longtable,array,fancyhdr,needspace,titlesec,pdflscape}
\IfFontExistsTF{Segoe UI}{\setsansfont{Segoe UI}}{\IfFontExistsTF{Noto Sans}{\setsansfont{Noto Sans}}{\setsansfont{Latin Modern Sans}}}
\renewcommand{\familydefault}{\sfdefault}
\definecolor{ink}{HTML}{1A2C42}
\definecolor{bluex}{HTML}{2C7BE5}
\definecolor{deep}{HTML}{205DA9}
\definecolor{soft}{HTML}{F4F6F9}
\definecolor{muted}{HTML}{50677F}
\definecolor{linecol}{HTML}{CDDAEA}
\setlength{\parindent}{0pt}
\setlength{\parskip}{5pt}
\setlength{\emergencystretch}{3em}
\setlength{\LTpre}{4pt}
\setlength{\LTpost}{7pt}
\setlength{\tabcolsep}{4pt}
\renewcommand{\arraystretch}{1.27}
\renewcommand{\contentsname}{Sommaire}
\setcounter{tocdepth}{2}
\titleformat{\section}{\raggedright\color{ink}\fontsize{21}{26}\selectfont\bfseries}{\color{bluex}\thesection}{12pt}{}
\titleformat{\subsection}{\color{ink}\large\bfseries}{\color{deep}\thesubsection}{9pt}{}
\titlespacing*{\section}{0pt}{4pt}{12pt}
\titlespacing*{\subsection}{0pt}{14pt}{4pt}
\newcommand{\eyebrow}[1]{{\fontsize{9}{11}\selectfont\bfseries\color{deep}#1\par}}
\newcommand{\hero}[1]{{\fontsize{25}{31}\selectfont\bfseries\color{ink}#1\par}}
\newcommand{\ruleblue}{\noindent{\color{bluex}\rule{28mm}{2.4pt}}\par}
\newcommand{\minor}[1]{\par\needspace{4\baselineskip}\vspace{4pt}{\bfseries\color{deep}#1\par}}
\newcommand{\hint}[1]{{\small\color{muted}#1\par}}
\newcommand{\itemstat}[3]{\colorbox{soft}{\begin{minipage}[c][#1][c]{\dimexpr\linewidth-2\fboxsep\relax}\raggedright{\fontsize{17}{21}\selectfont\bfseries\color{ink}#2\par}\vspace{1mm}{\fontsize{9}{11}\selectfont\color{muted}#3\par}\end{minipage}}}
\newcommand{\figtext}[1]{\refstepcounter{figure}{\footnotesize\color{muted}\textbf{\color{deep}Figure \thefigure}\hspace{7pt}#1\par}}
\fancyhf{}
\renewcommand{\headrulewidth}{0.3pt}
\fancyhead[R]{\footnotesize\color{deep}\bfseries LC-MS/MS}
\fancyfoot[L]{\footnotesize\color{muted}Métabolomique non ciblée}
\fancyfoot[R]{\small\bfseries\color{deep}\thepage}
\raggedbottom
\usepackage[hidelinks]{hyperref}
\pagestyle{fancy}
\AddToHook{cmd/tableofcontents/before}{\begingroup\small\setlength{\parskip}{1pt}}
\AddToHook{cmd/tableofcontents/after}{\endgroup}
\begin{document}
)----"
  cairo <- capabilities("cairo")
  clean <- function(s) {
    s <- trimws(gsub("[[:space:]]+"," ",as.character(s)))
    if (!cairo) s <- iconv(s,to="latin1",sub="?")
    s
  }
  # Mesurer le texte sur le périphérique de sortie, y compris les identifiants sans espaces.
  wrap <- function(s,w,size,bold=FALSE) {
    s <- clean(s)
    width <- function(x) 25.4*graphics::strwidth(x,"inches",cex=size/10,font=if (bold) 2 else 1)
    out <- character()
    while (nchar(s)>1L && width(s)>w) {
      lo <- 1L; hi <- nchar(s)
      while (lo+1L<hi) {
        mid <- (lo+hi)%/%2L
        if (width(substr(s,1L,mid))<=w) lo <- mid else hi <- mid
      }
      sep <- max(gregexpr(" ",substr(s,1L,lo),fixed=TRUE)[[1]])
      k <- if (sep>=lo/2) sep else lo
      out <- c(out,trimws(substr(s,1L,k)))
      s <- trimws(substring(s,k+1L))
    }
    c(out,s)
  }
  render_body <- function(spec, native) {
    # Données du rapport. Les écritures ont toutes lieu dans le répertoire temporaire.
    
    opt <- spec$cfg
    D <- spec$roots$data
    P <- spec$roots$params
    C <- spec$roots$charts
    dirs <- spec$folders
    head <- utils::head
    setNames <- stats::setNames
    has <- function(k) k %in% opt$sections
    ok <- function(x) length(x) > 0L && any(!is.na(x) & nzchar(trimws(as.character(x))))
    `%or%` <- function(x,y) if (length(x)) x else y
    nrow1 <- function(x) is.data.frame(x) && nrow(x) > 0L
    valid <- function(x) !is.na(x) & nzchar(trimws(x)) & trimws(x) != "NA"
    one <- function(x) if (ok(x)) x[[1]] else NA
    present <- function(x) Filter(ok, x)
    notes <- character()
    note <- function(...) {
      notes <<- unique(c(notes, paste0(...)))
      invisible(NULL)
    }
    attempt <- function(expr, what) tryCatch(suppressWarnings(expr), error = function(e) {
      note("Lecture impossible pour ", what, ".")
      NULL
    })
    read_tab <- function(f, n = -1L, columns = NULL) {
      if (!file.exists(f)) return(NULL)
      attempt({
        args <- list(file = f, check.names = FALSE, stringsAsFactors = FALSE, comment.char = "",
                     row.names = NULL, na.strings = c("", "NA"), fileEncoding = "UTF-8-BOM")
        header <- names(do.call(utils::read.csv, c(args, list(nrows = 0))))
        keep <- if (is.null(columns)) rep(TRUE,length(header)) else
          if (is.numeric(columns)) seq_along(header) %in% columns else header %in% columns
        # Toutes les colonnes d'identifiants restent textuelles, y compris les ID EB.
        if (any(keep)) do.call(utils::read.csv, c(args, list(nrows = n,
                                                             colClasses = ifelse(keep,"character","NULL"))))
      }, basename(f))
    }
    ids <- function(f, col = 1L) {
      x <- read_tab(f, columns = col)
      if (is.null(x)) return(NULL)
      if (is.numeric(col) && !names(x)[1] %in% c("", "feature_id")) {
        note("Colonne d’identifiants natifs non reconnue dans ",basename(f),". Matrice écartée.")
        return(NULL)
      }
      v <- x[[1L]]
      if (any(!valid(v)) || anyDuplicated(v))
        note("Identifiants absents ou répétés dans ", basename(f), ". Les identifiants valides sont dédoublonnés.")
      unique(v[valid(v)])
    }
    read_j <- function(f) {
      if (!file.exists(f)) return(NULL)
      z <- attempt(jsonlite::read_json(f, simplifyVector = TRUE), basename(f))
      if (is.list(z)) z else if (length(z)) list(valeur = z)
    }
    pdfs <- opt$figures
    json_files <- list.files(P, "\\.json$", recursive = TRUE, ignore.case = TRUE)
    related <- function(paths, k, h = NULL) {
      prefix <- if (is.null(h)) dirs[k] else paste(dirs[k], h, sep = "/")
      paths[Reduce("|", lapply(prefix, function(p) startsWith(paths,paste0(p,"/"))))]
    }
    params_for <- function(files) setNames(lapply(files, function(x) read_j(file.path(P,x))),files)
    methods <- params_for(related(json_files, 1:3))
    get_j <- function(name) {
      idx <- which(basename(names(methods)) == name)
      if (length(idx) == 1) methods[[idx]]
    }
    # Les fichiers exportés ont les features en lignes. L'index rowid n'est pas leur identifiant.
    pre <- file.path(D,dirs[1])
    proc <- file.path(D,dirs[2])
    ann <- file.path(D,dirs[3])
    raw <- c(XCMS = "raw_intensity_matrix_XCMS.csv", EB = "raw_intensity_matrix_EB.csv")
    raw <- raw[file.exists(file.path(pre,raw))]
    if (opt$raw != "auto") raw <- raw[names(raw) == opt$raw]
    if (length(raw)>1L) note("Deux matrices initiales présentes. Sélectionnez XCMS ou EB pour définir la référence.")
    method <- if (length(raw)==1L) switch(names(raw), EB = "GNPS2 Everything Bagel", XCMS = "XCMS") else NULL
    stages <- c("Matrice initiale" = if (length(raw)==1L) file.path(pre,unname(raw)) else NA_character_,
                "Temps de rétention" = file.path(proc,"02_RT_filter/output_step1_RT_window.csv"),
                "Blancs" = file.path(proc,"03_Blank-based_filter/blank_filtered_data.csv"),
                "Valeurs manquantes" = file.path(proc,"05_Missing_Value_Filter/output_step1_x_missval_exclusion.csv"),
                "CV permissif" = file.path(proc,"07_Permissive_CV/output_step1_permissive_CV_criteria.csv"),
                "CV strict" = file.path(proc,"10_Strict_CV/output_step1_strict_CV_criteria.csv"),
                "Matrice finale" = file.path(proc,"12_Data_Scaling/Final_output.csv"))
    sets <- if (opt$counts) lapply(stages, ids) else list()
    initial <- sets[["Matrice initiale"]]
    final <- sets[["Matrice finale"]]
    n_id <- function(v) if (!is.null(v)) length(v) else NA_integer_
    ids_ok <- Filter(Negate(is.null), sets)
    flow <- data.frame(step = names(ids_ok) %or% character(), n = unname(lengths(ids_ok)),
                       removed = rep(NA_integer_,length(ids_ok)), pct = rep(NA_real_,length(ids_ok)))
    for (i in seq_along(ids_ok)) {
      a <- ids_ok[[i]]
      if (length(initial) && all(a %in% initial)) flow$pct[i] <- 100*length(a)/length(initial)
      if (i > 1) {
        b <- ids_ok[[i-1]]
        if (all(a %in% b)) flow$removed[i] <- length(setdiff(b,a)) else
          note("Identifiants inattendus entre « ",names(ids_ok)[i-1]," » et « ",names(ids_ok)[i],
               " ». La différence est omise.")
      }
    }
    blank <- get_j("blank_filtering_params.json")
    rt <- get_j("RT_window_Param.json")
    miss <- get_j("Missing_values_params.json")
    cv1 <- get_j("Permissive_CV_params.json")
    cv2 <- get_j("Strict_CV_params.json")
    drift <- get_j("tGAM_param.json")
    fr <- function(x) {
      if (!is.character(x)) return(x)
      values <- c("PQN (Probabilistic Quotient Normalization)"="PQN, quotient probabiliste",
                  "BRDG (Bridge Normalization)"="BRDG, échantillon de liaison", "Pareto Scaling"="Pareto",
                  "Robust Scaling"="Échelle robuste", "Auto-Scaling"="Centrage et réduction",
                  "General"="Global","Specific"="Par groupe","euclidean"="Euclidienne","Not testable"="Non testable",
                  "Probability estimation"="Estimation des probabilités","insufficient_qc"="QC insuffisants")
      match <- x %in% names(values)
      x[match] <- unname(values[x[match]])
      x
    }
    norm <- fr(get_j("Normalization_parameters.json")$method)
    scale_method <- fr(get_j("Scaling_params.json")$method)
    outfiles <- list.files(file.path(proc,"04_Sample_Outlier_Exclusion"), "^outliers_excluded\\.csv$",
                           full.names = TRUE, recursive = TRUE)
    excluded <- Filter(Negate(is.null), setNames(lapply(outfiles, read_tab, columns = "Sample"),outfiles))
    out_count <- function(files) if (opt$counts && length(files))
      length(unique(unlist(lapply(files,function(x) x$Sample[valid(x$Sample)]),use.names = FALSE)))
    n_out <- out_count(excluded)
    qc <- read_tab(file.path(proc,"12_Data_Scaling/PCA_QC_df.csv"),columns=c("Group","Sample"))
    qc_perm <- get_j("PCA_QC_params.json")$permanova
    group_size <- function(x) {
      if (!opt$counts || !nrow1(x) || !all(c("Group","Sample") %in% names(x))) return(NULL)
      s <- unique(x[valid(x$Sample) & valid(x$Group),c("Sample","Group"),drop=FALSE])
      if (!nrow(s)) return(NULL)
      t <- table(s$Group)
      setNames(as.integer(t),names(t))
    }
    qc_counts <- group_size(qc)
    
    # Une contribution par source et par ID. Les matrices « complete » et « annotated »
    # contiennent des noms d'affichage en première colonne, et un vrai champ feature_id.
    src <- c(In_house_name = "Bibliothèque interne", GNPS_name = "GNPS2",
             Compound_Discoverer_name = "Compound Discoverer")
    a0 <- read_tab(file.path(ann,"Annotation_summary_table.csv"),
                   columns = c("feature_id",names(src),"Only_annot_unique_name"))
    ac <- ids(file.path(ann,"Final_output_annotated_complete.csv"),"feature_id")
    aa <- ids(file.path(ann,"Final_output_annotated.csv"),"feature_id")
    if (opt$counts && is.null(final) && !is.null(ac)) {
      final <- ac
      note("La matrice complète annotée fournit la référence finale, faute de Final_output.csv.")
    }
    if (!is.null(ac) && !is.null(final) && !setequal(final,ac))
      note("Les deux matrices finales ont des identifiants différents. Final_output.csv fait référence.")
    by_source <- list()
    hit <- multi <- NULL
    a <- NULL
    if ("feature_id" %in% names(a0) && length(final)) {
      a <- a0[a0$feature_id %in% final,,drop = FALSE]
      keys <- intersect(names(src),names(a))
      for (k in keys) by_source[[src[[k]]]] <- unique(a$feature_id[valid(a[[k]])])
      if (length(keys)) {
        hit <- unique(as.character(unlist(by_source,use.names = FALSE)))
        if (length(keys)>1) {
          repeated <- unlist(by_source,use.names = FALSE)
          multi <- unique(repeated[duplicated(repeated)]) %or% character()
        }
        if (!is.null(aa) && !setequal(hit,intersect(aa,final)))
          note("Écart avec la sous-matrice annotée. Les colonnes par source servent au décompte.")
      } else if ("Only_annot_unique_name" %in% names(a))
        hit <- unique(a$feature_id[valid(a$Only_annot_unique_name)])
      if (length(setdiff(final,a$feature_id))) {
        note("La table d’annotation ne couvre pas tous les identifiants finaux. Les dénombrements sont omis.")
        hit <- multi <- NULL
        by_source <- list()
      }
    }
    if (is.null(hit) && is.null(a) && !is.null(aa) && length(final) && all(aa %in% final))
      hit <- intersect(aa,final)
    if (is.null(final) && !is.null(a0) && opt$counts)
      note("Sans identifiants finaux, aucun taux d’annotation ne peut être établi.")
    coverage <- if (!is.null(hit) && length(final)) 100*length(hit)/length(final)
    if (is.null(a) && !opt$counts && !is.null(a0)) {
      ref <- ids(stages[["Matrice finale"]]) %or% ac
      a <- a0[a0$feature_id %in% ref,, drop = FALSE]
    }
    # Les chemins issus de l'étude ne sont jamais exécutés ou envoyés à TeX.
    figs <- list()
    external <- character()
    # Le mode R importe les PDF de R/Cairo sous forme vectorielle. Les autres
    # formats passent par le convertisseur local uniquement s'il est disponible.
    read_panels <- function(file,standard=FALSE) {
      if (!is.null(book)) tryCatch(suppressWarnings(book$import(file,standard)),error=function(e) NULL)
    }
    if (native && nzchar(opt$logo) && grepl("[.]pdf$",opt$logo)) {
      panel <- read_panels(opt$logo)
      if (length(panel)) {
        opt$logo_panel <- panel[[1L]]
        opt$logo <- ""
      } else {
        img <- if (nzchar(converter)) convert_pdf(opt$logo)
        opt$logo <- if (length(img)) img[1L] else ""
        if (!nzchar(opt$logo)) message("Logo PDF incompatible. Utiliser un logo PNG ou JPEG.")
      }
    }
    for (i in seq_along(pdfs)) {
      f <- pdfs[i]
      file <- sprintf("original%05d.pdf",i)
      if (!file.copy(file.path(C,f),file,overwrite=TRUE)) {
        note("Figure indisponible : ",f)
      } else if (native) {
        panels <- read_panels(file,startsWith(basename(f),"Standard_"))
        if (length(panels)) {
          figs[[f]] <- list(panels=panels,pages=length(panels))
        } else {
          imgs <- if (nzchar(converter)) convert_pdf(file)
          if (length(imgs)) figs[[f]] <- list(file=imgs,pages=length(imgs)) else external <- c(external,f)
        }
      } else figs[[f]] <- list(file=file)
    }
    if (native && length(pdfs)) {
      n <- sum(vapply(figs,function(z) length(z$panels)>0L,logical(1)))
      message(n," PDF intégrés directement sur ",length(pdfs)," sélectionnés",
              if (length(figs)>n) paste0(", ",length(figs)-n," intégrés sous forme d’images"),".")
    }
    if (!native && length(figs)) {
      counts <- pages_pdf(vapply(figs,function(f) f$file,""))
      for (i in seq_along(figs)) {
        if (is.na(counts[i]) || counts[i]<1L) note("Figure indisponible : ",names(figs)[i])
        figs[[i]]$pages <- counts[i]
      }
      figs <- figs[!is.na(counts) & counts>0L]
    }
    # Repli sur les objets conservés si aucun PDF de cette famille ne peut être intégré.
    save_plots <- function(r,h) {
      if (!opt$fallback || !has("stats")) return(invisible(NULL))
      draw <- function(obj, type, width, height, basename = "Figure", pattern = NULL) {
        if (is.null(obj)) return()
        subdir <- if (type %in% c("PCA","HCPC","Heatmap")) dirs[4] else dirs[5]
        prefix <- paste0(subdir,"/",h,"/",type,"/")
        existing <- spec$pdfs[startsWith(spec$pdfs,prefix)]
        if (type %in% c("PLS-DA","OPLS-DA"))
          existing <- existing[!grepl("_Permutation_",existing,fixed = TRUE)]
        if (!is.null(pattern)) existing <- existing[grepl(pattern,existing,fixed = TRUE)]
        # Respecter les figures décochées dans Shiny, même si le RDS contient un graphique.
        if (length(existing) && (any(existing %in% names(figs)) || !any(existing %in% pdfs))) return()
        relative <- paste0(prefix, basename, " (RDS).pdf")
        local <- sprintf("objet%05d.%s",length(figs)+1,if (native) "png" else "pdf")
        attempt({
          if (inherits(obj,c("Heatmap","HeatmapList"))) {
            if (!isTRUE(obj@layout$initialized)) {
              note("Carte de chaleur non préparée pour ",h,". Aucun regroupement relancé.")
              return(invisible(NULL))
            }
            # Dimensions de l'export ComplexHeatmap de Modules.R.
            hm <- if (inherits(obj,"HeatmapList")) obj@ht_list[[1]] else obj
            m <- hm@matrix
            width <- min(30,max(10,.35*ncol(m)+4))
            height <- min(30,max(8,.25*nrow(m)+4))
            if (native) grDevices::png(local,width=width,height=height,units="in",res=120)
            else grDevices::pdf(local,width=width,height=height)
            tryCatch(ComplexHeatmap::draw(obj),finally = grDevices::dev.off())
          } else ggplot2::ggsave(local,plot=obj,width=width,height=height,bg="white",dpi=140,
                                 device=if (native) grDevices::png else grDevices::pdf)
          figs[[relative]] <<- list(file=local,pages=1L)
        },relative)
      }
      draw(r$PCA$plot,"PCA",10,10)
      draw(r$HCPC$plot,"HCPC",21,7)
      draw(r$HEATMAP$plot,"Heatmap",10,8)
      draw(r$PLSDA$plot,"PLS-DA",13,13)
      draw(r$OPLSDA$plot,"OPLS-DA",13,13)
      draw(r$VIP_plot$plot,"VIP_plots",14,10)
      for (key in names(r$VIP_heatmap)) draw(r$VIP_heatmap[[key]]$plot,"VIP_heatmap",10,8,key,key)
      for (key in c("global_univariate","exploratory"))
        draw(r$VOLCANO[[key]]$plot,"Volcano_Plot",10,10,key,key)
    }
    # Une hypothèse à la fois. Ne pas conserver les modèles, forêts ou matrices en mémoire.
    extract <- function(h) {
      r <- attempt(readRDS(spec$rds[[h]]),paste0(h,".rds"))
      if (!is.list(r) || !any(names(r) %in% c("PCA","HCPC","HEATMAP","PLSDA","OPLSDA","RF","VOLCANO","VIP_plot"))) {
        note("Hypothèse indisponible ou sans champ exploitable : ",h,".")
        return(NULL)
      }
      skipped <- names(r)[vapply(r,function(x) is.list(x) && (isTRUE(x$skipped) || ok(x$skip_reason)),logical(1))]
      for (k in names(r)) if (!is.list(r[[k]]) || k %in% skipped) r[[k]] <- NULL
      if (!length(Filter(function(z) length(z)>0L,r))) return(NULL)
      save_plots(r,h)
      pc <- r$PCA
      var_pc <- attempt(if (isS4(pc$model)) attr(pc$model,"R2",exact=TRUE)
                        else if (is.list(pc$model)) pc$model$R2,h)
      axes <- unlist(pc$parameters[c("pc_x","pc_y")],use.names = FALSE)
      axes <- as.integer(axes)
      axes <- axes[axes %in% seq_along(var_pc)]
      expo <- if (length(axes)) setNames(var_pc[axes],paste0("PC",axes))
      groups <- if (nrow1(pc$tab_pca)) unique(as.character(pc$tab_pca$Group)) else NULL
      groups <- groups[valid(groups)]
      models <- list("PLS-DA"=r$PLSDA,"OPLS-DA"=r$OPLSDA)
      models <- lapply(Filter(length,models),function(m) {
        v <- m$vip %or% m$all_vip
        if (!nrow1(v)) v <- m$all_vip
        # Dans les deux modèles supervisés, le champ Q2 est le Q2(cum) de ropls.
        q2y <- if (ok(m[["Q2Y"]])) m[["Q2Y"]] else m[["Q2"]]
        list(x=one(m$R2X), y=one(m$R2Y), q=one(q2y), p=one(m$permutation_pval),
             cv=m$bootstrap_cv, args=m$params, vip=if (nrow1(v)) head(v,opt$n),
             thresholded=nrow1(m$vip), no_vip=is.data.frame(m$vip) && !nrow(m$vip))
      })
      volcano <- lapply(r$VOLCANO[intersect(names(r$VOLCANO),c("global_univariate","exploratory"))],function(v) {
        z <- v$volcano_stats
        if (!nrow1(z)) return(NULL)
        flag <- as.character(z$Significance)
        can_count <- opt$counts && length(flag) && all(flag %in% c("Increase","Decrease","Non_Significant"))
        list(tab=head(z,opt$n), test=unique(z$test), n=if (opt$counts) nrow(z),
             up=if (can_count) sum(flag=="Increase"), down=if (can_count) sum(flag=="Decrease"))
      })
      cross <- read_tab(file.path(D,"Cross_method",h,"cross_method_summary.csv"),opt$n)
      list(info=r$report_info, skipped=skipped, groups=groups, sizes=group_size(pc$tab_pca), axes=expo,
           perm=pc$stats, pca_args=pc$parameters, hc=r$HCPC$methods, heat=r$HEATMAP$params, models=models,
           oob=r$RF$OOB_error, mat=r$RF$Confusion_mat, imp=if (nrow1(r$RF$all_vip)) head(r$RF$all_vip,opt$n),
           rfargs=if (is.list(r$RF$model)) r$RF$model[intersect(c("num.trees","mtry","min.node.size","treetype"),names(r$RF$model))],
           thresholds=r$VOLCANO$parameters, volc=Filter(length,volcano), cross=cross)
    }
    hyp <- setNames(lapply(names(spec$rds),function(h) attempt(extract(h),paste("les résultats de",h))),names(spec$rds))
    hyp <- Filter(length,hyp)
    if (length(external))
      note("Les PDF ci-dessous n’ont pas pu être incorporés. Consulter les originaux dans Results/Charts. Les figures issues des archives RDS sont signalées séparément.")
    
    # Texte utilisateur et exports protégés, sans interprétation de Markdown ou de TeX.
    fmt <- function(v) {
      if (!length(v)) return("–")
      if (is.factor(v)) v <- as.character(v)
      vapply(v,function(x) {
        if (is.na(x) || !nzchar(trimws(as.character(x)))) return("–")
        if (is.logical(x)) return(if (x) "Oui" else "Non")
        if (is.numeric(x)) return(if (!is.finite(x)) "–" else format(x,digits=12,trim=TRUE,decimal.mark=","))
        as.character(x)
      },character(1),USE.NAMES=FALSE)
    }
    short <- function(x,n=60) ifelse(nchar(x)>n,paste0(substr(x,1,n-1),"…"),x)
    pct <- function(x) ifelse(is.na(x),"–",paste0(formatC(x,format="f",digits=1,decimal.mark=",")," %"))
    escape <- function(x, width=18) {
      z <- gsub("[[:space:]]+"," ",fmt(x))
      z <- gsub(paste0("([^[:space:]]{",width,"})(?=[^[:space:]])"),"\\1\u0001",z,perl=TRUE)
      z <- gsub("\\","\u0002",z,fixed=TRUE)
      z <- gsub("([#$%&_{}])","\\\\\\1",z,perl=TRUE)
      z <- gsub("~","\\textasciitilde{}",z,fixed=TRUE)
      z <- gsub("^","\\textasciicircum{}",z,fixed=TRUE)
      z <- gsub("\u0002","\\textbackslash{}",z,fixed=TRUE)
      gsub("\u0001","\\allowbreak{}",z,fixed=TRUE)
    }
    # Même contenu scientifique pour les deux moteurs. La mise en page intervient ensuite.
    items <- list()
    add <- function(type, value = NULL, ...) {
      items[[length(items)+1L]] <<- list(type=type, value=value, ...)
      invisible(NULL)
    }
    tex <- function(...) if (!native) add("tex",paste0(...,collapse=""))
    text <- function(x) if (ok(x)) { if (native) add("text",x) else tex(escape(x),"\\par") }
    hint <- function(x) if (ok(x)) { if (native) add("hint",x) else tex("\\hint{",escape(x),"}") }
    minor <- function(x) if (native) add("minor",x) else tex("\\minor{",escape(x),"}")
    chapter <- function(x) if (native) add("chapter",x) else tex("\\clearpage\\section{",escape(x,8),"}")
    subhead <- function(x) if (native) add("subhead",x) else tex("\\Needspace{5\\baselineskip}\\subsection{",escape(x),"}")
    caption <- function(x) if (native) add("caption",x) else tex("\\figtext{",escape(x),"}")
    comment <- function(...) {
      vals <- list(...)
      if (opt$comments && all(vapply(vals,ok,logical(1)))) hint(paste0(vapply(vals,function(x) fmt(x)[1],""),collapse=""))
    }
    # Les synthèses conservent leur mise en page. Les chapitres distinguent
    # les réglages des valeurs observées, même lorsqu'ils partagent un JSON.
    detailed <- FALSE
    fields <- function(z, heading="", param=FALSE) {
      z <- present(z)
      if (!length(z)) return(invisible(NULL))
      val <- vapply(z,function(v) paste(fmt(v),collapse=if (is.numeric(v)) "  ·  " else ", "),"")
      if (native) return(add("fields",val,heading=heading,param=param))
      if (nzchar(heading)) minor(heading)
      k <- if (length(val)>1L && all(nchar(val)<=27L)) 2L else 1L
      n <- ceiling(length(val)/k)
      cells <- matrix(c(rbind(names(val),val),rep("",2*(n*k-length(val)))),nrow=n,byrow=TRUE)
      colnames(cells) <- rep(c(if (param) "Paramètre" else "Indicateur","Valeur"),k)
      tab(as.data.frame(cells,check.names=FALSE),rep(c(1.38,1),k),small=TRUE)
    }
    pairs <- function(z, compact=FALSE) {
      if (detailed) return(fields(z))
      z <- present(z)
      if (length(z)) {
        a <- vapply(z,function(v) paste(fmt(v),collapse=", "),"")
        if (compact) a <- short(a,48)
        if (native) return(add("pairs",paste(names(z),a,collapse="     /     ")))
        tex("{\\small ",paste0("\\textbf{",escape(names(z)),"}~",escape(a),collapse="\\quad "), "\\par}")
      }
    }
    # Colonnes de largeur fixe et en-têtes répétés lors d'un saut de page.
    tab <- function(x, widths=NULL, title=NULL, small=FALSE) {
      if (!nrow1(x) || !ncol(x)) return(invisible(NULL))
      if (!is.null(title)) minor(title)
      widths <- (widths %or% rep(1,ncol(x)))
      widths <- widths/sum(widths)
      if (native) return(add("table", lapply(x,fmt), widths=widths, small=small))
      cols <- paste0(">{\\raggedright\\arraybackslash}p{\\dimexpr",
                     sprintf("%.5f", widths),"\\linewidth-2\\tabcolsep\\relax}",collapse="")
      tex("\\begingroup",if(small) "\\fontsize{8.5}{11}\\selectfont" else "\\small",
          "\\begin{longtable}{",cols,"}\\toprule")
      row <- function(v) paste0(paste(v,collapse=" & ")," \\\\")
      br <- pmax(4L,pmin(22L,floor(widths*67)))
      tex(row(paste0("\\textbf{\\color{deep}",mapply(escape,names(x),br,USE.NAMES=FALSE),"}")),
          "\\midrule\\endhead\\bottomrule\\endfoot")
      z <- mapply(escape,x,br,SIMPLIFY=FALSE,USE.NAMES=FALSE)
      for (i in seq_len(nrow(x))) tex(row(vapply(z,"[","",i)))
      tex("\\end{longtable}\\endgroup")
    }
    data <- function(...) data.frame(...,check.names=FALSE,stringsAsFactors=FALSE)
    subset_tab <- function(x, fields, title=NULL, limit=opt$n) {
      if (!nrow1(x)) return()
      keys <- intersect(names(fields),names(x))
      if (!length(keys)) return()
      a <- head(x[,keys,drop=FALSE],limit)
      measures <- c("ratio_detected_to_filled","Log2_Median_before","Log2_Median_after","Log2_FC","IQR_Ratio")
      for (k in intersect(keys,measures)) {
        v <- suppressWarnings(as.numeric(a[[k]]))
        if (all(is.na(a[[k]]) | is.finite(v))) a[[k]] <- signif(v,6L)
      }
      names(a) <- unname(fields[keys])
      w <- if ("ratio_detected_to_filled" %in% keys) c(1,1,1,1.7)
      else if ("Log2_Median_before" %in% keys) c(.85,1.12,1.12,1,1.38)
      else if ("feature_id" %in% keys) c(.74,rep(1.45,ncol(a)-1))
      else c(2.4,rep(1,ncol(a)-1))
      tab(a,w[seq_len(ncol(a))],title,ncol(a)>4)
    }
    cards <- function(values,k=3,height="21mm") {
      values <- present(values)
      if (!length(values)) return()
      if (native) return(add("cards",vapply(values,function(x) fmt(x)[1],""),k=k))
      tex("\\par\\begingroup\\setlength{\\fboxsep}{7pt}\\setlength{\\parskip}{0pt}")
      for (i in seq_along(values)) {
        tex("\\begin{minipage}{",sprintf("%.3f",.965/k),"\\linewidth}\\itemstat{",
            height,"}{",escape(values[[i]]),"}{",escape(names(values)[i]),"}\\end{minipage}%",
            "\n",if (i %% k==0 || i==length(values)) "\\par\\vspace{3mm}" else "\\hfill%")
      }
      tex("\\endgroup")
    }
    
    # Repères de synthèse. Les noms des hypothèses et les effectifs de l’ACP
    # restent séparés des indicateurs de la matrice et des paramètres.
    summary_tiles <- function(title,labels,n=NULL) {
      minor(title)
      k <- if (length(labels)>2 && all(nchar(labels)<=20)) 3L else min(2L,length(labels))
      if (is.null(n) && (length(labels)>3*k || sum(nchar(labels))>185))
        return(text(short(paste(labels,collapse="   ·   "),185)))
      if (native) return(add("tiles",labels,counts=n,k=k))
      tex("\\par\\begingroup\\setlength{\\fboxsep}{0pt}\\setlength{\\parskip}{0pt}")
      for (i in seq_along(labels)) {
        tex("\\begin{minipage}{",sprintf("%.3f",if (k==1L) 1 else .971/k),"\\linewidth}",
            "\\colorbox{bluex}{\\hspace{1mm}\\colorbox{soft}{",
            "\\begin{minipage}{\\dimexpr\\linewidth-1mm\\relax}\\vspace*{2.5mm}",
            "\\raggedright\\leftskip=3mm\\rightskip=2mm\\small\\bfseries ",
            if (!is.null(n)) paste0("{\\large\\color{deep}",escape(n[i]),"}\\hspace{3mm}\\mdseries "),
            escape(labels[i],10),"\\strut\\par\\vspace{2.5mm}\\end{minipage}}}\\end{minipage}%",
            "\n",if (i%%k==0 || i==length(labels)) "\\par\\vspace{2mm}" else "\\hfill%")
      }
      tex("\\endgroup")
    }
    
    # Synthèses autorisées. Les deux dessins sont vectoriels, sans objets statistiques.
    bars <- function(labels, n, file, height, final_bar=FALSE) {
      if (!length(n)) return()
      dat <- data(label=factor(labels,levels=rev(labels)),n=as.numeric(n))
      colors <- grDevices::colorRampPalette(c("#A7CDF6","#347FDC"))(length(n))
      if (final_bar) colors[labels=="Matrice finale"] <- "#163B67"
      p <- ggplot2::ggplot(dat,ggplot2::aes(x=n,y=label)) +
        ggplot2::geom_col(fill=colors,width=.56,orientation="y") +
        ggplot2::geom_text(ggplot2::aes(label=n),hjust=-.24,size=3.65,color="#163B67",fontface="bold") +
        ggplot2::scale_x_continuous(limits=c(0,max(1,n)*1.24),expand=c(0,0)) +
        ggplot2::theme_void(base_size=11) +
        ggplot2::theme(axis.text.y=ggplot2::element_text(color="#1A2C42",hjust=1,
                                                         margin=ggplot2::margin(r=11)),plot.margin=ggplot2::margin(0,0,0,1))
      if (native) return(add("plot",p,height=height*25.4))
      ggplot2::ggsave(file,p,width=6.55,height=height,bg="white",
                      device=if (capabilities("cairo")) grDevices::cairo_pdf else grDevices::pdf)
      tex("\\noindent\\includegraphics[width=\\linewidth]{",file,"}\\par")
    }
    show_flow <- function() {
      if (!opt$flow || !nrow(flow)) return()
      bars(flow$step,flow$n,"filtrage.pdf",.38*nrow(flow)+.13,TRUE)
      caption("Features conservées à chaque étape documentée, dans l’ordre du traitement.")
    }
    # Même dessin vectoriel dans le PDF natif et sous XeLaTeX.
    panel <- function(file,draw) {
      build <- function() {
        mm <- function(x) grid::unit(x,"mm")
        from_top <- function(y) grid::unit(1,"npc")-mm(y)
        parts <- list()
        rect <- function(x,y,w,h,col) {
          parts[[length(parts)+1L]] <<- grid::rectGrob(mm(x),from_top(y),mm(w),mm(h),
                                                       just=c("left","top"),gp=grid::gpar(col=NA,fill=col))
        }
        put <- function(s,x,y,pt,col="#1A2C42",bold=FALSE,align="centre") {
          parts[[length(parts)+1L]] <<- grid::textGrob(s,mm(x),from_top(y),just=c(align,"centre"),
                                                       gp=grid::gpar(fontsize=pt,col=col,fontface=if (bold) 2 else 1,lineheight=1.05))
        }
        height <- draw(rect,put)
        list(grob=do.call(grid::grobTree,parts),height=height)
      }
      if (native) {
        add("panel",build)
      } else {
        # Mesurer les noms avec la même police que celle du tableau inséré.
        device <- if (cairo) grDevices::cairo_pdf else grDevices::pdf
        device("mesures.pdf",pointsize=10)
        id <- grDevices::dev.cur()
        tab <- tryCatch(build(),finally=grDevices::dev.off(id))
        ggplot2::ggsave(file,tab$grob,width=170,height=tab$height,units="mm",bg="white",device=device)
        tex("\\noindent\\includegraphics[width=\\linewidth]{",file,"}\\par")
      }
    }
    
    show_ann <- function() {
      if (!opt$coverage) return()
      if (ok(coverage)) {
        cards(list("Features finales"=length(final),"Annotées"=length(hit),
                   "Sans annotation"=length(final)-length(hit),"Couverture"=pct(coverage)),4,"16mm")
        if (native) add("coverage",coverage/100)
        tex("\\noindent\\hbox to \\linewidth{\\color{bluex}\\rule{",
            sprintf("%.6f",coverage/100),"\\linewidth}{5pt}\\color{linecol}\\leaders\\hrule height 5pt\\hfill}\\par")
        hint("En bleu, features annotées. En gris, features sans annotation.")
      }
      if (length(by_source)) {
        bars(names(by_source),lengths(by_source),"sources.pdf",.36*length(by_source)+.08)
      }
      note_ann <- "Une annotation est une proposition d’identité. Une même feature peut recevoir des noms différents selon la bibliothèque."
      if (is.null(multi)) return(hint(note_ann))
      panel("annotations_sources.pdf",function(rect,put) {
        n <- length(multi)
        label <- if (n==1L) "feature présente dans" else "features présentes dans"
        x <- 3 + 25.4*graphics::strwidth(as.character(n),"inches",cex=1.5,font=2)
        put(n,0,6.6,15,"#205DA9",TRUE,"left")
        put(paste0(label,"\nplusieurs sources"),x,6.6,8.6,"#243F5B",TRUE,"left")
        rect(61,1.3,.35,10.6,"#CDDAEA")
        put(paste(wrap(note_ann,103,8.6),collapse="\n"),66,6.6,8.6,"#50677F",FALSE,"left")
        14
      })
    }
    # Les sources se recoupent, seule la couverture globale utilise des parts complémentaires.
    annotation_panel <- function(total,annotated,rate,multiple,sources) {
      metrics <- present(list("Features finales"=total,"Avec annotation"=annotated,
                              "Sans annotation"=total-annotated,"Plusieurs sources"=multiple))
      if (native) return(add("annotation",metrics,rate=rate,sources=sources))
      tex("\\Needspace{65mm}")
      cards(c(list("Taux de couverture"=if (ok(rate)) pct(rate)),metrics),length(metrics)+as.integer(ok(rate)),"17mm")
      if (ok(rate)) tex("\\noindent\\hbox to \\linewidth{\\color{deep}\\rule{",sprintf("%.6f",rate/100),
                        "\\linewidth}{7pt}\\color{linecol}\\leaders\\hrule height 7pt\\hfill}\\par")
      if (length(sources)) cards(as.list(sources),length(sources),"15mm")
    }
    mat_label <- function(x) {
      keys <- c(Final_output="Complète sans annotations", Final_output_annotated="Sous-matrice annotée",
                Final_output_annotated_complete="Complète avec annotations disponibles")
      if (length(x) && x %in% names(keys)) unname(keys[x]) else x
    }
    group_text <- function(z) {
      if (length(z$sizes)) paste(paste0(names(z$sizes)," (",z$sizes,")"),collapse=", ")
      else if (length(z$groups)) paste(z$groups,collapse=", ")
    }
    # Les deux tests de permutation du Q² et la PERMANOVA ont leurs propres champs.
    quick <- function(sel) {
      if (!length(sel)) return()
      # Valeurs cumulées des modèles, dans l’ordre des colonnes du tableau.
      scores <- function(m) c(one(m$x),one(m$y),one(m$q),one(m$p))
      number <- function(v) {
        if (is.na(v)) return("–")
        if (grepl("^< *0[.,][0-9]+$",v)) return(sub("[.]",",",v))
        v <- suppressWarnings(as.numeric(sub(",",".",v,fixed=TRUE)))
        if (!is.finite(v)) return("–")
        if (v>0 && v<.001) return("< 0,001")
        if (v<0 && v > -.001) return("> -0,001")
        formatC(v,format="f",digits=3,decimal.mark=",")
      }
      values <- t(vapply(sel,function(z) {
        v <- c(one(z$perm$r_squared),one(z$perm$p_value),scores(z$models[["PLS-DA"]]),
               scores(z$models[["OPLS-DA"]]),one(z$oob))
        vapply(v,number,"")
      },character(11)))
      keep <- colSums(values!="–")>0L
      if (!any(keep)) return(hint(paste(short(names(sel),32),collapse="   ·   ")))
      # Chaque modèle supervisé présent garde ses quatre indicateurs.
      keep[3:6] <- any(keep[3:6])
      keep[7:10] <- any(keep[7:10])
      values <- values[,keep,drop=FALSE]
      labels <- short(names(sel),30)
      models <- c("ACP · PERMANOVA","PLS-DA","OPLS-DA","Forêt aléatoire")
      group <- rep(1:4,c(2,4,4,1))[keep]
      metric <- c("R²","p",rep(c("R²X","R²Y","Q²Y","p (perm.)"),2),"Erreur OOB")[keep]
      ix <- unique(group)
      cell <- c(18,18,rep(c(10.2,10.2,10.8,14),2),22)[keep]
      widths <- pmax(c(36,24,24,22)[ix],vapply(ix,function(j) sum(cell[group==j]),0))
      first <- min(49,max(22,170-sum(widths)))
      widths <- widths*(170-first)/sum(widths)
      left <- first+c(0,head(cumsum(widths),-1))
      panel("modeles.pdf",function(rect,put) {
        rows <- lapply(labels,function(s) {
          lines <- wrap(s,first-4,8.4,TRUE)
          n <- if (have_ann) 2L else 3L
          if (length(lines)>n) lines <- c(head(lines,n-1L),short(lines[n],max(1,nchar(lines[n])-1L)))
          lines
        })
        rh <- pmax(8.7,2+3.6*lengths(rows))
        # Une couleur par famille. Les valeurs gardent le même ordre pour les deux modèles.
        blue <- "#1F5CA5"
        teal <- "#096D67"
        grey <- "#53687B"
        line <- "#D4DFE9"
        ink <- "#172F48"
        rect(0,0,first,23,"#F3F7FA")
        rect(0,0,first,.55,"#9AAFC4")
        family <- 1L+(ix>1)
        for (f in unique(family)) {
          at <- which(family==f)
          start <- left[at[1]]
          width <- sum(widths[at])
          col <- c(blue,teal)[f]
          rect(start,0,width,8.5,c("#EAF2FC","#E5F4F2")[f])
          rect(start,0,width,.55,col)
          put(c("Modèles non supervisés","Modèles supervisés")[f],start+width/2,4.55,if (f==1) 7.8 else 8.5,col,TRUE)
        }
        put("Hypothèse",1.6,11.5,8.5,ink,TRUE,"left")
        centres <- numeric(length(group))
        for (j in seq_along(ix)) {
          col <- which(group==ix[j])
          span <- widths[j]*cell[col]/sum(cell[col])
          centres[col] <- left[j]+cumsum(span)-span/2
          put(models[ix[j]],left[j]+widths[j]/2,12.6,if (ix[j]==4) 7.8 else 8.8,ink,TRUE)
          put(metric[col],centres[col],19.2,ifelse(metric[col]=="p (perm.)",7.35,8.1),c(blue,teal)[family[j]],TRUE)
        }
        top <- 23
        rect(0,top-.25,170,.25,"#A7BBCD")
        for (i in seq_along(rows)) {
          mid <- top+rh[i]/2
          if (i%%2==0) rect(0,top,170,rh[i],"#F3F7FA")
          put(paste(rows[[i]],collapse="\n"),1.6,mid,8.4,ink,TRUE,"left")
          put(values[i,],centres,mid,ifelse(nchar(values[i,])>6 & metric=="Q²Y",6.8,8.2))
          top <- top+rh[i]
        }
        rect(left-.1,8.5,.18,top-8.5,line)
        rect(0,top,170,.25,"#A7BBCD")
        
        # Chaque colonne du guide ne décrit que les modèles présents.
        pls <- any(ix %in% 2:3)
        top <- top+7
        put("Repères de lecture",0,top,10.1,ink,TRUE,"left")
        key <- c(if (pls) "R²X, R²Y et Q²Y cumulés sur les composantes retenues",
                 if (any(values=="–")) "–  Valeur indisponible")
        if (length(key)) put(paste(key,collapse="     "),170,top,8.2,grey,FALSE,"right")
        top <- top+6.6
        entries <- list(
          if (pls) c("R²X","Variance de X expliquée",
                     if (3L %in% ix) "En OPLS-DA, R²X(p) est la part prédictive liée à Y et R²X(o) la part orthogonale à Y."
                     else "Part de la variance des variables captée par les composantes du modèle."),
          if (pls) c("R²Y","Qualité de l’ajustement",
                     "Part de la variance de la réponse Y expliquée sur les données d’apprentissage."),
          if (pls) c("Q²Y","Capacité prédictive",
                     "Part de la variance de Y prédite en validation croisée. Un Q²Y élevé reste possible même si R²X est faible."),
          if (1L %in% ix) c("R² et p","PERMANOVA",
                            "R² mesure la part de variation liée au groupe dans l’ACP. Le test par permutation évalue cette association."),
          if (pls) c("p (perm.)","Test de permutation",
                     "Probabilité estimée d’obtenir un Q²Y au moins aussi élevé après permutation des groupes."),
          if (4L %in% ix) c("OOB","Erreur hors sac",
                            "Taux d’erreur sur les échantillons classés par les arbres qui ne les ont pas utilisés pour leur apprentissage.")
        )
        entries <- Filter(length,entries)
        guide <- function(i,x) {
          if (i>length(entries)) return(0)
          item <- entries[[i]]
          col <- if (item[2]=="PERMANOVA") blue else teal
          put(item[1],x,top,9.2,col,TRUE,"left")
          put(item[2],x+if (x==0 && pls) 11 else 17,top,8.8,ink,TRUE,"left")
          lines <- wrap(item[3],if (length(entries)==1) 168 else 80,8.4)
          put(paste(lines,collapse="\n"),x,top+4.4+1.85*(length(lines)-1),8.4,grey,FALSE,"left")
          7.6+3.7*length(lines)
        }
        start <- top
        n <- ceiling(length(entries)/2)
        for (i in seq_len(n)) top <- top+max(guide(i,0),guide(i+n,90))
        if (length(entries)>1) rect(85,start-1.6,.18,top-start-2,line)
        # Les anciens exports ne précisent pas toujours le nombre de permutations.
        counts <- unlist(lapply(sel,function(z) c(
          if (ok(z$perm$p_value)) one(z$perm$n_permutations),
          unlist(lapply(z$models,function(m) if (ok(m$p)) one(m$args$n_permutations))))))
        if (length(counts)) {
          explanation <- if (all(counts %in% 1000))
            "Avec 1 000 permutations, la p-valeur minimale vaut environ 0,000999 et s’affiche « < 0,001 »."
          else if (all(counts %in% c(999,1000,NA)))
            "La p-valeur minimale vaut 0,001 avec 999 permutations et environ 0,000999 avec 1 000."
          else "Pour N permutations réalisées, la p-valeur minimale vaut 1 ÷ (N + 1)."
          rect(0,top-.5,170,.2,line)
          put("Permutations",0,top+4.7,9,ink,TRUE,"left")
          put(explanation,31,top+4.7,8.4,grey,FALSE,"left")
          top <- top+9
        }
        if (pls) {
          rect(0,top-.5,170,.2,line)
          put(if (cairo) "R²Y − Q²Y > 0,3" else "R²Y - Q²Y > 0,3",0,top+4.7,9,ink,TRUE,"left")
          put("Un tel écart peut signaler un surapprentissage, même si le R²Y est proche de 1.",31,top+4.7,8.4,grey,FALSE,"left")
          top <- top+7
        }
        top
      })
    }
    feature_counts <- list("Features initiales"=n_id(initial),"Features finales"=n_id(final),
                           "Hypothèses incluses"=if (opt$counts && length(hyp)) length(hyp),
                           "Features annotées"=if (!length(hyp) && opt$coverage) n_id(hit))
    sample_counts <- list("Échantillons biologiques"=blank$n_samples,"Contrôles qualité"=blank$n_qc,"Blancs"=blank$n_blanks)
    qc_values <- list("Fenêtre de rétention (s)"=if (ok(rt$dead_volume_zone) && ok(rt$flushing_zone))
      paste(fmt(rt$dead_volume_zone),"à",fmt(rt$flushing_zone)),
      "Seuil du rapport aux blancs"=blank$ratio_threshold,
      "Valeurs manquantes · seuil global"=miss$General_threshold,
      "CV permissif"=cv1$CV_threshold,"CV strict"=cv2$CV_threshold,
      "rCV médian avant tGAM"=drift$median_rCV_before_per_feature,
      "rCV médian après tGAM"=drift$median_rCV_after_per_feature,
      "Échantillons exclus"=n_out,"Normalisation"=norm,"Mise à l’échelle"=scale_method)
    qc_values <- present(qc_values)
    have_qc <- (nrow(flow)>0 && opt$flow) || length(qc_values) || length(qc_counts)
    have_ann <- opt$coverage && (ok(coverage) || length(by_source))
    have_stats <- length(hyp)>0
    lead <- function(i,s) {
      if (native) return(add("overview",s,index=i))
      tex("\\clearpage\\eyebrow{SYNTHÈSE\\quad /\\quad ",sprintf("%02d",i),"}\\vspace{2mm}")
      tex("\\hero{",escape(s),"}\\ruleblue\\vspace{3mm}")
    }
    
    if (!native) {
      tex("\\color{ink}\\pagestyle{fancy}\\fancyhead[L]{\\footnotesize\\color{muted}",escape(short(opt$study,55)),"}",
          "\\hypersetup{colorlinks=true,linkcolor=deep,urlcolor=deep,bookmarksnumbered=true}",
          "\\thispagestyle{empty}\\raggedright")
      if (nzchar(opt$logo)) tex("\\includegraphics[height=17mm,width=54mm,keepaspectratio]{",opt$logo,"}\\par")
      tex("\\vspace*{12mm}\\eyebrow{MÉTABOLOMIQUE NON CIBLÉE\\quad ·\\quad LC-MS/MS}",
          "{\\color{linecol}\\rule{\\linewidth}{.65pt}}\\par\\vspace{26mm}",
          "{\\fontsize{32}{39}\\selectfont\\bfseries ",escape(short(opt$title,135),13),"\\par}",
          "\\vspace{3mm}\\ruleblue\\vspace{4mm}",
          "{\\Large\\color{deep}",escape(short(opt$study,130)),"\\par}",
          "{\\large Rapport d’analyse métabolomique LC-MS/MS\\par}")
      if (nzchar(opt$description)) {
        tex("\\vspace{5mm}\\begin{minipage}{.91\\linewidth}\\raggedright")
        hint(short(opt$description,490))
        tex("\\end{minipage}\\par")
      }
      tex("\\vfill {\\color{linecol}\\rule{\\linewidth}{.65pt}}\\par\\vspace{3mm}")
      if (nzchar(opt$author)) tex("{\\large\\bfseries ",escape(short(opt$author,115)),"\\par}")
      if (nzchar(opt$lab)) text(short(opt$lab,130))
      hint(opt$date)
    }
    
    if (has("overview")) {
      lead(1,"Vue d’ensemble")
      if (native) add("study",short(opt$study,92))
      tex("{\\Large\\bfseries ",escape(short(opt$study,92)),"\\par}")
      if (nzchar(opt$description)) text(short(opt$description,285))
      if (ok(method)) pairs(list("Prétraitement"=method))
      if (length(present(sample_counts))) {
        minor("Échantillons à l’entrée du filtre sur les blancs")
        cards(sample_counts,length(present(sample_counts)))
      }
      if (length(present(feature_counts))) {
        minor("Périmètre analytique")
        cards(feature_counts,length(present(feature_counts)))
      }
      if (have_stats) summary_tiles("Hypothèses du rapport",names(hyp))
      tex("\\vfill")
      hint("Une feature est un signal caractérisé par son rapport masse sur charge et son temps de rétention. Plusieurs signaux peuvent correspondre au même composé.")
      if (opt$counts) hint("Les effectifs de features, les proportions et les effectifs par groupe sont des dénombrements descriptifs sur les exports. Les statistiques proviennent des analyses enregistrées.")
      if (have_qc) {
        lead(2,"Filtrage et qualité")
        show_flow()
        if (length(qc_values) && opt$summaries) {
          tab(data("Indicateur"=names(qc_values),"Valeur"=vapply(qc_values,function(x) short(fmt(x)[1],50),"")),
              c(1.18,1),"Contrôles et méthodes",TRUE)
        }
        if (!opt$summaries) pairs(qc_values,TRUE)
        if (length(qc_counts)) {
          groups <- names(qc_counts)
          groups[groups=="Bio"] <- "Échantillons biologiques"
          groups[groups=="QC"] <- "Contrôles qualité"
          summary_tiles("ACP de contrôle après traitement",groups,qc_counts)
        }
        if (length(notes)) hint("Des observations sur les sources figurent à la fin du rapport.")
        hint("Le retrait d’un échantillon et le filtrage d’une feature concernent deux dimensions différentes de la matrice.")
      }
      if (have_ann || have_stats) {
        lead(if (have_qc) 3 else 2, if (have_ann && have_stats) "Annotations et résultats" else
          if (have_ann) "Couverture des annotations" else "Résultats statistiques")
        if (have_ann) show_ann()
        if (have_stats) {
          n <- if (have_ann) 3L else 6L
          minor(paste0("Résultats par hypothèse",if (length(hyp)>n) paste0("   ·   ",n," premières sur ",length(hyp))))
          if (opt$summaries) quick(head(hyp,n)) else hint(short(paste(names(hyp),collapse="   ·   "),165))
        }
      }
    }
    
    
    # Rédaction des chapitres uniquement si l'on a quelque chose à montrer.
    block <- function(title, body, level=2L) {
      i <- length(items)+1L
      if (level==1L) chapter(title) else subhead(title)
      force(body)
      if (length(items)==i) items[[i]] <<- NULL
    }
    labels <- c(LOESS_param="Correction de dérive par LOESS",CentWavePredIsoParam="Détection des pics par centWave",obiwarp_param="Alignement par Obiwarp",
                PeakDensityParam="Regroupement par densité",FillChromPeaksParam="Remplissage des pics manquants",
                adduct_search_params="Adduits et isotopes",MS2_export_Param="Export des spectres MS/MS",
                Preprocessing_method_Param="Import depuis GNPS2 Everything Bagel", RT_window_Param="Fenêtre de rétention",
                blank_filtering_params="Filtrage sur les blancs",Quality_Control_Standards_params="Standards internes",
                Quality_Control_Pre_processing_params="Contrôle des intensités totales",
                Quality_Control_After_norma_params="Intensités après normalisation",
                Missing_values_params="Données manquantes",Imputation_params="Imputation",
                Permissive_CV_params="CV permissif",Strict_CV_params="CV strict",tGAM_param="Correction de dérive par tGAM",
                Normalization_parameters="Normalisation",Scaling_params="Mise à l’échelle",PCA_QC_params="ACP de contrôle",
                InHouse_annotation_Param="Bibliothèque interne",GNPS_EB_annotation_Param="GNPS2 Everything Bagel",
                GNPS_FBMNW_annotation_Param="GNPS2 FBMN",CD_Annotation_parameters="Compound Discoverer",
                Propor_non_norma_var_permissive_CV="Normalité avant le filtre permissif",
                Propor_non_norma_var_strict_CV="Normalité avant le filtre strict")
    names_fr <- c(non_normal_prop="Proportion non normale",n_tested="Features testées",
                  n_not_testable="Features non testables",linear="Ajustement linéaire",spline="Ajustement par spline",
                  uncorrected="Sans correction",label_size="Taille des libellés",polarity="Polarité",
                  n_span_grid="Nombre de valeurs du span",degree="Degré",span_mode="Sélection du span",
                  ppm="Tolérance (ppm)",snthresh="Seuil signal/bruit",peakwidth="Largeur des pics",
                  smooth_curve="Courbe lissée",label_qc="Libellés QC",label_bio="Libellés biologiques",
                  pc_x="Axe horizontal",pc_y="Axe vertical",date="Date",center="Centrage",sigma="Dispersion (sigma)",
                  is_EB="Import Everything Bagel",vip_source="Source des VIP",top_n="Nombre de variables affichées",
                  minFraction="Fraction minimale",minSamples="Effectif minimal",binSize="Largeur de classe",bw="Bande passante",
                  step_size="Pas",min.node.size.rf="Taille minimale des nœuds",log_scale="Échelle logarithmique",
                  show_stats="Statistiques affichées",show_batch_lines="Limites des lots",show_ellipse="Ellipses",
                  show_labels_rf="Libellés",logfc_thresh="Seuil de log10(FC)",pval_thresh="Seuil de p ajustée",
                  workers="Processus",splitrule="Règle de partition",method="Méthode",scale="Échelle",model="Modèle",mode="Mode",CV_threshold="Seuil du CV",
                  use_robust_CV="CV robuste",dead_volume_zone="Borne basse (s)",flushing_zone="Borne haute (s)",
                  n_blanks="Blancs",n_samples="Échantillons biologiques",n_qc="Contrôles qualité",
                  n_features_input="Features en entrée",n_features_kept="Features retenues",n_features_removed="Features retirées",
                  ratio_threshold="Rapport minimal au blanc",General_threshold="Seuil global",QC_threshold="Seuil QC",
                  BIO_threshold="Seuil biologique",Group_BIO_threshold="Seuil par groupe",n_values_forced_to_zero="Valeurs ramenées à zéro",
                  median_rCV_before_per_feature="rCV médian avant correction",median_rCV_after_per_feature="rCV médian après correction",
                  show_ellipses="Ellipses",show_labels="Libellés",score_threshold="Seuil du score",ppm_precursor="Précurseur (ppm)",
                  ppm_fragment="Fragments (ppm)",rt_tolerance_sec="Tolérance de rétention (s)",min_mqscore="Score MQ minimal",
                  max_ppm_error="Erreur maximale (ppm)",min_cosine="Cosinus minimal",mz_tol_ppm="Tolérance sur m/z (ppm)",
                  rt_tol_sec="Tolérance temporelle (s)",n_features="Features",n_isotopes="Isotopes",n_duplicates="Doublons",
                  n_pairs_tested="Paires évaluées",n_compounds="Composés",n_merged_rows="Lignes après regroupement",
                  hclust_method="Agrégation",dist_method="Distance",n_permutations="Permutations",seed="Graine",
                  num.trees="Arbres",min.node.size="Taille minimale des nœuds",treetype="Type de forêt",
                  scaling_method="Mise à l’échelle",VIP_score_threshold="Seuil VIP",train_fraction="Fraction d’apprentissage",
                  n_resamples="Répétitions",n_valid="Répétitions valides",n_workers="Processus",valeur="Valeur exportée",
                  skipped_batches="Lots sans correction",skip_reason="Motif de l’omission",
                  clustering_method_rows="Agrégation des lignes",clustering_method_columns="Agrégation des colonnes",
                  clustering_distance_rows="Distance entre lignes",clustering_distance_columns="Distance entre colonnes")
    # Les vecteurs de mise à l'échelle et les listes d'échantillons ne sont pas publiés.
    compact_params <- function(x) {
      if (!is.list(x) || !length(x)) return(NULL)
      omit <- c("blank_names","blank_samples","qc_samples","bio_samples_used",
                "correlation_sample_names","sampleGroups","adduct_table","step","eb_file","eb_mgf_file",
                "gnps_file","do_annotation","mass_error_formula","column_order","top_annotation")
      vals <- list()
      for (k in setdiff(names(x),omit)) {
        a1 <- x[[k]]
        if (k %in% c("center","scale") && !is.logical(a1)) next
        if (is.list(a1) && !is.data.frame(a1)) {
          if (k %in% c("summary","parameters","normality","feature_fit_counts","instrument_res","annotation_windows"))
            vals <- c(vals,compact_params(a1))
        } else if (is.atomic(a1) && length(a1)<=4L && ok(a1)) {
          nm <- if (k %in% names(names_fr)) names_fr[[k]] else k
          vals[[nm]] <- setting(a1)
        }
      }
      vals
    }
    # Conserver la valeur exacte sélectionnée dans perform_data_scaling().
    setting <- function(x) {
      if (!is.character(x)) return(x)
      methods <- c(autoscaling="Autoscaling",paretoscaling="Pareto Scaling",robustscaling="Robust Scaling")
      key <- tolower(gsub("[ _-]","",x))
      out <- fr(x)
      m <- key %in% names(methods)
      out[m] <- unname(methods[key[m]])
      out
    }
    parameters <- function(z, topic="") {
      if (!length(z)) return(invisible(NULL))
      observed <- c("date","n_features","n_pairs_tested","n_duplicates","n_isotopes","n_compounds","n_merged_rows",
                    "n_samples","n_qc","n_blanks","n_features_input","n_features_kept","n_features_removed",
                    "n_values_forced_to_zero","median_rCV_before_per_feature","median_rCV_after_per_feature",
                    "n_valid","valeur","skipped_batches","skip_reason","non_normal_prop","n_tested","n_not_testable",
                    "spline","linear","uncorrected")
      is_result <- names(z) %in% c(observed,unname(names_fr[observed]))
      head_label <- function(n) if (nzchar(topic)) paste(n,topic,sep="  ·  ") else n
      fields(z[!is_result],head_label("Paramètres"),TRUE)
      fields(z[is_result],head_label("Résultats"))
    }
    method_list <- function(x, show_title = TRUE) {
      if (!opt$details) return(invisible(NULL))
      for (f in names(x)) {
        v <- compact_params(x[[f]])
        if (!length(v)) next
        key <- gsub("-","_",tools::file_path_sans_ext(basename(f)),fixed=TRUE)
        topic <- if (!show_title) "" else if (key %in% names(labels)) labels[[key]] else
          gsub("_"," ",sub("_(params?|parameters|methods)$","",key,ignore.case=TRUE),fixed=TRUE)
        parameters(v,topic)
      }
    }
    # Les titres décrivent le tracé exporté. Les chemins restent réservés aux annexes.
    titles <- c(
      Quality_Control_Pre_processing="Contrôle Qualité basé sur l'intensité totale",
      Quality_Control_Standards="Contrôle qualité des standards internes selon l’ordre d’injection",
      Quality_Control_After_norma="Contrôle qualité basé sur l’intensité totale après normalisation",
      Boxplot_Outlier_Filter="Distribution des intensités totales par échantillon",
      Lollipop_Intensity_per_Sample="Échantillons classés par intensité totale",
      PCA_Sample_Overview="ACP des échantillons après transformation log1p et centrage, sans réduction",
      Imputation_distribution="Distribution des intensités avant et après imputation",
      LOESS_compar_plot_QC="Intensité totale des QC avant et après correction par LOESS",
      tGAM_compar_plot_QC="Intensité totale des QC avant et après correction par tGAM",
      Boxplot="Distribution des intensités totales avant et après normalisation",
      QC_drift="Dérive du signal selon l’ordre d’injection avant et après normalisation",
      rCV="Comparaison des rCV des features avant et après normalisation",
      rCV_hist="Distribution des rCV avant et après normalisation",
      skew_kurto_plot="Asymétrie et aplatissement des distributions après transformation logarithmique",
      PCA_QC="ACP de contrôle après mise à l’échelle")
    figure_title <- function(f,label,page,count) {
      stem <- tools::file_path_sans_ext(basename(f))
      folder <- basename(dirname(f))
      clean_name <- function(x) trimws(gsub("[[:space:]_]+"," ",gsub("[.]pdf","",x,ignore.case=TRUE)))
      suffix <- if (count>1L) paste0("  ·  page ",page," sur ",count) else ""
      if (startsWith(f,"1_Pre-processing/") && grepl("^Standard_.+_Pre_Processing$",stem,ignore.case=TRUE)) {
        name <- clean_name(sub("_Pre_Processing$","",sub("^Standard_","",stem,ignore.case=TRUE),ignore.case=TRUE))
        if (count==3L) suffix <- paste0("  ·  ",c("Détection des pics","Alignement","Regroupement")[page])
        ids <- if (length(figs[[f]]$panels)) figs[[f]]$panels[[page]]$standards
        if (length(ids)) name <- clean_name(ids)
        name <- gsub("(?<=[0-9]) (?=[0-9])",",",name,perl=TRUE)
        name <- paste(gsub(" ","-",name,fixed=TRUE),collapse=" et ")
        return(paste0(if (length(ids)>1L) "Standards internes " else "Standard interne ",name,suffix))
      }
      title <- if (startsWith(f,"2_Processing/") && stem %in% names(titles)) unname(titles[stem]) else {
        custom <- clean_name(sub(" \\(RDS\\)$","",stem))
        if (grepl("_Permutation_",stem,ignore.case=TRUE)) paste("Test de permutation du Q² interne",label,sep=" · ")
        else if (folder=="Volcano_Plot") paste("Volcano plot",label,sep=" · ")
        else if (folder=="HCPC") "Classification hiérarchique des échantillons sur composantes principales"
        else if (grepl("^(PCA|O?PLS-DA|VIP_plot|VIP_heatmap|Heatmap)_",stem)) {
          part <- strsplit(f,"/",fixed=TRUE)[[1L]]
          axis <- if (length(part)>=4L) gsub(part[2],"",stem,fixed=TRUE) else stem
          axis <- clean_name(sub("^(VIP_(plot|heatmap)|[^_]+)_","",axis))
          if (nzchar(axis)) paste(label,axis,sep=" · ") else label
        } else if (custom=="Figure" || !nzchar(custom)) label else custom
      }
      if (folder=="After_Normalization") title <- paste(title,"après normalisation",sep=" · ")
      if (folder=="Before_Missing_Val_Filter") title <- paste(title,"avant filtrage des valeurs manquantes",sep=" · ")
      paste0(clean_name(title),suffix)
    }
    # Le PDF d'origine est importé comme contenu vectoriel, page par page, sans rognage.
    show_files <- function(files, label, comment_text=NULL) {
      # Rapprocher les deux vues paysage avant le classement vertical.
      if (all(c("PCA_Sample_Overview.pdf","Boxplot_Outlier_Filter.pdf","Lollipop_Intensity_per_Sample.pdf") %in% basename(files)))
        files <- files[order(basename(files)=="Lollipop_Intensity_per_Sample.pdf")]
      for (f in files) {
        obj <- figs[[f]]
        if (!length(obj)) next
        for (page in seq_len(obj$pages)) {
          title <- figure_title(f,label,page,obj$pages)
          if (native) {
            add("figure",if (length(obj$panels)) obj$panels[[page]],
                file=if (!length(obj$panels)) obj$file[page],title=title)
            if (opt$comments && ok(comment_text)) hint(comment_text)
            next
          }
          height <- if (startsWith(basename(f),"Lollipop_")) ".87" else if (obj$pages==3L &&
                                                                            startsWith(basename(f),"Standard_")) ".265" else ".423"
          tex("\\par\\noindent\\begin{minipage}{\\linewidth}\\centering",
              "\\includegraphics[page=",page,",width=\\linewidth,height=",height,"\\textheight,keepaspectratio]{",obj$file,"}",
              "\\par\\vspace{3pt}\\raggedright\\figtext{",escape(title),"}")
          if (opt$comments && ok(comment_text)) hint(comment_text)
          tex("\\end{minipage}\\par\\vspace{2mm}")
        }
      }
    }
    all_figs <- names(figs) %or% character()
    pre_j <- methods[related(names(methods),1)]
    order_pre <- match(tools::file_path_sans_ext(basename(names(pre_j) %or% character())), names(labels))
    pre_j <- pre_j[order(order_pre)]
    qc_j <- methods[related(names(methods),2)]
    ann_j <- methods[related(names(methods),3)]
    if (identical(method,"XCMS")) pre_j <- pre_j[!grepl("/Everything_Bagel/",names(pre_j),fixed=TRUE)]
    if (identical(method,"GNPS2 Everything Bagel")) pre_j <- pre_j[grepl("/Everything_Bagel/",names(pre_j),fixed=TRUE)]
    qc_steps <- c("Standards internes et intensités totales","Fenêtre de rétention","Filtrage sur les blancs",
                  "Exclusion d’échantillons","Filtrage des valeurs manquantes","Imputation et validation",
                  "CV permissif sur les contrôles","Correction de la dérive au sein des lots","Normalisation",
                  "CV strict après normalisation","Transformation des intensités","Mise à l’échelle et ACP de contrôle")
    qc_desc <- c("Les standards et les intensités totales servent à suivre le signal au fil des injections.",
                 "La fenêtre temporelle délimite les signaux chromatographiques retenus.",
                 "Le rapport au blanc renseigne sur la contribution du bruit de fond.",
                 "Les exclusions portent sur des échantillons. Un même identifiant est compté une seule fois.",
                 "La sélection porte sur la fréquence de détection des features.",
                 "Les diagnostics enregistrés comparent les distributions avant et après imputation.",
                 "Le premier filtre de variabilité s’applique aux contrôles qualité avant correction.",
                 "Le modèle tGAM utilise les injections de contrôle pour estimer la dérive au sein des lots.",
                 "La normalisation ajuste les intensités pour faciliter la comparaison des échantillons.",
                 "Le second filtre évalue la variabilité résiduelle au sein des contrôles qualité.",
                 "La transformation appliquée par ce pipeline utilise le logarithme en base 10.",
                 "L’ACP de contrôle situe les échantillons biologiques et les contrôles après mise à l’échelle.")
    qc_figs <- related(all_figs,2)
    if (!is.null(method) && method=="GNPS2 Everything Bagel") pre_figs <- character() else pre_figs <- related(all_figs,1)
    qc_csv <- list.files(proc, "\\.csv$",recursive=TRUE)
    step_files <- function(files,j) files[startsWith(files,sprintf("%s/%02d_",dirs[2],j))]
    signal_label <- c(In_house_name="Interne",GNPS_name="GNPS2",Compound_Discoverer_name="Compound Discoverer")
    allkeys <- c("global_univariate","exploratory")
    label_tech <- c(PCA="Analyse en composantes principales", HCPC="Classification hiérarchique",
                    Heatmap="Carte de chaleur", `PLS-DA`="PLS-DA", `OPLS-DA`="OPLS-DA",
                    Random_Forest="Forêt aléatoire",VIP_plots="Importance des variables",
                    VIP_heatmap="Carte de chaleur des VIP")
    # Une valeur manquante est distinguée d'un test sans signal retenu.
    sig_fr <- c(Increase="Hausse",Decrease="Baisse",Non_Significant="Non retenu")
    sign_label <- function(v) {
      v <- as.character(v)
      sel <- v %in% names(sig_fr)
      v[sel] <- sig_fr[v[sel]]
      v
    }
    vtable <- function(v, exploratory) {
      text(if (exploratory) "Analyse exploratoire après présélection VIP. La correction de Benjamini-Hochberg porte sur le sous-ensemble testé. Ces résultats requièrent une validation indépendante."
           else "La correction de Benjamini-Hochberg porte sur l’ensemble des variables testées dans l’analyse globale.")
      if (is.null(v)) return(invisible(NULL))
      test <- gsub("Linear Mixed Model (+ time covariate)","Modèle mixte avec covariable temporelle",v$test,fixed=TRUE)
      test <- gsub("Linear Mixed Model","Modèle linéaire mixte",test,fixed=TRUE)
      pairs(list("Test"=test,"Variables testées"=v$n,"Hausses"=v$up,"Baisses"=v$down))
      if (ok(v$up) && v$up==0 && v$down==0)
        hint("Aucune variable n’est classée en hausse ou en baisse par les seuils enregistrés.")
      vtab <- v$tab
      if ("Significance" %in% names(vtab)) vtab$Significance <- sign_label(vtab$Significance)
      subset_tab(vtab,c(feature="Variable",logFC="log10(FC)",p.value="p brute",padj="p ajustée",Significance="Classe"))
    }
    comparisons <- function(sel) {
      text("Lecture descriptive par hypothèse. Les groupes, matrices et populations peuvent différer. Les valeurs sont reprises sans classement entre études.")
      tab(do.call(rbind,lapply(names(sel),function(h) {
        z <- sel[[h]]
        data("Hypothèse"=h,"Groupes"=one(group_text(z)),"Matrice"=one(mat_label(z$info$matrix_choice)),
             "p PERMANOVA"=format_perm_p(one(z$perm$p_value)),"Erreur OOB"=one(z$oob))
      })),c(1.6,1.4,1.35,1,1),small=TRUE)
      perf <- do.call(rbind,lapply(names(sel),function(h) {
        z <- sel[[h]]
        do.call(rbind,lapply(names(z$models),function(k) {
          m <- z$models[[k]]
          data("Hypothèse"=h,"Modèle"=k,"R²Y"=m$y,"Q²"=m$q,"p permutation"=format_perm_p(m$p),
               "BA moyenne"=one(m$cv$BA_mean),"Premier VIP retenu"=if (m$thresholded) short(one(m$vip$feature),48) else NA)
        }))
      }))
      if (nrow1(perf)) {
        wide <- nrow(perf)>6L || any(nchar(perf$Hypothèse)>45L)
        if (wide) tex("\\begin{landscape}")
        tab(perf,c(1.5,1.1,.8,.8,1.2,1.1,1.8),"Modèles et variables d’intérêt",TRUE)
        hint("BA désigne l’exactitude équilibrée sur les jeux de test. L’ordre des VIP est celui des exports.")
        if (wide) tex("\\end{landscape}")
      }
    }
    
    # L'ordre est construit avant l'émission pour éviter un sommaire ou des chapitres vides.
    detailed <- TRUE
    toc <- length(items)+1L
    if (native) add("toc") else
      tex("\\clearpage\\phantomsection\\pdfbookmark[1]{Sommaire}{sommaire}\\tableofcontents")
    if (has("pre")) block("Prétraitement",{
      if (ok(method)) {
        parameters(list("Méthode"=method),"Prétraitement")
        pairs(list("Features de la matrice initiale"=n_id(initial)))
        text(if (method=="XCMS")
          "Le parcours XCMS comprend la détection des pics, l’alignement, le regroupement et le remplissage des pics manquants. La matrice initiale correspond à l’export utilisé avant les filtres de traitement."
          else "Les intensités proviennent de la table alignée de GNPS2 Everything Bagel.")
        spectra <- if (method=="XCMS") file.path(pre,"MS2_export",c("output_MS2_spectra.mgf","output_MS2_spectra.msp"))
        else file.path(pre,"Everything_Bagel","EB_consensus_mgf.mgf")
        if (any(file.exists(spectra))) {
          files <- spectra[file.exists(spectra) & file.size(spectra)>0]
          if (length(files)) pairs(list("Fichiers de spectres MS/MS"=basename(files)))
          else hint("L’export de spectres MS/MS est vide.")
        }
      }
      method_list(pre_j)
      if (opt$summaries && !identical(method,"GNPS2 Everything Bagel"))
        subset_tab(read_tab(file.path(pre,"GapFillingPeak_summary.csv"),opt$n),
                   c(feature="Feature",n_detected="Pics détectés",n_filled="Pics remplis",
                     ratio_detected_to_filled="Rapport des intensités médianes"),"Remplissage des pics")
      if (length(pre_figs)) {
        subhead("Suivi des standards internes")
        show_files(pre_figs,"Standard interne")
      }
    },1L)
    
    if (has("qc")) block("Traitement et contrôle qualité",{
      if (opt$summaries && nrow(flow)) {
        subhead("Suivi des features")
        tab(data("Étape"=flow$step,"Restantes"=flow$n,"Retirées"=flow$removed,
                 "Conservées"=pct(flow$pct)), c(2.4,1,1,1.2))
        hint("Les retraits sont mesurés entre deux exports disponibles et comparables. Les pourcentages utilisent la matrice initiale. Un tiret indique une valeur indisponible ou sans objet.")
      }
      if (!has("overview")) show_flow()
      # L'intensité totale et les exclusions sont examinées à deux moments distincts.
      for (pass in c(2,3,1,4,5,6,7,8,9,10,-1,-4,11,12)) {
        j <- abs(pass)
        jj <- qc_j[step_files(names(qc_j),j)]
        pp <- step_files(qc_figs,j)
        ff <- qc_csv[startsWith(qc_csv,sprintf("%02d_",j))]
        stage <- qc_steps[j]
        if (j %in% c(1,4)) {
          pick <- function(x) grepl("After_norma|After_Normalization",x) == (pass<0)
          jj <- jj[pick(names(jj))]
          pp <- pp[pick(pp)]
          ff <- ff[pick(ff)]
          if (pass<0) stage <- if (j==1) "Intensités totales après normalisation" else
            "Exclusion d’échantillons après normalisation"
        }
        if (!length(c(jj,pp,ff))) next
        if (j==11 && opt$details) {
          if (native) add("reserve",60) else tex("\\Needspace{70mm}")
        }
        subhead(stage)
        if (j==11 && opt$details) {
          parameters(list("Transformation"="Logarithme en base 10"))
          # Les JSON donnent la proportion de rejets. Comme dans Shiny, afficher le complément.
          groups <- c("BIO","QC")
          files <- paste0("Propor_non_norma_after_data_transfo_",groups,".json")
          keys <- gsub("-","_",basename(names(jj) %or% character()),fixed=TRUE)
          if (any(keys %in% files)) {
            non_rejected <- function(x) {
              if (identical(x,"Not testable")) return("Non testable")
              if (!is.numeric(x) || length(x)!=1L || !is.finite(x) || x<0 || x>1) return("–")
              paste0(formatC(100*(1-x),format="f",digits=2,decimal.mark=",")," %")
            }
            tests <- setNames(jj[match(files,keys)],groups)
            tab(data(Indicateur="Features dont la normalité n’est pas rejetée",
                     BIO=non_rejected(tests$BIO$valeur),QC=non_rejected(tests$QC$valeur)),
                c(3.6,1,1),"Normalité des intensités après transformation logarithmique")
            hint("Pourcentages parmi les features testables de chaque groupe. Shapiro-Wilk, p ajustée (FDR) > 0,05.")
            jj <- jj[!keys %in% files]
          }
        } else text(if (pass == -1) "Le contrôle porte sur les intensités totales après le filtre strict." else qc_desc[j])
        if (j==4) pairs(list("Échantillons exclus à cette étape"=out_count(excluded[pick(names(excluded))])))
        if (j==12) {
          pairs(as.list(qc_counts))
          pairs(list("PERMANOVA de contrôle · F"=qc_perm$f_value,"R²"=qc_perm$r_squared,"p"=format_perm_p(qc_perm$p_value)))
        }
        if (j==12) jj <- jj[order(basename(names(jj))!="Scaling_params.json")]
        method_list(jj,length(jj)>1L)
        if (pass==1 && length(jj) && opt$details && "Quality_Control_Pre_processing_params.json" %in% basename(names(jj)) &&
            !"Quality_Control_After_norma_params.json" %in% basename(names(qc_j)))
          hint("Un seul fichier de paramètres d’intensité est archivé. Il peut correspondre au dernier passage.")
        if (j==6) show_files(pp,stage)
        if (j==6 && opt$summaries)
          subset_tab(read_tab(file.path(proc,"06_Missing_Value_Imputation/Imputation_validation_results.csv"),opt$n),
                     c(Feature="Feature",Log2_Median_before="Médiane initiale (log2)",
                       Log2_Median_after="Médiane finale (log2)",Log2_FC="log2(FC)",IQR_Ratio="Rapport des écarts interquartiles"),
                     "Validation de l’imputation")
        if (j==3) comment("Le filtre sur les blancs a conservé ",blank$n_features_kept,
                          " features sur ",blank$n_features_input,".")
        if (j==8 && !ok(drift$skip_reason)) comment("Le rCV médian enregistré passe de ",drift$median_rCV_before_per_feature,
                                                    " à ",drift$median_rCV_after_per_feature," après correction.")
        if (j!=6) show_files(pp,stage)
      }
    },1L)
    
    if (has("ann")) block("Annotation des features",{
      if (!has("overview") && is.null(hit)) show_ann()
      if (!is.null(hit)) {
        annotation_panel(length(final),length(hit),coverage,n_id(multi),lengths(by_source))
        text("Chaque identifiant natif intervient une fois dans la couverture globale. Une correspondance dans plusieurs bibliothèques ne garantit pas la concordance des noms proposés.")
      }
      method_list(ann_j)
      if (opt$summaries && nrow1(a)) {
        cols <- intersect(names(src),names(a))
        if (length(cols)) {
          rows <- Reduce("|",lapply(a[cols],valid))
          subset_tab(unique(a[rows,c("feature_id",cols),drop=FALSE]),
                     c(feature_id="ID natif",signal_label),"Propositions par source")
        }
      }
      show_files(related(all_figs,3),"Annotation")
      if (!length(by_source) && !length(ann_j) && !length(related(all_figs,3)) && is.null(hit))
        hint("Les exports sélectionnés ne documentent pas de couverture par bibliothèque.")
    },1L)
    
    if (has("stats")) for (h in names(hyp)) block(paste("Hypothèse",h,sep=" · "),{
      z <- hyp[[h]]
      files_h <- related(all_figs,4:5,h)
      family <- function(type) files_h[vapply(strsplit(files_h,"/",fixed=TRUE),
                                              function(v) v[3] %in% type,logical(1))]
      pairs(list("Colonne"=z$info$hypo_name,"Matrice"=mat_label(z$info$matrix_choice),
                 "Groupes dans l’ACP"=group_text(z)))
      if (!ok(z$info$matrix_choice)) hint("La matrice statistique choisie n’est pas consignée dans cet export.")
      block("Analyse en composantes principales",{
        if (opt$details) parameters(compact_params(z$pca_args),"ACP")
        if (length(z$axes)) pairs(c(list("Part de variance expliquée"="par axe"),as.list(z$axes)))
        pairs(list("PERMANOVA · F"=z$perm$f_value,"R² de la PERMANOVA"=z$perm$r_squared,"p"=format_perm_p(z$perm$p_value)))
        show_files(family("PCA"),"Projection de l’ACP")
        comment("La PERMANOVA sur les scores de l’ACP donne R² = ",z$perm$r_squared," et ",format_perm_p(z$perm$p_value,label=TRUE),".")
      })
      block("Classification et carte de chaleur",{
        if (opt$details) {
          parameters(compact_params(z$hc),"Classification")
          if (is.list(z$heat)) parameters(compact_params(z$heat[intersect(names(z$heat),names(names_fr))]),"Carte de chaleur")
        }
        for (k in c("HCPC","Heatmap")) show_files(family(k),label_tech[[k]])
      })
      for (k in c("PLS-DA","OPLS-DA")) block(k,{
        m <- z$models[[k]]
        if (length(m)) {
          pairs(list("R²X"=m$x,"R²Y"=m$y,"Q² interne"=m$q,"p de permutation"=format_perm_p(m$p)))
          if (length(m$cv)) {
            minor("Validation par partitions répétées et stratifiées")
            pairs(list("Exactitude équilibrée moyenne"=m$cv$BA_mean,"Médiane"=m$cv$BA_median,
                       "Écart type"=m$cv$BA_sd,"Partitions valides"=m$cv$n_valid,"Total"=m$cv$n_resamples))
          }
          if (opt$details) parameters(compact_params(m$args[intersect(names(m$args),names(names_fr))]),k)
        }
        show_files(family(k),k)
        if (length(m)) {
          comment("Le modèle ",k," présente un R²Y de ",m$y," et un Q² interne de ",m$q,".")
          if (m$no_vip) hint("Aucune variable retenue au seuil VIP enregistré.")
          subset_tab(m$vip,c(feature="Variable",vip_score="Score VIP",vip_stability_pct="Stabilité (%)"),
                     if (m$thresholded) "Variables retenues selon le seuil VIP" else "Scores VIP disponibles")
        }
      })
      if ("OPLSDA" %in% z$skipped) hint("L’archive indique que l’OPLS-DA n’a pas été réalisée.")
      if (!length(z$models[["OPLS-DA"]]) && length(z$groups)>2)
        hint("L’OPLS-DA et l’analyse univariée du pipeline sont réservées aux hypothèses à deux groupes.")
      block("Forêt aléatoire",{
        if (opt$details) parameters(compact_params(z$rfargs),"Forêt aléatoire")
        pairs(list("Erreur hors sac (OOB)"=z$oob))
        if (length(z$mat) && length(dim(z$mat))==2L && all(dim(z$mat)>0)) {
          cm <- as.matrix(z$mat)
          if (ncol(cm)>6) {
            df <- as.data.frame(as.table(cm),stringsAsFactors=FALSE)
            names(df) <- c("Classe réelle","Classe prédite","Effectif")
          } else df <- data("Classe réelle"=rownames(cm) %or% seq_len(nrow(cm)),cm)
          tab(df,title="Matrice de confusion · colonnes prédites",small=TRUE)
        }
        subset_tab(z$imp,c(feature="Variable",RF_Importance="Importance"),"Importance des variables")
        show_files(family("Random_Forest"),"Forêt aléatoire")
        comment("L’erreur hors sac enregistrée est de ",z$oob,".")
      })
      vul <- family("Volcano_Plot")
      if (length(z$thresholds) || length(z$volc) || length(vul)) {
        subhead("Comparaison univariée")
        vt <- z$thresholds
        parameters(list("Groupe comparé"=vt$comp_group,"Référence"=vt$ref_group,
                        "Seuil de p ajustée"=vt$pval_thresh,"Seuil de |log10(FC)|"=vt$logfc_thresh,
                        "Appariement"=vt$is_paired,"Covariable temporelle"=vt$use_longitudinal))
        for (key in allkeys) {
          these <- vul[grepl(key,basename(vul),fixed=TRUE)]
          if (is.null(z$volc[[key]]) && !length(these)) next
          title <- if (key=="exploratory") "Analyse exploratoire après présélection VIP" else "Analyse globale"
          minor(title)
          show_files(these,title)
          vtable(z$volc[[key]],key=="exploratory")
        }
        uncategorized <- vul[!grepl("global_univariate|exploratory",basename(vul))]
        show_files(uncategorized,"Comparaison univariée · stratégie non indiquée dans le nom")
      } else if ("VOLCANO" %in% z$skipped) hint("L’archive indique que l’analyse univariée n’a pas été réalisée.")
      else if (length(z$groups)==2) hint("Aucun résultat univarié exploitable n’est disponible pour cette hypothèse.")
      for (k in c("VIP_plots","VIP_heatmap"))
        block(label_tech[[k]],show_files(family(k),label_tech[[k]]))
      if (opt$summaries && nrow1(z$cross)) block("Rapprochement des méthodes",{
        v <- z$cross
        if ("Volcano_Significance" %in% names(v)) v$Volcano_Significance <- sign_label(v$Volcano_Significance)
        subset_tab(v,c(feature="Variable",rank_PLSDA="Rang PLS",rank_OPLSDA="Rang OPLS",
                       rank_RF="Rang RF",median_rank="Rang médian",logFC="log10(FC)",Volcano_Significance="Classe globale"))
      })
      show_files(setdiff(files_h,c(family(names(label_tech)),vul)),"Figure complémentaire")
    },1L)
    
    if (has("compare") && opt$summaries && length(hyp)>1)
      block("Synthèse inter-hypothèses",comparisons(hyp),1L)
    if (opt$annex) block("Annexes et traçabilité",{
      if (length(ids_ok)) {
        subhead("Matrices utilisées pour les dénombrements")
        tab(data("Étape"=names(ids_ok),"Fichier source"=basename(stages[names(ids_ok)])),c(1,2))
      }
      if (length(excluded) && opt$counts) {
        ex <- unique(do.call(rbind,excluded))
        if (nrow(ex)==1L) pairs(list("Échantillons exclus"=ex$Sample)) else
          subset_tab(ex,c(Sample="Identifiant"),"Échantillons exclus")
      }
      if (length(hyp)) {
        subhead("Archives statistiques")
        for (h in names(hyp)) {
          minor(basename(spec$rds[[h]]))
          pairs(hyp[[h]]$info$versions)
          if (opt$details) method_list(params_for(related(json_files,4:5,h)))
        }
      }
      if (length(methods)) {
        subhead("Paramètres de préparation")
        if (!opt$details) hint("Le détail des paramètres a été désactivé.")
        tab(data("Fichiers archivés sous Results/Parameters"=names(methods)))
      }
    },1L)
    if (length(notes)) {
      chapter("Observations sur les sources")
      for (msg in notes) text(msg)
      if (length(external)) tab(data("Chemin relatif dans Results/Charts"=external))
    }
    if (length(items)==toc) {
      items[[toc]] <- NULL
      if (!has("overview")) stop("Les sections choisies ne contiennent aucun résultat exploitable.")
    }
    if (native) {
      if (length(external)) message("PDF cités dans le rapport et conservés dans Results/Charts : ", length(external))
      return(render_r(items, opt))
    }
    lines <- vapply(items, function(x) x$value, "")
    writeLines(enc2utf8(c(header,lines,"\\end{document}")),"Rapport.tex",useBytes=TRUE)
  }
  
  # Mise en page A4 avec R seul. Les coordonnées sont exprimées en millimètres.
  render_r <- function(items,opt) {
    device <- if (cairo) grDevices::cairo_pdf else grDevices::pdf
    background <- if (is.null(book)) "Rapport_R.pdf" else "fond.pdf"
    device(background,width=210/25.4,height=297/25.4,pointsize=10,onefile=TRUE)
    id <- grDevices::dev.cur()
    on.exit(grDevices::dev.off(id))
    ink <- "#1A2C42"; blue <- "#205DA9"; accent <- "#2C7BE5"
    pale <- "#F4F6F9"; line <- "#CDDAEA"; muted <- "#50677F"
    mm <- function(x) grid::unit(x,"mm")
    pages <- list()
    page <- 0L
    y <- 0
    add <- function(g) {
      pages[[page]][[length(pages[[page]])+1L]] <<- g
      invisible(NULL)
    }
    label <- function(s,x,top,size=10,col=ink,bold=FALSE,align="left") {
      add(grid::textGrob(paste(s,collapse="\n"),mm(x),mm(297-top),just=c(align,"top"),
                         gp=grid::gpar(fontsize=size,col=col,fontface=if (bold) "bold" else "plain",lineheight=1.1)))
    }
    box <- function(x,top,w,h,fill) {
      if (w>0) add(grid::rectGrob(mm(x),mm(297-top),mm(w),mm(h),just=c("left","top"),
                                  gp=grid::gpar(fill=fill,col=NA)))
    }
    start <- function() {
      page <<- length(pages)+1L
      pages[[page]] <<- list()
      y <<- 26
      if (page>1L) {
        label(substr(clean(opt$study),1L,55L),20,12,8.5,muted)
        label("LC-MS/MS",190,12,8.5,blue,TRUE,"right")
        box(20,18,170,.25,line)
        box(20,279,170,.25,line)
        label("Métabolomique non ciblée",20,283,8.5,muted)
        label(page,190,283,9,blue,TRUE,"right")
      }
    }
    space <- function(h) if (y+h>274 && y>26) start()
    advance <- function(h) y <<- y+h
    para <- function(s,size=10,col=ink,bold=FALSE,gap=3,keep=0) {
      lines <- wrap(s,168,size,bold)
      h <- size*.485*length(lines)
      space(h+keep)
      label(lines,20,y,size,col,bold)
      advance(h+gap)
    }
    title <- function(s) {
      para(s,20,ink,TRUE,2,16)
      box(20,y,28,1.1,accent)
      advance(7)
    }
    draw_table <- function(z) {
      w <- 170*z$widths
      x <- c(20,20+utils::head(cumsum(w),-1))
      mono <- detail && (names(z$value)[1]=="Fichiers archivés sous Results/Parameters" ||
                           identical(names(z$value),c("Étape","Fichier source")))
      pt <- if (mono) 8.0 else if (z$small) 8.5 else if (detail) 9 else 9.5
      row <- function(v,bold=FALSE) Map(function(a,b) wrap(a,b-4,pt,bold),v,w)
      height <- function(cells) {
        n <- max(lengths(cells))
        if (detail) (if (mono) .61 else 2.55)+pt*.46*n else 3.8+pt*.49*n
      }
      paint <- function(cells,bold=FALSE) {
        h <- height(cells)
        if (bold) box(20,y,170,h,if (detail) sky else pale)
        else if (detail && i%%2L==0L) box(20,y,170,h,"#F7F9FC")
        for (j in seq_along(cells)) label(cells[[j]],x[j]+2,
                                          y+if (!detail) 2 else if (mono) .8 else 1.3,pt,if (bold) blue else ink,bold)
        advance(h)
        box(20,y,170,.18,line)
      }
      header <- row(names(z$value),TRUE)
      count <- length(z$value[[1]])
      for (i in seq_len(count)) {
        cells <- row(vapply(z$value,"[","",i))
        keep <- if (detail && i<count && i %in% c(1L,count-1L)) height(row(vapply(z$value,"[","",i+1L))) else 0
        if (i==1L || y+height(cells)+keep>274) {
          space(height(header)+height(cells)+keep)
          paint(header,TRUE)
        }
        paint(cells)
      }
      advance(if (detail) 2.5 else 4)
    }
    teal <- "#08766C"
    mint <- "#E7F5F2"
    sky <- "#EAF1FC"
    # Deux couples libellé/valeur par ligne, ou un seul pour une valeur longue.
    draw_fields <- function(z) {
      v <- z$value
      tone <- if (z$param) blue else teal
      bg <- if (z$param) sky else mint
      header <- function() {
        if (!nzchar(z$heading)) return(invisible(NULL))
        a <- wrap(z$heading,162,9,TRUE)
        h <- 3.2+4.1*length(a)
        box(20,y,170,h,bg)
        box(20,y,1.1,h,tone)
        label(a,23.5,y+1.6,9,tone,TRUE)
        advance(h)
      }
      at <- 1L
      while (at<=length(v)) {
        wide <- nchar(v[at])>23L || at==length(v) || nchar(v[at+1L])>23L
        cols <- if (wide) at else at:(at+1L)
        w <- 170/length(cols)
        split <- if (wide && (length(v)==1L || any(nchar(v)>23L))) 72 else 50
        keys <- lapply(names(v)[cols],wrap,w=split-5,size=8.5)
        val <- lapply(v[cols],wrap,w=w-split-5,size=8.6,bold=TRUE)
        h <- 2.45+4.05*max(lengths(keys),lengths(val))
        hh <- if (nzchar(z$heading)) 3.2+4.1*length(wrap(z$heading,162,9,TRUE)) else 0
        if (at==1L || y+h>274) {
          space(hh+h+if (at==1L && length(cols)<length(v)) 6.5 else 0)
          header()
        }
        for (i in seq_along(cols)) {
          x <- 20+(i-1L)*w
          if (i>1L) box(x,y+.9,.2,h-1.8,line)
          label(keys[[i]],x+2.6,y+1.35,8.5,muted)
          label(val[[i]],x+split,y+1.3,8.6,ink,TRUE)
        }
        advance(h)
        box(20,y,170,.15,line)
        at <- at+length(cols)
      }
      advance(3)
    }
    draw_annotation <- function(z) {
      rate <- z$rate
      v <- z$value
      src <- z$sources
      has_rate <- length(rate)>0 && is.finite(rate)
      space(43+if (length(src)) 20 else 0)
      left <- if (has_rate) 42 else 0
      if (has_rate) {
        box(20,y,left,24,"#143D6B")
        label(paste0(formatC(rate,format="f",digits=1,decimal.mark=",")," %"),23,y+3,17,"white",TRUE)
        label("Taux de couverture",23,y+15,8.2,"#D8E9FC")
      }
      w <- (170-left)/length(v)
      for (i in seq_along(v)) {
        x <- 20+left+(i-1L)*w
        box(x,y,w,24,if (i==2L) mint else pale)
        if (i>1L) box(x,y+3,.22,18,line)
        label(v[[i]],x+2.7,y+3,16,if (i==2L) teal else ink,TRUE)
        label(wrap(names(v)[i],w-4,8.2),x+2.7,y+14,8.2,muted)
      }
      advance(25.3)
      if (has_rate) {
        box(20,y,170,2.4,"#D7E2EE")
        box(20,y,170*rate/100,2.4,teal)
        advance(5.5)
      }
      if (length(src)) {
        w <- 173/length(src)
        for (i in seq_along(src)) {
          x <- 20+(i-1L)*w
          box(x,y,w-3,13.4,sky)
          label(names(src)[i],x+2.4,y+4.8,8.4,ink)
          label(src[i],x+w-5.8,y+3.1,12,blue,TRUE,"right")
        }
        advance(16.5)
      }
      advance(1)
    }
    # Un titre et sa figure sont indivisibles. Les planches consécutives
    # partagent la hauteur disponible sans déformer les axes ni rogner le PDF.
    draw_figures <- function(run) {
      panels <- lapply(run,function(z) {
        p <- z$value
        dims <- if (!is.null(z$file)) dim(read_image(z$file))
        ratio <- if (length(dims)) dims[2]/dims[1] else p$w/p$h
        lines <- wrap(z$title,143,9.5,TRUE)
        list(panel=p,file=z$file,ratio=ratio,lines=lines,head=7.6+4.3*length(lines),
             height=min(170/ratio,231))
      })
      while (length(panels)) {
        max_n <- min(3L,length(panels))
        top <- vapply(panels[seq_len(max_n)],function(z) z$head,0)
        h <- vapply(panels[seq_len(max_n)],function(z) z$height,0)
        target <- (274-y-cumsum(top))/cumsum(h)
        if (target[1L]<.67 && y>26) {
          start()
          next
        }
        n <- max(1L,which(target>=.74))
        scale <- min(1,target[n])
        for (i in seq_len(n)) {
          p <- panels[[i]]
          fig <<- fig+1L
          box(20,y,21,6.3,blue)
          label(paste("Figure",fig),30.5,y+1.4,8.1,"white",TRUE,"centre")
          label(p$lines,44,y+1,9.5,ink,TRUE)
          advance(p$head-3.1)
          ph <- scale*p$height
          pw <- ph*p$ratio
          add(list(panel=p$panel,file=p$file,w=pw,h=ph,x=105-pw/2,top=y))
          advance(ph+3.1)
        }
        panels <- panels[-seq_len(n)]
      }
    }
    read_image <- function(file) {
      if (grepl("[.]png$",file,ignore.case=TRUE)) png::readPNG(file,native=TRUE)
      else jpeg::readJPEG(file,native=TRUE)
    }
    place_panel <- function(panel,logo=FALSE) {
      ratio <- panel$w/panel$h
      w <- if (logo) min(51,17*ratio) else min(170,178*ratio)
      h <- w/ratio
      space(h+18)
      add(list(panel=panel,w=w,h=h,x=if (logo) 20 else 105-w/2,top=y))
      advance(h+2)
    }
    image <- function(file,logo=FALSE) {
      dims <- tryCatch(dim(read_image(file)),error=function(e) NULL)
      if (!length(dims)) {
        message("Image ignorée : ",basename(file))
        return(invisible(NULL))
      }
      ratio <- dims[2]/dims[1]
      w <- if (logo) min(51,17*ratio) else min(170,178*ratio)
      h <- w/ratio
      space(h+18)
      # Les images sont relues à l'impression pour ne pas toutes les conserver en mémoire.
      add(list(file=file,w=w,h=h,x=if (logo) 20 else 105-w/2,top=y))
      advance(h+2)
    }
    start()
    if (!is.null(opt$logo_panel)) place_panel(opt$logo_panel,TRUE)
    if (nzchar(opt$logo)) image(opt$logo,TRUE)
    y <- 49
    para("MÉTABOLOMIQUE NON CIBLÉE    ·    LC-MS/MS",9,blue,TRUE)
    box(20,y,170,.3,line)
    advance(22)
    para(substr(opt$title,1,135),28,ink,TRUE,4)
    box(20,y,30,1.3,accent)
    advance(8)
    para(substr(opt$study,1,130),15,blue,TRUE)
    para("Rapport d’analyse métabolomique LC-MS/MS",12)
    if (nzchar(opt$description)) para(substr(opt$description,1,490),10,muted)
    y <- max(y+5,231)
    box(20,y,170,.3,line)
    advance(6)
    if (nzchar(opt$author)) para(substr(opt$author,1,115),11,ink,TRUE)
    if (nzchar(opt$lab)) para(substr(opt$lab,1,130))
    para(opt$date,9,muted)
    
    kind <- vapply(items,function(z) z$type,"")
    index <- which(kind %in% c("chapter","subhead"))
    if (length(index)>27L) index <- which(kind=="chapter")
    per_page <- if (length(index)<=27L && sum(kind=="chapter")<=6L) 27L else 20L
    menu <- list()
    remember <- function(s,major) {
      if (ii %in% index) menu[[length(menu)+1L]] <<- list(page=page,top=y,name=s,chapter=major,
                                                          num=if (major) as.character(section) else paste(section,sub,sep="."))
    }
    section <- sub <- fig <- 0L
    toc <- integer()
    detail <- FALSE
    skip <- 0L
    for (ii in seq_along(items)) {
      if (ii<=skip) next
      z <- items[[ii]]
      s <- z$value
      switch(z$type,
             overview={
               start()
               para(sprintf("SYNTHÈSE    /    %02d",z$index),9,blue,TRUE)
               title(s)
             },
             toc={
               for (i in seq_len(ceiling(length(index)/per_page))) {
                 start()
                 toc <- c(toc,page)
               }
             },
             chapter={
               detail <- TRUE
               if (section==0L || y>145 && (s!="Observations sur les sources" || y>234)) start() else advance(3)
               section <- section+1L
               sub <- 0L
               remember(s,TRUE)
               title(paste(section,s,sep="   "))
             },
             reserve=space(s),
             subhead={
               sub <- sub+1L
               lines <- wrap(paste0(section,".",sub,"   ",s),168,13,TRUE)
               next_plot <- ii<length(items) && kind[ii+1L]=="figure"
               space((if (next_plot) 109 else 33)+6.5*length(lines))
               advance(2.3)
               remember(s,FALSE)
               para(paste0(section,".",sub,"   ",s),13,blue,TRUE,2,23)
             },
             fields={
               if (z$param && ii<length(items)) {
                 after <- items[[ii+1L]]
                 if (after$type=="fields" && !after$param &&
                     startsWith(after$heading,"Résultats") && length(s)<=6L)
                   space(21+6.5*(ceiling(length(s)/2)+ceiling(length(after$value)/2)))
                 if (after$type=="figure" && !is.null(after$value) && y>188 &&
                     after$value$w/after$value$h<1.3) space(90)
               }
               draw_fields(z)
             },
             annotation=draw_annotation(z),
             figure={
               skip <- ii
               while (skip<length(items) && kind[skip+1L]=="figure") skip <- skip+1L
               draw_figures(items[ii:skip])
             },
             study=para(s,14,ink,TRUE),
             text=para(s),
             hint=para(s,9,muted),
             minor={advance(2); para(s,10.5,blue,TRUE,2,21)},
             pairs=para(s,9.5,ink),
             table=draw_table(z),
             panel={
               tab <- s()
               space(tab$height)
               tab$grob$vp <- grid::viewport(x=mm(20),y=mm(297-y),width=mm(170),height=mm(tab$height),
                                             just=c("left","top"))
               add(tab$grob)
               advance(tab$height+3)
             },
             tiles={
               w <- 173/z$k
               counted <- !is.null(z$counts)
               for (a in seq(1L,length(s),by=z$k)) {
                 ix <- a:min(a+z$k-1L,length(s))
                 pad <- 4
                 if (counted) {
                   widths <- graphics::strwidth(as.character(z$counts[ix]),"inches",cex=1.3,font=2)
                   pad <- 7+25.4*max(widths)
                 }
                 lines <- lapply(s[ix],wrap,w=w-pad-6,size=10,bold=!counted)
                 h <- 6.5+4.5*max(lengths(lines))
                 space(h+3)
                 for (j in seq_along(ix)) {
                   x <- 20+(j-1L)*w
                   box(x,y,w-3,h,if (counted) pale else sky)
                   box(x,y,1,h,accent)
                   if (counted) label(z$counts[ix[j]],x+4,y+h/2-2.5,13,blue,TRUE)
                   label(lines[[j]],x+pad,y+h/2-2.25*length(lines[[j]])+.4,10,ink,!counted)
                 }
                 advance(h+3)
               }
             },
             cards={
               w <- 173/z$k
               for (i in seq_along(s)) {
                 if ((i-1L)%%z$k==0L) space(24)
                 x <- 20+(i-1L)%%z$k*w
                 box(x,y,w-3,21,pale)
                 label(s[i],x+3,y+3,15,blue,TRUE)
                 label(wrap(names(s)[i],w-8,8),x+3,y+12,8,muted)
                 if (i%%z$k==0L || i==length(s)) advance(24)
               }
             },
             plot={
               space(z$height+14)
               add(list(plot=s,vp=grid::viewport(x=mm(105),y=mm(297-y-z$height/2),
                                                 width=mm(170),height=mm(z$height))))
               advance(z$height+1)
             },
             coverage={
               space(8)
               box(20,y,170,1.8,line)
               box(20,y,170*s,1.8,accent)
               advance(5)
             },
             caption={fig <- fig+1L; para(paste("Figure",fig," ",s),8.5,muted)}
      )
    }
    # Sommaire cliquable. Les numéros sont connus après placement des tableaux et figures.
    for (i in seq_along(menu)) {
      j <- (i-1L)%%per_page
      if (j==0L) {
        page <- toc[(i-1L)%/%per_page+1L]
        y <- 26
        title(if (i==1L) "Sommaire" else "Sommaire (suite)")
      }
      entry <- menu[[i]]
      major <- entry$chapter
      ht <- if (major) 11 else 7.5
      if (major) {
        box(20,y,170,ht,sky)
        box(20,y,1,ht,blue)
      } else box(24,y+ht-.18,166,.14,line)
      pos <- y+if (major) 3.0 else 1.5
      label(entry$num,if (major) 23.5 else 26,pos,if (major) 10 else 8.8,blue,TRUE)
      lines <- wrap(entry$name,135,if (major) 10 else 9.1,major)
      label(if (length(lines)>1) paste0(lines[1],"…") else lines[1],39,pos,
            if (major) 10 else 9.1,ink,major)
      label(entry$page,186.5,pos,9,blue,TRUE,"right")
      add(list(dest=entry$page,top=y,depth=ht,anchor=entry$top))
      advance(ht)
    }
    for (sheet in pages) {
      grid::grid.newpage()
      for (g in sheet) {
        if (grid::is.grob(g)) grid::grid.draw(g)
        else if (!is.null(g$panel) || !is.null(g$dest)) next
        else if (!is.null(g$plot)) print(g$plot,newpage=FALSE,vp=g$vp)
        else grid::grid.raster(read_image(g$file),x=mm(g$x),y=mm(297-g$top),
                               width=mm(g$w),height=mm(g$h),just=c("left","top"))
      }
    }
    grDevices::dev.off(id)
    on.exit(NULL)
    if (!is.null(book)) book$finish(background,pages)
    invisible(NULL)
  }
  
  # Assemble les exports locaux de grDevices::pdf et cairo_pdf. Seules les
  # ressources graphiques atteignables sont reprises. Les flux de dessin, les
  # polices et les images sont copiés tels quels, sans conversion en pixels.
  pdf_book <- function(con) {
    offsets <- numeric()
    emit <- function(x) writeBin(if (is.raw(x)) x else charToRaw(x),con)
    tell <- function() seek(con,rw="write")
    emit("%PDF-1.7\n")
    emit(as.raw(c(37,226,227,207,211,10)))
    put <- function(dict, bytes=NULL) {
      id <- length(offsets)+1L
      offsets[id] <<- tell()
      emit(paste0(id," 0 obj\n",dict,"\n"))
      if (!is.null(bytes)) {
        emit("stream\n")
        emit(bytes)
        emit("\nendstream\n")
      }
      emit("endobj\n")
      id
    }
    one <- function(x,pattern) {
      m <- regmatches(x,regexec(pattern,x,perl=TRUE))[[1L]]
      if (length(m)<2L) stop("Structure PDF non reconnue.")
      m[2L]
    }
    integers <- function(x) as.integer(strsplit(trimws(x),"\\s+",perl=TRUE)[[1L]])
    refs <- function(x) gregexpr("(?<![[:alnum:].])[1-9][0-9]*(?=\\s+0\\s+R\\b)",x,perl=TRUE)
    # Les graphiques rejoués par R peuvent contenir plusieurs standards sur
    # la même page. Lire les titres des tracés avant de se fier au nom du PDF.
    standards <- function(bytes,header) tryCatch({
      if (grepl("/FlateDecode",header,fixed=TRUE)) bytes <- memDecompress(bytes,"gzip")
      lines <- strsplit(rawToChar(bytes),"\n",fixed=TRUE)[[1L]]
      lines <- gsub("\\) +[-0-9.]+ +\\(","",lines,useBytes=TRUE)
      pat <- ".*\\(Standard *: *(.+) - (After Peak Picking|After Alignment|Grouping)\\).*"
      take <- grep(pat,lines,value=TRUE,useBytes=TRUE)
      unique(sub(pat,"\\1",take,useBytes=TRUE))
    },error=function(e) NULL)
    import <- function(path,standard=FALSE) {
      buf <- readBin(path,"raw",n=file.size(path))
      stopifnot(length(buf)>32L,rawToChar(buf[1:5])=="%PDF-",
                length(grepRaw("%%EOF",utils::tail(buf,64L),fixed=TRUE))>0L)
      # Les deux périphériques écrivent des objets de génération 0 séparés par LF.
      # Vérifier les longueurs avant de copier un flux binaire.
      ends <- grepRaw("\nendobj\n",buf,fixed=TRUE,all=TRUE)
      first <- grepRaw("\n",buf[1:32],fixed=TRUE,all=TRUE)[2]+1L
      starts <- c(first,utils::head(ends,-1L)+8L)
      stopifnot(length(ends)>0L,all(starts<ends))
      dict <- character()
      data <- list()
      for (k in seq_along(ends)) {
        x <- buf[starts[k]:(ends[k]-1L)]
        eol <- match(as.raw(10),x)
        key <- one(rawToChar(x[seq_len(eol)]),"^([0-9]+) 0 obj[[:space:]]")
        if (key %in% names(dict)) stop("Objet PDF dupliqué.")
        s <- grepRaw("\nstream\n",x,fixed=TRUE)
        if (length(s)) {
          stopifnot(rawToChar(utils::tail(x,9L))=="endstream")
          data[[key]] <- x[(s+8L):(length(x)-9L)]
          x <- x[seq_len(s-1L)]
        }
        dict[key] <- trimws(rawToChar(x[-seq_len(nchar(key)+6L)]))
      }
      for (key in names(data)) {
        s <- one(dict[[key]],"/Length\\s+(\\d+(?:\\s+0\\s+R)?)\\b")
        n <- as.numeric(if (endsWith(s,"R")) dict[[sub("\\s.*","",s)]] else s)
        bytes <- data[[key]]
        stopifnot(is.finite(n),n>=0,
                  length(bytes)==n || (length(bytes)==n+1 && bytes[n+1]==as.raw(10)))
        data[[key]] <- bytes[seq_len(n)]
      }
      # Cairo 1.18 regroupe certains dictionnaires dans des flux compressés.
      for (key in names(dict)[grepl("/Type\\s*/ObjStm\\b",dict)]) {
        header <- dict[[key]]
        stopifnot(grepl("/FlateDecode",header,fixed=TRUE))
        decoded <- memDecompress(data[[key]],type="gzip")
        n <- as.integer(one(header,"/N\\s+(\\d+)"))
        a <- as.integer(one(header,"/First\\s+(\\d+)"))
        stopifnot(a>0L,a<length(decoded))
        index <- integers(rawToChar(decoded[seq_len(a)]))
        stopifnot(length(index)==2*n,n>0)
        ids <- as.character(index[seq(1L,2*n,by=2L)])
        pos <- c(a+index[seq(2L,2*n,by=2L)],length(decoded))
        stopifnot(all(diff(pos)>0L),!any(ids %in% names(dict)))
        for (i in seq_len(n)) dict[ids[i]] <- trimws(rawToChar(decoded[(pos[i]+1L):pos[i+1L]]))
      }
      stopifnot(any(grepl("/Producer\\s*\\((R [0-9]|cairo )",dict,perl=TRUE)))
      tree <- dict[grepl("/Type\\s*/Pages\\b",dict)]
      stopifnot(length(tree)==1L)
      kids <- one(tree,"/Kids\\s*\\[([^]]+)\\]")
      pages <- regmatches(kids,refs(kids))[[1L]]
      stopifnot(length(pages)>0L,length(pages)==as.integer(one(tree,"/Count\\s+(\\d+)")))
      panels <- lapply(pages,function(i) {
        p <- dict[[i]]
        stopifnot(!grepl("/(Rotate|CropBox|UserUnit)\\b",p))
        box <- as.numeric(strsplit(trimws(one(paste(p,tree),"/MediaBox\\s*\\[([^]]+)\\]")),"\\s+")[[1L]])
        stopifnot(length(box)==4L,all(is.finite(box)),all(box[1:2]==0),all(box[3:4]>0))
        stream <- one(p,"/Contents\\s+(\\d+)\\s+0\\s+R")
        res <- one(p,"/Resources\\s+(\\d+)\\s+0\\s+R")
        stopifnot(!is.null(data[[stream]]),startsWith(dict[[stream]],"<<"))
        extra <- if (grepl("/Group\\s*<<",p)) one(p,"(/Group\\s*<<[^<>]+>>)") else ""
        form <- paste0("<< /Type /XObject /Subtype /Form /BBox [0 0 ",
                       box[3]," ",box[4],"] /Resources ",res," 0 R ",extra," ")
        dict[stream] <<- paste0(form,substring(dict[[stream]],3))
        list(id=stream,w=box[3],h=box[4],
             standards=if (standard) standards(data[[stream]],dict[[stream]]))
      })
      # Résoudre les références indirectes avant toute écriture dans le rapport.
      used <- unique(vapply(panels,function(p) p$id,""))
      pending <- used
      while (length(pending)) {
        stopifnot(all(pending %in% names(dict)))
        fields <- dict[pending]
        if (any(grepl("/(JavaScript|JS|OpenAction|Launch|EmbeddedFile|URI|AA)\\b",fields)))
          stop("Objet non graphique.")
        pending <- setdiff(unlist(regmatches(fields,refs(fields)),use.names=FALSE),used)
        used <- c(used,pending)
      }
      map <- stats::setNames(length(offsets)+seq_along(used),used)
      fields <- dict[used]
      at <- refs(fields)
      regmatches(fields,at) <- lapply(regmatches(fields,at),function(v) as.character(map[v]))
      for (k in used) put(fields[[k]],data[[k]])
      lapply(panels,function(p) {p$id <- map[[p$id]]; p})
    }
    finish <- function(path,layout) {
      # Le fond contient le texte, les tableaux et les graphiques de synthèse.
      base_pages <- import(path)
      stopifnot(length(layout)==length(base_pages))
      parent <- length(offsets)+1L
      ids <- parent+2L*seq_along(layout)
      put(sprintf("<< /Type /Pages /Count %d /Kids [ %s ] >>",length(ids),paste(ids,"0 R",collapse=" ")))
      pt <- 72/25.4
      num <- function(x) paste(formatC(x,digits=6,format="f",decimal.mark="."),collapse=" ")
      for (i in seq_along(layout)) {
        bg <- base_pages[[i]]
        forms <- paste("/Fond",bg$id,"0 R")
        draw <- "q /Fond Do Q"
        links <- character()
        for (g in layout[[i]]) {
          if (!is.null(g$panel)) {
            p <- g$panel
            name <- paste0("/Graph",p$id)
            forms <- paste(forms,name,p$id,"0 R")
            scale <- pt*g$w/p$w
            matrix <- num(c(scale,0,0,scale,pt*g$x,bg$h-pt*(g$top+g$h)))
            draw <- paste(draw,"q",matrix,"cm",name,"Do Q")
          } else if (!is.null(g$dest)) {
            rect <- num(c(20*pt,bg$h-pt*(g$top+g$depth),190*pt,bg$h-pt*g$top))
            links <- c(links,sprintf(paste0("<< /Type /Annot /Subtype /Link /Rect [%s] ",
                                            "/Border [0 0 0] /Dest [%d 0 R /XYZ 0 %d null] >>"),rect,ids[g$dest],as.integer(bg$h-max(0,g$anchor-12)*pt)))
          }
        }
        cmd <- put(sprintf("<< /Length %d >>",nchar(draw,type="bytes")),charToRaw(draw))
        ann <- if (length(links)) paste("/Annots [",paste(links,collapse=" "),"]") else ""
        id <- put(sprintf(paste0("<< /Type /Page /Parent %d 0 R /MediaBox [0 0 %s] ",
                                 "/Resources << /XObject << %s >> >> /Contents %d 0 R %s >>"),
                          parent,num(c(bg$w,bg$h)),forms,cmd,ann))
        stopifnot(id==ids[i])
      }
      root <- put(sprintf("<< /Type /Catalog /Pages %d 0 R >>",parent))
      xref <- tell()
      size <- length(offsets)+1L
      emit(sprintf("xref\n0 %d\n0000000000 65535 f \n",size))
      emit(paste0(sprintf("%010.0f 00000 n \n",offsets),collapse=""))
      emit(sprintf("trailer\n<< /Size %d /Root %d 0 R >>\nstartxref\n%.0f\n%%%%EOF\n",size,root,xref))
    }
    list(import=import,finish=finish)
  }
  
  # En mode auto uniquement, utiliser le convertisseur local s’il existe déjà.
  convert_pdf <- function(file) {
    prefix <- tools::file_path_sans_ext(file)
    status <- tryCatch(system2(converter, c("-png","-scale-to","2100",file,prefix),
                               stdout=FALSE, stderr=FALSE), error=function(e) 1L)
    if (status==0L) {
      paths <- list.files(pattern=paste0("^",prefix,"-[0-9]+[.]png$"))
      paths[order(as.integer(sub("^.*-([0-9]+)[.]png$","\\1",paths)))]
    }
  }
  
  compose <- function() {
    version <- suppressWarnings(system2(xe,"--version",stdout=TRUE,stderr=TRUE))
    if (!length(version) || !is.null(attr(version,"status"))) stop("Impossible de lancer XeLaTeX.")
    if (any(grepl("MiKTeX",version,ignore.case=TRUE)))
      safe_flags <<- c("--disable-installer","--disable-write18")
    render_body(spec, native=FALSE)
    # Trois passes pour stabiliser pages, liens et renvois dans le sommaire.
    for (pass in seq_len(3L)) compile("Rapport.tex")
    if (!isTRUE(pages_pdf("Rapport.pdf") >= 2L)) stop("Rendu XeLaTeX incomplet.")
    TRUE
  }
  safe_flags <- "-no-shell-escape"
  complete <- nzchar(xe) && tryCatch(compose(),error=function(e) {
    if (engine=="xelatex") stop(e)
    message("Rendu XeLaTeX indisponible. Repli sur R. ",conditionMessage(e))
    FALSE
  })
  if (!complete) {
    # Dossier temporaire exclusivement. Fermer le flux avant la copie sous Windows.
    con <- file("Rapport_R.pdf","wb")
    book <- pdf_book(con)
    tryCatch(render_body(spec,native=TRUE),finally=close(con))
  }
  pdf_file <- if (complete) "Rapport.pdf" else "Rapport_R.pdf"
  if (!isTRUE(file.size(pdf_file)>0) || !file.copy(pdf_file,output,overwrite=FALSE))
    stop("Le PDF n’a pas pu être enregistré dans Results.")
  message("Rapport créé dans ",output)
  invisible(output)
}
