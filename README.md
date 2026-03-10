# Quickstart

## Run tests locally

1. Install dependencies:

```bash
npm install
```

2. Run the test suite:

```bash
npm test
```

Notes:
- `npm test` runs the test runner defined in `package.json`.

## Build and run tests with Docker

1. Build the image (from project root):

```bash
docker build -t ai-assignment .
```

2. Run the container (the image should run the test suite by default):

```bash
docker run --rm ai-assignment
```

If you prefer to run the tests inside an ephemeral container without building a named image:

```bash
docker run --rm -v "$PWD":/app -w /app node:20 bash -lc "npm install && npm test"
```

