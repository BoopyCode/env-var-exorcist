#!/bin/bash
# Env Var Exorcist - Casting out evil spirits from your environment
# When your vars are possessed by demons of inconsistency

# Configuration - The holy water
EXPECTED_VARS=("DATABASE_URL" "API_KEY" "LOG_LEVEL" "ENVIRONMENT")
ENV_FILES=(".env.local" ".env.staging" ".env.production")

# The Ritual Begins
function perform_exorcism() {
    echo "🔮 ENV VAR EXORCIST INITIATED 🔮"
    echo "Summoning variables from the abyss..."
    echo "========================================"
    
    # Check each expected variable
    for var in "${EXPECTED_VARS[@]}"; do
        echo "\nChecking: $var"
        echo "----------------"
        
        # Check current shell (the possessed host)
        if [[ -n "${!var}" ]]; then
            echo "Shell:   ✅ Present (value hidden for security)"
        else
            echo "Shell:   ❌ MISSING - Ghost variable!"
        fi
        
        # Check environment files (the ancient scrolls)
        found_in_files=0
        for env_file in "${ENV_FILES[@]}"; do
            if [[ -f "$env_file" ]]; then
                value=$(grep -E "^${var}=" "$env_file" | cut -d'=' -f2-)
                if [[ -n "$value" ]]; then
                    echo "$env_file: ✅ Present"
                    found_in_files=1
                fi
            fi
        done
        
        if [[ $found_in_files -eq 0 ]]; then
            echo "Env files: ❌ Nowhere to be found"
        fi
    done
    
    echo "\n========================================"
    echo "Exorcism complete! Variables have been..."
    echo "1. Found and blessed ✅"
    echo "2. Banished to the void ❌"
    echo "\nIf problems persist, try: source holy_water.sh"
}

# Check for conflicting variables (demonic duplicates)
function check_conflicts() {
    echo "\n🔍 Scanning for demonic duplicates..."
    conflicts=0
    
    for env_file in "${ENV_FILES[@]}"; do
        if [[ -f "$env_file" ]]; then
            echo "\nChecking $env_file:"
            # Find duplicate variable names (case insensitive)
            duplicates=$(awk -F'=' '{print $1}' "$env_file" | sort | uniq -id)
            if [[ -n "$duplicates" ]]; then
                echo "⚠️  CONFLICT: $duplicates"
                conflicts=1
            else
                echo "✅ No conflicts found"
            fi
        fi
    done
    
    if [[ $conflicts -eq 1 ]]; then
        echo "\n💀 Demonic duplicates detected! Perform exorcism!"
    fi
}

# Main ritual
case "${1}" in
    "conflicts")
        check_conflicts
        ;;
    *)
        perform_exorcism
        ;;
esac
