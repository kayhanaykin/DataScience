clear:
	clear

# ----------------------

0-check: clear
	sudo -u postgres psql -c '\du'
	sudo -u postgres psql -l

0-install: clear
	bash ex00/setup.sh
	$(MAKE) 0-check

0-delete: clear
	-sudo -u postgres dropdb piscineds
	-sudo -u postgres dropuser kaykin
	$(MAKE) 0-check

0-evotest:
	psql -U kaykin -d piscineds -h localhost -W
# 	mysecretpassword

# -----------------------

1-copy:
	bash ex01/copy_files.sh

1-delete:
	rm -rf /media/sf_VM_Shared_Folder/subject /media/sf_VM_Shared_Folder/temp

# -----------------------

3-create: clear
	sudo -u postgres psql -d piscineds -f ex03/table.sql

3-check: clear
	@sudo -u postgres psql -d piscineds -c '\dt'
	@head -n 5 ./subject/customer/data_2022_oct.csv
	@sudo -u postgres psql -d piscineds -c 'SELECT * FROM data_2022_oct ORDER BY event_time LIMIT 4;'
	@sudo -u postgres psql -d piscineds -c '\d data_2022_oct'

3-delete:
	sudo -u postgres psql -d piscineds -c 'DROP TABLE data_2022_oct;'

# -----------------------

4-check: clear
	sudo -u postgres psql -d piscineds -c '\dt'

4-create: clear
	bash ex04/automatic_table.sh

4-delete:
	sudo -u postgres psql -d piscineds -c 'DROP TABLE data_2022_dec;'
	sudo -u postgres psql -d piscineds -c 'DROP TABLE data_2022_nov;'
	sudo -u postgres psql -d piscineds -c 'DROP TABLE data_2022_oct;'
	sudo -u postgres psql -d piscineds -c 'DROP TABLE data_2023_jan;'

# -----------------------

5-check: clear
	sudo -u postgres psql -d piscineds -c '\dt'
	@sudo -u postgres psql -d piscineds -c 'SELECT * FROM items LIMIT 20;'

5-create: clear
	sudo -u postgres psql -d piscineds -f ex05/items_table.sql

5-delete:
	sudo -u postgres psql -d piscineds -c 'items;'

# git clone your-project temp-copy
# cd temp-copy
# git remote set-url origin <new-remote-url>
# # make changes, commit
# git push origin --all
# git push origin --tags