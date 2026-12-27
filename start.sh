#!/bin/bash
# Python API ব্যাকগ্রাউন্ডে চালু (পোর্ট 5000)
python3 /app/app.py &
# Apache ফোরগ্রাউন্ডে
apache2-foreground
