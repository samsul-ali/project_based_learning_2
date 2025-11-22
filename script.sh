#!/bin/bash

mkdir -p ~/project_1/folder_FST
touch  ~/project_1/folder_FST/engineering{1..5}.pdf ~/project_1/folder_FST/HR{1..5}.pdf ~/project_1/folder_FST/marketing{1..5}.pdf
echo "ini isi folder_FST" 
ls ~/project_1/folder_FST|sort

mkdir -p ~/project_1/engineering/documents ~/project_1/engineering/arcive
mkdir -p ~/project_1/HR/documents ~/project_1/HR/arcive
mkdir -p ~/project_1/marketing/documents ~/project_1/marketing/arcive
echo "ini isi project"
ls ~/project_1 | sort
echo "ini isi engineering"
ls ~/project_1/engineering  | sort
echo "ini isi HR"
ls ~/project_1/HR | sort
echo "ini isi marketing"
ls ~/project_1/marketing | sort

mv ~/project_1/folder_FST/engineering{1..5}.pdf ~/project_1/engineering/documents
cp ~/project_1/engineering/documents/engineering{1..5}.pdf ~/project_1/engineering/arcive
echo "ini isi engineering doc"
ls ~/project_1/engineering/documents|sort
echo "ini isi engineering arc" 
ls ~/project_1/engineering/arcive | sort

mv ~/project_1/folder_FST/HR{1..5}.pdf ~/project_1/HR/documents
cp ~/project_1/HR/documents/HR{1..5}.pdf ~/project_1/HR/arcive  
echo "ini isi HR doc"
ls ~/project_1/HR/documents | sort
echo "ini isi HR arc"
ls ~/project_1/HR/arcive | sort

mv ~/project_1/folder_FST/marketing{1..5}.pdf ~/project_1/marketing/documents
cp ~/project_1/marketing/documents/marketing{1..5}.pdf ~/project_1/marketing/arcive  
echo "ini isi marketing doc"
ls ~/project_1/marketing/documents |sort
echo "ini isi marketing arc" 
ls ~/project_1/marketing/arcive | sort

sudo groupadd engineering
sudo groupadd HR
sudo groupadd marketing

sudo chown -R $USER:engineering ~/project_1/engineering
sudo chown -R $USER:HR ~/project_1/HR
sudo chown -R $USER:marketing ~/project_1/marketing

sudo chmod -R 750 ~/project_1/engineering
sudo chmod -R 750 ~/project_1/HR
sudo chmod -R 750 ~/project_1/marketing
