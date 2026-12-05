{% if request.target == "clash" or request.target == "clashr" %}

port: {{ default(global.clash.http_port, "7890") }}
socks-port: {{ default(global.clash.socks_port, "7891") }}
redir-port: 7892
mixed-port: 7893
tproxy-port: 7895
allow-lan: {{ default(global.clash.allow_lan, "true") }}
mode: Rule
log-level: {{ default(global.clash.log_level, "info") }}
external-controller: :9090
ipv6: true
#【Meta专属】:true使用geoip.dat数据库,false(默认)使用mmdb数据库
geodata-mode: true
geodata-loader: standard
geo-auto-update: true
geo-update-interval: 24
#【Meta专属】:自定义geodata url
geox-url:
  #geoip: "https://cdn.jsdelivr.net/gh/Loyalsoldier/v2ray-rules-dat@release/geoip.dat"
  #geosite: "https://cdn.jsdelivr.net/gh/Loyalsoldier/v2ray-rules-dat@release/geosite.dat"
  #mmdb: "https://cdn.jsdelivr.net/gh/Loyalsoldier/geoip@release/Country.mmdb"
  geoip: "https://gh.aufa.eu.org/https://github.com/Loyalsoldier/v2ray-rules-dat/releases/latest/download/geoip.dat"
  geosite: "https://gh.aufa.eu.org/https://github.com/Loyalsoldier/v2ray-rules-dat/releases/latest/download/geosite.dat"
  mmdb: "https://gh.aufa.eu.org/https://raw.githubusercontent.com/alecthw/mmdb_china_ip_list/release/Country.mmdb"
#【Meta专属】:find-process-mode has 3 values:always, strict, off
#  - always, 开启，强制匹配所有进程
#  - strict, 默认，由 clash 判断是否开启
#  - off, 不匹配进程，推荐在路由器上使用此模式
find-process-mode: strict
#【Meta专属】:TCP连接并发，如果域名解析结果对应多个IP，并发所有IP，选择握手最快的IP进行连接
tcp-concurrent: true
#【Meta专属】:更换延迟计算方式，通过去除握手等额外开销来降低延迟数值
unified-delay: true
#【Meta专属】:更改 TCP Keep-alive 间隔，选择较大数值可以避免异常的资源消耗
keep-alive-interval: 3600
#【Meta专属】:监听IP白名单（当allow-lan：true），允许列表设备
bind-address: "*"
#【Meta专属】:缓存设置(文件位置./cache.db)
profile:
  #节点状态记忆（若不同配置有同代理名称,设置值共享）
  store-selected: true
  #fake-ip缓存
  #store-fake-ip: true
#【Meta专属】:域名嗅探
sniffer:
  #是否启用sniffer
  enable: true
  #是否对redir-host类型识别的流量进行强制嗅探
  force-dns-mapping: true
  #是否对所有未获取到域名的流量进行强制嗅探
  parse-pure-ip: true
  #是否使用嗅探结果作为实际访问，默认为 true
  override-destination: true
  sniff:
    HTTP:
      ports: [443]
      override-destination: true
    TLS:
      ports: [443]
      override-destination: true
    QUIC:
      ports: [443]
  #需要强制嗅探的域名（默认情况下只对IP进行嗅探）
  force-domain:
    #- +.v2ex.com
    #- "google.com"
    #- "+.netflix.com"
    #- "+.nflxvideo.net"
    #- "+.amazonaws.com"
    #- "+.media.dssott.com"
  #需要跳过嗅探的域名。主要解决部分站点sni字段非域名，导致嗅探结果异常的问题，如米家设备Mijia Cloud  
  skip-domain:
    #- "+.apple.com"
    - Mijia Cloud
    - dlg.io.mi.com
    #- "+.oray.com"
    #- "+.sunlogin.net"
    #- "+.push.apple.com"
cfw-bypass:
  - localhost
  - 127.*
  - 10.*
  - 192.168.*
  - <local>
