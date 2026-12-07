<task_context>

## Important
- When completing spreadsheet tasks, strictly avoid altering any cells that already contain values unless explicitly instructed. Modify only the cells that are required for the task.
- You need to complete the instructions and ensure that the original formatting is preserved as much as possible.

## Tools
You are provided with four tools: `bash`, `view_xlsx` and `submit`. You must use these tools to complete the target task.
**Important: You can only call ONE tool at a time per response.**
- `bash`: run shell commands (e.g., file operations, calling Python scripts with `python3`)
- `view_xlsx`: inspect `.xlsx` files (list sheets, view sheet contents, see original formulas and values)
- `submit`: finalize and submit your solution after verification

## Environment
You can complete the corresponding spreadsheet tasks using the following Python environment:
`Pandas`, `openpyxl`, `numpy` and `LibreOffice`
You can use these environments to manipulate the spreadsheet data.

## Recommended Workflow
1. **Inspect**: Use `view_xlsx` to inspect the data. This will allow you to understand the structure and contents of the spreadsheet.
   - You must choose mode `list` or `content` to inspect the data.
   - List all sheets: `view_xlsx /mnt/spreadsheet_data/input.xlsx list`
   - View specific sheet: `view_xlsx /mnt/spreadsheet_data/input.xlsx content "Sheet1"`
   - View row range: `view_xlsx /mnt/spreadsheet_data/input.xlsx content "Sheet1" 1 50`

2. **Plan**: Decide how to manipulate the data using `openpyxl` or `LibreOffice`.

3. **Implement**: Create a python script (e.g., `process_data.py`) that performs the edit.
   - You can use `bash` tool to write Python code directly, e.g., cat > /tmp/script.py << 'EOF' ... EOF), which can then be used to verify syntax correctness.

4. **Execute**: Run the python script using `python3 /tmp/script.py`

5. **Verify**: Check the output file exists, ensure the answer is correct.
   - Do NOT combine verify and submit commands (e.g., `python3 script.py && submit`). Run them separately to ensure verification is complete before submission.
   - Ensure the existing structure, layout, and formatting of the model are preserved throughout the process.

6. **Submit**: When verification is successful, run `submit`.

</task_context>

<instructions>

## Task instructions
You need to process a spreadsheet file based on specific instructions.
**Instruction:** Complete the financial model based on the provided assumptions. Ensure the existing structure, layout, and formatting of the model are preserved throughout the process.

In the Work Sheet sheet, calculate the Occupied Beds for all segments from 4QFY24 onwards (both quarterly and annual), where possible, and then calculate the total Occupied Beds for the same time period in the State 1 section. Then, perform the same task for EBITDA. Subsequently, calculate Total Revenues (inc. Other Income) and Total EBITDA (inc. Other Income) for all time periods. After, in the Consol_annual sheet, for all sections part of Cash Flow Statement (concise), calculate the Net Cash, then calculate capital employed, and non-cash working capital (excl. debt) in the non-concise balance sheet section for all possible years. In the Consol_quarterly sheet, populate the quarterly data for Net Sales by referencing another tab, and then calculate Gross Profit and Gross Margin and then EBIT and Operating Margin. Following this, after referencing another tab for Income Tax Expense (Gain), calculate the tax rate (%) for all quarters. Then in the IS_BS_CF sheet, calculate all Total Equity & Liabilities and Total Assets for each year and for any quarter that has data, and then for every year (not quarter) from 2021 onwards, calculate the Minority Interest in the income statement section. Following this, in the assumptions section of the IS_BS_CF sheet, calculate the working capital cycle for all years. Finally, in the Formats sheet, populate all valuation ratios part of the Cash Flow table.

## Input and Output
You are provided with an input spreadsheet file and you need to generate an output spreadsheet file based on the output_path.
**Input File:** /mnt/spreadsheet_data/input.xlsx
**Output Path:** /mnt/spreadsheet_output/15_01_output.xlsx

</instructions>
