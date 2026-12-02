FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY . .
RUN dotnet publish ButterCMS.Starter/ButterCMS.Starter.csproj -c Release -o /out

FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /out .
ENV PORT=80
CMD ASPNETCORE_URLS=http://0.0.0.0:$PORT exec dotnet ButterCMS.Starter.dll