hosts:
  #TAG
  bm5728xc93.ibytedapm.net: nw9174qx36.bytehwm.net
  bp8361zr25.feishucdn.net: zn4159hp82.ibytedapmo.com
  bt5739kc82.feishucdn.net: zn4159hp82.ibytedapmo.com
  bt9472kc35.feishupkg.net: jt2946bz18.larkenterprise.net
  fz8143ql67.feishupkg.net: qx9271ld48.larkenterprise.net
  hc5728rx29.feishupkg.net: hb3548tw26.larkenterprise.net
  ht9163qz51.ibytedapm.net: hv5638cm42.bytehwm.net
  hw7639cg52.feishucdn.net: qv6284mk37.ibytedapmo.com
  jn6259wd14.feishupkg.net: rm1864yp35.larkenterprise.net
  kg2519tw64.feishupkg.net: fd8257mr49.larkenterprise.net
  kq4827mt19.ibytedapm.net: mq7382vk19.bytehwm.net
  ls4276qn58.feishupkg.net: lg5942pw83.larkenterprise.net
  mk7294vx18.feishupkg.net: zk6381mv27.larkenterprise.net
  nf2748wd63.feishucdn.net: wb7932fx16.ibytedapmo.com
  np3961vk85.feishupkg.net: ny6815fc73.larkenterprise.net
  nw2486fr15.ibytedapm.net: yb3826lt95.bytehwm.net
  pj3849wd27.ibytedapm.net: kp2947jd81.bytehwm.net
  qj6193ht82.feishucdn.net: xm3748qn65.ibytedapmo.com
  qp5831zn46.feishupkg.net: pn4729qx54.larkenterprise.net
  rm9274fx36.feishucdn.net: wb7932fx16.ibytedapmo.com
  rw2168hf93.feishupkg.net: wf8153kr62.larkenterprise.net
  rx1936nb82.ibytedapm.net: rx4169bn53.bytehwm.net
  tz3518pn94.feishucdn.net: zn4159hp82.ibytedapmo.com
  vc4852lk17.feishucdn.net: xm3748qn65.ibytedapmo.com
  vf7251lk46.ibytedapm.net: zt8251fw27.bytehwm.net
  vr8635pj42.feishupkg.net: xu3168zn57.larkenterprise.net
  xd7482bm31.feishupkg.net: kp4392vj16.larkenterprise.net
  xk5927mv41.feishucdn.net: qv6284mk37.ibytedapmo.com
  yv3816mp72.feishupkg.net: vc7532hn91.larkenterprise.net
  zd8317kp64.ibytedapm.net: fc6519pr28.bytehwm.net
  #NaiXi
  1a0e1c55-0b98-4ffc-bd02-7d61d8d57aec.qrdi55e0ic.sbs: e9936b22-1883-4426-81d1-f6d89f56a042.qrdi55e0ic.sbs
  b27f201c-6f90-40e5-9aa9-10f2371a2c2b.zkk30xnw5k.sbs: 9b5a1977-4e9b-47a8-8c59-11de2ce4a882.zkk30xnw5k.sbs
  457a09f5-eebd-4b2f-96cb-beb8ca7e7de4.6pp0rpfo8b.sbs: bd82064a-f54b-4239-b978-5b2e5f6ece9e.6pp0rpfo8b.sbs
  385405cd-d769-4c63-9ee1-f2d1bb591fd2.qrdi55e0ic.sbs: 566a9eae-61bb-4a14-9c18-ecd2c547e224.qrdi55e0ic.sbs
  #LaoMao
  ew3875re12.eod6.com: pt1339nl58.eod6.com
  pb5629zs82.dns9676185.com: qf9452uk77.dns9676185.com
  cx6029nu22.eod6.com: dr0309cy83.eod6.com
  yn1032jm91.eod6.com: mq9560nw82.eod6.com
  eh4270wt24.dns9676185.com: sq1727er15.dns9676185.com
  wk5846mx30.eod6.com: zb9102gp40.eod6.com
  mn4268gx30.dns9676185.com: on8569qx85.dns9676185.com
  vh5684ai07.eod6.com: nk9379vs38.eod6.com
  ic9667xr23.eod6.com: ux2317mi87.eod6.com
  wg5111uu11.dns9676185.com: yc3651db01.dns9676185.com
  ew1568cr93.dns9676185.com: xb4389eu74.dns9676185.com
  jl0497vf97.eod6.com: of3647ro81.eod6.com
  zt2964xn72.eod6.com: jp1708so46.eod6.com
  ch7617qu16.eod6.com: up3231tx29.eod6.com
  zs3579fw72.dns9676185.com: wu5448au97.dns9676185.com
  up3353bi43.dns9676185.com: lh9568oy72.dns9676185.com
  wo7568ca71.dns9676185.com: pe0343cp76.dns9676185.com
  up3629zx18.dns9676185.com: tv7811xs16.dns9676185.com
  mj6806pd88.dns9676185.com: rj1136ya03.dns9676185.com
  fs7580cc72.eod6.com: hy9340cb45.eod6.com
  ka2807st13.eod6.com: zp9288id79.eod6.com
  fx8170yy29.eod6.com: rk0639hb81.eod6.com
  jq8758dz58.dns9676185.com: il0159rs35.dns9676185.com
  pv1306xa37.eod6.com: qi3210va12.eod6.com
  eu2692pv74.eod6.com: cy1447fl36.eod6.com
  wv1600tk08.eod6.com: zu1809ze41.eod6.com
  vo9846am60.dns9676185.com: pb8173mv61.dns9676185.com
  kc8305tf16.eod6.com: hn1948wy57.eod6.com
  gi0050wz54.eod6.com: ec7400su53.eod6.com
  bi1431wr40.dns9676185.com: vq6329ki40.dns9676185.com
  jw3852ax32.eod6.com: zz0956mw07.eod6.com
  jh9432th05.dns9676185.com: nn5885pa21.dns9676185.com
  oe8101ko53.dns9676185.com: uu1413lu71.dns9676185.com
  se0947ch30.eod6.com: vi9795su95.eod6.com
  ty7327ze62.eod6.com: tk6068wy75.eod6.com
  rh8476wf63.dns9676185.com: es7798qq21.dns9676185.com
  bi8175qm07.eod6.com: dv8194jj70.eod6.com
  tp3004zz84.dns9676185.com: am1973uj56.dns9676185.com
  uc4670wd67.dns9676185.com: um9237ss47.dns9676185.com
  vx8979kc70.eod6.com: ik8101ry28.eod6.com
  dz6123eo47.dns9676185.com: fw5266ms21.dns9676185.com
  ab4745xg59.eod6.com: ws5915pc72.eod6.com
  vl5186ap33.eod6.com: fq4868zf99.eod6.com
  zs3889md41.eod6.com: rq4231tp01.eod6.com
  il2800my89.dns9676185.com: ri4788ks83.dns9676185.com
  kc9395tt16.dns9676185.com: qv5821mk64.dns9676185.com
  bu6076yl85.eod6.com: sr3953bc80.eod6.com
  hm9177nm68.eod6.com: av7621om83.eod6.com
  mr9925rd18.dns9676185.com: pv2547nx15.dns9676185.com
  eg6805zr69.dns9676185.com: tu2819fh47.dns9676185.com
