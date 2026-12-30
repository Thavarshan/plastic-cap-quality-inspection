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
- It writes the results to `plastic_cap_quality_inspection.executed.ipynb`.
- It opens the executed notebook in Jupyter Notebook so you can see the results.

The original notebook stays unchanged. You can delete the `.executed.ipynb` file at any time.

Close the terminal window when you finish the demo. If the browser does not open automatically, open the URL shown in the terminal window.

### Windows scripts

| File | Purpose |
|---|---|
| `setup.bat` | Creates or repairs `.venv` and installs the Python packages. |
| `run.bat` | Runs the full demo. If `.venv` or the packages are missing, it calls `setup.bat` first. |

`run.bat` checks for the required packages, including `ipykernel`, before it runs the notebook. If the environment is incomplete or broken, `setup.bat` repairs it.

`setup.bat` requires Python 3.12 or newer and prefers Python 3.15. It checks an existing `.venv` too. If the virtual environment is broken or uses an older Python, it removes `.venv` and creates a new one.

If you copy the project from another computer, you do not need to copy `.venv`. The scripts create a new Windows environment when needed.

If `setup.bat` shows an error, read the message in the terminal window before closing it. Common causes are missing Python or no internet connection for `pip install`.

## Manual setup

Use these commands if you prefer a terminal instead of the `.bat` files.

### Windows

Open **Command Prompt** or **PowerShell** in the project folder:

```bat
py -3.15 -m venv .venv
.venv\Scripts\python -m pip install --upgrade pip
.venv\Scripts\python -m pip install -r requirements.txt
.venv\Scripts\python -m jupyter nbconvert --to notebook --execute plastic_cap_quality_inspection.ipynb --output plastic_cap_quality_inspection.executed.ipynb --ExecutePreprocessor.timeout=120
.venv\Scripts\python -m jupyter notebook plastic_cap_quality_inspection.executed.ipynb
```

If `py -3.15` is not available, use `py -3` or the full path to your Python 3.15 `python.exe`. Python 3.12 or newer is required.

### macOS / Linux

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
jupyter nbconvert --to notebook --execute plastic_cap_quality_inspection.ipynb --output plastic_cap_quality_inspection.executed.ipynb --ExecutePreprocessor.timeout=120
jupyter notebook plastic_cap_quality_inspection.executed.ipynb
```

## Project layout

```plaintext
.
├── plastic_cap_quality_inspection.ipynb   # main notebook (7 steps)
├── requirements.txt                       # Python dependencies
├── setup.bat                              # Windows setup and repair script
├── run.bat                                # Windows setup + demo script
├── README.md
├── LICENSE
├── .gitignore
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

`plastic_cap_quality_inspection.executed.ipynb` is a generated file. The `.gitignore` file excludes it from version control.

## Requirements

- Python **3.12 or newer**
- Tested with Python **3.15.3**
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

1. Import the libraries and set paths and inspection values.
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

| Image | size | colour | shape | damage_found | final_result | note |
|---|---:|---:|---:|---:|---|---|
| cut.jpg | True | True | False | True | FAIL | OK |
| deform1.jpg | True | True | False | True | FAIL | OK |
| hole1.jpg | True | True | True | True | FAIL | OK |
| bigblue.jpg | False | True | False | False | FAIL | OK |
| bigred.jpg | False | False | False | False | FAIL | OK |
| black.jpg | True | False | True | False | FAIL | OK |
| green.jpg | True | False | True | False | FAIL | OK |
| pink.jpg | True | False | True | False | FAIL | OK |
| white.jpg | False | False | False | False | FAIL | OK |

The `note` column shows `OK` for a normal inspection row. It shows `Load error` or `No cap found` when an image cannot be inspected. Such a row is marked `FAIL`.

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
.venv\Scripts\python -m jupyter nbconvert --to notebook --execute plastic_cap_quality_inspection.ipynb --output plastic_cap_quality_inspection.executed.ipynb --ExecutePreprocessor.timeout=120
```

### macOS / Linux

```bash
.venv/bin/python -m jupyter nbconvert --to notebook --execute plastic_cap_quality_inspection.ipynb --output plastic_cap_quality_inspection.executed.ipynb --ExecutePreprocessor.timeout=120
```

This command writes a fresh executed notebook and leaves the tracked notebook unchanged. To update the saved outputs inside the main notebook instead, add `--inplace` and remove the `--output` option.

## Tuning and limitations

The allowed differences are set in **Step 1**:

- `SIZE_TOLERANCE = 0.06`
- `SHAPE_TOLERANCE = 0.12`
- `HUE_TOLERANCE = 20`
- `SATURATION_RATIO = 0.5`
- `DAMAGE_TOLERANCE = 0.03`

The image processing values are also set in **Step 1**:

- `THRESHOLD = 127`
- `BLUR_SIZE = (5, 5)`
- `DARK_SPOT_RATIO = 0.85`
- `INNER_ERODE_SIZE = 31`
- `SPOT_OPEN_SIZE = 15`
- `HOLE_MIN_AREA = 10000`
- `HOLE_MAX_AREA = 35000`
- `HOLE_MIN_ASPECT = 0.5`
- `HOLE_MAX_ASPECT = 2.0`
- `EDGE_MIN_AREA = 100000`

The area values are in pixels. They are tuned to the 3060 x 1530 images in this project. A different camera distance, image size, or image scale changes these values. Test and update them for new images before relying on the results.

Known limitations:

- **White cap:** `white.jpg` has low contrast against the white background. Threshold `127` cannot separate it correctly. The final `FAIL` result is correct, but the individual size, colour, and shape checks for `white.jpg` are not reliable.
- **Camera scale:** size is measured in pixels. All images must use the same camera distance and scale.
- **Lighting:** lighting changes can change HSV colour values.
- **Shape and damage:** simple contour measures can miss small cracks, dents, or holes that do not form a clear dark spot. The hole check tests only the largest dark spot.

## Maintaining the environment

- Run `setup.bat` again after you change `requirements.txt`.
- `setup.bat` rebuilds `.venv` when the virtual environment is broken or uses Python older than 3.12.
- Delete `.venv` if you want to start with a clean environment. Then run `setup.bat` or `run.bat`.
- Do not copy `.venv` between computers with different operating systems. The scripts recreate it automatically.
- The `.gitignore` file excludes `.venv` and `*.executed.ipynb` files from version control.

## License

MIT. See `LICENSE`.
