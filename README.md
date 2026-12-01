NOTE: All answers for the long response/discussion questions are located in the CS 554 project proof.pdf file



You'll need to have Docker, Docker Desktop, and Docker compose downloaded, as well as Terraform (I used AMD, as it works for most windows systems)

https://developer.hashicorp.com/terraform/install



First you'll need to download the project from the GitHub



Extract and then navigate to the folder using cd

Run the following commands:

terraform init

terraform fmt -recursive

terraform validate

terraform plan



You'll need to build the image separately with this command first

docker build -t compose-api:latest .



make sure to stop the build from Docker Desktop, as it takes up the port 3000 slot



Then, run this command to create and run the app

terraform apply



You'll likely run into an error here, for me, it turned out that upon attempting to run the command, terraform will accidentally run another image on the same port as the one you are trying to use. simply open up docker desktop, find the container using the port 3000, and then stop it by clicking the blue square.



type yes when it asks you to confirm



run this command multiple times to check if its running properly. The counters should increment

curl http://localhost:3000



edit the terraform.tfvars file and do this:

Terraform variable host\_port changed from default 3000 to 3001 to demonstrate change



Then to build the new terraform app, run the following:

terraform plan -out=port-change.tfplan

terraform apply port-change.tfplan



to see the terraform stats, simply run this:

terraform state list



to get input from the altered app, check with this command on the new localhost port

curl http://localhost:3001



To see how terraform updates itself when a switching the api:

Change “service” variable in terraform.tfvars (you can just add a character at the end or something)



rerun the following commands:

terraform plan -out=port-change.tfplan

terraform apply port-change.tfplan

curl http://localhost:3001



You should see that the local counter and redis counter are different now.



To destroy the configuration, just run this command:

terraform destroy -auto-approve







For the extra requirements for 554: use the following commands in place of "terraform plan -out=port-change.tfplan". you wont need to change the variables in this case, nor would you need to use terraform destroy

for creating the terraform with the 3000 port

terraform apply -var-file=dev.tfvars

for creating the terraform with the 3001 port

terraform apply -var-file=test.tfvars