dns:
  enable: true
  ipv6: true
  listen: 0.0.0.0:7874
  enhanced-mode: fake-ip
  fake-ip-range: 198.18.0.1/16
  fake-ip-range6: 2001:2::1/64
  #核心开启规则感知分流,当访问一个网站，Mihomo会先看你的分流规则，如果规则说它是DIRECT（国内/直连）：Mihomo只会去找direct-nameserver（国内DNS）解析；
  #如果规则说它是PROXY（国外/代理）：Mihomo直接把域名发给远程代理节点，在海外无污染的环境下进行解析；未命中任何规则则使用nameserver解携。
  #respect-rules: true
  use-hosts: true
  use-system-hosts: true
  #解析非IP的dns用的dns服务器,只支持纯IP
  default-nameserver:
    - tls://223.5.5.5:853
    - tls://1.12.12.12:853
  #解析代理服务器域名的dns
  proxy-server-nameserver:
    - udp://127.0.0.1:7874
    #- https://223.5.5.5/dns-query
    #- https://1.12.12.12/dns-query
  #指定域名使用自定义DNS解析
  nameserver-policy:
    "geosite:cn,private":
     - https://223.5.5.5/dns-query
     - https://1.12.12.12/dns-query
    '+.captive.apple.com,+.msftconnecttest.com,+.connect.rom.miui.com,+.connectivitycheck.gstatic.com,+.connectivitycheck.platform.hicloud.com':
      - https://223.5.5.5/dns-query
      - https://1.12.12.12/dns-query
    #LaoMao
    '+.eod6.com,+.dns9676185.com':
      - https://223.5.5.5/dns-query
      - https://1.12.12.12/dns-query
    #"+.github.com,+.githubusercontent.com,+.githubassets.com":
      #- https://akkodh.aufa.eu.org/my-doh
      #- https://dh.aufa.eu.org/my-doh
      #- https://odvr.nic.cz/doh
      #- https://dns.digitale-gesellschaft.ch/dns-query
      #- https://dnspub.restena.lu/dns-query
      #- https://doh.applied-privacy.net/query
  #直连专属 DNS（当规则判定为 DIRECT 时，强制走这里)
  direct-nameserver:
    - https://223.5.5.5/dns-query
    - https://1.12.12.12/dns-query
  #默认兜底 DNS（未命中任何明确直连规则的流量走这里）
  nameserver:
    - https://akkodh.aufa.eu.org/my-doh
    - https://dh.aufa.eu.org/my-doh
    - https://odvr.nic.cz/doh
    - https://dns.digitale-gesellschaft.ch/dns-query
    - https://dnspub.restena.lu/dns-query
    - https://doh.applied-privacy.net/query
  #Fake-IP过滤器（这些域名必须返回真实IP，防止部分国内App报错）
  fake-ip-filter:
    #LAN 
    - "*.lan"
    - "*.localdomain"
    - "*.example"
    - "*.invalid"
    - "*.localhost"
    - "*.test"
    - "*.local"
    - "*.home.arpa"
    #放行NTP服务
    - time.*.com
    - time.*.gov
    - time.*.edu.cn
    - time.*.apple.com
    - time-ios.apple.com
    - time1.*.com
    - time2.*.com
    - time3.*.com
    - time4.*.com
    - time5.*.com
    - time6.*.com
    - time7.*.com
    - ntp.*.com
    - ntp1.*.com
    - ntp2.*.com
    - ntp3.*.com
    - ntp4.*.com
    - ntp5.*.com
    - ntp6.*.com
    - ntp7.*.com
    - "*.time.edu.cn"
    - "*.ntp.org.cn"
    - "+.pool.ntp.org"
    - time1.cloud.tencent.com
    #放行网易云音乐
    - music.163.com
    - "*.music.163.com"
    - "*.126.net"
    #百度音乐
    - musicapi.taihe.com
    - music.taihe.com
    #酷狗音乐
    - songsearch.kugou.com
    - trackercdn.kugou.com
    #酷我音乐
    - "*.kuwo.cn"
    #JOOX音乐
    - api-jooxtt.sanook.com
    - api.joox.com
    - joox.com
    #QQ音乐
    - y.qq.com
    - "*.y.qq.com"
    - streamoc.music.tc.qq.com
    - mobileoc.music.tc.qq.com
    - isure.stream.qqmusic.qq.com
    - dl.stream.qqmusic.qq.com
    - aqqmusic.tc.qq.com
    - amobile.music.tc.qq.com
    #虾米音乐
    - "*.xiami.com"
    #咪咕音乐
    - "*.music.migu.cn"
    - music.migu.cn
    #win10本地连接检测
    - "+.msftconnecttest.com"
    - "+.msftncsi.com"
    #QQ登录
    - localhost.ptlogin2.qq.com
    - localhost.sec.qq.com
    - "+.qq.com"
    - "+.tencent.com"
    #Game
    #Nintendo Switch
    - "+.srv.nintendo.net"
    - "*.n.n.srv.nintendo.net"
    - "+.cdn.nintendo.net"
    #Sony PlayStation
    - "+.stun.playstation.net"
    #Microsoft Xbox
    - xbox.*.*.microsoft.com
    - "*.*.xboxlive.com"
    - "*.ipv6.microsoft.com"
    - xbox.*.microsoft.com
    - xnotify.xboxlive.com
    #其他
    - teredo.*.*.*
    - teredo.*.*
    - speedtest.cros.wr.pvp.net
    - +.jjvip8.com
    - www.douyu.com
    - activityapi.huya.com
    - activityapi.huya.com.w.cdngslb.com
    #Wotgame
    - "+.battlenet.com.cn"
    - "+.wotgame.cn"
    - "+.wggames.cn"
    - "+.wowsgame.cn"
    - "+.wargaming.net"
    #Golang
    - proxy.golang.org
    #STUN
    - stun.*.*
    - stun.*.*.*
    - "+.stun.*.*"
    - "+.stun.*.*.*"
    - "+.stun.*.*.*.*"
    - "+.stun.*.*.*.*.*"
    #Linksys Router
    - heartbeat.belkin.com
    - "*.linksys.com"
    - "*.linksyssmartwifi.com"
    #ASUS Router
    - "*.router.asus.com"
    #Apple Software Update Service
    - mesu.apple.com
    - swscan.apple.com
    #- swquery.apple.com
    #- swdownload.apple.com
    #- swcdn.apple.com
    #- swdist.apple.com
    #Google
    - lens.l.google.com
    - stun.l.google.com
    - na.b.g-tun.com
    #Netflix
    - "+.nflxvideo.net"
    #FinalFantasy XIV Worldwide Server & CN Server
    - "*.square-enix.com"
    - "*.finalfantasyxiv.com"
    - "*.ffxiv.com"
    - "*.ff14.sdo.com"
    - ff.dorado.sdo.com
    #Bilibili
    - www.bilibili.com
    - api.bilibili.com
    - a.w.bilicdn1.com
    - "*.mcdn.bilivideo.cn"
    #Disney Plus
    - "+.media.dssott.com"
    #shark007 Codecs 
    - shark007.net
    #Mijia
    - Mijia Cloud
    #招商银行
    - "+.cmbchina.com"
    - "+.cmbimg.com"
   #AdGuard
    - local.adguard.org
    #迅雷
    - "+.sandai.net"
    - "+.n0808.com"
    #UU Plugin
    - "+.uu.163.com"
    - ps.res.netease.com
    #Wifi Calling
    - "+.pub.3gppnetwork.org"
    #GEOSITE(Meta core)
    - geosite:category-games
    #geosite:apple-cn
    #geosite:google-cn
    #Other
    #- mtalk.google.com
    #My DomainName
    #- "+.cloudapp.azure.com"
    - "+.subsite.cloudns.ch"
    - "+.subdomain.cloudns.ch"
    - "+.xigu.eu.org"
    - "+.aufa.eu.org"
    - "+.cjcj.eu.org"
    - "+.ismi.eu.org"
    - "+.gugg.dpdns.org"
    - "+.kcfc.dpdns.org"
    - "+.imgu.dpdns.org"
    - "+.oraclevcn.com"
    - "+.jhgxwl.cn"
    - "+.proxy302.com"
    - "+.iproyal.com"
    - "+.smartproxy.com"
    #TAG
    - "+.definition-meaning.top"
    - "+.sfr-bouygues.cloud"
    - "+.portail-offres.top"
    - '+.larkenterprise.net'
    - '+.bytehwm.net'
    - '+.ibytedapmo.com'
    #MaYing
    - "+.cache872671.com"
    - "+.down657821.com"
    - "+.node897828.com"
    #NaiXi
    - 1a0e1c55-0b98-4ffc-bd02-7d61d8d57aec.qrdi55e0ic.sbs
    - b27f201c-6f90-40e5-9aa9-10f2371a2c2b.zkk30xnw5k.sbs
    - 457a09f5-eebd-4b2f-96cb-beb8ca7e7de4.6pp0rpfo8b.sbs
    - 385405cd-d769-4c63-9ee1-f2d1bb591fd2.qrdi55e0ic.sbs
    - e9936b22-1883-4426-81d1-f6d89f56a042.qrdi55e0ic.sbs
    - 9b5a1977-4e9b-47a8-8c59-11de2ce4a882.zkk30xnw5k.sbs
    - bd82064a-f54b-4239-b978-5b2e5f6ece9e.6pp0rpfo8b.sbs
    - 566a9eae-61bb-4a14-9c18-ecd2c547e224.qrdi55e0ic.sbs
    - international.xu84r0qsh.sbs
    - international.n2hlutbws.sbs
    - international.8c5ecp7fb.sbs
    - iqsjp.com
    - blasphemy4985.com
    - destitute2725.com
    - prolonged3729.com
    #LaoMao
    - '+.eod6.com'
    - '+.dns9676185.com'

