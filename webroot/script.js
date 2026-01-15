import { exec, toast } from './kernelsu.js';

function log(msg) {
    const el = document.getElementById('logOutput');
    const now = new Date().toLocaleTimeString();
    el.textContent = `[${now}] ${msg}\n` + el.textContent;
}

function disableBtn(id, state = true) {
    const b = document.getElementById(id);
    if (b) b.disabled = state;
}

async function runCommands(commands) {
    // commands: array of shell command strings
    for (const c of commands) {
        try {
            log(`> ${c}`);
            await exec(c + ' >/dev/null 2>&1');
        } catch (e) {
            log(`ERR: ${String(e).slice(0, 200)}`);
        }
    }
}

async function ganyangFufufafa() {
    const commands = [];
    commands.push(`pm list packages`);
    commands.push(`pm list features`);

    disableBtn('applyAsyncBtn', true);
    log(`Hello World!`);
    await runCommands(commands);
    disableBtn('applyAsyncBtn', false);
    toast(`Hello AxManager!`);
    log('Hello indra87g!');
}

window.addEventListener('load', ()=>{
  document.getElementById('applyAsyncBtn').addEventListener('click', ganyangFufufafa);

  // date bar updater
  const dateBar = document.getElementById('dateBar');
  setInterval(()=>{ if(dateBar) dateBar.textContent = new Date().toLocaleString(); },1000);
});