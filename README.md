# Intelligent Quality Analytics System for Early Software Fault Identification

## University Final Year Project - Software Quality Assurance

### Objective
Early fault prediction using ML on static code metrics (NASA CM1/JM1 datasets). Simulates CI/CD pipeline with quality gates.

### Features
- ML fault prediction (Random Forest, ROC-AUC ~0.9).
- UI dashboard for metrics input & results.
- Full pipeline: Code analysis -> prediction -> pass/fail.

### Quick Start (Windows)
1. Create venv: `python -m venv venv`
2. Activate: `venv\\Scripts\\activate`
3. Install: `pip install -r requirements.txt`
4. In Terminal 1, start the backend: `uvicorn main:app --reload --port 8000`
5. In Terminal 2, start the UI: `streamlit run ui.py`
6. Open the Streamlit app at `http://localhost:8501`

> Important: the Streamlit UI calls the FastAPI backend at `http://127.0.0.1:8000/predict`. If the backend is not running first, the UI will show a connection error.

### UI Input Parameters
- `Line Count (loc)`: Total executable source code lines in the module.
- `Cyclomatic Complexity (v(g))`: Number of independent paths through the code.
- `Essential Complexity (ev(g))`: Complexity after structured constructs are reduced.
- `Design Complexity (iv(g))`: Design-level complexity metric.
- `Halstead Length (n)`: Total number of operators and operands.
- `Halstead Volume (v)`: Size of the implementation in bits.

Use realistic positive values for each metric and click `Analyze Module` to see the risk score and status.

### SQA Concepts Demonstrated
- Defect prediction (predictive QA).
- Metrics: Cyclomatic, Halstead.
- Quality gates.

### Datasets
- cm1.csv: 498 modules.
- jm1.csv: Additional.

Built with FastAPI, Streamlit, scikit-learn.