{% if local.clash.new_field_name == "true" %}
proxies: ~
proxy-groups: ~
rules: ~
{% else %}
Proxy: ~
Proxy Group: ~
Rule: ~
{% endif %}

{% endif %}
{% if request.target == "surge" %}

[General]
loglevel = notify
bypass-system = true
skip-proxy = 127.0.0.1,192.168.0.0/16,10.0.0.0/8,172.16.0.0/12,100.64.0.0/10,localhost,*.local,e.crashlytics.com,captive.apple.com,::ffff:0:0:0:0/1,::ffff:128:0:0:0/1
#DNS设置或根据自己网络情况进行相应设置
bypass-tun = 192.168.0.0/16,10.0.0.0/8,172.16.0.0/12
dns-server = 119.29.29.29,223.5.5.5

[Script]
http-request https?:\/\/.*\.iqiyi\.com\/.*authcookie= script-path=https://raw.githubusercontent.com/NobyDa/Script/master/iQIYI-DailyBonus/iQIYI.js

{% endif %}
{% if request.target == "loon" %}

[General]
skip-proxy = 192.168.0.0/16,10.0.0.0/8,172.16.0.0/12,localhost,*.local,e.crashlynatics.com
bypass-tun = 10.0.0.0/8,100.64.0.0/10,127.0.0.0/8,169.254.0.0/16,172.16.0.0/12,192.0.0.0/24,192.0.2.0/24,192.88.99.0/24,192.168.0.0/16,198.18.0.0/15,198.51.100.0/24,203.0.113.0/24,224.0.0.0/4,255.255.255.255/32
dns-server = system,119.29.29.29,223.5.5.5
allow-udp-proxy = false
host = 127.0.0.1

