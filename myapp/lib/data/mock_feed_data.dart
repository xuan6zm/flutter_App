import '../models/feed_item.dart';

const sampleVideoUrl =
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4';

const sampleVideoUrl2 =
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4';

const sampleVideoUrl3 =
    'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4';

final mockBanners = [
  const BannerItem(
    id: 'b1',
    title: '2026 科技趋势前瞻',
    subtitle: '人工智能 · 新能源 · 太空探索',
    colorValue: 0xFF1565C0,
    topicId: 'topic-tech',
  ),
  const BannerItem(
    id: 'b2',
    title: '全国两会热点解读',
    subtitle: '政策速递 · 民生关注',
    colorValue: 0xFFC62828,
    topicId: 'topic-policy',
  ),
  const BannerItem(
    id: 'b3',
    title: '春季出行攻略',
    subtitle: '赏花胜地 · 小众路线',
    colorValue: 0xFF2E7D32,
    topicId: 'topic-travel',
  ),
];

final mockFeedItems = [
  FeedItem(
    id: 'n1',
    title: '国产大飞机再获海外订单，航空产业链迎来新机遇',
    summary: '业内人士称，此次订单将带动上下游配套企业加速扩产……',
    source: '财经观察',
    publisherId: 'pub-finance',
    publishTime: '2小时前',
    readCount: '12.8万',
    commentCount: '326',
    videoUrl: sampleVideoUrl,
    thumbnailColor: 0xFF5C6BC0,
    bodyParagraphs: [
      '【占位】据多家媒体报道，国产大飞机项目在海外市场再下一城，新签多项长期合作协议。',
      '分析师指出，发动机、航电、复合材料等细分领域有望率先受益，相关上市公司已披露扩产计划。',
      '不过行业也提醒，交付节奏与适航认证仍是短期需要关注的不确定性因素。',
    ],
  ),
  FeedItem(
    id: 'n2',
    title: '多地出台楼市新政，刚需购房成本有望进一步下降',
    summary: '降低首付比例、提高公积金贷款额度成为本轮政策共性……',
    source: '地产周刊',
    publisherId: 'pub-estate',
    publishTime: '3小时前',
    readCount: '9.6万',
    commentCount: '512',
    videoUrl: sampleVideoUrl2,
    thumbnailColor: 0xFF00897B,
    bodyParagraphs: [
      '【占位】本周已有超过十个城市发布房地产优化措施，重点面向首套及改善型需求。',
      '当地住建部门表示，将与金融机构协同，加快“认房不认贷”等政策落地。',
      '市场端反馈，部分楼盘到访量回升，但成交转化仍需要时间观察。',
    ],
  ),
  FeedItem(
    id: 'n3',
    title: '新能源汽车销量创新高，充电桩建设提速',
    summary: '一季度渗透率突破四成，高速服务区补能体验持续改善……',
    source: '汽车前沿',
    publisherId: 'pub-auto',
    publishTime: '5小时前',
    readCount: '15.2万',
    commentCount: '891',
    videoUrl: sampleVideoUrl3,
    thumbnailColor: 0xFFEF6C00,
    bodyParagraphs: [
      '【占位】行业协会最新数据显示，新能源汽车零售销量同比大幅增长。',
      '充电基础设施方面，大功率快充桩占比提升，多家运营商宣布跨省互通结算。',
      '消费者调研显示，续航焦虑有所缓解，但三四线城市补能网络仍需加强。',
    ],
  ),
  FeedItem(
    id: 'n4',
    title: 'AI 助手走进课堂，教育部门发布使用指引',
    summary: '强调辅助教学定位，严禁直接替代作业与考试评判……',
    source: '教育日报',
    publisherId: 'pub-edu',
    publishTime: '6小时前',
    readCount: '7.3万',
    commentCount: '204',
    videoUrl: sampleVideoUrl,
    thumbnailColor: 0xFF7B1FA2,
    bodyParagraphs: [
      '【占位】多所学校试点将生成式 AI 用于备课与答疑，教师培训同步展开。',
      '主管部门明确要求，学生个人信息不得上传至未备案平台。',
      '专家呼吁，在提升效率的同时需保留思辨与写作基本功训练。',
    ],
  ),
  FeedItem(
    id: 'n5',
    title: '欧冠八强出炉：豪门对决引热议，夺冠赔率更新',
    summary: '抽签结果出炉后，球迷热议经典宿敌再度相遇……',
    source: '体育快讯',
    publisherId: 'pub-sports',
    publishTime: '8小时前',
    readCount: '21.4万',
    commentCount: '1.2万',
    videoUrl: sampleVideoUrl2,
    thumbnailColor: 0xFF3949AB,
    bodyParagraphs: [
      '【占位】本赛季欧冠淘汰赛对阵已全部确定，多场焦点战引发社交媒体刷屏。',
      '博彩公司随即调整夺冠赔率，卫冕冠军仍被视作热门之一。',
      '伤病情况或成为变数，各队主力中卫伤情值得关注。',
    ],
  ),
  FeedItem(
    id: 'n6',
    title: '春季流感防控提示发布，专家建议做好个人防护',
    summary: '勤洗手、常通风、出现症状及时就医……',
    source: '健康时报',
    publisherId: 'pub-health',
    publishTime: '昨天',
    readCount: '5.8万',
    commentCount: '97',
    videoUrl: sampleVideoUrl3,
    thumbnailColor: 0xFF00838F,
    bodyParagraphs: [
      '【占位】疾控部门提醒，春季仍是呼吸道传染病高发期。',
      '医疗机构已加强发热门诊接诊能力，重点人群可咨询接种建议。',
      '学校与养老机构被要求落实晨检与通风消毒制度。',
    ],
  ),
  FeedItem(
    id: 'n7',
    title: '网红城市文旅爆火背后：如何避免“一哄而上”',
    summary: '专家呼吁平衡短期流量与长期口碑，做好服务配套……',
    source: '文旅观察',
    publisherId: 'pub-travel',
    publishTime: '昨天',
    readCount: '11.1万',
    commentCount: '445',
    videoUrl: sampleVideoUrl,
    thumbnailColor: 0xFF6D4C41,
    bodyParagraphs: [
      '【占位】多地文旅局长出镜推介，短视频平台带动客流显著增长。',
      '部分城市出现住宿涨价、排队过长等问题，引发游客吐槽。',
      '学者建议，应建立客流预警机制，提升接待能力与文明旅游水平。',
    ],
  ),
  FeedItem(
    id: 'n8',
    title: '程序员转行做咖啡？小众职业赛道观察',
    summary: '副业经济兴起，年轻人尝试多元收入来源……',
    source: '职场研究所',
    publisherId: 'pub-career',
    publishTime: '2天前',
    readCount: '4.2万',
    commentCount: '188',
    videoUrl: sampleVideoUrl2,
    thumbnailColor: 0xFF455A64,
    bodyParagraphs: [
      '【占位】采访显示，部分互联网从业者选择降频主业、发展技能型副业。',
      '律师提醒，兼职创业需注意劳动合同与竞业限制条款。',
      '成功案例背后往往有长期积累，盲目跟风仍需理性。',
    ],
  ),
];

