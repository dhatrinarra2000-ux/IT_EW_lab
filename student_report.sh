
#!/bin/bash 
# Student Academic Report 
display_heading() 
{ 
echo "================================" 
echo "         
STUDENT REPORT" 
echo "================================" 
} 
read -p "Enter Student Name: " name 
read -p "Enter Roll Number: " rollno 
echo "Enter marks for three subjects" 
read -p "Subject 1: " m1 
read -p "Subject 2: " m2 
read -p "Subject 3: " m3 
# Validate that each mark is an integer from 0 to 100 
for mark in "$m1""$m2""$m3"
do 
if ! [[ "$mark" =~ ^[0-9]+$ ]] || [ "$mark" -gt 100 ]; then
echo "Error: Enter whole-number marks from 0 to 100." 
exit 1 
fi
done
total = $((m1+m2+m3))
average=$((total / 3)) 
if [ "$m1"-ge40]&&["$m2" -ge 40 ] && [ "$m3" -ge 40 ]; then 
result="PASS" 
if [ "$average" -ge 90 ]; then 
grade="A" 
elif [ "$average" -ge 75 ]; then 
grade="B" 
elif [ "$average" -ge 60 ]; then 
grade="C" 
else 
grade="D" 
fi 
else 
result="FAIL" 
grade="F" 
fi 
display_heading
echo "Student Name : $name" 
echo "Roll Number  : $rollno" 
echo "Total Marks  : $total / 300" 
echo "Average      : $average" 
echo "Result       : $result" 
echo "Grade        : $grade" 
{ 
   echo "STUDENT ACADEMIC REPORT" 
   echo "-----------------------" 
   echo "Name: $name" 
   echo "Roll Number: $rollno" 
   echo "Total Marks: $total / 300" 
   echo "Average: $average" 
   echo "Result: $result" 
   echo "Grade: $grade" 
   echo "Generated: $(date)" 
} 
>report.txt
echo "Report Saved Successfully in report.txt"

