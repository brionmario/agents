# WSO2 and Asgardeo rules

These apply to PRs in WSO2 and Asgardeo repos.

## Headers

- [must] New source files start with the WSO2 Apache header, in the comment syntax of the file type:
  ```
  /**
   * Copyright (c) <year>, WSO2 LLC. (https://www.wso2.com).
   *
   * WSO2 LLC. licenses this file to you under the Apache License,
   * Version 2.0 (the "License"); you may not use this file except
   * in compliance with the License.
   * ...
   */
  ```
- [must] Private repos use the header the rest of the repo already uses, not the Apache one.
- [should] The company is "WSO2 LLC." (not "WSO2 Inc.") for files created in 2023 or later. Existing files keep their original year.

## identity-apps family conventions

These cover identity-apps (the console and my account) and the products built on it.

- [should] Component props interfaces extend `IdentifiableComponentInterface` (or `TestableComponentInterface` in older code). Components set `data-componentid`, defaulting to the component's kebab-case name, and pass suffixed ids to their children.
- [should] File names are kebab-case.
- [should] Reuse `@wso2is/react-components`, `@wso2is/core` and Oxygen UI components before building new ones.
- [should] Feature flags go through the feature dictionary (`AppConstants.FEATURE_DICTIONARY`) and `deployment.config.json`, not hardcoded checks.
- [should] Errors from API calls dispatch an `addAlert` with translated description and message, and throw the project's exception type (`IdentityAppsApiException`).
- [should] Product names come from the `productName` config, and tenant names from the existing tenant constants (`SUPER_TENANT_DOMAIN_NAME`).
- [should] Fixes that also apply upstream are sent to `identity-apps` too, or a follow-up is linked.
