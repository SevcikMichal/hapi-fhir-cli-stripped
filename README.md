# HAPI FHIR CLI (Stripped Down)

This is a stripped-down version of the [HAPI FHIR](https://github.com/hapifhir/hapi-fhir) repository, containing only the CLI components necessary for database migration operations.

## Purpose

This repository extracts and maintains only the essential CLI functionality from the full HAPI FHIR project, specifically focusing on:

- Database migration commands
- Minimal dependency footprint
- Lightweight Docker container for deployment

## What's Included

- `hapi-fhir-cli-api/` - Core CLI API and commands
- `hapi-fhir-cli-app/` - CLI application packaging
- Docker configuration for containerized execution

## What's Removed

This stripped version excludes:
- HAPI FHIR server components
- Web UI and frontend assets
- Non-essential FHIR validation resources
- Development and testing infrastructure
- Documentation and example projects
- Elasticsearch and other optional integrations

## Building

### Docker Build

```bash
docker build -t hapi-cli .
```

## Usage

### Docker Container

```bash
# Run database migration
docker run --rm hapi-cli migrate-database \
  -d POSTGRES_9_4 \
  -n <USERNAME> \
  -u <URL> \
  -p <PASSWORD>

# Show help
docker run --rm hapi-cli --help
```

## Available Commands

- `migrate-database` - Run database schema migrations
- `clear-migration-lock` - Clear stuck migration locks
- Additional CLI commands as available in the full HAPI FHIR project

## Original Repository

This is derived from the official HAPI FHIR project:
- **Repository**: https://github.com/hapifhir/hapi-fhir
- **Documentation**: https://hapifhir.io/
- **License**: Apache License 2.0

## License

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

## Maintenance

This stripped-down version is maintained independently.