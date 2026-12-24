---
permalink: /
title: "个人简介"
redirect_from:
  - /about/
  - /about.html
---

<div class="profile-container">
  <p>张璐，男，博士，<a href="https://xxgc.nau.edu.cn/" target="_blank" rel="noopener noreferrer">南京审计大学计算机学院（智能审计学院）</a>副教授，硕士生导师，CCF高级会员，江苏高校"青蓝工程"优秀青年骨干教师培养对象，校润泽学者。分别于2005年和2012年在<a href="https://cse.seu.edu.cn/" target="_blank" rel="noopener noreferrer">东南大学计算机科学与工程学院</a>取得学士和博士学位（硕博连读，导师：<a href="https://cse.seu.edu.cn/2019/0102/c23024a257045/page.htm" target="_blank" rel="noopener noreferrer">罗军舟教授</a>）。博士毕业后，曾在华为技术有限公司从事技术预研工作，2014年进入南京财经大学从事教学科研工作，2021年加入南京审计大学。目前担任管理科学与工程学会人工智能技术与管理应用分会专业委员，江苏省计算机学会云计算专委会委员。近年来，主持包括国家自然科学基金、国家重点研发计划子课题在内的多项研究课题，以第一作者或通讯作者身份在领域权威期刊和国际会议上发表论文30余篇，包括ESWA、INS、TST等SCI一区期刊及计算机学报、软件学报等国内一流刊物，担任多个国际期刊审稿人和会议程序委员。主持制定粮食行业信息化标准1项、获发明专利授权10余项并成功转化2项。指导学生团队获得挑战杯、蓝桥杯、计算机设计大赛、服务外包创新创业大赛等A+/A类赛事国家级奖项多次。</p>

  <p><span class="team">我所在的信息系统安全与审计课题组（ISSA，<a href="{{ '/assets/files/team-introduction.pdf' | relative_url }}" target="_blank" rel="noopener noreferrer">团队简介</a>）由一批有经验、有活力、有朝气的老师和同学组成。欢迎对网络与信息安全、舞弊审计、智能审计、大模型检索增强等方向理论与应用研究感兴趣的同学报考我的硕士研究生（尤其欢迎具有读博深造意向的同学）！也欢迎有兴趣开展科研训练，有志于发表科研成果的本科生加入。</span><span class="accent">（请发送个人简历、成绩单、项目经历等到<a href="mailto:{{ site.data.profile.email }}">我的邮箱</a>）</span></p>

  <h2 class="section-title">研究方向</h2>

  <ul>
    <li><strong>网络与信息安全</strong>：主要关注网络虚假信息识别与治理、AIGC伪造检测、加密流量分析、联邦学习与隐私计算等方向。</li>
    <li><strong>大模型与智能审计</strong>：主要关注基于大模型的上市公司财务舞弊审计，以及利用大模型提示学习、检索增强等技术解决审计中的疑点发现、报告撰写等问题。</li>
  </ul>

  <h2 class="section-title">最新动态</h2>

  {% for item in site.data.news %}
    <blockquote>{{ item.content | escape }}{% if item.highlight %} <span class="new-label">NEW!</span>{% endif %}</blockquote>
  {% endfor %}

  <h2 class="section-title">学术兼职与学术服务</h2>

  <ul>
    <li>管理科学与工程学会人工智能技术与管理应用分会专业委员</li>
    <li>江苏省计算机学会云计算专委会委员</li>
    <li>南京安防协会网络安全与信息技术应用创新专委会委员</li>
    <li>常态担任CSCWD，CBD 等国际会议程序委员</li>
  </ul>

  <h2 class="section-title">更多信息</h2>

  <div class="more-info-links">
    {% for item in site.data.navigation.main %}
      {% unless item.home == false %}<a class="info-link" href="{{ item.url | relative_url }}">{{ item.title }}</a>{% endunless %}
    {% endfor %}
  </div>

  <h2 class="section-title">联系方式</h2>

  <ul>
    <li><strong>地址：</strong> {{ site.data.profile.address }}</li>
    <li><strong>办公室：</strong> {{ site.data.profile.office }}</li>
    <li><strong>E-mail:</strong> {{ site.data.profile.email }}</li>
  </ul>

  <hr>

</div>

*数据更新至：{{ site.data.profile.last_updated | date: "%Y年%-m月%-d日" }}*
