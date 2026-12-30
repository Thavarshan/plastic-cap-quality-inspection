# Plastic Cap Quality Inspection

A Jupyter notebook that inspects plastic caps with classical image processing in OpenCV. It does not use machine learning or custom functions.

The notebook checks four properties against a reference blue cap:

- **Size:** cap diameter compared with the reference diameter.
- **Colour:** median HSV colour compared with the reference colour.
- **Shape:** circularity compared with the reference circularity.
- **Damage:** missing edges from solidity and internal holes from a compact dark spot.

A cap passes only when size, colour, and shape pass and no damage is found.

## Windows quick start

1. Install **Python 3.15** from <https://www.python.org/downloads/>.
   - Select **Add python.exe to PATH** during installation.
   - Keep the Python launcher (`py`) installed.
2. Double-click **`run.bat`**.

On the first run, `run.bat` does the setup for you:

- It creates a local `.venv` virtual environment.
- It upgrades `pip` and installs `requirements.txt`.
- It executes `plastic_cap_quality_inspection.ipynb` from top to bottom.
- It opens the executed notebook in Jupyter Notebook so you can see the results.

Close the terminal window when you finish the demo. If the browser does not open automatically, open the URL shown in the terminal window.

### Windows scripts

| File | Purpose |
|---|---|
| `setup.bat` | Creates `.venv` and installs the Python packages. Use this to prepare or repair the environment. |
| `run.bat` | Runs the full demo. If `.venv` or the packages are missing, it calls `setup.bat` first. |

`run.bat` checks for the required packages before it runs the notebook. If the environment is incomplete, it repairs itself with `setup.bat`. If you copy the project from another computer, you do not need to copy `.venv`; the scripts create a new Windows environment when needed.

If `setup.bat` shows an error, read the message in the terminal window before closing it. Common causes are missing Python or no internet connection for `pip install`.

## Manual setup

Use these commands if you prefer a terminal instead of the `.bat` files.

### Windows

Open **Command Prompt** or **PowerShell** in the project folder:

```bat
py -3.15 -m venv .venv
.venv\Scripts\python -m pip install --upgrade pip
.venv\Scripts\python -m pip install -r requirements.txt
.venv\Scripts\python -m jupyter nbconvert --to notebook --execute --inplace plastic_cap_quality_inspection.ipynb --ExecutePreprocessor.timeout=120
.venv\Scripts\python -m jupyter notebook plastic_cap_quality_inspection.ipynb
```

If `py -3.15` is not available, use `py -3` or the full path to your Python 3.15 `python.exe`.

### macOS / Linux

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
jupyter nbconvert --to notebook --execute --inplace plastic_cap_quality_inspection.ipynb --ExecutePreprocessor.timeout=120
jupyter notebook plastic_cap_quality_inspection.ipynb
```

## Project layout

```plaintext
.
├── plastic_cap_quality_inspection.ipynb   # main notebook (7 steps)
├── requirements.txt                       # Python dependencies
├── setup.bat                              # Windows setup script
├── run.bat                                # Windows setup + demo script
├── README.md
├── .gitignore
├── DMS4211_MP_2026_2027_updated.pdf
├── Plastic_Cap_Quality_Inspection_Study_Guide.pdf
└── images/
    ├── normal/
    │   └── blue1.jpg                      # reference cap
    ├── size_test/
    │   ├── bigblue.jpg
    │   └── bigred.jpg
    ├── wrong_color/
    │   ├── black.jpg
    │   ├── green.jpg
    │   ├── pink.jpg
    │   └── white.jpg
    └── defective/
        ├── cut.jpg
        ├── deform1.jpg
        └── hole1.jpg
