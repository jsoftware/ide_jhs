coclass'date'
coinsert'jhs'

INC=: INC_chartjs

HBS=: 0 : 0
jhclose''
jhdemo 'date picker - weather chart'
'run'jhb'run'
'choice'jhtext'';30
jhbr
'city'  jhselect ('warsaw';'toronto';'paris');1;0
'start' jhdate'2026-01-01'
'end'   jhdate'2026-01-01'
jhbr
'cjsa'jhchart''
)

CSS=: 0 : 0
#choice{color:red}
)

ev_create=: {{jhrcmds 'set choice *warsaw 2026-01-01 2026-01-31'}}

ev_city_change=: {{
'city start end'=. getvs'city start end'
jhrcmds 'set choice *',city,' ',start,' ',end
}}

ev_start_change=: ev_city_change
ev_end_change=:   ev_city_change

ev_run_click=: {{ jhrcmds chart 20?20 }}

chart=: {{
jcjs'reset'
jcjs'type';'line'
jcjs'labels';#y
jcjs'data';y
jcjs'legend';'mydata'
jcjs'add';'options.animation.duration 2000'
'chartjs cjsa *',jcjs'get'
}}

