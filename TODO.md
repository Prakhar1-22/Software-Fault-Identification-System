# Intelligent Quality Analytics System - Final Year SQA Project TODO

## Project Title: INTELLIGENT QUALITY ANALYTICS SYSTEM FOR EARLY SOFTWARE FAULT IDENTIFICATION

**Status: 30% Complete**

### Step 1: Analysis Complete ✅
- [x] Analyzed existing FastAPI backend, Streamlit UI, models/datasets (CM1/JM1 NASA).
- [x] Confirmed ML pipeline (RF on metrics -> fault prob).

### Step 2: Fix & Stabilize Current Setup
- [x] Fix model path in main.py to use 'models/defect_model (1).pkl'.
- [x] Create run instructions in README.md.
- [ ] Test run: venv -> pip install -> uvicorn main:app -> streamlit run ui.py.

### Step 3: Upscale to Full SQA Pipeline (Option 4)
- [ ] Add analysis.py: pylint, code metrics extraction.
- [ ] Add pipeline.py: Git clone -> analyze -> predict -> quality gates (score >0.5 fail).
- [ ] Enhance UI: Add dataset viz (risk heatmap, trends), pipeline run form, CI/CD sim dashboard.
- [ ] Switch to integrated Flask app (no separate FastAPI/Streamlit for simplicity).
- [ ] Add static/ for charts (Chart.js).

### Step 4: Polish & Documentation
- [ ] README.md: Setup, SQA explanation, screenshots.
- [ ] Add sample git repo for testing.
- [ ] University report sections: Abstract, Methodology, Results.

### Step 5: Test & Demo
- [ ] Run full pipeline without errors.
- [ ] attempt_completion with run command.

Updated after each step.

