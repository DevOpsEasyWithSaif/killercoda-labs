#!/bin/bash
echo "جاري تجهيز الـ Lab..."
while [ ! -f /tmp/lab3-ready ]; do sleep 1; done
clear
echo "الـ Lab جاهز. ابدأ من الخطوة 1."
