# syntax=docker/dockerfile:1
FROM mcr.microsoft.com/dotnet/sdk:11.0-resolute

ENV DOTNET_CLI_TELEMETRY_OPTOUT=1 \
    DOTNET_NOLOGO=1 \
    PATH="$PATH:/root/.dotnet/tools"

# HACK: This effectively negates a git security patch that requires file ownership to match.
# Doing this because it does not appear that there is a standard way to address this in our container setup.
# A follow-up will likely be to take in a parameter and set the safe directory when that parameter is passed in.
RUN git config --system --add safe.directory '*'

# Declared late so a version bump only invalidates the layers below
ARG DOCFX_VERSION=2.82.0
RUN dotnet tool install --global docfx --version ${DOCFX_VERSION} \
    && docfx --version

ENTRYPOINT [ "docfx" ]
