#!/bin/bash
set -eu -o pipefail

# -----------------------------------------------
# Configuration
# -----------------------------------------------
DOWNLOAD_URL=https://arch-center.azureedge.net/icons/Azure_Public_Service_Icons_V24.zip
GENERATE_SIZE=(64 256 512)
ZIP_FILE_NAME=azure-icons.zip
TMP_DIR=./tmp
LIST_FILE=${TMP_DIR}/icon-files.csv
ICON_DIR=./icons

# -----------------------------------------------
# Functions
# -----------------------------------------------
check_dependencies() {
    local deps=(curl unzip inkscape)
    for cmd in "${deps[@]}"; do
        if ! command -v "${cmd}" &>/dev/null; then
            echo "Error: '${cmd}' is not installed." >&2
            exit 1
        fi
    done
}

download_icons() {
    echo "### Downloading icon archive"
    curl -fSL -o "${TMP_DIR}/${ZIP_FILE_NAME}" "${DOWNLOAD_URL}"
    echo "### Extracting archive"
    unzip -q "${TMP_DIR}/${ZIP_FILE_NAME}" -d "${TMP_DIR}"
}

generate_icon_list() {
    echo "### Generating icon list"
    rm -f "${LIST_FILE}"
    find "${TMP_DIR}" -name "*.svg" | while read -r svg_path; do
        category=$(dirname "${svg_path}" | sed -r "s/.+Icons\///g" | sed "s/ + /+/" | sed "s/ /_/g")
        icon_name=$(basename "${svg_path}" | cut -d- -f4-100 | cut -d. -f1 | sed "s/-/_/g" | sed "s/ //g")
        echo "${category},${icon_name},${svg_path}"
    done >> "${LIST_FILE}"
}

convert_icons() {
    for size in "${GENERATE_SIZE[@]}"; do
        echo "### Generating ${size}px icons"
        while IFS=, read -r category icon_name svg_path; do
            local out_dir="${ICON_DIR}/${size}px/${category}"
            local out_file="${out_dir}/${icon_name}.png"
            echo "  -> ${out_file}"
            mkdir -p "${out_dir}"
            inkscape -w "${size}" "${svg_path}" --export-filename "${out_file}"
        done < "${LIST_FILE}"
    done
}

# -----------------------------------------------
# Main
# -----------------------------------------------
check_dependencies

rm -rf "${TMP_DIR}"
mkdir -p "${TMP_DIR}"

download_icons
generate_icon_list
convert_icons

echo "### Done"
