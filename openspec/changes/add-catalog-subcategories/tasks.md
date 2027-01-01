# Tasks

## 1. Document (8 records)

- [x] 1.1 Add `subcategory: "Static Site Generator"` to the 5 generator records: `docsifyjs/docsify` (`tools/docsifyjs-docsify.md`), `meta/docusaurus`, `mkdocs/mkdocs`, `rust-lang/mdBook`, `zensical/zensical`. Verify: `grep -l 'subcategory: "Static Site Generator"' tools/*.md | wc -l` returns 5.
- [x] 1.2 Add `subcategory: "Documentation Platform"` to the 3 platform records: `GitbookIO/gitbook`, `outline/outline`, `siyuan-note/siyuan`. Verify: `grep -l 'subcategory: "Documentation Platform"' tools/*.md | wc -l` returns 3.
- [x] 1.3 Validate and commit the `Document` group, then push. Verify: `python3 scripts/build_readme.py --validate` exits 0, and after the `update-readme.yml` run `README.md` shows both new `Document` subcategory headings.

## 2. DevOps (33 records)

- [x] 2.1 Add `subcategory: "Container Management"` to the 12 container UI/panel records: `1Panel-dev/1Panel`, `AmoabaKelvin/logdeck`, `Finsys/dockhand`, `getarcaneapp/arcane`, `louislam/dockge`, `ZingerLittleBee/dockerman.app`, `moghtech/komodo`, `portainer/portainer`, `rancher/rancher`, `swarmpit/swarmpit`, `Yacht-sh/Yacht`, `mikkovihonen/quadletman`. Verify: `grep -l 'subcategory: "Container Management"' tools/*.md | wc -l` returns 12.
- [x] 2.2 Add `subcategory: "Deployment"` to `coollabsio/coolify`, `Dokploy/dokploy`, `kimdre/doco-cd`, `vercel/vercel`, `dyrector-io/dyrectorio`. Verify: the five records carry `subcategory: "Deployment"` and validation passes.
- [x] 2.3 Add `subcategory: "Local Development"` to `ddev/ddev`, `ministackorg/ministack`, `kool-dev/kool`. Verify: the three records carry `subcategory: "Local Development"` and validation passes.
- [x] 2.4 Add `subcategory: "Web Server"` to `caddyserver/caddy` and `nginx/nginx`, reusing the existing subcategory. Verify: `grep -l 'subcategory: "Web Server"' tools/*.md | wc -l` returns 2.
- [x] 2.5 Add the remaining single-record subcategories: `Process Manager` (`Unitech/pm2`), `Container Runtime` (`libracoder/kiri`), `Tunnel` (`andydunstall/piko`), `Cloud` (`fujiwara/awslim`, reusing the existing name), `Application` (`galette/docker`). Verify: `python3 scripts/build_readme.py --validate` exits 0 and no `DevOps` record lacks a subcategory (33/33 done).
- [x] 2.6 Validate and commit the `DevOps` group, then push. Verify: after the workflow run, `README.md` shows the new `DevOps` subcategory headings.

## 3. Utils (35 records)

- [x] 3.1 Add `subcategory: "Diagram"` to `excalidraw/excalidraw`, `xyflow/xyflow`, and `laurent512/opencalque`. Verify: all three records carry the subcategory and validation passes.
- [x] 3.2 Add `subcategory: "Presentation"` to `hakimel/reveal.js`, `slidevjs/slidev`, `gitbrent/PptxGenJS`, `typst/typst`. Verify: `grep -l 'subcategory: "Presentation"' tools/*.md | wc -l` returns 4.
- [x] 3.3 Add `subcategory: "Date/Time"` to `iamkun/dayjs` and `moment/moment`. Verify: both records carry the subcategory and validation passes.
- [x] 3.4 Add `subcategory: "Animation"` to `juliangarnier/anime` and `mrdoob/three.js`. Verify: both records carry the subcategory and validation passes.
- [x] 3.5 Add `subcategory: "Development Tools"` to `ohmyzsh/ohmyzsh`, `storybookjs/storybook`, `n8n-io/n8n`. Verify: `grep -l 'subcategory: "Development Tools"' tools/*.md | wc -l` returns 3.
- [x] 3.6 Add the remaining records: `Video` (`remotion-dev/remotion`, existing), `API Client` (`mailtrap/mailtrap-nodejs`, existing), `Project Management` (`igorsyrbu/openboard`, existing), `Network Tools` (`SinaXhpm/Echoes`), `Badges` (`badges/shields`), `Resources` (`ripienaar/free-for-dev`). Verify: no `Utils` record lacks a subcategory (35/35 done).
- [x] 3.7 Rename `subcategory: "Scaping/Crawling"` to `subcategory: "Scraping/Crawling"` on `d4vinci-scrapling.md`. Verify: `grep -rn 'Scaping' tools/` returns nothing.
- [x] 3.8 Validate and commit the `Utils` group, then push. Verify: after the workflow run, `README.md` shows the new `Utils` subcategory headings and no `Scaping` typo.

## 4. Backend (14 records)

- [x] 4.1 Add `subcategory: "Web Framework"` to the 12 framework records: `expressjs/express`, `fastify/fastify`, `honojs/hono`, `nestjs/nest`, `elysiajs/elysia`, `feathersjs/feathers`, `rwf2/Rocket`, `laravel/laravel`, `yiisoft/yii2`, `meteor/meteor`, `anomalyco/sst`, `redwoodjs/graphql`. Verify: `grep -l 'subcategory: "Web Framework"' tools/*.md | wc -l` returns 12.
- [x] 4.2 Add `subcategory: "API Gateway"` to `Kong/kong` and `subcategory: "Static Site Generator"` to `gatsbyjs/gatsby`. Verify: both records carry their subcategory and validation passes.
- [x] 4.3 Validate and commit the `Backend` group, then push. Verify: after the workflow run, `README.md` shows the new `Backend` subcategory headings.

## 5. Security (1 record)

- [x] 5.1 Add `subcategory: "Cryptography"` to `bee-san/Ciphey`. Verify: `grep -l 'subcategory: "Cryptography"' tools/*.md | wc -l` returns 1 and validation passes. (Already done earlier — `bee-san-ciphey.md` already carries `subcategory: "Cryptography"`.)
- [x] 5.2 Validate and commit the `Security` group, then push. Verify: after the workflow run, `README.md` shows the `Security → Cryptography` heading.

## 6. Final verification

- [x] 6.1 Confirm every category except `Reference` is fully subcategorized. Verify: a scan of `tools/*.md` reports 0 records without `subcategory` outside `Reference`, and `python3 scripts/build_readme.py --validate` exits 0 with 276 records in 13 categories.

## Workflow follow-up

- Commit and push each group directly to `develop`; no PR is needed for catalog data changes.
- Let `update-readme.yml` refresh `README.md` after each push; do not regenerate it by hand.
- Archive this change once all groups are pushed and verified.