# 产品设计素材示例：会员积分兑换

## 1. 产品目标与用户场景

- 目标用户：已登录会员用户。
- 核心场景：用户在会员中心查看可兑换权益，并使用积分兑换心仪权益。
- 产品目标：让用户清楚知道自己能换什么、需要消耗多少积分、兑换后会发生什么，并在失败时知道下一步怎么做。

## 2. 做 / 不做边界

### 本次要做

- 展示可兑换权益列表；
- 展示权益详情与兑换条件；
- 支持用户发起兑换并二次确认；
- 展示处理中、成功、失败等结果反馈；
- 提供积分不足、权益兑完等场景下的可见提示。

### 本次不做

- 不覆盖运营后台创建权益；
- 不覆盖积分获取任务系统；
- 不覆盖退款或撤销兑换；
- 不覆盖多端体验差异细化。

## 3. 功能定义

- 用户可在会员中心进入“积分兑换”页面。
- 用户可浏览权益卡片，查看所需积分、剩余数量和权益简介。
- 用户点击权益后可查看兑换说明、使用限制和兑换后结果。
- 用户点击“立即兑换”后进入确认步骤。
- 确认后页面进入处理中，并在结果明确后展示成功或失败反馈。
- 当积分不足、权益已兑完或当前无权限兑换时，页面直接展示原因与可执行下一步。

## 4. 用户流程

1. 用户进入会员中心并打开“积分兑换”。
2. 用户浏览权益列表，选择目标权益。
3. 用户查看权益详情、所需积分与使用说明。
4. 用户点击“立即兑换”，进入确认弹窗。
5. 用户确认后看到处理中状态。
6. 如果兑换成功，用户看到成功反馈和后续使用入口。
7. 如果兑换失败，用户看到失败原因，并可返回列表、重新尝试或查看获取积分方式。
8. 用户也可以在确认前取消并返回详情页继续查看其他权益。

## 5. 页面与交互预期

- 列表页需要突出用户当前积分、权益分类和剩余可兑状态。
- 详情页需要突出权益价值、使用说明、积分消耗与风险提示。
- 确认弹窗需要再次说明积分消耗和兑换后结果不可撤销。
- 处理中状态需要阻止重复提交，并告诉用户可稍后查看结果。
- 成功态需要告诉用户权益已发放到哪里，以及下一步去哪使用。
- 失败态需要明确原因，并提供返回列表或获取积分入口。

## 6. HTML 原型

以下原型用于表达产品预期、流程关系、页面结构、关键交互和状态反馈，不代表最终视觉稿或前端实现方案。

