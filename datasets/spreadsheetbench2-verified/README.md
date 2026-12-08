# SpreadsheetBench 2 Verified

This is version `1.2.0` of the XLSX Harbor export. It contains all 247 tasks from the public Verified release by Renmin University of China, Ant Group and Aptura AI. The benchmark has 99 Debugging, 67 Financial Model and 81 Template tasks. [Release report](https://spreadsheetbench.github.io/blog/spreadsheetbench-2-verified/)

| Source | Pinned revision or digest |
| --- | --- |
| [Public dataset](https://huggingface.co/datasets/KAKA22/SpreadsheetBench-v2/tree/639f0bb8ddcc547cc35d40b8270458935cc8da64) | `639f0bb8ddcc547cc35d40b8270458935cc8da64` |
| [Verified ZIP](https://huggingface.co/datasets/KAKA22/SpreadsheetBench-v2/resolve/639f0bb8ddcc547cc35d40b8270458935cc8da64/spreadsheetbench-v2-verified.zip) | SHA-256 `217f73179be93137f0c56e33c926e2ac9501398b6db506d2f14c017912d06d1c` |
| [Harbor exporter, evaluator and reference image recipe](https://github.com/RUCKBReasoning/SpreadsheetBench-2/tree/3f71185636520f659f1edf303bd1b4d5451bb46b) | `3f71185636520f659f1edf303bd1b4d5451bb46b` |
| [Prime image recipe](../../scripts/spreadsheetbench2-verified/image/Dockerfile) | `prime/primeintellect/ssb2-verified:3f71185-slim-60e4f38` (Linux amd64, LibreOffice 26.8.1.1) |

The solver and offline verifier share a Python 3.14.8 slim image with the complete upstream LibreOffice build, the upstream spreadsheet tools and the pinned Python packages. To rebuild on Prime, run the following command from the repository root with a fresh tag.

```bash
prime images push "ssb2-verified:${NEW_TAG:?set NEW_TAG to a fresh tag}" --public --context scripts/spreadsheetbench2-verified/image
```

## Run a task

From the root of this checkout, run Harbor with an authenticated Prime account. The edits oracle applies the reference edits to the prepared input workbook.

```bash
harbor run -p datasets/spreadsheetbench2-verified/tasks -i financial-model-01-01 \
  -e prime -a oracle --ae SOLUTION=edits -n 1 -y
```

The solver receives `environment/input.xlsx` at `/mnt/spreadsheet_data/input.xlsx` and saves its answer under `/mnt/spreadsheet_output/`. A separate offline verifier receives the submission, evaluator and grading references. The binary reward requires the complete workbook to pass. The grader also reports `regression_accuracy` and `modification_accuracy`.

## Export details

The pinned upstream `harbor/make_tasks.py` builds the tasks from the three category manifests with `--engine libreoffice`. Each task includes its public source workbooks and its recalculated grading references. The exporter restores Excel data tables and sanitizes the solver input after recalculation. The public release includes the updated Project Education golden workbook used by `financial-model-01-01`, `financial-model-01-03` and `financial-model-01-04`.

The Prime export sets the task version and public image in each `task.toml`. Its `tests/eval/recalc.py` also checks the LibreOffice UNO startup result before opening any workbook. If the service fails to start, the verifier exits with an error and leaves the task unscored.
