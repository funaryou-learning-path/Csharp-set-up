FROM mcr.microsoft.com/dotnet/sdk:8.0

WORKDIR /workspace/Study

RUN apt-get update && apt-get install -y \
    git \
    vim \
    && rm -rf /var/lib/apt/lists/*

RUN dotnet tool install -g dotnet-script
ENV PATH="${PATH}:/root/.dotnet/tools"

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["tail", "-f", "/dev/null"]