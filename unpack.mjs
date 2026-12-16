// Tách các file bundleN.txt thành file mã khi Railway dựng app
import fs from 'node:fs';
for (const b of fs.readdirSync('.').filter(f => /^bundle\d+\.txt$/.test(f)).sort()) {
  const parts = fs.readFileSync(b, 'utf8').split(/^@@@FILE (.+)\n/m);
  for (let i = 1; i < parts.length; i += 2) fs.writeFileSync(parts[i].trim(), parts[i + 1]);
  fs.unlinkSync(b);
}
