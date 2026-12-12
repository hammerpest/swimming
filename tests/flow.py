"""Six-device carnival walk-through (Playwright). Run: python3 tests/flow.py <site url>"""
import asyncio
from playwright.async_api import async_playwright
import sys, os
URL=sys.argv[1] if len(sys.argv)>1 else 'http://localhost:8000/'
LIVE='mode=local' not in URL  # Supabase: the real site's rules apply
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from pins import pins
P=pins(URL)  # test PINs in test mode; ~/.ccas-swim-staging-pins.json on staging (decision 196)
os.makedirs('flow-shots',exist_ok=True)
os.chdir('flow-shots')
errs=[]
async def pin(p,code):
    for c in code: await p.click(f'[data-act=key][data-k="{c}"]')
    # with Supabase the PIN is checked on the server: wait for the answer
    await p.wait_for_function("A.pin===''&&(!!A.role||A.pinErr)",timeout=20000)
async def main():
  async with async_playwright() as pw:
    b=await pw.chromium.launch()
    ctx=await b.new_context(viewport={'width':1512,'height':982})
    def mk(name):
        async def f():
            p=await ctx.new_page()
            p.on('console',lambda m: errs.append((name,m.text)) if m.type=='error' else None)
            p.on('pageerror',lambda e: errs.append((name,str(e))))
            await p.goto(URL); await p.wait_for_timeout(300)
            await p.wait_for_function("!!A.store",timeout=20000)
            return p
        return f
    O=await mk('org')()
    await pin(O,'000000'); await O.wait_for_timeout(100)
    await O.screenshot(path='s_wrongpin.png')
    await pin(O,P['org']); await O.screenshot(path='s_yearpick0.png'); await O.click('[data-act=year][data-v=current]'); await O.screenshot(path='s_home_org.png')
    await O.click('[data-job=organiser]')
    await O.click('[data-act=osec][data-v=students]'); await O.click('[data-act=otest]'); await O.screenshot(path='s_org_students.png',full_page=True)
    await O.click('[data-act=oimport]'); await O.wait_for_timeout(200)
    await O.click('[data-act=osec][data-v=records]'); await O.click('[data-act=orectest]'); await O.wait_for_timeout(200)
    M=await mk('mar')()
    await M.set_viewport_size({'width':1180,'height':820})
    await pin(M,P['marshal']); await M.wait_for_timeout(100)
    await M.click('[data-act=mgo]'); await M.wait_for_timeout(100); await M.screenshot(path='s_m_notready.png')
    await M.click('[data-act=closemodal]')
    await M.click('[data-act=mpick][data-v=back50]'); await M.click('[data-act=mpick][data-v=F]'); await M.click('[data-act=mpick][data-f=g][data-v="14"]')
    await M.screenshot(path='s_m_start.png')
    await M.click('[data-act=mgo]')
    for l in range(1,6):
        await M.click(f'.picklist button[data-act=mset]:not([disabled]) >> nth=0')
    await M.screenshot(path='s_m_lanes.png')
    await M.click('[data-act=mnext]'); await M.wait_for_timeout(200)
    for l in range(1,4):
        await M.click(f'.picklist button[data-act=mset]:not([disabled]) >> nth=0')
    await M.click('[data-act=mnew]'); await M.click('[data-act=mconfirm]'); await M.wait_for_timeout(200)
    await M.screenshot(path='s_m_after.png')
    J=await mk('judge')()
    await J.set_viewport_size({'width':1180,'height':820})
    await pin(J,P['judge']); await J.wait_for_timeout(200)
    for l in [5,4,1,2]: await J.click(f'[data-act=jtap][data-l="{l}"]'); await J.wait_for_timeout(50)
    await J.screenshot(path='s_j1.png')
    await J.click('[data-act=jnext]'); await J.wait_for_timeout(100)
    await J.click('[data-act=jtap][data-l="2"]'); await J.click('[data-act=jtap][data-l="3"]')
    await J.screenshot(path='s_j2.png')
    S=await mk('slips')()
    await S.set_viewport_size({'width':390,'height':844})
    if LIVE:
        # on the real site the Time Slips PIN reads the photo for real and has no practice buttons (A4);
        # the Organiser PIN opens Time Slips with them, so the made-up reads below work the same as in test mode
        await pin(S,P['org']); await S.click('[data-act=year][data-v=current]'); await S.click('.tile[data-job=slips]'); await S.wait_for_timeout(300)
        await S.click('[data-act=stest][data-v=good]')
    else:
        await pin(S,P['slips']); await S.wait_for_timeout(200)
    await S.screenshot(path='s_s1.png')
    await S.set_input_files('#camin',os.path.join(os.path.dirname(os.path.abspath(__file__)),'slip.jpg')); await S.wait_for_timeout(300); await S.screenshot(path='s_s_flash.png')
    await S.wait_for_timeout(1500); await S.screenshot(path='s_s2.png')
    await S.click('[data-act=snext]'); await S.click('[data-act=stest][data-v=wrong]'); await S.set_input_files('#camin',os.path.join(os.path.dirname(os.path.abspath(__file__)),'slip.jpg')); await S.wait_for_timeout(400); await S.screenshot(path='s_s_wrong.png')
    await S.click('[data-act=stest][data-v=good]'); await S.set_input_files('#camin',os.path.join(os.path.dirname(os.path.abspath(__file__)),'slip.jpg')); await S.wait_for_timeout(1500)
    R=await mk('rec')()
    await pin(R,P['recorder']); await R.wait_for_timeout(300)
    # B1: a Recorder opens on the first race that needs work; go to Race 1 for these steps
    await R.click('[data-act=rgoto]'); await R.click('[data-act=pickrace][data-race="1"]'); await R.wait_for_timeout(100)
    await R.fill('#t-1-3','7512'); await R.press('#t-1-3','Enter'); await R.wait_for_timeout(100)
    await R.screenshot(path='s_r_err.png',full_page=True)
    await R.fill('#t-1-3','2100'); await R.press('#t-1-3','Enter'); await R.wait_for_timeout(200)
    await R.screenshot(path='s_r1.png',full_page=True)
    await R.click('[data-act=rcheck]'); await R.wait_for_timeout(100); await R.screenshot(path='s_r_missing.png'); await R.click('[data-act=closemodal]'); await R.click('[data-act=rst][data-l="5"][data-st=DNS]'); await R.wait_for_timeout(100); await R.click('[data-act=rcheck]'); await R.wait_for_timeout(100); await R.screenshot(path='s_r_flag.png')
    await R.click('[data-act=rforce]'); await R.wait_for_timeout(200)
    await R.click('[data-act=rcheck]'); await R.wait_for_timeout(200)
    await R.screenshot(path='s_r2.png',full_page=True)
    An=await mk('ann')()
    await An.set_viewport_size({'width':1180,'height':820})
    await pin(An,P['announcer']); await An.wait_for_timeout(300)
    await An.screenshot(path='s_ann.png',full_page=True)
    await An.click('[data-act=goto][data-job=results]'); await An.wait_for_timeout(200); await An.screenshot(path='s_res.png',full_page=True)
    await An.click('[data-act=goto][data-job=houses]'); await An.wait_for_timeout(200); await An.screenshot(path='s_houses.png',full_page=True)
    await An.click('[data-act=menu]'); await An.screenshot(path='s_menu.png'); await M.click('[data-act=menu]'); await M.screenshot(path='s_menu_m.png')
    await O.click('[data-act=osec][data-v=details]'); await O.screenshot(path='s_org_pins.png',full_page=True); await O.click('[data-act=menu]'); await O.screenshot(path='s_menu_org.png')
    ph=await mk('phone')(); await ph.set_viewport_size({'width':390,'height':844}); await pin(ph,P['org']); await ph.click('[data-act=year][data-v=current]'); await ph.screenshot(path='s_home_phone.png',full_page=True)
    await O.click('[data-act=menu]')
    await O.click('[data-act=osec][data-v=lock]'); await O.click('[data-act=onew]'); await O.fill('#ncPin',P['org']); await O.click('[data-act=onew1]'); await O.wait_for_timeout(100); await O.click('[data-act=onew2][data-v=yes]'); await O.wait_for_timeout(1500)
    await O.screenshot(path='s_new.png',full_page=True)
    await O.click('[data-act=changeyear]'); await O.wait_for_timeout(300); await O.screenshot(path='s_yearpick.png',full_page=True)
    await O.click('[data-act=year][data-v="2027"]'); await O.wait_for_timeout(500)
    await O.click('.tile[data-job=announcer]'); await O.wait_for_timeout(300); await O.screenshot(path='s_past_ann.png',full_page=True); await O.click('.hlink[data-job=results]'); await O.wait_for_timeout(300); await O.screenshot(path='s_past_res.png',full_page=True)
    await O.click('[data-act=changeyear]'); await O.click('[data-act=year][data-v=current]'); await O.wait_for_timeout(300); await O.screenshot(path='s_back_current.png',full_page=True)
    print('ERRS',errs)
    await b.close()
asyncio.run(main())
