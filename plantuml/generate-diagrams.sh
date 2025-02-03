#!/bin/bash

# Create output directory if it doesn't exist
mkdir -p plantuml/img

# Find all .puml files and process them
find plantuml/src -name "*.puml" -type f | while read file; do
    # Get the base name without extension and path
    base_name=$(basename "$file" .puml)
    
    # Generate PNG in the img directory
    plantuml -tpng -o "../img" "$file"
    
    echo "Processed: $file -> plantuml/img/$base_name.png"
done
