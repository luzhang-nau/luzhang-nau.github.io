---
permalink: /students/
title: "培养风格"
---

<style>

/* 邮件图标样式：确保在右侧且不换行 */
.email-link {
  text-decoration: none !important;
  margin-left: 4px; /* 名字和图标的间距 */
  display: inline-block;
  vertical-align: middle;
  line-height: 1;
  color: #999; /* 初始颜色较淡，保持页面整洁 */
  transition: color 0.2s ease;
}

.email-link:hover {
  color: #3498db; /* 悬停时变为蓝色 */
}

.email-icon {
  width: 14px; /* 图标大小，可根据喜好微调 */
  height: 14px;
  fill: currentColor;
}

/* 鼠标悬停变为课题组的主色调蓝色 */
.email-link:hover {
  color: #3498db; 
}

.email-icon {
  width: 16px;
  height: 16px;
  fill: currentColor; /* 随文字颜色改变 */
}
  
.section-container,
.students-table-section,
.table-container {
  margin: 0 auto;
  padding: 0 !important; 
  box-sizing: border-box;
  width: 900px;
}

.concept-card {
  width: 100%; 
  margin: 20px 0 30px;
  background: white;
  border: 1px solid #e8edf2;
  border-radius: 6px;
  padding: 30px 40px; 
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
}

.concept-content p {
  margin-bottom: 20px;
  line-height: 1.8;
  color: #333;
  font-size: 16px;
  text-align: justify;
}

