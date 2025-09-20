Run the DB container using the following command:
    docker-compose up -d --build

DB docs:

psql -U admin -d database -- connect to the database
\dt -- List all the tables
\d users -- List all the data in the user table
\d questions -- List all the data in the questions table
