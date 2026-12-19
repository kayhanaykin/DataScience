#!/bin/bash

sudo -u postgres psql -c "CREATE USER kaykin WITH PASSWORD 'mysecretpassword';"
PGPASSWORD=mysecretpassword psql -U kaykin -d piscineds -h localhost -c "CREATE TABLE ..."