#!/bin/bash 
 
if [ $# -ne 3 ]; then 
    echo "Usage: $0 <case> <domain> <title>" 
    exit 1 
fi  
 
CASE="$1" 
DOMAIN=$2 
TITLE="$3" 
 
today=$(date +%F) 
formatted_title=$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | tr ' ' '_') 
 
 
if [ -z "$DOMAIN" ]; then 
	echo "Domain cannot be empty" 
	exit 1 
 
fi 
 
if [ ! -d "$CASE/$DOMAIN" ]; then 
	echo "Domain '$DOMAIN' in '$CASE' does not exist" 
	echo "Creating new domain: $CASE/$DOMAIN" 
fi 
 
case "$CASE" in 
    problems) 
	 
	mkdir -p "$CASE/$DOMAIN" 
    TEMPLATE="templates/problems.md" 
	cp "$TEMPLATE" "$CASE/$DOMAIN/${today}.${formatted_title}.md" 
 
	sed -i "s/{{TITLE}}/$TITLE/g" "$CASE/$DOMAIN/${today}.${formatted_title}.md" 
	sed -i "s/{{DATE}}/$today/g" "$CASE/$DOMAIN/${today}.${formatted_title}.md" 
        ;; 
	 
	commands) 
	mkdir -p "$CASE/$DOMAIN" 
    TEMPLATE="templates/commands.md" 
	cp "$TEMPLATE" "$CASE/$DOMAIN/${today}.${formatted_title}.md" 
 
	sed -i "s/{{TITLE}}/$TITLE/g" "$CASE/$DOMAIN/${today}.${formatted_title}.md" 
	sed -i "s/{{DATE}}/$today/g" "$CASE/$DOMAIN/${today}.${formatted_title}.md" 
        ;; 
 
    concepts) 
	mkdir -p "$CASE/$DOMAIN" 
    TEMPLATE="templates/concepts.md" 
	cp "$TEMPLATE" "$CASE/$DOMAIN/${today}.${formatted_title}.md" 
 
	sed -i "s/{{TITLE}}/$TITLE/g" "$CASE/$DOMAIN/${today}.${formatted_title}.md" 
	sed -i "s/{{DATE}}/$today/g" "$CASE/$DOMAIN/${today}.${formatted_title}.md" 
        ;; 
     
 
    *) 
        echo "Invalid case" 
        exit 1 
        ;; 
esac 
 
 
 
 
     
 
 
 
 
 
 
 
