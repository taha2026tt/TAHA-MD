FROM node:20-bookworm

WORKDIR /app

RUN apt-get update && apt-get install -y 
python3 
make 
gcc-12 
g++-12 
&& rm -rf /var/lib/apt/lists/*

ENV CC=/usr/bin/gcc-12
ENV CXX=/usr/bin/g++-12

COPY package*.json ./

RUN npm install && npm install -g qrcode-terminal pm2

COPY . .

CMD ["npm", "start"]
