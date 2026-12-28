#!/bin/bash

sudo -u postgres psql -c "CREATE USER kaykin WITH PASSWORD 'mysecretpassword';"
sudo -u postgres createdb -O kaykin piscineds