```html
<!doctype html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>会员积分兑换原型</title>
  <style>
    * { box-sizing: border-box; }
    body {
      margin: 0;
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
      background: #f5f7fb;
      color: #1f2937;
      line-height: 1.5;
    }
    .page {
      max-width: 1280px;
      margin: 0 auto;
      padding: 24px;
    }
    .hero,
    .flow-note,
    .screen,
    .state-panel,
    .design-note {
      background: #fff;
      border: 1px solid #dbe3f0;
      border-radius: 16px;
      padding: 20px;
      margin-bottom: 20px;
      box-shadow: 0 8px 24px rgba(15, 23, 42, 0.04);
    }
    .hero h1,
    .screen h2,
    .state-panel h2,
    .flow-note h2 {
      margin-top: 0;
    }
    .badge {
      display: inline-block;
      padding: 4px 10px;
      border-radius: 999px;
      background: #eef2ff;
      color: #4338ca;
      font-size: 12px;
      margin-right: 8px;
    }
    .layout {
      display: grid;
      grid-template-columns: 1.1fr 0.9fr;
      gap: 20px;
    }
    .cards {
      display: grid;
      grid-template-columns: repeat(2, minmax(0, 1fr));
      gap: 16px;
      margin-top: 16px;
    }
    .card {
      border: 1px solid #dbe3f0;
      border-radius: 14px;
      padding: 16px;
      background: #fafcff;
    }
    .card h3 { margin: 0 0 8px; }
    .muted { color: #6b7280; }
    .points {
      font-size: 24px;
      font-weight: 700;
      margin: 8px 0;
    }
    .button-row {
      display: flex;
      gap: 12px;
      flex-wrap: wrap;
      margin-top: 16px;
    }
    button {
      border: 0;
      border-radius: 10px;
      padding: 10px 16px;
      font-size: 14px;
      cursor: default;
    }
    .primary { background: #2563eb; color: #fff; }
    .secondary { background: #e5e7eb; color: #111827; }
    .disabled { background: #d1d5db; color: #6b7280; }
    .interaction-note,
    .note-text {
      margin-top: 10px;
      font-size: 13px;
      color: #4b5563;
    }
    .modal {
      border: 1px dashed #94a3b8;
      border-radius: 14px;
      padding: 16px;
      margin-top: 16px;
      background: #f8fafc;
    }
    .state-grid {
      display: grid;
      grid-template-columns: repeat(3, minmax(0, 1fr));
      gap: 16px;
      margin-top: 16px;
    }
    .state-card {
      border: 1px solid #dbe3f0;
      border-radius: 14px;
      padding: 16px;
      background: #fafcff;
    }
    ul, ol { padding-left: 20px; }
    @media (max-width: 960px) {
      .layout, .cards, .state-grid { grid-template-columns: 1fr; }
    }
  </style>
</head>
<body>
  <main class="page">
    <section class="hero">
      <span class="badge">产品设计素材示例</span>
      <span class="badge">会员积分兑换</span>
      <h1>会员积分兑换</h1>
      <p>目标是让用户理解可兑换权益、积分消耗和兑换结果，减少误操作，并在失败时知道下一步该做什么。</p>
    </section>

    <section class="flow-note">
      <h2>流程位置</h2>
      <ol>
        <li>用户进入会员中心</li>
        <li>浏览积分兑换列表</li>
        <li>查看权益详情并确认兑换</li>
        <li>查看处理中或兑换结果</li>
      </ol>
      <p>当前原型展示第 2-4 步的页面预期。</p>
    </section>

    <section class="layout">
      <section class="screen">
        <h2>页面一：积分兑换列表</h2>
        <p class="muted">展示当前积分、可兑换权益和剩余数量，帮助用户快速判断是否值得兑换。</p>
        <div class="points">当前积分：680</div>
        <div class="cards">
          <article class="card">
            <h3>视频会员月卡</h3>
            <p>所需积分：500</p>
            <p>剩余数量：128</p>
            <p class="muted">兑换后发放到当前账号</p>
            <div class="button-row">
              <button class="primary">查看详情</button>
            </div>
            <p class="interaction-note">点击后进入详情页，继续确认兑换条件。</p>
          </article>
          <article class="card">
            <h3>咖啡券</h3>
            <p>所需积分：900</p>
            <p>剩余数量：42</p>
            <p class="muted">当前积分不足，仍可查看详情</p>
            <div class="button-row">
              <button class="disabled">积分不足</button>
            </div>
            <p class="interaction-note">用户可看到不足原因，并从详情页查看获取积分方式。</p>
          </article>
        </div>
        <aside class="design-note">
          <strong>设计说明：</strong>
          列表页优先展示“我有多少积分”和“要花多少积分”，让用户在进入详情前先完成初步筛选。
        </aside>
      </section>

      <section class="screen">
        <h2>页面二：权益详情与确认</h2>
        <p>视频会员月卡</p>
        <ul>
          <li>所需积分：500</li>
          <li>发放方式：兑换成功后直接到账</li>
          <li>使用限制：7 天内需激活</li>
        </ul>
        <div class="button-row">
          <button class="secondary">返回列表</button>
          <button class="primary">立即兑换</button>
        </div>
        <p class="interaction-note">点击“立即兑换”后进入确认弹窗，用户确认后页面展示处理中状态。</p>

        <div class="modal">
          <h3>确认兑换</h3>
          <p>点击确认后将消耗 500 积分，兑换成功后不可撤销，请确认是否继续。</p>
          <div class="button-row">
            <button class="secondary">取消</button>
            <button class="primary">确认兑换</button>
          </div>
          <p class="note-text">这里强调积分消耗和不可撤销，是为了降低误操作和售后争议。</p>
        </div>
      </section>
    </section>

    <section class="state-panel">
      <h2>状态展示</h2>
      <div class="state-grid">
        <article class="state-card">
          <h3>等待态</h3>
          <p>确认兑换后展示“正在处理，请稍后查看结果”，并禁用再次提交。</p>
        </article>
        <article class="state-card">
          <h3>成功态</h3>
          <p>展示“兑换成功”，说明权益已发放到当前账号，并提供“去查看权益”入口。</p>
        </article>
        <article class="state-card">
          <h3>错误态</h3>
          <p>积分不足时展示原因，并提供“返回列表”或“查看获取积分方式”入口。</p>
        </article>
        <article class="state-card">
          <h3>空态</h3>
          <p>当前暂无可兑换权益，提示稍后再来或查看积分规则。</p>
        </article>
        <article class="state-card">
          <h3>边界态</h3>
          <p>用户重复点击确认时，只保留一次有效结果，页面持续显示处理中状态。</p>
        </article>
        <article class="state-card">
          <h3>售罄态</h3>
          <p>权益刚好兑完时，详情页展示“已兑完”，不允许继续提交，并建议返回列表查看其他权益。</p>
        </article>
      </div>
    </section>
  </main>
</body>
</html>
```

