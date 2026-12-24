# 信息系统安全与审计课题组网站

正式网站 https://luzhang-nau.github.io/ 。Jekyll 在构建时从 YAML 和 Markdown 生成静态页面。站内不依赖远程主题、npm 或数据库。

日常操作请读 [网站维护手册](docs/网站维护手册.md)，模板与构建说明见 [技术架构说明](docs/技术架构说明.md)。

指导学生页按内容分类。研究生信息维护在 `_data/graduate_students.yml`，实践创新与学科竞赛记录维护在 `_data/innovation_and_competitions.yml`。仅更新数据时无需改动文档。

## Windows 本地预览

在项目根目录运行 `./scripts/preview.ps1`，完成数据检查、构建和站内资源检查后会打开离线首页。只检查数据可运行 `./scripts/check.ps1`。

新电脑安装 Git、Python 3.10+ 和带 Devkit 的 Ruby 3.2，再运行 `gem install bundler` 与 `bundle install`。也可用 `bundle exec jekyll serve` 进行实时预览。请勿直接修改 _site、local 或提交原始演示稿。

## 版权

保留原仓库 LICENSE。样式沿用 Academic Pages 与 Minimal Mistakes，图标使用 Font Awesome Free 6.7.2、Academicons。详见技术说明。
