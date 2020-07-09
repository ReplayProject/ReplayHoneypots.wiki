#! /bin/bash

if ! command -v "virtualenv" &> /dev/null
then
    echo "virtualenv is not installed"
    exit
fi

virtualenv env
source  env/bin/activate
pip3 install -r requirements.txt
pre-commit install

echo "Local environment is setup!"
