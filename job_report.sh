
#!/bin/bash

input="$1"
output="reports/successful_users.txt"

if [ -z "$input" ] || [ ! -r "$input" ]; then
    echo "Input file required"
    exit 1
fi

mkdir -p reports

while read user job status; do
    if [ "$status" = "OK" ]; then
        echo "$user"
    fi
done < "$input" | sort | uniq > "$output"

chmod 640 "$output"

total=$(wc -l < "$output")
echo "Successful users: $total"
