sudo apt install docker-cli docker-compose docker.io jq
sudo usermod -aG docker $USER
mkdir -p ~/teleport/config ~/teleport/data

docker run --hostname localhost --rm \  
  --entrypoint=/usr/local/bin/teleport \
  public.ecr.aws/gravitational/teleport-distroless:18.6.1 configure --roles=proxy,auth > ~/teleport/config/teleport>

docker run --hostname localhost --name teleport \
  -v ~/teleport/config:/etc/teleport \  
  -v ~/teleport/data:/var/lib/teleport \
  -p 3025:3025 -p 3080:3080 \
  public.ecr.aws/gravitational/teleport-distroless:18.6.1

sleep 10
curl --insecure https://localhost:3080/webapi/ping | jq
