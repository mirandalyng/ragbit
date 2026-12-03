

1. create map infra in root
in terraform poland? 
2. run terraform 
    ```
    terraform init 
    terraform apply 
    ```
3. go into container app regestry -> access 
4. go to github -> settings -> secrets
5. add REGISTRY_URL , REGISTRY_PASSWORD, REGISTRY_USERNAME 

6. Docker compose file 
add : platform: "linux/amd64"
add: login server / backend/frontend : latest 