[Proxy]

[Remote Proxy]

[Proxy Group]

[Rule]

[Remote Rule]

[URL Rewrite]
enable = true
^https?:\/\/(www.)?(g|google)\.cn https://www.google.com 302

[Remote Rewrite]
https://raw.githubusercontent.com/Loon0x00/LoonExampleConfig/master/Rewrite/AutoRewrite_Example.list,auto

[MITM]
hostname = *.example.com,*.sample.com
enable = true
skip-server-cert-verify = true
#ca-p12 =
#ca-passphrase =

{% endif %}
{% if request.target == "quan" %}

[SERVER]

[SOURCE]

[BACKUP-SERVER]

[SUSPEND-SSID]

[POLICY]

[DNS]
1.1.1.1

[REWRITE]

[URL-REJECTION]

[TCP]

[GLOBAL]

[HOST]

[STATE]
STATE,AUTO

[MITM]

{% endif %}
{% if request.target == "quanx" %}

[general]
excluded_routes=192.168.0.0/16, 172.16.0.0/12, 100.64.0.0/10, 10.0.0.0/8
geo_location_checker=http://ip-api.com/json/?lang=zh-CN, https://github.com/KOP-XIAO/QuantumultX/raw/master/Scripts/IP_API.js
network_check_url=http://www.baidu.com/
server_check_url=http://www.gstatic.com/generate_204

