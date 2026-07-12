FROM ubuntu:24.04 AS builder
RUN apt-get update && apt-get install -y g++ build-essential

WORKDIR /app
COPY main.cpp httplib.h ./
# Compile with pthread for Linux threading support
RUN g++ -std=c++17 -O2 main.cpp -o db -lpthread

FROM ubuntu:24.04
WORKDIR /app
COPY --from=builder /app/db /app/db
COPY index.html ./

EXPOSE 8080
CMD ["./db"]
