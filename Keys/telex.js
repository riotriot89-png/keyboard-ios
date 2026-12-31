function compose(text,key){
 const w=(text.match(/[a-zA-ZÀ-ỹ]+$/)||[''])[0], a=w.toLowerCase(), k=key.toLowerCase()
 const swaps={aa:'â',aw:'ă',ee:'ê',oo:'ô',ow:'ơ',uw:'ư',dd:'đ','uơ':'ươ','ưo':'ươ'}
 if(a.endsWith('ươ')&&k==='w')return ''
 let x=swaps[a.slice(-1)+k], i=w.length-1
 if(a.endsWith('uo')&&k==='w'){x='ươ';i--}
 if(!x){
 const rows=['aáàảãạ','ăắằẳẵặ','âấầẩẫậ','eéèẻẽẹ','êếềểễệ','iíìỉĩị','oóòỏõọ','ôốồổỗộ','ơớờởỡợ','uúùủũụ','ưứừửữự','yýỳỷỹỵ']
 const t='zsfrxj'.indexOf(k)
 if(t<0)return key
 let v=[...a].map((c,j)=>rows.some(r=>r.includes(c))?j:-1).filter(j=>j>=0)
 if(v.length>1&&/^(qu|gi)/.test(a))v.shift()
 if(!v.length)return key
 i=v.find(j=>'êơ'.includes(a[j]))??v[v.length-(v.length>1&&v[v.length-1]===a.length-1?2:1)]
 x=rows.find(r=>r.includes(a[i]))[t]
 if(x===a[i])return key
 }
 if(w[i]!==a[i])x=x.toUpperCase()
 return '~'.repeat(w.length-i)+x+w.slice(i+x.length)
}
