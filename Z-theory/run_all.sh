#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v form >/dev/null 2>&1; then
    echo "Error: FORM was not found in your PATH. Please install FORM and ensure it is accessible." >&2
    exit 1
fi

BGAP_DIR="$SCRIPT_DIR/BGap"

if [ ! -d "$BGAP_DIR" ]; then
    echo "Error: BGap directory not found at $BGAP_DIR. Please ensure it exists." >&2
    exit 1
fi

run_form_script() {
    local work_dir="$1"
    local frm_file="$2"
    local out_file="$3"
    local target_path="$work_dir/$out_file"
    local tmp_out

    mkdir -p "$work_dir/$(dirname -- "$out_file")"
    tmp_out="$(mktemp)"

    echo "Running: $work_dir/$frm_file -> $work_dir/$out_file"

    if ! (
        cd "$work_dir"
        form -I "$BGAP_DIR" -q "$frm_file"
    ) >"$tmp_out" 2>&1 || grep -qE 'Program terminating|Error:|Warning:|^\s*\*\*\*' "$tmp_out"; then
        echo "Error: FORM script failed while running $work_dir/$frm_file" >&2
        cat "$tmp_out" >&2
        rm -f "$tmp_out"
        return 1
    fi
    
    mv "$tmp_out" "$target_path"
}

# Run FORM scripts for Non-Abelian case

run_form_script "$SCRIPT_DIR/Non-Abelian" "3pt/3pt.frm" "outputs/3pt.txt"
run_form_script "$SCRIPT_DIR/Non-Abelian" "4pt/4pt.frm" "outputs/4pt.txt"
run_form_script "$SCRIPT_DIR/Non-Abelian" "5pt/5pt.frm" "outputs/5pt.txt"
run_form_script "$SCRIPT_DIR/Non-Abelian" "6pt/6pt.frm" "outputs/6pt.txt"

# Run FORM scripts for Abelian case

run_form_script "$SCRIPT_DIR/Abelian" "3pt/3pt.frm" "outputs/3pt.txt"
run_form_script "$SCRIPT_DIR/Abelian" "4pt/4pt.frm" "outputs/4pt.txt"
run_form_script "$SCRIPT_DIR/Abelian" "5pt/5pt.frm" "outputs/5pt.txt"
run_form_script "$SCRIPT_DIR/Abelian" "6pt/6pt.frm" "outputs/6pt.txt"

echo "All FORM scripts executed successfully. Outputs are in the '*/outputs' directories."