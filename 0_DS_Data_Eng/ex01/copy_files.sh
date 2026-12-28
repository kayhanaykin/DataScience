SBJ="/media/sf_VM_Shared_Folder/subject"
TMP="/media/sf_VM_Shared_Folder/temp"

unzip /media/sf_VM_Shared_Folder/subject.zip -d /media/sf_VM_Shared_Folder
mkdir "$TMP"
mv "$SBJ"/customer/data_2022_dec.csv "$TMP"
mv "$SBJ"/customer/data_2022_nov.csv "$TMP" 
mv "$SBJ"/customer/data_2022_oct.csv "$TMP"
mv "$SBJ"/customer/data_2023_jan.csv "$TMP"
mv "$SBJ"/item/item.csv "$TMP"
rm -rf "$SBJ"