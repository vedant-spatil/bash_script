#! /bin/bash

variable="Some string"

function variableOps ()
{
        echo "${variable/Some/A}"

        echo "${variable: -5}"

        echo "${#variable}"
}

array=(one two three four five six)

function arrayOps ()
{
        echo "${array[0]}"

        echo "${array[@]}"

        echo "${#array[@]}"

        echo "${array[@]:2:3}"
}

function for_an_array ()
{
for item in "${array[@]}"; do
        echo "$item"
done
}

function useful ()
{
echo "Last program's return value: $?"
echo "Script's PID: $$"
echo "Number of arguments passed to script: $#"
echo "All arguments passed to script: $@"
echo "Script's arguments separated into different variables: $1 $2..."
}

function brace_yourself ()
{
        echo {1..10}
}

function email_check ()
{
        email=me@example.com
        if [[ "$email" =~ [a-z]+@[a-z]{2,}\.(com|net|org) ]]
        then
                echo "Valid email!"
        fi
}

function conditional(){
        echo "Always executed" || echo "Only executed if first command fails"
        echo "Always executed" && echo "Only executed if first command does NOT fail"

}

function billi(){
        Contents=$(cat for_a_reason.sh)
        echo -e "START OF FILE\n$Contents\nEND OF FILE"
}

function case_stat(){
        case "$Variable" in
            0) echo "There is a zero.";;
            1) echo "There is a one.";;
            *) echo "It is not null.";;
        esac

        for Variable in {1..3}
        do
            echo "$Variable"
        done
}

function default(){
        echo "Hello $(whoami)"
        #echo "Hello $(sudo whoami)"
}


#variableOps
#arrayOps
#for_an_array
#useful 1 2 3 4 5 6
#brace_yourself
#email_check
#conditional
#billi
#case_stat
default