const mockTopics = {
  'topic-tech': (
    title: '2026 科技趋势前瞻',
    description: '【占位专题】聚焦人工智能、量子计算、商业航天等领域的关键进展与产业机会。',
    tags: ['人工智能', '新能源', '商业航天'],
  ),
  'topic-policy': (
    title: '全国两会热点解读',
    description: '【占位专题】汇总民生、经济、法治等领域政策解读，持续更新权威评论。',
    tags: ['民生', '经济', '法治'],
  ),
  'topic-travel': (
    title: '春季出行攻略',
    description: '【占位专题】赏花、徒步、亲子游路线推荐，附交通与住宿实用贴士。',
    tags: ['赏花', '徒步', '亲子'],
  ),
};

const mockPublishers = {
  'pub-finance': (
    name: '财经观察',
    bio: '【占位】专注宏观经济与公司财报解读，每日更新市场快评。',
    fans: '128万粉丝',
  ),
  'pub-estate': (
    name: '地产周刊',
    bio: '【占位】跟踪楼市政策与土地市场，提供置业参考信息。',
    fans: '86万粉丝',
  ),
  'pub-auto': (
    name: '汽车前沿',
    bio: '【占位】新能源汽车、智能驾驶与产业链深度报道。',
    fans: '203万粉丝',
  ),
  'pub-edu': (
    name: '教育日报',
    bio: '【占位】基础教育、职业教育与政策动态一站式获取。',
    fans: '54万粉丝',
  ),
  'pub-sports': (
    name: '体育快讯',
    bio: '【占位】足球、篮球、综合赛事资讯与数据点评。',
    fans: '312万粉丝',
  ),
  'pub-health': (
    name: '健康时报',
    bio: '【占位】公共卫生、用药科普与权威健康提醒。',
    fans: '97万粉丝',
  ),
  'pub-travel': (
    name: '文旅观察',
    bio: '【占位】城市文旅、非遗与消费升级趋势观察。',
    fans: '61万粉丝',
  ),
  'pub-career': (
    name: '职场研究所',
    bio: '【占位】招聘趋势、职业发展与劳动权益相关资讯。',
    fans: '45万粉丝',
  ),
};
