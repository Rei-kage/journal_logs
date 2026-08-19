#!/bin/bash 
 
if [ $# -ne 3 ]; then 
    echo "Usage: $0 <case> <domain> <title>" 
    exit 1 
fi  
 
CASE="$1" 
DOMAIN="$2" 
TITLE="$3" 
 
today=$(date +%F) 
formatted_title=$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | tr ' ' '_') 
formatted_domain=$(echo "$DOMAIN" | tr '[:upper:]' '[:lower:]' | tr ' ' '_') 

OUTPUT="$CASE/$formatted_domain/${today}.${formatted_title}.md"
 
 
if [ -z "$DOMAIN" ]; then 
	echo "<domain> cannot be empty" 
	exit 1 
 
fi 
 

 
case "$CASE" in 
    problems) 
    TEMPLATE="templates/problems.md"
        ;; 
	 
	commands) 
    TEMPLATE="templates/commands.md" 
        ;; 
 
    concepts) 
    TEMPLATE="templates/concepts.md" 
        ;; 
    
    *) 
        echo "Invalid case" 
		echo "Cases for <case> : "
		echo "problems"
		echo "concepts"
		echo "commands"
        exit 1 
        ;; 
esac 
 
 
if [ ! -d "$CASE/$formatted_domain" ]; then 
	echo "domain '$formatted_domain' in '$CASE' does not exist" 
	echo "Creating new domain: $CASE/$formatted_domain" 
fi 

mkdir -p "$CASE/$formatted_domain" 

cp "$TEMPLATE" "$OUTPUT" 
 
sed -i "s/{{TITLE}}/$TITLE/g" "$OUTPUT" 
sed -i "s/{{DATE}}/$today/g" "$OUTPUT" 


echo "Created Journal entry: $OUTPUT"
 
 
 
 
 
 
 
