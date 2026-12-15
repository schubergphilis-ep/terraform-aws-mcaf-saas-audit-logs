# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [1.3.4](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v1.3.3...v1.3.4) (2026-12-15)


### 🐛 Fixes

* keep source settings known when api_token is unknown at plan time ([#21](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/issues/21)) ([791dd04](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/791dd04150f42ba29d9627b30eb93ca59078d872))

## [1.3.3](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v1.3.2...v1.3.3) (2026-12-09)


### Miscellaneous

* bump dependencies ([#20](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/issues/20)) ([df85066](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/df85066f9843ceb69a8217ea2ad136a3bf9437a7))

## [1.3.2](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v1.3.1...v1.3.2) (2026-11-12)


### 🐛 Fixes

* truncate bucket base name to fit the access logs bucket names ([#18](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/issues/18)) ([7af64ed](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/7af64ed4b6bcc7cfc71507a5bdc6898fdeb03501))

## [1.3.1](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v1.3.0...v1.3.1) (2026-10-26)


### 🐛 Fixes

* pin certifi to 2026.10.23 in lambda requirements ([#16](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/issues/16)) ([c9903ba](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/c9903ba6533d77da0bfaef06d43a72389a5a1bda))

## [1.3.0](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v1.2.1...v1.3.0) (2026-10-08)


### 🚀 Features

* lambda bucket access logs ([#14](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/issues/14)) ([608a12a](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/608a12a083d661829f3912f83c7f4fa4d8bfa92c))

## [1.2.1](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v1.2.0...v1.2.1) (2026-08-13)


### 🐛 Fixes

* add tags to kms key resource ([#12](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/issues/12)) ([0318079](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/03180797f4ee510a689cd9ac2a0a2ffa9eaed648))

## [1.2.0](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v1.1.1...v1.2.0) (2026-08-12)


### 🚀 Features

* create kms key for encrypting resources created by the module ([#10](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/issues/10)) ([1105292](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/110529282368959beb6ae740ac14ed2b214eecb5))

## [1.1.1](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v1.1.0...v1.1.1) (2026-08-05)


### 🐛 Fixes

* fix kms key dependency issue ([#8](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/issues/8)) ([4064f79](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/4064f792095bb118f048090d58d44301e5337890))

## [1.1.0](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v1.0.0...v1.1.0) (2026-08-04)


### 🚀 Features

* replace cloudwatch event rule with eventbridge scheduler ([#6](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/issues/6)) ([821a511](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/821a511b7b1f5ecec826bd03ef2caef8ddeeaa26))

## [1.0.0](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.3.9...v1.0.0) (2026-07-30)


### ⚠ BREAKING CHANGES

* add region support ([#4](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/issues/4))

### 🚀 Features

* add region support ([#4](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/issues/4)) ([c13eb2f](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/c13eb2ff07386413e90441c0d5ce13dece246656))

## [0.3.9](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.3.8...v0.3.9) (2026-07-07)


### 🐛 Fixes

* migrate MCAF module sources ([#2](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/issues/2)) ([8444323](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/8444323ff39e6c3b9e33640f500cb1f3dd58dd4c))

## [0.3.8](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.3.7...v0.3.8) (2026-06-26)

## [0.3.7](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.3.6...v0.3.7) (2026-03-09)


### 🐛 Fixes

* trigger lambda artifact update flows ([#13](https://github.com/schubergphilis/terraform-aws-mcaf-saas-audit-logs/pull/13)) ([98bb9f2](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/98bb9f22034ff695fd5b36acb1b0e9fdf6cfd1c3))

## [0.3.6](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.3.5...v0.3.6) (2026-03-09)


### 🐛 Fixes

* remove pip from lambda artifact ([#12](https://github.com/schubergphilis/terraform-aws-mcaf-saas-audit-logs/pull/12)) ([1448f6f](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/1448f6fad8f4821334031653182f1291ae142c37))
* remove pip from lambda artifact ([#12](https://github.com/schubergphilis/terraform-aws-mcaf-saas-audit-logs/pull/12)) ([1448f6f](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/1448f6fad8f4821334031653182f1291ae142c37))

## [0.3.5](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.3.4...v0.3.5) (2025-10-01)


### 🐛 Fixes

* Adding exponential backoff for Terraform rate limit errors with max retry ([#11](https://github.com/schubergphilis/terraform-aws-mcaf-saas-audit-logs/pull/11)) ([530d145](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/530d145163c7133234acac7f7c3488039fe84ece))

## [0.3.4](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.3.3...v0.3.4) (2025-09-15)


### 🐛 Fixes

* Adding code to handle rate limit HTTP 429 errors from Terraform API ([#10](https://github.com/schubergphilis/terraform-aws-mcaf-saas-audit-logs/pull/10)) ([5b4704d](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/5b4704d62d79a316cacf71b66fd3a0c659345b81))

## [0.3.3](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.3.2...v0.3.3) (2025-09-05)


### 🐛 Fixes

* bug: Removing old packages before packaging ([#9](https://github.com/schubergphilis/terraform-aws-mcaf-saas-audit-logs/pull/9)) ([82c7634](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/82c763475a264e5f4901a518a88354c2bf8975fb))

## [0.3.2](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.3.1...v0.3.2) (2025-09-05)


### 🐛 Fixes

* bug: Adding source_hash to trigger s3 object upload on code changes ([#8](https://github.com/schubergphilis/terraform-aws-mcaf-saas-audit-logs/pull/8)) ([e04c0c8](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/e04c0c85e58f89ce896a50c96bc3435bbf09f824))

## [0.3.1](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.3.0...v0.3.1) (2025-08-29)


### 🐛 Fixes

* security: Upgrading requests to fix CVE-2025-50182 and CVE-2024-47081 ([#7](https://github.com/schubergphilis/terraform-aws-mcaf-saas-audit-logs/pull/7)) ([088b22d](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/088b22d99a560a224e2b586ec351e65d682bd5d9))

## [0.3.0](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.2.1...v0.3.0) (2025-07-08)

## [0.2.1](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.2.0...v0.2.1) (2025-06-24)


### 🐛 Fixes

* allowing for aws provider version higher than 6 ([#5](https://github.com/schubergphilis/terraform-aws-mcaf-saas-audit-logs/pull/5)) ([361bba2](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/361bba2d5346872250eed1f472865996a031e3a1))

## [0.2.0](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.1.1...v0.2.0) (2025-02-14)


### 🐛 Fixes

* Set the lambda runtime to 3.13 per default and updated the lambda libraries to latest versions ([#4](https://github.com/schubergphilis/terraform-aws-mcaf-saas-audit-logs/pull/4)) ([db50fce](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/db50fce51f64bc029fe72f15a66729edddb8e46c))

## [0.1.1](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/compare/v0.1.0...v0.1.1) (2024-08-14)


### 🐛 Fixes

* Deploy lambdas using pre-built packages ([#2](https://github.com/schubergphilis/terraform-aws-mcaf-saas-audit-logs/pull/2)) ([0ed384c](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/0ed384c49770113a9471381f80904a60cd046d5c))

## 0.1.0 (2024-08-12)


### 🚀 Features

* First version ([#1](https://github.com/schubergphilis/terraform-aws-mcaf-saas-audit-logs/pull/1)) ([9c74daf](https://github.com/schubergphilis-ep/terraform-aws-mcaf-saas-audit-logs/commit/9c74daff485980568177d0d8c15ae5c2cc132c73))
