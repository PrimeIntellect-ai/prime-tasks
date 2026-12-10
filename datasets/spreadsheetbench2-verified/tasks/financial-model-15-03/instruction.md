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

In the IS_BS_CF sheet, in the income statement section, calculate total employee cost and % of sales just for the quarterly data, from Q4 2023 onwards, then calculate Other expenses and % of sales (but here calculate the quarterly data from Q1 2024 onwards), subsequently calculate total non operating (income) / expense for all years and quarters, and then EPS after exceptional items for all years and quarters. Additionally, from FY2024-FY2027, but not for the quarters, calculate all parts of Equity & Liabilities as well as Assets in the balance sheet section – make sure that the Check section is balanced after all calculations. Then, in the assumptions section, fill in all sections from Repayment/(Taken) onwards for all years where there is no hardcoded data, but don’t populate any quarters, just the yearly data (note: to calculate depreciation from 2024-2027, take it as an average of the current year and the previous year’s gross block and multiply it by the current year’s average depreciation).

## Input and Output
You are provided with an input spreadsheet file and you need to generate an output spreadsheet file based on the output_path.
**Input File:** /mnt/spreadsheet_data/input.xlsx
**Output Path:** /mnt/spreadsheet_output/15_03_output.xlsx

</instructions>