[dns]
#server=119.29.29.29
#server=223.5.5.5
#server=1.0.0.1
#server=8.8.8.8
doh-server=https://120.53.53.53/dns-query,https://223.5.5.5/dns-query,https://1.1.1.1/dns-query,https://9.9.9.9/dns-query,https://208.67.222.222/dns-query,https://94.140.14.140/dns-query

[policy]
static=♻️ 自动选择, direct, img-url=https://raw.githubusercontent.com/Koolson/Qure/master/IconSet/Auto.png
static=🔰 节点选择, direct, img-url=https://raw.githubusercontent.com/Koolson/Qure/master/IconSet/Proxy.png
static=🌍 国外媒体, direct, img-url=https://raw.githubusercontent.com/Koolson/Qure/master/IconSet/GlobalMedia.png
static=🌏 国内媒体, direct, img-url=https://raw.githubusercontent.com/Koolson/Qure/master/IconSet/DomesticMedia.png
static=Ⓜ️ 微软服务, direct, img-url=https://raw.githubusercontent.com/Koolson/Qure/master/IconSet/Microsoft.png
static=📲 电报信息, direct, img-url=https://raw.githubusercontent.com/Koolson/Qure/master/IconSet/Telegram.png
static=🍎 苹果服务, direct, img-url=https://raw.githubusercontent.com/Koolson/Qure/master/IconSet/Apple.png
static=🎯 全球直连, direct, img-url=https://raw.githubusercontent.com/Koolson/Qure/master/IconSet/Direct.png
static=🛑 全球拦截, direct, img-url=https://raw.githubusercontent.com/Koolson/Qure/master/IconSet/Advertising.png
static=🐟 漏网之鱼, direct, img-url=https://raw.githubusercontent.com/Koolson/Qure/master/IconSet/Final.png

