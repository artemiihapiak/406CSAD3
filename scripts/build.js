const fs = require('node:fs');
const path = require('node:path');

const buildDirectory = path.join(__dirname, '..', 'build');
const outputFile = path.join(buildDirectory, 'hello.js');
const output = "#!/usr/bin/env node\nconsole.log('Hello World');\n";

fs.mkdirSync(buildDirectory, { recursive: true });
fs.writeFileSync(outputFile, output);

if (process.platform !== 'win32') {
  fs.chmodSync(outputFile, 0o755);
}
