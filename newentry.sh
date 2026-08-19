#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Usage: $0 <case> <title>"
    exit 1
fi 

CASE="$1"
TITLE="$2"

today=$(date +%F)
formatted_title=$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | tr ' ' '_')



case "$CASE" in
    problems)
	mkdir -p "$CASE/$today"
    TEMPLATE="templates/problem.md"
	cp "$TEMPLATE" "$CASE/${today}/${formatted_title}.md"

	sed -i "s/{{TITLE}}/$formatted_title/g" "$CASE/${today}/${formatted_title}.md"
	sed -i "s/{{DATE}}/$today/g" "$CASE/${today}/${formatted_title}.md"
        ;;
	
	commands)
	mkdir -p "$CASE/$today"
	TEMPLATE="templates/commands.md"
	cp "$TEMPLATE" "$CASE/${today}/${formatted_title}.md"

	sed -i "s/{{TITLE}}/$formatted_title/g" "$CASE/${today}/${formatted_title}.md"
	sed -i "s/{{DATE}}/$today/g" "$CASE/${today}/${formatted_title}.md"
        ;;

    concepts)
	mkdir -p "$CASE/$today"
	mkdir -p "$CASE"
	TEMPLATE="templates/concept.md"
	cp "$TEMPLATE" "$CASE/${today}/${formatted_title}.md"

	sed -i "s/{{TITLE}}/$formatted_title/g" "$CASE/${today}/${formatted_title}.md"
	sed -i "s/{{DATE}}/$today/g" "$CASE/${today}/${formatted_title}.md"
        ;;
    

    *)
        echo "Invalid case"
        exit 1
        ;;
esac




    