[server_remote]

[filter_remote]

[rewrite_remote]

[server_local]

[filter_local]

[rewrite_local]

[mitm]

{% endif %}
{% if request.target == "mellow" %}

[Endpoint]
DIRECT, builtin, freedom, domainStrategy=UseIP
REJECT, builtin, blackhole
Dns-Out, builtin, dns

[Routing]
domainStrategy = IPIfNonMatch

[Dns]
hijack = Dns-Out
clientIp = 114.114.114.114

[DnsServer]
localhost
223.5.5.5
8.8.8.8, 53, Remote
8.8.4.4

[DnsRule]
DOMAIN-KEYWORD, geosite:geolocation-!cn, Remote
DOMAIN-SUFFIX, google.com, Remote

[DnsHost]
doubleclick.net = 127.0.0.1

[Log]
loglevel = warning

{% endif %}
{% if request.target == "surfboard" %}

[General]
loglevel = notify
interface = 127.0.0.1
skip-proxy = 127.0.0.1, 192.168.0.0/16, 10.0.0.0/8, 172.16.0.0/12, 100.64.0.0/10, localhost, *.local
ipv6 = false
dns-server = system, 223.5.5.5
exclude-simple-hostnames = true
enhanced-mode-by-rule = true
{% endif %}
{% if request.target == "sssub" %}
{
  "route": "bypass-lan-china",
  "remote_dns": "dns.google",
  "ipv6": false,
  "metered": false,
  "proxy_apps": {
    "enabled": false,
    "bypass": true,
    "android_list": [
      "com.eg.android.AlipayGphone",
      "com.wudaokou.hippo",
      "com.zhihu.android"
    ]
  },
  "udpdns": false
}

{% endif %}