.callout {
  background: linear-gradient(135deg, #f0f8ff 0%, #e6f7ff 100%);
  border-left: 4px solid #3498db;
  border-radius: 8px;
  padding: 20px 25px;
  margin-top: 25px;
  position: relative;
  overflow: hidden;
}

.callout::before {
  content: "";
  position: absolute;
  top: 0;
  right: 0;
  width: 80px;
  height: 80px;
  background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="%233498db" opacity="0.1"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm-2 15l-5-5 1.41-1.41L10 14.17l7.59-7.59L19 8l-9 9z"/></svg>');
  background-size: contain;
}

.callout p {
  margin: 0;
  font-size: 17px;
  font-weight: 500;
  color: #1a4b8c;
  font-style: normal;
  line-height: 1.7;
}

.table-title {
  color: #333 !important;
  font-size: 28px;
  font-weight: 600;
  margin-bottom: 25px;
  padding-bottom: 10px;
  border-bottom: 2px solid #e8edf2;
}

.students-table {
  width: 100%; /* 撑满外层900px宽度 */
  table-layout: auto; 
  border-collapse: collapse;
  background: white;
  font-size: 15px;
}

/* 通用表头样式 */
.students-table thead {
  background-color: #e8edf2 !important;
  border-bottom: 1px solid #999999;
}

.students-table th {
  padding: 12px 15px !important;
  text-align: left;
  font-weight: 600;
  color: #333 !important;
  /*font-size: 14px;*/
  border-bottom: 1px solid #999999;
  border-right: 1px solid #999999;
  border-left: 1px solid #999999;
  border-top: 1px solid #999999;
  white-space: nowrap;
}

/* 研究生表格列宽规则 */
.students-table.graduate-table th:nth-child(1),
.students-table.graduate-table td:nth-child(1) {
  min-width: 80px;
}
.students-table.graduate-table th:nth-child(2),
.students-table.graduate-table td:nth-child(2) {
  min-width: 80px;
}
.students-table.graduate-table th:nth-child(3),
.students-table.graduate-table td:nth-child(3) {
  min-width: 240px;
}
.students-table.graduate-table th:nth-child(4),
.students-table.graduate-table td:nth-child(4) {
  min-width: 450px;
}

/* 本科生表格列宽规则 */
.students-table.undergraduate-table th:nth-child(1),
.students-table.undergraduate-table td:nth-child(1) {
  min-width: 80px;
}
.students-table.undergraduate-table th:nth-child(2),
.students-table.undergraduate-table td:nth-child(2) {
  min-width: 280px;
}
.students-table.undergraduate-table th:nth-child(3),
.students-table.undergraduate-table td:nth-child(3) {
  min-width: 410px;
}
.students-table.undergraduate-table td:nth-child(4) {
  min-width: 80px;
}

/* 通用表格行样式 */
.students-table tbody tr {
  border-bottom: 1px solid #e8edf2;
}
.students-table tbody tr:last-child {
  border-bottom: none;
}
/*.students-table tbody tr:hover {*/
/*  background-color: #f8fafc;*/
/*}*/
.students-table td {
  padding: 12px 15px !important;
  vertical-align: top;
  color: #333;
  line-height: 1.5;
  word-wrap: break-word;
  overflow-wrap: break-word;
  border-bottom: 1px solid #999999;
  border-right: 1px solid #999999; 
  border-left: 1px solid #999999;
}

.name-bold {
  font-weight: 600;
  color: #333;
}

.table-divider {
  border: none;
  height: 1px;
  background-color: #e8edf2;
  margin: 30px auto; /* 居中显示，和容器对齐 */
  width: 900px; /* 分隔线宽度和容器一致 */
}

.page__content,
.main-content {
  margin-bottom: 80px !important;
  padding-bottom: 40px !important;
  max-width: none;
}

.students-table-section:last-of-type {
  margin-bottom: 60px;
}

/* ========== 响应式适配（保留） ========== */
@media (max-width: 920px) {
  .section-container,
  .students-table-section,
  .table-container,
  .table-divider {
    width: calc(100vw - 40px); /* 小屏幕自适应 */
  }
  .concept-card {
    padding: 25px 20px;
  }
  .students-table {
    font-size: 14px;
  }
  .students-table th,
  .students-table td {
    padding: 10px 12px !important;
  }
}
</style>

<div class="section-container">
  <div class="concept-card">
    <div class="concept-content">
      <p>课题组提倡在高效的科研节奏与健康的生活状态之间达成平衡。我们相信，良好的科研产出源于专注与持续，而非无休止的消耗。因此，我们重视规律而充实的工作时间，也希望你能在投入科研时保持高效与自觉，共同营造勤奋踏实的团队氛围。</p>
      
      <p>我们同样注重松弛平等的师生关系与团队文化。导师不会过度施压，但也绝不做所谓的"羊导"。我们相信，真正的充实感来自于对工作的投入与对生活的热爱。因此，我们期待你能在科研时间内保持高效与专注，而闲暇时则挥洒朝气、玩出精彩。课题组会不定期组织爬山、聚餐、轰趴、春秋游等休闲活动，希望同学们在学习工作之余，能够精彩地过好每一天，培养一两项爱好，假期出去走走看看，纵览祖国的大好河山与人文风貌（课题组亦会通过学科竞赛、学术会议等形式支持大家"游学"）。如果你愿意分享生活中的点滴，这里也会是一个愿意倾听的集体。</p>
      
      <p>在这样的环境中，我们见证了团队的持续成长，也收获了扎实的成果：历届研究生毕业时大多有北核以上的论文发表或授权发明专利，在校期间多人荣获国家奖学金、一等奖学金、学术会议最佳论文奖，立项省级科研项目等，多位同学获得智谱、小米等知名科技公司实习机会。这些成果属于每一个为工作倾注心力、也为生活蓄满能量的成员。</p>
      
      <p>我们欢迎有自我驱动力、乐观积极、愿意并肩成长的同学加入。希望同学在读研期间能够保持主动、持续投入，但抱有"我只是想要个学历，别对我那么高要求，周围人都是这么混混的"想法的同学，还请相互放过。读研是一段需要真诚投入的旅程，彼此认同，方能同行。</p>
      
      <div class="callout">
        <p>期待与你一起，认真科研，认真生活。对课题组研究方向感兴趣并认可我们理念的同学，欢迎发送邮件与我联系。</p>
      </div>
    </div>
  </div>
</div>

<div class="students-table-section">
  <h2 class="table-title">指导研究生情况</h2>
  
  <div class="table-container">
    <table class="students-table graduate-table">
      <thead>
        <tr>
          <th>入学年份</th>
          <th>姓名</th>
          <th>硕士论文（研究方向）</th>
          <th>成果与荣誉</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td>2026</td>
          <td style="white-space: nowrap;">陈信<a href="mailto:2472603533@qq.com" class="email-link" title="联系陈信:17889987790@163.com">
            <svg class="email-icon" viewBox="0 0 24 24">
            <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
            </svg>
            </a>
          </td>
          <td>欺诈检测</td>
          <td>一等奖学金</td>
        </tr>
        <tr>
          <td>2026</td>
          <td style="white-space: nowrap;">李远兴<a href="mailto:2472603533@qq.com" class="email-link" title="联系李远兴:2017734149@qq.com">
            <svg class="email-icon" viewBox="0 0 24 24">
            <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
            </svg>
            </a>
          </td>
          <td>视频伪造识别</td>
        </tr>
        <tr>
          <td>2026</td>
          <td style="white-space: nowrap;">戴闯<a href="mailto:2472603533@qq.com" class="email-link" title="联系戴闯:daichuang0521@163.com">
            <svg class="email-icon" viewBox="0 0 24 24">
            <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
            </svg>
            </a>
          </td>
          <td>审计法规检索</td>
        </tr>
        <tr>
          <td>2025</td>
          <td style="white-space: nowrap;">陈梦<a href="mailto:2472603533@qq.com" class="email-link" title="联系陈梦:2472603533@qq.com">
            <svg class="email-icon" viewBox="0 0 24 24">
            <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
            </svg>
            </a>
          </td>
          <td>多模态虚假新闻识别</td>
          <td>一等奖学金</td>
        </tr>
        <tr>
          <td>2025</td>
          <td style="white-space: nowrap;">董闯豪<a href="mailto:3309685780@qq.com" class="email-link" title="联系董闯豪:3309685780@qq.com">
            <svg class="email-icon" viewBox="0 0 24 24">
            <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
            </svg>
            </a>
          </td>
          <td>财务欺诈识别</td>
          <td></td>
        </tr>
        <tr>
          <td>2025</td>
          <td style="white-space: nowrap;">姜伟栋<a href="mailto:1172653091@qq.com" class="email-link" title="联系姜伟栋:1172653091@qq.com">
            <svg class="email-icon" viewBox="0 0 24 24">
            <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
            </svg>
            </a>
          </td>
          <td>谣言早期检测</td>
          <td></td>
        </tr>
        <tr>
          <td>2024</td>
          <td style="white-space: nowrap;">骆茜<a href="mailto:2966493624@qq.com" class="email-link" title="联系骆茜:2966493624@qq.com">
            <svg class="email-icon" viewBox="0 0 24 24">
            <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
            </svg>
            </a>
          </td>
          <td>基于大模型的虚假评论识别</td>
          <td>2026江苏省研究生实践创新计划立项<br>基于评论图语法树与双视图推理的虚假评论检测，计算机科学，北核<br>2025中国大学生服务外包创新创业大赛，国家级三等奖</td>
        </tr>
        <tr>
          <td>2024</td>
          <td style="white-space: nowrap;">刘敏<a href="mailto:2557291142@qq.com" class="email-link" title="联系刘敏:2557291142@qq.com">
            <svg class="email-icon" viewBox="0 0 24 24">
            <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
            </svg>
            </a>
          </td>
          <td>基于RAG的审计发现结论生成</td>
          <td>国家奖学金，一等奖学金<br>2026江苏省研究生实践创新计划立项<br>基于检索增强语言模型的审计发现结论生成研究，数据分析与知识发现，CSSCI<br>2025中国大学生服务外包创新创业大赛，国家级三等奖</td>
        </tr>
        <tr>
          <td>2023</td>
          <td style="white-space: nowrap;">陈宇光<a href="mailto:792424327@qq.com" class="email-link" title="联系陈宇光:792424327@qq.com">
            <svg class="email-icon" viewBox="0 0 24 24">
            <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
            </svg>
            </a>
          </td>
          <td>融合传播结构预测与深度语义理解的社交媒体谣言早期检测研究</td>
          <td>Early Detection of Rumors based on Propagation Prediction in Social Media， Complex & Intelligent Systems， SCI二区<br>2025中国大学生服务外包创新创业大赛，国家级三等奖<br>毕业去向：光轮智能</td>
        </tr>
        <tr>
          <td>2023</td>
          <td style="white-space: nowrap;">尹天祺<a href="mailto:1143330345@qq.com" class="email-link" title="联系尹天祺:1143330345@qq.com">
            <svg class="email-icon" viewBox="0 0 24 24">
            <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
            </svg>
            </a>
          </td>
          <td>考虑模态缺失的社交媒体多模态虚假新闻检测研究</td>
          <td>考虑模态缺失的社交媒体多模态虚假新闻检测研究，计算机学报，中文CCF-A<br>2025中国大学生服务外包创新创业大赛，国家级三等奖<br>毕业去向：弋途科技</td>
        </tr>
        <tr>
          <td>2023</td>
          <td style="white-space: nowrap;">宋昌昊<a href="mailto:1622369820@qq.com" class="email-link" title="联系宋昌昊:1622369820@qq.com">
            <svg class="email-icon" viewBox="0 0 24 24">
            <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
            </svg>
            </a>
          </td>
          <td>基于提示微调与双层注意力的财务舞弊识别研究</td>
          <td>2025江苏省研究生实践创新计划（已结项）<br>融合大模型提示学习与参数高效微调的财务舞弊识别框架，计算机工程与应用，北核<br>2025中国大学生服务外包创新创业大赛，国家级三等奖<br>毕业去向：三新供电</td>
        </tr>
        <tr>
          <td>2022</td>
          <td>魏晨阳</td>
          <td>基于异构信息网络的问答社区欺诈信息检测方法研究</td>
          <td>Enhancing GNN-based CQA Spam Detection: Question-Answer-Pair Perspective with Supervised Neighbor Selection, CBD 2024 Best Student Paper Award<br>毕业去向：九江国泰</td>
        </tr>
        <tr>
          <td>2022</td>
          <td>康钟元</td>
          <td>融合先验知识的科技文献主题识别与演化趋势预测方法研究</td>
          <td>基于先验生命周期的科技文献研究主题发展趋势预测（已录用，北核）<br>毕业去向：中国石化</td>
        </tr>
        <tr>
          <td>2021</td>
          <td>吴海波</td>
          <td>基于深度学习的审计定性依据和审计建议推荐方法</td>
          <td>Learning Problem-to-Suggestion Semantic Mapping for Audit Suggestions Recommendation in Government Audit Reports， Information Sciences， SCI一区， CCF-B<br>毕业去向：会计师事务所</td>
        </tr>
        <tr>
          <td>2019</td>
          <td>许明铭</td>
          <td>基于异质数据融合学习的在线问答社区欺诈检测研究</td>
          <td>Collusive Spam Detection from Chinese Community Question Answering Sites: A Collective Classification Framework， Information Sciences， SCI一区， CCF-B<br>毕业去向：扬州网信办</td>
        </tr>
      </tbody>
    </table>
  </div>
</div>



<div class="students-table-section">
  <h2 class="table-title">指导本科生情况</h2>
  
  <div class="table-container">
    <table class="students-table undergraduate-table">
      <thead>
        <tr>
          <th>年份</th>
          <th>姓名（团队）</th>
          <th>成果</th>
          <th>备注</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td>2025</td>
          <td>陈稳、汪乔羿、钱珉宇、胡汪昊、苏星语</td>
          <td>大学生创新创业训练计划项目、国家级</td>
          <td></td>
        </tr>
        <tr>
          <td>2025</td>
          <td>张倓硕、张璟晗、沈子辰、陈信通、彭贵栓</td>
          <td>大学生创新创业训练计划项目、省级</td>
          <td></td>
        </tr>
        <tr>
          <td>2025</td>
          <td>唐文静、沈诗典、钱秋霖、朱纯瑜、陈笑悦</td>
          <td>中国大学生计算机设计大赛，江苏省三等奖</td>
          <td></td>
        </tr>
        <tr>
          <td>2023</td>
          <td>吴菡玥、李诗音、葛煜琦、徐发、金海涛、苏容锦</td>
          <td>"挑战杯"中国大学生创业计划竞赛，国家铜奖</td>
          <td></td>
        </tr>
        <tr>
          <td>2022</td>
          <td>徐发、李心怡、赵梦颖</td>
          <td>中国大学生计算机设计大赛，全国二等奖、江苏省特等奖</td>
          <td></td>
        </tr>
        <tr>
          <td>2019</td>
          <td>华璇</td>
          <td>蓝桥杯，江苏省一等奖</td>
          <td>南财</td>
        </tr>
        <tr>
          <td>2018</td>
          <td>宛子涵</td>
          <td>蓝桥杯，全国三等奖</td>
          <td>南财</td>
        </tr>
        <tr>
          <td>2017</td>
          <td>沈童</td>
          <td>蓝桥杯，全国三等奖</td>
          <td>南财</td>
        </tr>
        <tr>
          <td>2017</td>
          <td>袁秦盟</td>
          <td>蓝桥杯，全国一等奖</td>
          <td>南财</td>
        </tr>
        <tr>
          <td>2017</td>
          <td>沈童、赵子维、程雯菲</td>
          <td>中国大学生计算机设计大赛，全国三等奖</td>
          <td>南财</td>
        </tr>
      </tbody>
    </table>
  </div>
</div>

<!-- 添加额外的底部间距 -->
<div style="height: 60px; width: 900px; margin: 0 auto;"></div>
