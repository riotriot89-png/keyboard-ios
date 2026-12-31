const vm = require('node:vm')
const assert = require('node:assert/strict')
const compose = vm.runInNewContext(require('node:fs').readFileSync(__dirname+'/../Keys/telex.js','utf8')+'\ncompose')
for (const [input,want] of [['tieengs Vieetj','tiếng Việt'],['xin chaof','xin chào'],['ddaats','đất'],['dduwowngf','đường'],['dduowngf','đường']]) {
 let text=''
 for(const key of input){
  let change=compose(text,key)
  while(change.startsWith('~')){text=text.slice(0,-1);change=change.slice(1)}
  text+=change
 }
 assert.equal(text,want)
}