## 7. 状态、异常与边界

- 正常态：用户积分足够，确认兑换后成功获得权益。
- 等待态：兑换处理中，页面提示稍后查看结果，且不允许重复提交。
- 空态：当前无可兑换权益，页面说明原因并给出后续入口。
- 错误态：积分不足、系统暂时无法完成兑换时，页面说明原因与下一步。
- 边界态：权益在用户确认前后售罄、用户重复点击、权限变化导致不可兑换。

## 8. 用户可感知的非功能性要求

- 用户提交后应立即看到处理中反馈；
- 重复点击不应让用户误以为发起了多次兑换；
- 页面中的积分、权益名称和结果文案保持一致；
- 不可逆操作必须有确认提示；
- 权限受限时，用户应看到明确原因而不是空白失败。

## 9. 验收口径

- 当用户积分足够且权益可兑换时，用户可完成兑换并看到成功结果。
- 当用户积分不足时，页面展示不足原因，并提供返回列表或获取积分入口。
- 当权益已兑完时，页面展示“已兑完”，且用户不能继续提交兑换。
- 当用户确认兑换后，页面展示处理中状态，并阻止重复提交。
- 当兑换失败时，页面展示失败原因和可执行下一步。

## 10. 待确认项

| 待确认问题 | 影响范围 | 建议确认人 |
|---|---|---|
| 兑换成功后，默认跳转到权益详情，还是停留在结果页并提供入口？ | 成功态流程、结果页设计、后续使用路径 | 产品经理、设计师 |
| 积分获取入口是否由当前产品负责提供，还是仅跳转到积分规则说明？ | 失败态引导、页面入口范围、跨模块协同 | 产品经理、业务负责人 |
| 权益发放失败时，是否需要额外提示预计恢复时间？ | 失败态文案、用户预期管理、客服协同 | 产品经理、客服负责人 |

## 11. 面向团队沟通的说明

这份素材适合作为 PM 整理正式 PRD 与组织方案评审的基础。HTML 原型重点用于帮助研发、设计、测试快速理解页面结构、关键交互、状态反馈和异常处理预期，不用于表达前端实现方案。
