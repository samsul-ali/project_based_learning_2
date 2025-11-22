#!/bin/bash

find ~/project_1 -name "*.pdf" -mtime -7 -printf "%TY-%Tm-%Td %TH:%TM | %s bytes | %p\n" \
> ~/project_1/file_daftar_pdf_detail.txt

cat ~/project_1/file_daftar_pdf_detail.txt

