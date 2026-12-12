coclass'gui'
coinsert'jhs'

section=: 3 : 'jhhr,''<font style="color:red;">'',y,''</font>'',jhbr'

HBS=: 0 : 0
jhclose''
jhdemo 'graphical user interface'
'jtext'  jhtext''

jhflexa
 'all'jhdiva''

section'jhb buttons'
'b01'   jhb 'b01 iiiwww'
'b02'   jhb 'b02 <b>bold</b> def';'';'=' NB. = html value
'b03*1' jhb 'b03*1'
'b03*2' jhb 'b03*2'
section'jhb jhb-text class'
'b11'   jhb 'b11 iiiwww';'jhb-text'
'b12'   jhb 'b12 dblclick';'jhb-text';'+' NB. + dblclick
section'jhb with errors'
'b21'   jhb 'b21 handler not defined'
'b22'   jhb 'b22 handler error'
'b23'   jhb 'b23 handler missing jhrcmds'
section'jhchk/jhrad - handler call'
'c01'  jhchk 'c01'
'c02'  jhchk 'co2'
'r01'  jhrad 'r01';0;'rd0'
'r02'  jhrad 'r02';1;'rd0'
section'jhchk/jhrad - ~ option skips handler call'
'c01~' jhchk 'c01~';0;'';'';'~'         NB. 'jhchk';default_marks;'~'
'c02~' jhchk 'co2~';0;'';'';'~'
'r01~' jhrad 'rad1~';'r01';0;'';'';'~'  NB. 'jhrad';default_marks;'~'
'r02~' jhrad 'rad1~';'ro2';1;'';'';'~'
section'jhtext/jhpassword'
't01'   jhtext 't01'
't02'   jhtext 't02 ?';'';'?' NB. ?  placeholder
't03'   jhtext 't03 ~';'';'~' NB. ~ enter does not call handler'
'p01'   jhpassword '<password>'
section'jhtextarea'
'ta1'   jhtextarea sillytext
'ta2'   jhtextarea 'your thoughts here';'';'?'
section'jhselect'
's01' jhselect ('one';'two';'three');1;2 NB. 1 line drop down - item 2 selected
's02' jhselect ('uno';'duo');1;0;'';'~'  NB. no event
's03' jhselect (":each i.10);2;5         NB. 2 gets scrollable lines with css size
section'jhchart'
'chartrun'jhb'run'
'cjsa'jhchart''
section'jhtable'
'table' jhtable''
 jhtr  ('table1'jhb'button') ; ('aa'jhspan'<b>jan</b>') ; 'feb'    ; 'mar'
 jhtr 'medium:'              ; 'plain text'             ; 'bbbb:'  ; '123'
 jhtr 'short:'               ; 'table2'jhtext''
jhtablez
section'jhdate'
'date'jhdate'2026-10-31'
section'jhcanvas'
'see .../demo/canvas.ijs'
section'jhpane...'
'see .../demo/splitter.ijs'
section'jhiframe'
'advanced facilities for the brave'
jhdivz
jhflexz
)

ev_create=: 3 : 0
jhrcmds''
)

cmds=: {{jhrcmds 'set jtext *',;' ',~each getvs'jmid jsid jtype jclass'}}

ev_b01_click=: cmds
ev_b02_click=: cmds
ev_b03_click=: cmds
ev_b11_click=: cmds
ev_b12_click=: cmds
ev_b12_dblclick=: cmds
ev_b22_click=: {{ +a.}}
ev_b23_click=: {{ a=. 5 }}
ev_c01_click=: cmds
ev_c02_click=: cmds
ev_r01_click=: cmds
ev_r02_click=: cmds
ev_t01_enter=: cmds
ev_t02_enter=: cmds
ev_p01_enter=: cmds
ev_s01_change=: cmds
ev_s02_change=: cmds
ev_s03_change=: cmds
ev_table1_click=: cmds
ev_table2_enter=: cmds
ev_date_change=: cmds

ev_chartrun_click=: 3 : 0
d=. 10?10
jcjs'reset'
jcjs'type';'line'
jcjs'labels';#d
jcjs'data';d
jhrcmds 'chartjs cjsa *',jcjs'get'
)

CSS=: 0 : 0
#all{<PS_FLEX>}
#jtext{width:50ch;}
#t02{width:20ch;}
#s03{width:15ch;height:20ch;}
#s01,#s02,#s03{vertical-align:top}
#ta1,#ta2{width:20ch;}
/*table, th, td {border: 1px solid;}*/
table{border:1px solid;}
#tab00{color:red;}
.jhchart_parent{border:solid;height:100px;width:100%;}
#can{width:100%;height:100px;border:4px solid red;}
)

INC=: INC_chartjs NB. include chart js code

