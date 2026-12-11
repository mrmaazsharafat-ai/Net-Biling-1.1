// Runs in GitHub Actions after "npx cap add android".
// 1) copies NetBill icons / splash into the generated Android project
// 2) sets versionCode / versionName so every build can update the previous one
import fs from 'node:fs';
import path from 'node:path';

const res = 'android/app/src/main/res';
const src = 'android-res';

function copyDir(from, to) {
  for (const e of fs.readdirSync(from, { withFileTypes: true })) {
    const f = path.join(from, e.name), t = path.join(to, e.name);
    if (e.isDirectory()) { fs.mkdirSync(t, { recursive: true }); copyDir(f, t); }
    else { fs.mkdirSync(path.dirname(t), { recursive: true }); fs.copyFileSync(f, t); }
  }
}
copyDir(src, res);

const build = parseInt(process.env.BUILD_NUMBER || '1', 10) || 1;
const gradle = 'android/app/build.gradle';
let g = fs.readFileSync(gradle, 'utf8');
const before = g;
g = g.replace(/versionCode\s*=?\s*\d+/, `versionCode ${build}`)
     .replace(/versionName\s*=?\s*"[^"]*"/, `versionName "1.${build}"`);
if (g === before && build !== 1) throw new Error('versionCode line not found in build.gradle');
fs.writeFileSync(gradle, g);
console.log(`Icons copied. versionCode=${build}, versionName=1.${build}`);
