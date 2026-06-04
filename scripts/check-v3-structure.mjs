#!/usr/bin/env node
import { existsSync, readFileSync, statSync } from 'node:fs';

const errors = [];
const read = (path) => readFileSync(path, 'utf8');
const mustExist = (path) => {
  if (!existsSync(path)) errors.push(`缺少文件：${path}`);
};
const mustNotExist = (path) => {
  if (existsSync(path)) errors.push(`旧文件仍存在：${path}`);
};
const mustInclude = (path, text) => {
  if (!existsSync(path)) return;
  const content = read(path);
  if (!content.includes(text)) errors.push(`${path} 缺少内容：${text}`);
};
const mustNotInclude = (path, text) => {
  if (!existsSync(path)) return;
  const content = read(path);
  if (content.includes(text)) errors.push(`${path} 不应包含旧表达：${text}`);
};

const requiredFiles = [
  'skills/pm-solution-design/SKILL.md',
  'skills/pm-solution-design/references/conversation.md',
  'skills/pm-solution-design/references/output.md',
  'skills/pm-solution-design/references/quality.md',
  'skills/pm-solution-design/references/html-prototype.md',
  'skills/pm-solution-design/examples/product-material.md',
];

for (const path of requiredFiles) mustExist(path);

const obsoletePaths = [
  'skills/pm-solution-design/prd-template.md',
  'skills/pm-solution-design/example-prd.md',
  'skills/pm-solution-design/references/flow.md',
  'skills/pm-solution-design/references/loading.md',
  'skills/pm-solution-design/references/gates.md',
  'skills/pm-solution-design/references/output-scope.md',
  'skills/pm-solution-design/references/prd-contract.md',
  'skills/pm-solution-design/references/brief-contract.md',
  'skills/pm-solution-design/references/quality-review.md',
  'skills/pm-solution-design/references/practices',
];

for (const path of obsoletePaths) mustNotExist(path);

mustInclude('skills/pm-solution-design/SKILL.md', '产品设计素材');
mustInclude('skills/pm-solution-design/SKILL.md', 'references/conversation.md');
mustInclude('skills/pm-solution-design/SKILL.md', 'references/output.md');
mustInclude('skills/pm-solution-design/SKILL.md', 'references/quality.md');
mustInclude('skills/pm-solution-design/SKILL.md', 'references/html-prototype.md');
mustInclude('skills/pm-solution-design/references/conversation.md', '一次只问一个关键问题');
mustInclude('skills/pm-solution-design/references/output.md', '产品设计素材');
mustInclude('skills/pm-solution-design/references/output.md', '方案讨论稿');
mustInclude('skills/pm-solution-design/references/output.md', '快速草稿');
mustInclude('skills/pm-solution-design/references/quality.md', '不得把假设包装成已确认事实');
mustInclude('skills/pm-solution-design/references/html-prototype.md', '流程设计体现');
mustInclude('skills/pm-solution-design/references/html-prototype.md', '设计说明');
mustInclude('skills/pm-solution-design/references/html-prototype.md', '关键交互标注');

const platformFiles = ['CLAUDE.md', 'AGENTS.md', 'GEMINI.md', '.cursorrules'];
for (const file of platformFiles) {
  mustExist(file);
  mustInclude(file, '产品设计素材');
  mustInclude(file, 'HTML 原型');
  mustInclude(file, '自然产品对话');
  mustNotInclude(file, 'G1-G4');
  mustNotInclude(file, '状态机执行');
  mustNotInclude(file, '方案 Brief');
}

for (const path of requiredFiles) {
  if (!existsSync(path)) continue;
  const size = statSync(path).size;
  if (size < 100) errors.push(`${path} 内容过短：${size} bytes`);
}

const packageJson = JSON.parse(read('package.json'));
const version = packageJson.version;
for (const path of [
  '.claude-plugin/plugin.json',
  '.codex-plugin/plugin.json',
  '.cursor-plugin/plugin.json',
  'gemini-extension.json',
]) {
  if (!existsSync(path)) continue;
  const data = JSON.parse(read(path));
  if (data.version !== version) errors.push(`${path} version=${data.version ?? '<missing>'}，应为 ${version}`);
}

if (errors.length) {
  console.error('v3 结构检查失败：');
  for (const error of errors) console.error(`- ${error}`);
  process.exit(1);
}

console.log('v3 结构检查通过');
