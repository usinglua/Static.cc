import { readFile, mkdtemp, writeFile, rm } from 'node:fs/promises';
import { tmpdir } from 'node:os';
import { join, resolve, dirname, basename } from 'node:path';
import { spawnSync } from 'node:child_process';

// Run with: node tests/run-aim-lock.mjs <path-to-luau-executable>
const source = (await readFile(new URL('../DaHood.lua', import.meta.url), 'utf8')).replace(/\r\n/g, '\n');
let fixture = await readFile(new URL('./aim-lock.spec.luau', import.meta.url), 'utf8');
function extract(start, end) {
    const from = source.indexOf(start);
    const to = source.indexOf(end, from);
    if (from < 0 || to < 0) throw new Error('Missing source section: ' + start);
    return source.slice(from, to);
}
fixture = fixture.replace('-- INSERT_TARGET_POSITION', () => extract(
    'local TargetFuturePosition = LPH_NO_VIRTUALIZE(function()', 'local NEWFrame ='));
fixture = fixture.replace('-- INSERT_NAMECALL', () => extract(
    'local Argument\nStaticRuntime.aimCommands =', 'local hookOK, hookInstalled'));
fixture = fixture.replace('-- INSERT_ESP_CHECK', () => extract(
    'function player:Check()', 'function player:Step(delta)'));
fixture = fixture.replace('-- INSERT_MOVEMENT', () => extract(
    'function StaticRuntime.speedStep(deltaTime)', 'function StaticRuntime.stopFly()'));
fixture = fixture.replace('-- INSERT_BOOT_CACHE', () => extract(
    'local StaticBoot = {jobs = {}, cache = "Static/Cache"}', 'StaticBoot.cursorURL ='));
fixture = fixture.replace('-- INSERT_FLY_CLEANUP', () => extract(
    'function StaticRuntime.stopFly()', 'function StaticRuntime.setFly(enabled)'));
fixture = fixture.replace('-- INSERT_MENU_BUTTON', () => extract(
    'function StaticBoot.bindMenuButton(button, inputService, library, window)',
    'StaticBoot.bindMenuButton(Image3, UserInputService, Library, Window)'));
fixture = fixture.replace('-- INSERT_MOUSE_SCOPE', () => extract(
    'function StaticRuntime.isWeaponCaller(caller)', 'StaticRuntime.wrap ='));
const directory = await mkdtemp(join(tmpdir(), 'static-aim-test-'));
try {
    const path = join(directory, 'test.luau');
    await writeFile(path, fixture);
    const result = spawnSync(process.argv[2] || 'luau', [path], { stdio: 'inherit' });
    if (result.error) throw result.error;
    process.exitCode = result.status ?? 1;
} finally {
    const cleanupPath = resolve(directory);
    if (dirname(cleanupPath) !== resolve(tmpdir()) || !basename(cleanupPath).startsWith('static-aim-test-')) {
        throw new Error('Unexpected temporary test directory');
    }
    await rm(cleanupPath, { recursive: true, force: true });
}