```

## Requirements

- Python **3.15.3** (tested version)
- Packages pinned in `requirements.txt`:
  - `opencv-python`
  - `numpy`
  - `matplotlib`
  - `pandas`
  - `jupyter`, `notebook`, `ipykernel`, `nbconvert`

`requirements.txt` lists direct packages only. Pip installs the correct supporting packages for Windows, macOS, or Linux.

## Demo in Jupyter

1. Start the project:
   - **Windows:** double-click `run.bat`.
   - **Manual:** activate `.venv` and run `jupyter notebook plastic_cap_quality_inspection.ipynb`.
2. If the notebook is already open, select **Kernel -> Restart & Run All** to run all cells again.
3. Check the images and tables as they appear.

The notebook runs in 7 steps:

1. Import the libraries and set paths and tolerances.
2. Load and show the reference image.
3. Prepare the reference image as a binary image.
4. Measure the reference cap.
5. Test one image (`bigblue.jpg`) and show its binary image.
6. Inspect all test images and show the results table.
7. Evaluate the results and show the summary.

## Expected demo output

Reference measurements from Step 4:

```text
Diameter: 960.74 px
Median HSV colour: [115. 165. 128.]
Circularity: 0.8167
```

Results table from Step 6:

| Image | size | colour | shape | damage_found | final_result |
|---|---:|---:|---:|---:|---|
| cut.jpg | True | True | False | True | FAIL |
| deform1.jpg | True | True | False | True | FAIL |
| hole1.jpg | True | True | True | True | FAIL |
| bigblue.jpg | False | True | False | False | FAIL |
| bigred.jpg | False | False | False | False | FAIL |
| black.jpg | True | False | True | False | FAIL |
| green.jpg | True | False | True | False | FAIL |
| pink.jpg | True | False | True | False | FAIL |
| white.jpg | False | False | False | False | FAIL |

Summary from Step 7:

```text
Total images: 9
Passed images: 0
Failed images: 9
Pass rate: 0.00%
```

A 0% pass rate is expected for this dataset. The three test folders contain only caps that should fail: wrong size, wrong colour, or physical damage. The normal blue cap is used as the reference image and is not included in the results table.

## Run from the terminal (optional)

### Windows

```bat
.venv\Scripts\python -m jupyter nbconvert --to notebook --execute --inplace plastic_cap_quality_inspection.ipynb --ExecutePreprocessor.timeout=120
```

### macOS / Linux

```bash
.venv/bin/python -m jupyter nbconvert --to notebook --execute --inplace plastic_cap_quality_inspection.ipynb --ExecutePreprocessor.timeout=120
```

To write a separate executed notebook instead of changing the original:

```bash
python -m jupyter nbconvert --to notebook --execute \
  plastic_cap_quality_inspection.ipynb \
  --output plastic_cap_quality_inspection.executed.ipynb \
  --ExecutePreprocessor.timeout=120
```

On Windows, replace `python` with `.venv\Scripts\python` if the environment is not activated.

## Tuning and limitations

The tolerances are set in **Step 1**:

- `SIZE_TOLERANCE = 0.06`
- `SHAPE_TOLERANCE = 0.12`
- `HUE_TOLERANCE = 20`
- `DAMAGE_TOLERANCE = 0.03`

These values work for the supplied images. Test them on new images before relying on the results.

Known limitations:

- **White cap:** `white.jpg` has low contrast against the white background. Threshold `127` cannot separate it correctly. The final `FAIL` result is correct, but the individual size, colour, and shape checks for `white.jpg` are not reliable.
- **Camera scale:** size is measured in pixels. All images must use the same camera distance and scale.
- **Lighting:** lighting changes can change HSV colour values.
- **Shape and damage:** simple contour measures can miss small cracks, dents, or holes that do not form a clear dark spot.

## Maintaining the environment

- Run `setup.bat` again after you change `requirements.txt`.
- Delete `.venv` if you want to start with a clean environment. Then run `setup.bat` or `run.bat`.
- Do not copy `.venv` between computers with different operating systems. The scripts recreate it automatically.
- The `.gitignore` file excludes `.venv` and generated notebook output files from version control.
