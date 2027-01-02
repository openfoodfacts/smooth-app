# Changelog

## [4.26.0](https://github.com/openfoodfacts/smooth-app/compare/v4.25.0...v4.26.0) (2027-01-02)


### 🚀 Features

* 5868 - bottom sheets for creating, renaming and deleting a list ([#8115](https://github.com/openfoodfacts/smooth-app/issues/8115)) ([635a982](https://github.com/openfoodfacts/smooth-app/commit/635a982372d5a17578e95336c276e55a46049adf))
* 6972 - track the settings search queries (with the number of results) ([#8135](https://github.com/openfoodfacts/smooth-app/issues/8135)) ([d7b7b3f](https://github.com/openfoodfacts/smooth-app/commit/d7b7b3f23b3906bc171a6eee6919a5e1051f4d54))


### 🐛 Bug Fixes

* 5096 - do not suggest items that are already selected in autocompletes ([#8251](https://github.com/openfoodfacts/smooth-app/issues/8251)) ([7f6f2c3](https://github.com/openfoodfacts/smooth-app/commit/7f6f2c3768a52214f563d86bdfc5082d754b4164))
* 5962 - keep newly added products in the scan carousel ([#8221](https://github.com/openfoodfacts/smooth-app/issues/8221)) ([f8e3bce](https://github.com/openfoodfacts/smooth-app/commit/f8e3bce4d719899aa51eb9202a51e6d9139ae909))
* 6779 - regenerate the F-Droid lockfile ([#8265](https://github.com/openfoodfacts/smooth-app/issues/8265)) ([8e6681f](https://github.com/openfoodfacts/smooth-app/commit/8e6681f25ff6c1cc07a6f5bfcfdb1942db4010bf))
* 7846 - read the producer's nutrition values ([#8028](https://github.com/openfoodfacts/smooth-app/issues/8028)) ([5c73165](https://github.com/openfoodfacts/smooth-app/commit/5c731653b8c4e3ea0f9be57239f136c4b023966b))
* 8213 - the actions of the menu of a list work again in "Select a list" ([#8214](https://github.com/openfoodfacts/smooth-app/issues/8214)) ([858b635](https://github.com/openfoodfacts/smooth-app/commit/858b635f5c51cd020e8306e2bb88de573629c909))
* **l10n:** prevent zh-HK from overwriting zh-TW (app_zh.arb) on Crowdin sync ([#8240](https://github.com/openfoodfacts/smooth-app/issues/8240)) ([809e5f5](https://github.com/openfoodfacts/smooth-app/commit/809e5f521d1bacebe956183ecb4ebc7c4d411452))
* send Robotoff brand answers from the basic details screen ([#8185](https://github.com/openfoodfacts/smooth-app/issues/8185)) ([2744a28](https://github.com/openfoodfacts/smooth-app/commit/2744a285b483109df6a829115ed8b004337e135c))
* show a retry row when loading more search results fails ([#8220](https://github.com/openfoodfacts/smooth-app/issues/8220)) ([76098b3](https://github.com/openfoodfacts/smooth-app/commit/76098b374c60513e7083141b32274a57b8ac91df))


### 🤖 Automation

* skip add-to-project workflow for Dependabot PRs ([#8231](https://github.com/openfoodfacts/smooth-app/issues/8231)) ([8e7738b](https://github.com/openfoodfacts/smooth-app/commit/8e7738b35904ac557a42748b9913e67aff96ef5c))


### 👷 Refactoring

* Improve GS1 support with full parser library ([#7772](https://github.com/openfoodfacts/smooth-app/issues/7772)) ([d97b47b](https://github.com/openfoodfacts/smooth-app/commit/d97b47b15ca86f6c9baf9095f6cf291f3658bb16))


### 🛠 Miscellaneous

* **deps:** bump fastlane in /packages/smooth_app/android ([#8281](https://github.com/openfoodfacts/smooth-app/issues/8281)) ([f13ff12](https://github.com/openfoodfacts/smooth-app/commit/f13ff121b8d14c5d60a44d1ad5a879e5bfc20cd1))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#8280](https://github.com/openfoodfacts/smooth-app/issues/8280)) ([e4d555a](https://github.com/openfoodfacts/smooth-app/commit/e4d555ace14eee47c6b5d3251c1064b637979c33))
* **deps:** bump googleapis/release-please-action ([#8226](https://github.com/openfoodfacts/smooth-app/issues/8226)) ([af09ae3](https://github.com/openfoodfacts/smooth-app/commit/af09ae30b68ebae4c01c0a33c02a73558730c13b))
* **deps:** bump googleapis/release-please-action ([#8242](https://github.com/openfoodfacts/smooth-app/issues/8242)) ([7c73bc4](https://github.com/openfoodfacts/smooth-app/commit/7c73bc48dbe9586e65a8a61acde029eab75e67a7))

## [4.25.0](https://github.com/openfoodfacts/smooth-app/compare/v4.24.0...v4.25.0) (2026-12-15)


### 🚀 Features

* **2855:** screen views on the settings sub-pages ([#7842](https://github.com/openfoodfacts/smooth-app/issues/7842)) ([d4058e9](https://github.com/openfoodfacts/smooth-app/commit/d4058e962fc164f7211df90579b352e788f09dae))
* 5646 - Separate on-device privacy message in food onboarding and add a lock icon ([#7736](https://github.com/openfoodfacts/smooth-app/issues/7736)) ([3b5a272](https://github.com/openfoodfacts/smooth-app/commit/3b5a2725f640e85362cf7b3b7762c33c85e3263b))
* 5868 - bottom sheet for "Leave this page?" in product addition ([#8088](https://github.com/openfoodfacts/smooth-app/issues/8088)) ([9e61836](https://github.com/openfoodfacts/smooth-app/commit/9e61836c30cf740c5597d8b23dcdf046e50f16ee))
* 5868 - bottom sheets for emptying a list, deleting selected products and unselecting a photo ([#8113](https://github.com/openfoodfacts/smooth-app/issues/8113)) ([2d05a23](https://github.com/openfoodfacts/smooth-app/commit/2d05a23868ed3a8fbe2392af65de22f89021b227))
* 7124 - report an issue with a folksonomy property to Nutri-Patrol ([#8131](https://github.com/openfoodfacts/smooth-app/issues/8131)) ([fed71e2](https://github.com/openfoodfacts/smooth-app/commit/fed71e28b8171f67bf0ec191bdb5c1e76c2c4faa))
* 7669 - in-app donation screen with monthly tiers ([#7675](https://github.com/openfoodfacts/smooth-app/issues/7675)) ([fb77b4d](https://github.com/openfoodfacts/smooth-app/commit/fb77b4db82dab520773e39135a6f469c42085edb))
* 7692 - track app first open, onboarding funnel and knowledge panel opens ([#7694](https://github.com/openfoodfacts/smooth-app/issues/7694)) ([0560cf9](https://github.com/openfoodfacts/smooth-app/commit/0560cf93aac307c2f19b70633718f827a444f15c))
* 7722 - memory optimization in crop page ([#7727](https://github.com/openfoodfacts/smooth-app/issues/7727)) ([5252e51](https://github.com/openfoodfacts/smooth-app/commit/5252e51a6761d6535b49adf03065ace91a6bb1d6))
* 7723 - improved cropping performances ([#7807](https://github.com/openfoodfacts/smooth-app/issues/7807)) ([50479cf](https://github.com/openfoodfacts/smooth-app/commit/50479cfccf9340c3736439be55bc469626458583))
* 7745 - show the personal choices in the For Me tab for cosmetics, pet food and other products ([#8125](https://github.com/openfoodfacts/smooth-app/issues/8125)) ([350b5cf](https://github.com/openfoodfacts/smooth-app/commit/350b5cfe5be702d8981a1b259af4ffba1cfc89d8))
* 7780 - "I already donated" on the support screen, hides the home donation card ([#7783](https://github.com/openfoodfacts/smooth-app/issues/7783)) ([679ef7f](https://github.com/openfoodfacts/smooth-app/commit/679ef7f86af9bac33e2fca689aa508495347660f))
* 7780 - donation reminder after the 10th product looked up ([#7793](https://github.com/openfoodfacts/smooth-app/issues/7793)) ([453d460](https://github.com/openfoodfacts/smooth-app/commit/453d4609a45950c19351185c049a403d07395907))
* 7845 - access to experimental proof assistant ([#7908](https://github.com/openfoodfacts/smooth-app/issues/7908)) ([3a3a980](https://github.com/openfoodfacts/smooth-app/commit/3a3a98022a1e8250490cc51c3af4b1bc8e4165b7))
* 7866 - ask for donations less often on the home screen, as an A/B test ([#7867](https://github.com/openfoodfacts/smooth-app/issues/7867)) ([e5b6ad5](https://github.com/openfoodfacts/smooth-app/commit/e5b6ad5c8824c3f0e1218ceb17d48de283eaaad8))
* 7901 - Matomo events for tabs, food preferences, questions, camera refusal and lists ([#7902](https://github.com/openfoodfacts/smooth-app/issues/7902)) ([15c349b](https://github.com/openfoodfacts/smooth-app/commit/15c349ba8bedbb1dc4c741a6459598c6864eb124))
* 7964 - dark mode version of the Food Preferences illustration ([#8081](https://github.com/openfoodfacts/smooth-app/issues/8081)) ([4bc5241](https://github.com/openfoodfacts/smooth-app/commit/4bc5241f55fe1563f7b54d1a9b0513f12860eb6b))
* 8094 - remove the duplicate reset button and confirm the food preferences reset with a bottom sheet ([#8111](https://github.com/openfoodfacts/smooth-app/issues/8111)) ([488958b](https://github.com/openfoodfacts/smooth-app/commit/488958b1c24667cfaf70c367d59e756fef2fcc22))
* 8096 - bottom sheet for stopping a pending contribution ([#8107](https://github.com/openfoodfacts/smooth-app/issues/8107)) ([16c14f2](https://github.com/openfoodfacts/smooth-app/commit/16c14f2ceddb75a991b8cbabbafa66770f63afa5))
* 8144 - nudge to set the preferences on the For Me tab of cosmetics, pet food and other products ([#8146](https://github.com/openfoodfacts/smooth-app/issues/8146)) ([37b2d2b](https://github.com/openfoodfacts/smooth-app/commit/37b2d2bf7429361a287879815ad2157bbf8cb001))
* add local currency management for donations ([#8039](https://github.com/openfoodfacts/smooth-app/issues/8039)) ([3181301](https://github.com/openfoodfacts/smooth-app/commit/3181301d1e8eaea594da4643a51a26e3bb9bbe65))
* Currency picker with the new UI ([#7976](https://github.com/openfoodfacts/smooth-app/issues/7976)) ([debe62e](https://github.com/openfoodfacts/smooth-app/commit/debe62e734e836804a9272238340dc55635ce235))
* expand matching attribute group from settings search ([#7948](https://github.com/openfoodfacts/smooth-app/issues/7948)) ([9183c8b](https://github.com/openfoodfacts/smooth-app/commit/9183c8bc1661dd6c199237f8ab8430868b4656f1))
* favorite locations first in the location search ([#7954](https://github.com/openfoodfacts/smooth-app/issues/7954)) ([92b3c6b](https://github.com/openfoodfacts/smooth-app/commit/92b3c6b6d4ecb82128e3edf0da5bd859abdf67bd))
* inline Open Prices guide in Open Prices section ([#7970](https://github.com/openfoodfacts/smooth-app/issues/7970)) ([#7996](https://github.com/openfoodfacts/smooth-app/issues/7996)) ([5deec02](https://github.com/openfoodfacts/smooth-app/commit/5deec027ef774531cfe83f977983c6cff07b7dc2))
* make Open Prices actions searchable in preferences ([#7860](https://github.com/openfoodfacts/smooth-app/issues/7860)) ([1f59d94](https://github.com/openfoodfacts/smooth-app/commit/1f59d9491ecccf2f8b95210093bef9691350093e))
* merge Fastlane translations from fastlane-descriptions and F-Droid ([#8167](https://github.com/openfoodfacts/smooth-app/issues/8167)) ([57569e3](https://github.com/openfoodfacts/smooth-app/commit/57569e3bbb4440c5cd41618fcd6d56b437ddbdf8))
* more room for tall images in the crop page ([#7827](https://github.com/openfoodfacts/smooth-app/issues/7827)) ([8b98db6](https://github.com/openfoodfacts/smooth-app/commit/8b98db614826cdadbd907fbe3069fca36b23aa13))
* on-demand-apks-by-trusted-actors ([#7819](https://github.com/openfoodfacts/smooth-app/issues/7819)) ([887e167](https://github.com/openfoodfacts/smooth-app/commit/887e167b76757c47e689a95994d1ab064a66cd06))
* send an app open event and name the prices and compare screens ([#7838](https://github.com/openfoodfacts/smooth-app/issues/7838)) ([158df55](https://github.com/openfoodfacts/smooth-app/commit/158df55d064bf187e99924d1c9cdb2f916087d7c))
* zoom button opens the full size photo ([#7888](https://github.com/openfoodfacts/smooth-app/issues/7888)) ([c82ff6b](https://github.com/openfoodfacts/smooth-app/commit/c82ff6b10c454a42e8ea364ea229906be22dc8ae))


### 🐛 Bug Fixes

* **6572:** show the product type tick when the tile starts checked ([#7935](https://github.com/openfoodfacts/smooth-app/issues/7935)) ([cc40238](https://github.com/openfoodfacts/smooth-app/commit/cc402384287a5968d8c71ca46e8c4b80e3836a17))
* 6670 - pull to refresh on the product page tabs ([#7905](https://github.com/openfoodfacts/smooth-app/issues/7905)) ([3ba354d](https://github.com/openfoodfacts/smooth-app/commit/3ba354d415411d2bb5f107cf429b5c8230d55fcd))
* 6942 - open the in-app NOVA / Green-Score / Nutri-Score guides from the knowledge panel links ([#8130](https://github.com/openfoodfacts/smooth-app/issues/8130)) ([74a1733](https://github.com/openfoodfacts/smooth-app/commit/74a173316b89d5190d116838e4e3412c292d8f00))
* 7221 - show the whole welcome text when it does not fit ([#7906](https://github.com/openfoodfacts/smooth-app/issues/7906)) ([a84987e](https://github.com/openfoodfacts/smooth-app/commit/a84987e046dc1bcc15b5e78ce30a85578d9e833b))
* 7643 - edit nutrition as API 3.5 input sets, keeping units ([#7911](https://github.com/openfoodfacts/smooth-app/issues/7911)) ([0819f0c](https://github.com/openfoodfacts/smooth-app/commit/0819f0c12c9f69dbbfeb55022559215d5d0e2958))
* 7683 - no click if no extra KP info ([#7730](https://github.com/openfoodfacts/smooth-app/issues/7730)) ([f0510e3](https://github.com/openfoodfacts/smooth-app/commit/f0510e34b76bdd50dec4babbd28cc79dbf7b23aa))
* 7695 - record displayed and clicked tagline news, and repaint on rotation ([#7696](https://github.com/openfoodfacts/smooth-app/issues/7696)) ([ff85743](https://github.com/openfoodfacts/smooth-app/commit/ff857436f958c07b684108ed2c8d2cdaa87bee91))
* 7698 - swipe from Prices to Folksonomy on the product page ([#7912](https://github.com/openfoodfacts/smooth-app/issues/7912)) ([6303b92](https://github.com/openfoodfacts/smooth-app/commit/6303b92e1a2d2a38fef54f393b13c6d2bb67b454))
* **7704:** build the price model once, before opening the add-price page ([#7832](https://github.com/openfoodfacts/smooth-app/issues/7832)) ([b261973](https://github.com/openfoodfacts/smooth-app/commit/b26197372555411f8d2c4caf56a224e211c32cb8))
* 7707 - scanner for the F-Droid version, on flutter_zxing ([#7843](https://github.com/openfoodfacts/smooth-app/issues/7843)) ([3b8d49d](https://github.com/openfoodfacts/smooth-app/commit/3b8d49dddffe8aef22a9f0d5ec3d329313aeb5ce))
* **7709:** regenerate the F-Droid lockfile ([#7994](https://github.com/openfoodfacts/smooth-app/issues/7994)) ([252c64c](https://github.com/openfoodfacts/smooth-app/commit/252c64cfc8bdd9108f47a5418eed51846039cf21))
* 7711 ([#7716](https://github.com/openfoodfacts/smooth-app/issues/7716)) ([6a317da](https://github.com/openfoodfacts/smooth-app/commit/6a317da846aca737bd741904ca26b69977ac6658))
* 7728 - nutrition facts table and ingredients on the Health tab ([#7880](https://github.com/openfoodfacts/smooth-app/issues/7880)) ([ef68c0f](https://github.com/openfoodfacts/smooth-app/commit/ef68c0f46c8935c256a2663379f90514bf78bad0))
* 7737 - now displaying icon and percentage gauge in KP ([#7744](https://github.com/openfoodfacts/smooth-app/issues/7744)) ([188a8b6](https://github.com/openfoodfacts/smooth-app/commit/188a8b6d0a2bec148b2b0590348c922035dd23a4))
* 7761 - fixed LateError ([#7778](https://github.com/openfoodfacts/smooth-app/issues/7778)) ([83d4dea](https://github.com/openfoodfacts/smooth-app/commit/83d4dea3c009478c708b28b33a63a1ca1a7036fd))
* 7773 - analytics and news fix ([#7777](https://github.com/openfoodfacts/smooth-app/issues/7777)) ([c7f1f6f](https://github.com/openfoodfacts/smooth-app/commit/c7f1f6fd9da480c1168f0891eab633579d6a4425))
* 7773 - no image picker "optimization" for Android ([#7776](https://github.com/openfoodfacts/smooth-app/issues/7776)) ([1c3ff95](https://github.com/openfoodfacts/smooth-app/commit/1c3ff9590b8a5b2b562678be2d3ab66e1359531e))
* 7779 - KP cell tooltips without html tags ([#7782](https://github.com/openfoodfacts/smooth-app/issues/7782)) ([1be85aa](https://github.com/openfoodfacts/smooth-app/commit/1be85aa136bf75677897e640749fe2861ca03131))
* 7797 - French wording of the home card funding figures ([#7798](https://github.com/openfoodfacts/smooth-app/issues/7798)) ([0359662](https://github.com/openfoodfacts/smooth-app/commit/0359662a09c901a52500d390ec4a21af1d107743))
* 7805 - no password chars in background task error logs ([#7809](https://github.com/openfoodfacts/smooth-app/issues/7809)) ([fb4f7b8](https://github.com/openfoodfacts/smooth-app/commit/fb4f7b8f1f2ed7f76734762a64dc0607fd534057))
* **7825:** keep the onboarding and the country after sign-up ([#7848](https://github.com/openfoodfacts/smooth-app/issues/7848)) ([9df4522](https://github.com/openfoodfacts/smooth-app/commit/9df45229d15b5fe645aa3982e4f53982f992b8e7))
* **7835:** count only real additions in the add-product flow and report the step it was closed on ([#7836](https://github.com/openfoodfacts/smooth-app/issues/7836)) ([a90704c](https://github.com/openfoodfacts/smooth-app/commit/a90704c233cd792d7da8d730ab37fdc1973e39b4))
* 7958 - show knowledge panel title icons on evaluation-colored circles ([#8091](https://github.com/openfoodfacts/smooth-app/issues/8091)) ([a9dc21f](https://github.com/openfoodfacts/smooth-app/commit/a9dc21fd269d1d1992d993808ef71ee241c7857e))
* 7958 - visible icons for panels without evaluation in dark mode ([#8099](https://github.com/openfoodfacts/smooth-app/issues/8099)) ([81afc02](https://github.com/openfoodfacts/smooth-app/commit/81afc02db92771b068c4560e63d2d61ebcecf873))
* 7966 - show the whole "insufficient data" message in the For me score ([#8084](https://github.com/openfoodfacts/smooth-app/issues/8084)) ([a2265ed](https://github.com/openfoodfacts/smooth-app/commit/a2265ed84b8b4734bf9ee7c0c20739dd4b88404d))
* 7967 - align the Nova score layout with the other badges on product addition ([#8087](https://github.com/openfoodfacts/smooth-app/issues/8087)) ([1213c22](https://github.com/openfoodfacts/smooth-app/commit/1213c2292db794761f006ea57d77a9b14b569c9c))
* 8040 - keep the donation amount field typable in long languages ([#8041](https://github.com/openfoodfacts/smooth-app/issues/8041)) ([86a2233](https://github.com/openfoodfacts/smooth-app/commit/86a2233492fa0d7c2d5ab2bb4d240fbb96f7da7b))
* 8095 - legible "packaging is complete" toggle and no all-caps buttons ([#8106](https://github.com/openfoodfacts/smooth-app/issues/8106)) ([7438806](https://github.com/openfoodfacts/smooth-app/commit/743880694f64f7b4d8d5d8a8edd14c4e1833b024))
* 8137 - open unrouted OFF links in a web view when no Custom Tabs browser is found ([#8138](https://github.com/openfoodfacts/smooth-app/issues/8138)) ([26bfb62](https://github.com/openfoodfacts/smooth-app/commit/26bfb629675500ee9ab004cbaf43c31c592e5446))
* 8142 - expose the Nutrition facts card header to screen readers ([#8145](https://github.com/openfoodfacts/smooth-app/issues/8145)) ([6e8a3f4](https://github.com/openfoodfacts/smooth-app/commit/6e8a3f4b8e90d1f2644c381c69fdaec534cd047b))
* 8159 - translatable texts for the side by side comparison, the version error and the crop error ([#8161](https://github.com/openfoodfacts/smooth-app/issues/8161)) ([b04b073](https://github.com/openfoodfacts/smooth-app/commit/b04b073e3f16c5147ab68939890b2bccfd210d91))
* 8170 - show website host and hide empty location on online price cards ([#8171](https://github.com/openfoodfacts/smooth-app/issues/8171)) ([1a94016](https://github.com/openfoodfacts/smooth-app/commit/1a94016e6184c0414bae509892eda9f0a03404f3))
* add project preferences to OBF and OPFF guides ([#7993](https://github.com/openfoodfacts/smooth-app/issues/7993)) ([0ff46e8](https://github.com/openfoodfacts/smooth-app/commit/0ff46e809b076294c11341476d1ce88cae7fcd9c))
* Additional translations ([#7731](https://github.com/openfoodfacts/smooth-app/issues/7731)) ([cfcceee](https://github.com/openfoodfacts/smooth-app/commit/cfcceeeb620238212a5b3af0c804005b950a8d97))
* avoid using a disposed price editor context after saving ([#7829](https://github.com/openfoodfacts/smooth-app/issues/7829)) ([0a32010](https://github.com/openfoodfacts/smooth-app/commit/0a32010658748aea93217b33a0e57f9ece23a56d))
* check mounted before setState after an await, and dispose a Rive file loaded too late ([#8143](https://github.com/openfoodfacts/smooth-app/issues/8143)) ([5791fdf](https://github.com/openfoodfacts/smooth-app/commit/5791fdfa3de4f46c2e0257c42fae35861aaea00e))
* clean up formatting issue ([#8033](https://github.com/openfoodfacts/smooth-app/issues/8033)) ([fbf4a11](https://github.com/openfoodfacts/smooth-app/commit/fbf4a1191adbf9ea430d35be2985b598c2259feb))
* clip orange error animation to prevent blocking dismiss button ([#8056](https://github.com/openfoodfacts/smooth-app/issues/8056)) ([a72d3db](https://github.com/openfoodfacts/smooth-app/commit/a72d3db7803dbf141fbc479c46f4efc4fba819c3))
* currency change popup as a Modal Sheet ([#8015](https://github.com/openfoodfacts/smooth-app/issues/8015)) ([00e9671](https://github.com/openfoodfacts/smooth-app/commit/00e96719ef5724111f7b0e19a8dd4c3d1c785a5a))
* dispose the controllers and focus nodes that were never disposed ([#8139](https://github.com/openfoodfacts/smooth-app/issues/8139)) ([9263598](https://github.com/openfoodfacts/smooth-app/commit/92635985205c851bfcc157fd6a9b4b61a8abb646))
* doc website base url ([a4182af](https://github.com/openfoodfacts/smooth-app/commit/a4182af0680774b3a34d9f35cdc7badad3b27511))
* Fastfile to previous hour ([21077b4](https://github.com/openfoodfacts/smooth-app/commit/21077b467d9677e7d35b052e8a50b4141906a42a))
* flutter 3.50 bs ([#8128](https://github.com/openfoodfacts/smooth-app/issues/8128)) ([62638a2](https://github.com/openfoodfacts/smooth-app/commit/62638a2933104175f4f64c51937c1f9bb4e92ebf))
* gradle complaining ([#7995](https://github.com/openfoodfacts/smooth-app/issues/7995)) ([b80b3fc](https://github.com/openfoodfacts/smooth-app/commit/b80b3fc3d1d9c1b47d247267285c0e526711a554))
* gradle complaining ([#7997](https://github.com/openfoodfacts/smooth-app/issues/7997)) ([3aa21b5](https://github.com/openfoodfacts/smooth-app/commit/3aa21b56554e34c8ee7753d5f8e0f8df76867f87))
* handle ragged Knowledge Panel table rows ([#7792](https://github.com/openfoodfacts/smooth-app/issues/7792)) ([9d68f7f](https://github.com/openfoodfacts/smooth-app/commit/9d68f7f3d37ea67897982958c217808223d3a7de))
* ignore unrelated Hive keys when discovering user lists ([#7828](https://github.com/openfoodfacts/smooth-app/issues/7828)) ([82fe7a5](https://github.com/openfoodfacts/smooth-app/commit/82fe7a57c70e02625470cb38112dadc936b2e69e))
* iOS issues (including Rive) ([#7907](https://github.com/openfoodfacts/smooth-app/issues/7907)) ([4957dc5](https://github.com/openfoodfacts/smooth-app/commit/4957dc503d64669fcb21d11e878f04aeeb4dbe05))
* keep autocomplete suggestions above the Save button ([#7887](https://github.com/openfoodfacts/smooth-app/issues/7887)) ([0bf010a](https://github.com/openfoodfacts/smooth-app/commit/0bf010ab0f78ccd49857f1d4749ae63911ccdc52))
* keep rescanned product after app restart ([#8153](https://github.com/openfoodfacts/smooth-app/issues/8153)) ([3973c35](https://github.com/openfoodfacts/smooth-app/commit/3973c35066a69eeec42502dfda67dd59ac1297fa))
* **l10n:** replace 5 Traditional Chinese strings in zh_CN ([#8148](https://github.com/openfoodfacts/smooth-app/issues/8148)) ([4e5e924](https://github.com/openfoodfacts/smooth-app/commit/4e5e924be990a97b3f848ba9beeb6379591bb6e3))
* make food preferences collapsable ([#7891](https://github.com/openfoodfacts/smooth-app/issues/7891)) ([5d4a403](https://github.com/openfoodfacts/smooth-app/commit/5d4a403fe773423d4f91f0504ad7d7d4d0dac531))
* make unknown product card responsive ([#7799](https://github.com/openfoodfacts/smooth-app/issues/7799)) ([16c007f](https://github.com/openfoodfacts/smooth-app/commit/16c007f11db881dfeb6a4965ec77b698e5c3ea02))
* misc fixes ([#8031](https://github.com/openfoodfacts/smooth-app/issues/8031)) ([b8afbab](https://github.com/openfoodfacts/smooth-app/commit/b8afbabf66e293db8eac2330ef41f98fb0fab22d))
* null safety build fail ([#7897](https://github.com/openfoodfacts/smooth-app/issues/7897)) ([3c25dbb](https://github.com/openfoodfacts/smooth-app/commit/3c25dbb94efbaa8c20b41e5ffbee3592791e224a))
* **preferences:** update AppSettingsRoot title immediately on language change ([#8129](https://github.com/openfoodfacts/smooth-app/issues/8129)) ([d1f6b7d](https://github.com/openfoodfacts/smooth-app/commit/d1f6b7d3c77bd8baedb092ac79e28c08245f965e))
* preserve text boundaries in HtmlTagRemover ([#8030](https://github.com/openfoodfacts/smooth-app/issues/8030)) ([f1ea62f](https://github.com/openfoodfacts/smooth-app/commit/f1ea62f460b8337f91dba0798b3b5d9b94a95d67))
* Pull to refresh location ([#7979](https://github.com/openfoodfacts/smooth-app/issues/7979)) ([62f914f](https://github.com/openfoodfacts/smooth-app/commit/62f914f480344b779f2ebf47fe959d5d2f9a7b50))
* receipt assistant link on own proof ([#7920](https://github.com/openfoodfacts/smooth-app/issues/7920)) ([f4e75d7](https://github.com/openfoodfacts/smooth-app/commit/f4e75d76714fe646d7ec8f8a0d0d914fc3c2c321))
* reenable impeller ([#7800](https://github.com/openfoodfacts/smooth-app/issues/7800)) ([8e88a02](https://github.com/openfoodfacts/smooth-app/commit/8e88a024e0c873b7e1aef85088a81a7c886716c2))
* reject "Infinity", "NaN" and "1e3" as prices ([#8133](https://github.com/openfoodfacts/smooth-app/issues/8133)) ([0d83689](https://github.com/openfoodfacts/smooth-app/commit/0d83689e399746014918c229bd4d4c3f4277d77d))
* replace 'numérisation' with 'scan' in French translation ([#8187](https://github.com/openfoodfacts/smooth-app/issues/8187)) ([ac354cb](https://github.com/openfoodfacts/smooth-app/commit/ac354cb58155cb529d5d85ae6946baae8bef802a))
* resolve dartdoc RangeError during doc generation ([#7942](https://github.com/openfoodfacts/smooth-app/issues/7942)) ([ba9dd63](https://github.com/openfoodfacts/smooth-app/commit/ba9dd632df561a2cc5adeb511816f22e8243e785))
* resolve flutter analyze issues on develop ([#8071](https://github.com/openfoodfacts/smooth-app/issues/8071)) ([ec45612](https://github.com/openfoodfacts/smooth-app/commit/ec45612645b4b94d157a37e2536fb74a418343c7))
* return bool from RobotoffQuestionsEquality.isValidKey instead of throwing ([#8009](https://github.com/openfoodfacts/smooth-app/issues/8009)) ([6bb8ca9](https://github.com/openfoodfacts/smooth-app/commit/6bb8ca97781ea975ea90b4e966a12094ca7283ad))
* search results without knowledge panels ([#7894](https://github.com/openfoodfacts/smooth-app/issues/7894)) ([450c317](https://github.com/openfoodfacts/smooth-app/commit/450c31767c47d01f1e3e2ea2614daa544a569ebe))
* single-digit compatibility score formatting ([#7949](https://github.com/openfoodfacts/smooth-app/issues/7949)) ([aa7ff8f](https://github.com/openfoodfacts/smooth-app/commit/aa7ff8f0cef787086d701d8986747622e7e38d44))
* the portion calculator removes its listener and disposes its controller ([#8134](https://github.com/openfoodfacts/smooth-app/issues/8134)) ([268ac1b](https://github.com/openfoodfacts/smooth-app/commit/268ac1b2f7565b6cd9856ee0b282b24981a54adc))
* translation checks ([#7739](https://github.com/openfoodfacts/smooth-app/issues/7739)) ([c6c31e0](https://github.com/openfoodfacts/smooth-app/commit/c6c31e04bf729a0978ac7aae26d30f89402ec826))
* Untrusted Checkout TOCTOU - on-demand.yml ([#7926](https://github.com/openfoodfacts/smooth-app/issues/7926)) ([24ced72](https://github.com/openfoodfacts/smooth-app/commit/24ced72580470e582231bf9c8dac4935a1fd8da5))
* Update analytics_helper.dart to enable tombstones for halloween ([#7791](https://github.com/openfoodfacts/smooth-app/issues/7791)) ([56fdadd](https://github.com/openfoodfacts/smooth-app/commit/56fdadd9bd104587702ba9813f5b4218d7e2e1c0))
* upgrade dartdoc ([#7823](https://github.com/openfoodfacts/smooth-app/issues/7823)) ([7a8d22e](https://github.com/openfoodfacts/smooth-app/commit/7a8d22e3cf7c2e341452290867a3844685d695c0))
* upgrade dartdoc ([#7841](https://github.com/openfoodfacts/smooth-app/issues/7841)) ([e47ab31](https://github.com/openfoodfacts/smooth-app/commit/e47ab3184a589bfbe43be98e548054d3073b0e7e))
* use correct log levels for verbose and warning ([#7766](https://github.com/openfoodfacts/smooth-app/issues/7766)) ([c1bb7a4](https://github.com/openfoodfacts/smooth-app/commit/c1bb7a405001c367816ac5dad6f90903d78b4e93))
* Use knowledge panel action text as the single action button label ([#7955](https://github.com/openfoodfacts/smooth-app/issues/7955)) ([395a9d7](https://github.com/openfoodfacts/smooth-app/commit/395a9d74b8b266dbdb2e279a568d926cdb83f1e7))


### 🤖 Automation

* Add git_basic_authorization to sync_code_signing ([57677d4](https://github.com/openfoodfacts/smooth-app/commit/57677d4f20ab13b0a90f43185daabf9bb321adf5))
* Add Match Git access verification step ([1fedc5d](https://github.com/openfoodfacts/smooth-app/commit/1fedc5dd6aefee78e472749eaa13bffe03558195))
* Add MATCH_GIT_BASIC_AUTHORIZATION_2 to workflow ([ef1de47](https://github.com/openfoodfacts/smooth-app/commit/ef1de479abd8ecb472231123922545b9c7e19a7b))
* Add MATCH_GIT_BASIC_AUTHORIZATION_2 to workflow ([a74a4bb](https://github.com/openfoodfacts/smooth-app/commit/a74a4bbade0bd7195a9c02ea62e3ddfe602255a7))
* Add timeout and retries for Xcode build settings ([979cfa5](https://github.com/openfoodfacts/smooth-app/commit/979cfa59115980c5d7d9aafdfe2dd44eed0bdb2f))
* build iOS releases with Xcode 27 ([#8019](https://github.com/openfoodfacts/smooth-app/issues/8019)) ([96fecdb](https://github.com/openfoodfacts/smooth-app/commit/96fecdb08b5e9e5baaff007ad1f2af45564b9f8c))
* Bump version from 4.24.0 to 4.25.0 ([386aef4](https://github.com/openfoodfacts/smooth-app/commit/386aef42b0443bb0cec61493d237f57bbdd545ad))
* Change event trigger from pull_request_target to pull_request ([7076561](https://github.com/openfoodfacts/smooth-app/commit/70765615fce55cb475678dc599971cf348ec9cfa))
* Change pull_request_target to pull_request event ([#8114](https://github.com/openfoodfacts/smooth-app/issues/8114)) ([a0c3d66](https://github.com/openfoodfacts/smooth-app/commit/a0c3d666d1304e5a74b3d7249f320a7823cf5c9c))
* Change release command to use beta_multi ([1e34ce2](https://github.com/openfoodfacts/smooth-app/commit/1e34ce25aa2e985ed49a210b16d0ae37d4d3d453))
* cocoa to swift migration ([#7885](https://github.com/openfoodfacts/smooth-app/issues/7885)) ([67f3013](https://github.com/openfoodfacts/smooth-app/commit/67f3013be9d7dea23f107a36401464573b88e060))
* Fix formatting of app_identifier in Fastfile ([529bef0](https://github.com/openfoodfacts/smooth-app/commit/529bef0b039b4eb235b08d196796ac9a2d8d94fe))
* get in the right lane ([2b769f4](https://github.com/openfoodfacts/smooth-app/commit/2b769f446b6fcd30567ef3296dcd4c66965c443f))
* group dependabot PRs for github-actions ([#8195](https://github.com/openfoodfacts/smooth-app/issues/8195)) ([4dc4faf](https://github.com/openfoodfacts/smooth-app/commit/4dc4fafabea914bb90cfe1b36d37684f38f0d0a9))
* harden workflows and reduce pull_request_target usage ([#8072](https://github.com/openfoodfacts/smooth-app/issues/8072)) ([31d4913](https://github.com/openfoodfacts/smooth-app/commit/31d4913df82594a3bfe7d90e5fb2cca2b576e945))
* Remove Git access verification step ([ab35a0d](https://github.com/openfoodfacts/smooth-app/commit/ab35a0db101df7c5a8e416fdaa7241053d80f8cd))
* Remove MATCH_GIT_BASIC_AUTHORIZATION check ([0832c52](https://github.com/openfoodfacts/smooth-app/commit/0832c525253dbda1eccd952f5ec5d76b374d8c41))
* replace pull_request_target with pull_request ([#8069](https://github.com/openfoodfacts/smooth-app/issues/8069)) ([2f7f763](https://github.com/openfoodfacts/smooth-app/commit/2f7f7637e4f642a42265c2c6bcf737ed88faefb6))
* run PR labeler and auto-assign in bulk on workflow_dispatch ([#8186](https://github.com/openfoodfacts/smooth-app/issues/8186)) ([523e834](https://github.com/openfoodfacts/smooth-app/commit/523e834661297cf2b2c9b05561c0f3e9d7239ad2))
* select Xcode 27.2 in the iOS Fastfile ([#8020](https://github.com/openfoodfacts/smooth-app/issues/8020)) ([17d271e](https://github.com/openfoodfacts/smooth-app/commit/17d271e3272db4d80fbc97e5c534d3907c011d2d))
* update labeler.yml with new files and labels ([#8043](https://github.com/openfoodfacts/smooth-app/issues/8043)) ([b1b038d](https://github.com/openfoodfacts/smooth-app/commit/b1b038d01ff75d23badc1cbd177f3039543d7a51))
* Update MATCH_GIT_BASIC_AUTHORIZATION secret ([98019b2](https://github.com/openfoodfacts/smooth-app/commit/98019b27f6acf3e5072c53ab94949eea27e0e8a5))
* Update MATCH_GIT_BASIC_AUTHORIZATION secret reference ([ac36d94](https://github.com/openfoodfacts/smooth-app/commit/ac36d946848f7b50b052854b7f40e186bc856767))
* Update Matchfile git URL to remove .git suffix ([cca8f21](https://github.com/openfoodfacts/smooth-app/commit/cca8f21929e38595b3ccafaacbc8fa0232cc231a))
* Update Ruby setup action version and print steps ([e9faf02](https://github.com/openfoodfacts/smooth-app/commit/e9faf0296b849af92e9bd3e6dcab5964357d4e85))
* Update Ruby version from 3.2.0 to 3.3.0 ([5d41b08](https://github.com/openfoodfacts/smooth-app/commit/5d41b087096997fd0fa39f1d0e2094e8072baadd))
* Update Ruby version in internal release workflow ([4e07b6c](https://github.com/openfoodfacts/smooth-app/commit/4e07b6c668bb02b6b167e79d2e26979e43c9ee5c))
* Update Ruby version to 3.3.0 in workflow ([da7d064](https://github.com/openfoodfacts/smooth-app/commit/da7d064f765886b489d9605a502bdb27552daf5b))
* Update Ruby version to 3.4.10 ([d91bda1](https://github.com/openfoodfacts/smooth-app/commit/d91bda1aea92ae1f2f5a180cff953cae33f369b0))
* Update Ruby version to 3.4.10 ([388bcfa](https://github.com/openfoodfacts/smooth-app/commit/388bcfa055ccc09408e2a8f7ed4ae3b8a451b4e2))
* Update Ruby version to 3.4.12 in workflow ([2b2e4d1](https://github.com/openfoodfacts/smooth-app/commit/2b2e4d148740c0cf43bf6547a374f443f6bff20a))


### 👷 Refactoring

* 6556 - use canonical /facets/editors URL for the profile link ([#7764](https://github.com/openfoodfacts/smooth-app/issues/7764)) ([e9a2a77](https://github.com/openfoodfacts/smooth-app/commit/e9a2a7784452d7b8d07e882f7b25283b97db563b))
* move the last fixed colours onto the theme ([#7869](https://github.com/openfoodfacts/smooth-app/issues/7869)) ([c653ed1](https://github.com/openfoodfacts/smooth-app/commit/c653ed148f6dce40437752a130656289bff38027))
* unify the other photos viewer into one zoomable gallery ([#8018](https://github.com/openfoodfacts/smooth-app/issues/8018)) ([b964d12](https://github.com/openfoodfacts/smooth-app/commit/b964d126b03527bcb6efdf76606519936485fee2))
* use targeted MediaQuery accessors ([#7804](https://github.com/openfoodfacts/smooth-app/issues/7804)) ([27c32e2](https://github.com/openfoodfacts/smooth-app/commit/27c32e2295b13ff7e6cee2551dbe0b79e7f330a0))


### 🛠 Miscellaneous

* **7870:** delete unused files ([#7871](https://github.com/openfoodfacts/smooth-app/issues/7871)) ([94fc005](https://github.com/openfoodfacts/smooth-app/commit/94fc005d42d14989efbee93859b05bbee23ed06e))
* Add localization signature checks with GitHub Actions annotations ([#7198](https://github.com/openfoodfacts/smooth-app/issues/7198)) ([45e46f1](https://github.com/openfoodfacts/smooth-app/commit/45e46f100ca729e21ae9158a2cc3f4a19fbbeed9))
* **deps:** bump actions/cache from 4 to 6 ([#7899](https://github.com/openfoodfacts/smooth-app/issues/7899)) ([6c2af0e](https://github.com/openfoodfacts/smooth-app/commit/6c2af0ec07ee58f93fbe28d197ccd720f59a05d1))
* **deps:** bump actions/checkout from 6 to 7 ([#7743](https://github.com/openfoodfacts/smooth-app/issues/7743)) ([8c5fef9](https://github.com/openfoodfacts/smooth-app/commit/8c5fef9e1de25b83f2b359949215e6d11b7783e1))
* **deps:** bump actions/download-artifact from 7 to 8 ([#7852](https://github.com/openfoodfacts/smooth-app/issues/7852)) ([9a0271d](https://github.com/openfoodfacts/smooth-app/commit/9a0271d7cad6da1253632d6f902651999030cf79))
* **deps:** bump actions/setup-java from 5.7.0 to 6.0.0 ([#7726](https://github.com/openfoodfacts/smooth-app/issues/7726)) ([73e60b9](https://github.com/openfoodfacts/smooth-app/commit/73e60b9132ea38a48b76530fcc439ba13af8b4da))
* **deps:** bump actions/setup-java from 6.0.0 to 6.0.1 ([#7762](https://github.com/openfoodfacts/smooth-app/issues/7762)) ([bd515eb](https://github.com/openfoodfacts/smooth-app/commit/bd515eb418fb89eb363c934a33e709c46d723bff))
* **deps:** bump actions/setup-java from 6.0.1 to 6.1.0 ([#7851](https://github.com/openfoodfacts/smooth-app/issues/7851)) ([90e5f61](https://github.com/openfoodfacts/smooth-app/commit/90e5f61169fd41aec57bfbc80fbe3547f635037a))
* **deps:** bump actions/setup-java from 6.0.1 to 6.1.0 ([#7890](https://github.com/openfoodfacts/smooth-app/issues/7890)) ([69d8af9](https://github.com/openfoodfacts/smooth-app/commit/69d8af991bcf13546a0ef76292cd82465624578f))
* **deps:** bump actions/setup-java from 6.1.0 to 6.2.0 ([#7951](https://github.com/openfoodfacts/smooth-app/issues/7951)) ([11e2b68](https://github.com/openfoodfacts/smooth-app/commit/11e2b68357746832e2cbadf8bba756a4a7e97cbc))
* **deps:** bump actions/setup-java from 6.2.0 to 6.3.0 ([#8012](https://github.com/openfoodfacts/smooth-app/issues/8012)) ([0e62980](https://github.com/openfoodfacts/smooth-app/commit/0e6298088ef5c28ae882a396dcb9553cd20d9cee))
* **deps:** bump actions/setup-python from 6 to 7 ([#7741](https://github.com/openfoodfacts/smooth-app/issues/7741)) ([1b62e6f](https://github.com/openfoodfacts/smooth-app/commit/1b62e6f80001235f39b07472a996cb182786efab))
* **deps:** bump addressable ([#7985](https://github.com/openfoodfacts/smooth-app/issues/7985)) ([91d68be](https://github.com/openfoodfacts/smooth-app/commit/91d68bec7553b6aa4174725df6b4ad014614d81c))
* **deps:** bump addressable ([#7986](https://github.com/openfoodfacts/smooth-app/issues/7986)) ([013dbc4](https://github.com/openfoodfacts/smooth-app/commit/013dbc4ee164d75a6d08a847d9b51e2942b89b99))
* **deps:** bump addressable ([#8067](https://github.com/openfoodfacts/smooth-app/issues/8067)) ([6fe1cba](https://github.com/openfoodfacts/smooth-app/commit/6fe1cbaede97de4b58871f56cf3a76296d955d91))
* **deps:** bump addressable ([#8068](https://github.com/openfoodfacts/smooth-app/issues/8068)) ([fe2e945](https://github.com/openfoodfacts/smooth-app/commit/fe2e94571d3fb40ed97ea0f627081ba822142135))
* **deps:** bump app_settings in /packages/smooth_app ([#7940](https://github.com/openfoodfacts/smooth-app/issues/7940)) ([39a1c34](https://github.com/openfoodfacts/smooth-app/commit/39a1c34184a53dd1215b7b38e225dc3a8d11d174))
* **deps:** bump app_settings in /packages/smooth_app ([#8076](https://github.com/openfoodfacts/smooth-app/issues/8076)) ([3af6df2](https://github.com/openfoodfacts/smooth-app/commit/3af6df26a1691cd3bc084c99958e9d3eb599024b))
* **deps:** bump cached_network_image in /packages/smooth_app ([#8005](https://github.com/openfoodfacts/smooth-app/issues/8005)) ([a5f5d4b](https://github.com/openfoodfacts/smooth-app/commit/a5f5d4bdb7b86a5b8aaa4b560bb01fcfed55c6da))
* **deps:** bump cached_network_image in /packages/smooth_app ([#8119](https://github.com/openfoodfacts/smooth-app/issues/8119)) ([d697478](https://github.com/openfoodfacts/smooth-app/commit/d697478e98e10119a4e2090cddb87e5a7cc80a38))
* **deps:** bump camera in /packages/scanner/zxing ([#7916](https://github.com/openfoodfacts/smooth-app/issues/7916)) ([71aa0dc](https://github.com/openfoodfacts/smooth-app/commit/71aa0dc7d7a3f7c5c3271639ce7a2fc0bb9fe4f6))
* **deps:** bump connectivity_plus in /packages/smooth_app ([#7990](https://github.com/openfoodfacts/smooth-app/issues/7990)) ([c57de72](https://github.com/openfoodfacts/smooth-app/commit/c57de72f4352c2e2b009156489e34bb095d5bb2a))
* **deps:** bump crowdin/github-action from 2.17.0 to 2.17.1 ([#7708](https://github.com/openfoodfacts/smooth-app/issues/7708)) ([8c6e0c5](https://github.com/openfoodfacts/smooth-app/commit/8c6e0c5345047d332b6676b1c4953d6b753c0a2b))
* **deps:** bump crowdin/github-action from 2.17.1 to 3.0.0 ([#7734](https://github.com/openfoodfacts/smooth-app/issues/7734)) ([d3bf9fd](https://github.com/openfoodfacts/smooth-app/commit/d3bf9fdd8f38348d64b4e6d83ea564cedb53f9ab))
* **deps:** bump crowdin/github-action from 3.0.0 to 3.0.1 ([#7742](https://github.com/openfoodfacts/smooth-app/issues/7742)) ([b91dbd9](https://github.com/openfoodfacts/smooth-app/commit/b91dbd9bea2ea1993ea703d38c7ff17cc4e831f5))
* **deps:** bump crowdin/github-action from 3.0.1 to 3.0.2 ([#7751](https://github.com/openfoodfacts/smooth-app/issues/7751)) ([c50fd25](https://github.com/openfoodfacts/smooth-app/commit/c50fd25679e5da4cb839523153a18cc20f4cbf46))
* **deps:** bump crowdin/github-action from 3.0.2 to 3.1.0 ([#7796](https://github.com/openfoodfacts/smooth-app/issues/7796)) ([c64f954](https://github.com/openfoodfacts/smooth-app/commit/c64f9547f00c7d59e67e79420b32f1436a74ee2d))
* **deps:** bump crowdin/github-action from 3.1.0 to 3.2.0 ([#7802](https://github.com/openfoodfacts/smooth-app/issues/7802)) ([bafc5c2](https://github.com/openfoodfacts/smooth-app/commit/bafc5c28a2817a5a52b0cc493d67c21abb84e2ab))
* **deps:** bump crowdin/github-action from 3.2.0 to 3.3.0 ([#7806](https://github.com/openfoodfacts/smooth-app/issues/7806)) ([dd8968e](https://github.com/openfoodfacts/smooth-app/commit/dd8968eacfe2e7ea9673f9e74cf11354b6c4f620))
* **deps:** bump crowdin/github-action from 3.3.0 to 3.4.0 ([#7853](https://github.com/openfoodfacts/smooth-app/issues/7853)) ([8b090d3](https://github.com/openfoodfacts/smooth-app/commit/8b090d3dbf38341dfa4ade72ebfdb3f4345c726f))
* **deps:** bump crowdin/github-action from 3.4.0 to 3.5.0 ([#7883](https://github.com/openfoodfacts/smooth-app/issues/7883)) ([1dec073](https://github.com/openfoodfacts/smooth-app/commit/1dec073beb360b2a9deb4f1ff93467c737188f62))
* **deps:** bump crowdin/github-action from 3.5.0 to 3.5.1 ([#7933](https://github.com/openfoodfacts/smooth-app/issues/7933)) ([bd34107](https://github.com/openfoodfacts/smooth-app/commit/bd34107b4652eeb9a9fd75bba4d92dbc090fc1f7))
* **deps:** bump crowdin/github-action from 3.5.1 to 3.6.0 ([#7950](https://github.com/openfoodfacts/smooth-app/issues/7950)) ([814ec82](https://github.com/openfoodfacts/smooth-app/commit/814ec825b5088b00c7a43ade4d1d48fc67b847a3))
* **deps:** bump crowdin/github-action from 3.6.0 to 3.6.1 ([#8074](https://github.com/openfoodfacts/smooth-app/issues/8074)) ([b1c0d29](https://github.com/openfoodfacts/smooth-app/commit/b1c0d2902608778f112c2ae091a743952e1a653b))
* **deps:** bump cupertino_icons in /packages/smooth_app ([#7992](https://github.com/openfoodfacts/smooth-app/issues/7992)) ([aaceb05](https://github.com/openfoodfacts/smooth-app/commit/aaceb056e0cd9bd6c7a43fb836540fccff1f3016))
* **deps:** bump cupertino_ui in /packages/smooth_app ([#8025](https://github.com/openfoodfacts/smooth-app/issues/8025)) ([91d47b0](https://github.com/openfoodfacts/smooth-app/commit/91d47b04aea83bc3b6f30887b74f549dfff61628))
* **deps:** bump dart_ping in /packages/smooth_app ([#8075](https://github.com/openfoodfacts/smooth-app/issues/8075)) ([19c99a0](https://github.com/openfoodfacts/smooth-app/commit/19c99a08f8b918268db5caca5355b3b2dba6d92f))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7754](https://github.com/openfoodfacts/smooth-app/issues/7754)) ([bced6c1](https://github.com/openfoodfacts/smooth-app/commit/bced6c1a498e5052e364a1e1ad4877f4acc1f915))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7775](https://github.com/openfoodfacts/smooth-app/issues/7775)) ([65ac500](https://github.com/openfoodfacts/smooth-app/commit/65ac5001ff9bde5644f4ec94973a76383363a248))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7833](https://github.com/openfoodfacts/smooth-app/issues/7833)) ([5cddec7](https://github.com/openfoodfacts/smooth-app/commit/5cddec7a10e5691d3a1f2dd55e4985ca13168459))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7849](https://github.com/openfoodfacts/smooth-app/issues/7849)) ([aea5ea3](https://github.com/openfoodfacts/smooth-app/commit/aea5ea38d6bbaf10498e2b54165a3dfe52a3d1dd))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7904](https://github.com/openfoodfacts/smooth-app/issues/7904)) ([9fc17a3](https://github.com/openfoodfacts/smooth-app/commit/9fc17a3631bc6206700b2cfa22f5d95a735156ab))
* **deps:** bump fastlane in /packages/smooth_app/android ([#8021](https://github.com/openfoodfacts/smooth-app/issues/8021)) ([c0903e5](https://github.com/openfoodfacts/smooth-app/commit/c0903e5d1cdd3593539d14647c3238fe5f3d919d))
* **deps:** bump fastlane in /packages/smooth_app/android ([#8190](https://github.com/openfoodfacts/smooth-app/issues/8190)) ([8206d11](https://github.com/openfoodfacts/smooth-app/commit/8206d112aa297bff2d4573d2cdad20a69b405c6b))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7753](https://github.com/openfoodfacts/smooth-app/issues/7753)) ([8482af4](https://github.com/openfoodfacts/smooth-app/commit/8482af4da315e9f0075887858ef0bcc57eca20eb))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7774](https://github.com/openfoodfacts/smooth-app/issues/7774)) ([e2ccab5](https://github.com/openfoodfacts/smooth-app/commit/e2ccab51ec9559d23c5f7bc3cbcc784bdb456b7e))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7834](https://github.com/openfoodfacts/smooth-app/issues/7834)) ([96e5e6f](https://github.com/openfoodfacts/smooth-app/commit/96e5e6f3e713e5d3598c52c79ddf07b337b77b5f))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7850](https://github.com/openfoodfacts/smooth-app/issues/7850)) ([fedbe31](https://github.com/openfoodfacts/smooth-app/commit/fedbe3153be2d70d7e591638a0b57e57c1d367c4))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7889](https://github.com/openfoodfacts/smooth-app/issues/7889)) ([ba09b2b](https://github.com/openfoodfacts/smooth-app/commit/ba09b2b826639edd115aeb6eb89754a55634da7b))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7903](https://github.com/openfoodfacts/smooth-app/issues/7903)) ([a3f19e6](https://github.com/openfoodfacts/smooth-app/commit/a3f19e678b500b872638b1682c3fe6287f5db88c))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#8022](https://github.com/openfoodfacts/smooth-app/issues/8022)) ([a9943fe](https://github.com/openfoodfacts/smooth-app/commit/a9943fea224536160f5265eb90d24882edc3fbd2))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#8191](https://github.com/openfoodfacts/smooth-app/issues/8191)) ([f78ab42](https://github.com/openfoodfacts/smooth-app/commit/f78ab4236333281ab4ac8ab7ef5e445f46a8d15d))
* **deps:** bump file_picker in /packages/smooth_app ([#8032](https://github.com/openfoodfacts/smooth-app/issues/8032)) ([8666db5](https://github.com/openfoodfacts/smooth-app/commit/8666db5da1367137736a94d9db36655cee41c0e9))
* **deps:** bump file_picker in /packages/smooth_app ([#8047](https://github.com/openfoodfacts/smooth-app/issues/8047)) ([9b6ea7e](https://github.com/openfoodfacts/smooth-app/commit/9b6ea7e6d25d82a13a896fc9eba77775916b2cf1))
* **deps:** bump flutter_email_sender in /packages/smooth_app ([#7973](https://github.com/openfoodfacts/smooth-app/issues/7973)) ([8bc5ab9](https://github.com/openfoodfacts/smooth-app/commit/8bc5ab9cabd848b56f67f67da896904896c2d6c9))
* **deps:** bump flutter_map in /packages/smooth_app ([#7953](https://github.com/openfoodfacts/smooth-app/issues/7953)) ([ac5e540](https://github.com/openfoodfacts/smooth-app/commit/ac5e5409fd058f75330dfcbf93ca727f4ca23efa))
* **deps:** bump flutter_secure_storage in /packages/smooth_app ([#7982](https://github.com/openfoodfacts/smooth-app/issues/7982)) ([695883b](https://github.com/openfoodfacts/smooth-app/commit/695883b583c7e07b13ceb0f97703576484e460cc))
* **deps:** bump flutter_svg in /packages/smooth_app ([#8003](https://github.com/openfoodfacts/smooth-app/issues/8003)) ([18b8c8f](https://github.com/openfoodfacts/smooth-app/commit/18b8c8f45a31ad4fad0816d3d8d3b2c3a54b2f11))
* **deps:** bump flutter_svg in /packages/smooth_app ([#8045](https://github.com/openfoodfacts/smooth-app/issues/8045)) ([e8c72db](https://github.com/openfoodfacts/smooth-app/commit/e8c72db91751d56606f57d43ddb191e2536bf9f9))
* **deps:** bump flutter_svg in /packages/smooth_app ([#8064](https://github.com/openfoodfacts/smooth-app/issues/8064)) ([584d9f9](https://github.com/openfoodfacts/smooth-app/commit/584d9f99d5636c96348ffa04df6e5ab3d247c879))
* **deps:** bump flutter_widget_from_html_core in /packages/smooth_app ([#8004](https://github.com/openfoodfacts/smooth-app/issues/8004)) ([a9183e8](https://github.com/openfoodfacts/smooth-app/commit/a9183e84ce3b4ea01ce227c4325360b67114b3f8))
* **deps:** bump flutter_zxing in /packages/scanner/zxing ([#7980](https://github.com/openfoodfacts/smooth-app/issues/7980)) ([7f76201](https://github.com/openfoodfacts/smooth-app/commit/7f76201a1e9064204bb2d1ae8a4cf45eba837be4))
* **deps:** bump go_router in /packages/smooth_app ([#7991](https://github.com/openfoodfacts/smooth-app/issues/7991)) ([7c9c28f](https://github.com/openfoodfacts/smooth-app/commit/7c9c28f3f55acb312c27f2935b3ca300b3f57fe0))
* **deps:** bump gradle/actions from 4 to 5 ([#7900](https://github.com/openfoodfacts/smooth-app/issues/7900)) ([c4c0b99](https://github.com/openfoodfacts/smooth-app/commit/c4c0b99c85c33fb3a52f877f2f3a1eec67e7b118))
* **deps:** bump gradle/actions from 5 to 6 ([#7915](https://github.com/openfoodfacts/smooth-app/issues/7915)) ([4853dd0](https://github.com/openfoodfacts/smooth-app/commit/4853dd0bd80daad9211bb632342edf9d1cbe9181))
* **deps:** bump html from 0.15.6 to 0.15.7 in /packages/smooth_app ([#7983](https://github.com/openfoodfacts/smooth-app/issues/7983)) ([e1737e3](https://github.com/openfoodfacts/smooth-app/commit/e1737e3a8c0134d9752ec90a478b7945d19cd365))
* **deps:** bump image from 4.12.0 to 4.13.1 in /packages/smooth_app ([#8013](https://github.com/openfoodfacts/smooth-app/issues/8013)) ([a23b9e0](https://github.com/openfoodfacts/smooth-app/commit/a23b9e0aa8cafa7319a7fc4a2481c03fdffe6883))
* **deps:** bump image_picker in /packages/smooth_app ([#7956](https://github.com/openfoodfacts/smooth-app/issues/7956)) ([89d08b4](https://github.com/openfoodfacts/smooth-app/commit/89d08b495486b800d7b22cbcf9a9d435d9e564a1))
* **deps:** bump l10n_countries in /packages/smooth_app ([#8007](https://github.com/openfoodfacts/smooth-app/issues/8007)) ([5462bbc](https://github.com/openfoodfacts/smooth-app/commit/5462bbc44a89daf08d9ef0cc6bd08f552c8b5ed3))
* **deps:** bump l10n_countries in /packages/smooth_app ([#8059](https://github.com/openfoodfacts/smooth-app/issues/8059)) ([426256a](https://github.com/openfoodfacts/smooth-app/commit/426256add3ca6aa399b38794cdb43083d83069c1))
* **deps:** bump material_ui in /packages/scanner/shared ([#8164](https://github.com/openfoodfacts/smooth-app/issues/8164)) ([5251f23](https://github.com/openfoodfacts/smooth-app/commit/5251f233264ee3b4cfc2bab2ae6df58899547854))
* **deps:** bump material_ui in /packages/scanner/zxing ([#8163](https://github.com/openfoodfacts/smooth-app/issues/8163)) ([befbd4b](https://github.com/openfoodfacts/smooth-app/commit/befbd4b3b1e40b4ba93757a1511934e5a2f14ef9))
* **deps:** bump material_ui in /packages/smooth_app ([#8024](https://github.com/openfoodfacts/smooth-app/issues/8024)) ([eccd82a](https://github.com/openfoodfacts/smooth-app/commit/eccd82a220af8421c9845df4d4988862e5de7a60))
* **deps:** bump material_ui in /packages/smooth_app ([#8079](https://github.com/openfoodfacts/smooth-app/issues/8079)) ([7bec70d](https://github.com/openfoodfacts/smooth-app/commit/7bec70d3d2fff6e5e8d1f56c4e951dd5b8510f65))
* **deps:** bump material_ui in /packages/smooth_app ([#8165](https://github.com/openfoodfacts/smooth-app/issues/8165)) ([fb0eaa1](https://github.com/openfoodfacts/smooth-app/commit/fb0eaa1d20a128a85beb512e23f874a93ad17f46))
* **deps:** bump mockito from 5.7.0 to 5.8.1 in /packages/smooth_app ([#7941](https://github.com/openfoodfacts/smooth-app/issues/7941)) ([c28b4d7](https://github.com/openfoodfacts/smooth-app/commit/c28b4d78fe7f592ca518bfb35fc17926321e9858))
* **deps:** bump permission_handler in /packages/smooth_app ([#7981](https://github.com/openfoodfacts/smooth-app/issues/7981)) ([73c109a](https://github.com/openfoodfacts/smooth-app/commit/73c109a8375b4f413fb4e70c36484bd6c41eef40))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7939](https://github.com/openfoodfacts/smooth-app/issues/7939)) ([a1a77bf](https://github.com/openfoodfacts/smooth-app/commit/a1a77bfb95ebf0a97bbae39034041a15bd026755))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#8046](https://github.com/openfoodfacts/smooth-app/issues/8046)) ([68f7a02](https://github.com/openfoodfacts/smooth-app/commit/68f7a02c6d9e2a01ff7172b410b54adb1654d1a4))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#8063](https://github.com/openfoodfacts/smooth-app/issues/8063)) ([b1aa071](https://github.com/openfoodfacts/smooth-app/commit/b1aa0714b34d8f5bdb1bed52db1b1a596d16b8d2))
* **deps:** bump shared_preferences in /packages/smooth_app ([#7984](https://github.com/openfoodfacts/smooth-app/issues/7984)) ([7b9c190](https://github.com/openfoodfacts/smooth-app/commit/7b9c19082c5950a18b8d22f59a1b27de0e540152))
* **deps:** bump shimmer from 3.0.0 to 4.0.0 in /packages/smooth_app ([#7938](https://github.com/openfoodfacts/smooth-app/issues/7938)) ([542a36a](https://github.com/openfoodfacts/smooth-app/commit/542a36afe8149e2b45585beaeac9586d5ffa7743))
* **deps:** bump sqflite from 2.4.5 to 2.4.6 in /packages/smooth_app ([#7988](https://github.com/openfoodfacts/smooth-app/issues/7988)) ([e0092a3](https://github.com/openfoodfacts/smooth-app/commit/e0092a3ab8212eb00dc3bfd8e212b93d138dc917))
* **deps:** bump sqflite_common_ffi in /packages/smooth_app ([#8006](https://github.com/openfoodfacts/smooth-app/issues/8006)) ([8254c23](https://github.com/openfoodfacts/smooth-app/commit/8254c2368fe16445a17098dc8c5868b4e31790f1))
* **deps:** bump the github-actions group with 2 updates ([#8196](https://github.com/openfoodfacts/smooth-app/issues/8196)) ([d91d4f2](https://github.com/openfoodfacts/smooth-app/commit/d91d4f2de8eb99c0db407a93a67446fb283164bc))
* **deps:** bump toshimaru/auto-author-assign from 3.1.0 to 3.1.1 ([#7925](https://github.com/openfoodfacts/smooth-app/issues/7925)) ([6f922b3](https://github.com/openfoodfacts/smooth-app/commit/6f922b314eb98493623c65d38bacfd0e7dbb1da1))
* **deps:** bump vector_graphics in /packages/smooth_app ([#7952](https://github.com/openfoodfacts/smooth-app/issues/7952)) ([9783318](https://github.com/openfoodfacts/smooth-app/commit/9783318a5532130da00ca4622b785f819f3860c8))
* **deps:** bump vector_graphics in /packages/smooth_app ([#8014](https://github.com/openfoodfacts/smooth-app/issues/8014)) ([5bb5c71](https://github.com/openfoodfacts/smooth-app/commit/5bb5c717bc71e93e7fd78e2c1773b9da5a68a1d9))
* **deps:** bump vector_graphics in /packages/smooth_app ([#8121](https://github.com/openfoodfacts/smooth-app/issues/8121)) ([dce58b8](https://github.com/openfoodfacts/smooth-app/commit/dce58b8c7a33a985f5bbfba2c1eedbb57e3a9eae))
* Migration to Flutter 3.47.x ([#7914](https://github.com/openfoodfacts/smooth-app/issues/7914)) ([4021860](https://github.com/openfoodfacts/smooth-app/commit/4021860ae65b4a5be04b49a0554d89fa91cb9fcf))
* migration to Flutter 3.50 ([#8000](https://github.com/openfoodfacts/smooth-app/issues/8000)) ([e72cfbb](https://github.com/openfoodfacts/smooth-app/commit/e72cfbba06136c1871d8452c17c7eb046bc5c6bd))
* mobile_scanner 7.4.2 ([#7781](https://github.com/openfoodfacts/smooth-app/issues/7781)) ([ce6a2b0](https://github.com/openfoodfacts/smooth-app/commit/ce6a2b0a73e0748e443d728075b0a65d5c9ba97c))
* New translations to review and merge ([#7662](https://github.com/openfoodfacts/smooth-app/issues/7662)) ([75f3caa](https://github.com/openfoodfacts/smooth-app/commit/75f3caa545e7a25df48c559021039ca66019e89d))
* New translations to review and merge ([#7732](https://github.com/openfoodfacts/smooth-app/issues/7732)) ([6d19703](https://github.com/openfoodfacts/smooth-app/commit/6d19703cd5328d83d9f624fec2e5bfde15d84d3d))
* New translations to review and merge ([#8036](https://github.com/openfoodfacts/smooth-app/issues/8036)) ([10ddde2](https://github.com/openfoodfacts/smooth-app/commit/10ddde2a81f85bb6231e45f7a1999ab25975c665))
* package upgrade that fixes 7974 ([#7977](https://github.com/openfoodfacts/smooth-app/issues/7977)) ([0a342fb](https://github.com/openfoodfacts/smooth-app/commit/0a342fb27b3dae89a67797a57bd4a4e2b9e3a013))
* upgrade to flutter_svg 2.3.2 + pub upgrade ([#7919](https://github.com/openfoodfacts/smooth-app/issues/7919)) ([860275f](https://github.com/openfoodfacts/smooth-app/commit/860275f5db476900acd59273a57abdbfc48009f3))

## [4.24.0](https://github.com/openfoodfacts/smooth-app/compare/v4.23.0...v4.24.0) (2026-08-24)


### 🚀 Features

* 7227 - stale background tasks ([#7384](https://github.com/openfoodfacts/smooth-app/issues/7384)) ([fc3afa5](https://github.com/openfoodfacts/smooth-app/commit/fc3afa524991f4ccf5d816fe408f7e6f873a1bf7))
* 7345 - hunger games - access to best image quality ([#7356](https://github.com/openfoodfacts/smooth-app/issues/7356)) ([f288634](https://github.com/openfoodfacts/smooth-app/commit/f28863479334e9069a81f8364a1df55d3b1daac0))
* 7664 - upgrade to flutter 3.44 ([#7668](https://github.com/openfoodfacts/smooth-app/issues/7668)) ([ad19a47](https://github.com/openfoodfacts/smooth-app/commit/ad19a475fbeaef1755905fa986b8078097f15911))
* 7665 - show the live campaign figures on the home news card ([#7667](https://github.com/openfoodfacts/smooth-app/issues/7667)) ([17dd1ff](https://github.com/openfoodfacts/smooth-app/commit/17dd1ff5c8f10b918ee4303dde03db483eb4f21f))
* added discountType using DiscountType model in from off package ([#7382](https://github.com/openfoodfacts/smooth-app/issues/7382)) ([#7408](https://github.com/openfoodfacts/smooth-app/issues/7408)) ([e5df0e3](https://github.com/openfoodfacts/smooth-app/commit/e5df0e34a05abe12bcdfe40888eb3badd8188fe0))
* Custom AutoSizeText impl + listOfChoices with autosize ([#7374](https://github.com/openfoodfacts/smooth-app/issues/7374)) ([4eb80bf](https://github.com/openfoodfacts/smooth-app/commit/4eb80bf5c6ecafbe53602e3e2ad7642a3ba30a63))
* For Me tab (M4) ([#7333](https://github.com/openfoodfacts/smooth-app/issues/7333)) ([a2a2674](https://github.com/openfoodfacts/smooth-app/commit/a2a2674dc7b876ac91aab610b7b804c472674915))
* New homepage ([#7340](https://github.com/openfoodfacts/smooth-app/issues/7340)) ([4e3f862](https://github.com/openfoodfacts/smooth-app/commit/4e3f8624c6b6e7a2c6e4e63da1deb0615f2a2a8b))
* Price amount card with currency selector + fixes ([#7135](https://github.com/openfoodfacts/smooth-app/issues/7135)) ([44c5870](https://github.com/openfoodfacts/smooth-app/commit/44c587057035a4aa1b693bc534a62cca6f90e91d))
* Product page squares ([#7257](https://github.com/openfoodfacts/smooth-app/issues/7257)) ([bbecf59](https://github.com/openfoodfacts/smooth-app/commit/bbecf5982cad921ddd0e6c42870006f3f5d2ac81))
* Redesigned Food preferences ([#7332](https://github.com/openfoodfacts/smooth-app/issues/7332)) ([3495e08](https://github.com/openfoodfacts/smooth-app/commit/3495e08864faa3c056e8846ed6251d29b0a592c8))


### 🐛 Bug Fixes

* 6751 - image performance improvements ([#7614](https://github.com/openfoodfacts/smooth-app/issues/7614)) ([b4b2972](https://github.com/openfoodfacts/smooth-app/commit/b4b2972f5023bff83779002ba17d4693ee013cec))
* 7232 - clean "pop" management ([#7608](https://github.com/openfoodfacts/smooth-app/issues/7608)) ([81113ad](https://github.com/openfoodfacts/smooth-app/commit/81113addccf3a87154ae07cc62224f0089a5c64c))
* 7350 - hunger games questions use page numbers ([#7368](https://github.com/openfoodfacts/smooth-app/issues/7368)) ([8147b2a](https://github.com/openfoodfacts/smooth-app/commit/8147b2a12e75f6d8c9f03e01041a1be1199fd56b))
* 7350 - let Robotoff manage the unicity of questions ([#7417](https://github.com/openfoodfacts/smooth-app/issues/7417)) ([b143f3d](https://github.com/openfoodfacts/smooth-app/commit/b143f3d685feeed7efc7c65f054cad7a204c8455))
* 7363 - no "set as" image operation for "OTHER" ([#7612](https://github.com/openfoodfacts/smooth-app/issues/7612)) ([75f4114](https://github.com/openfoodfacts/smooth-app/commit/75f4114c80aff03aee1e408f529286b12b732e16))
* 7379 - currency fix decimals for prices ([#7416](https://github.com/openfoodfacts/smooth-app/issues/7416)) ([5a76910](https://github.com/openfoodfacts/smooth-app/commit/5a76910c0df94ded06621bd60cb6421331590b04))
* 7431 - no health for OPF, sad icon instead of milk sad icon ([#7619](https://github.com/openfoodfacts/smooth-app/issues/7619)) ([0c33509](https://github.com/openfoodfacts/smooth-app/commit/0c33509175b66e7a212a9b3f84dd5340414c8bb6))
* 7431 - now we support simplified KPs only for food ([#7620](https://github.com/openfoodfacts/smooth-app/issues/7620)) ([5947713](https://github.com/openfoodfacts/smooth-app/commit/59477137f664bfed7934c367da8d4c7505b09411))
* 7473 - nutrition facts with not pinned and more compact header ([#7510](https://github.com/openfoodfacts/smooth-app/issues/7510)) ([75d10cd](https://github.com/openfoodfacts/smooth-app/commit/75d10cd1c5cd6b5270a88e30859abaf548d4ae09))
* 7511 - edit folksonomy means just value edit ([#7512](https://github.com/openfoodfacts/smooth-app/issues/7512)) ([23d4692](https://github.com/openfoodfacts/smooth-app/commit/23d46923b664e8e313281d698329a5c4dad41a93))
* 7530 - display barcode at product type selection page ([#7588](https://github.com/openfoodfacts/smooth-app/issues/7588)) ([55f61c3](https://github.com/openfoodfacts/smooth-app/commit/55f61c383993db92158399499dcb46baeee43dcb))
* 7530 - explicitly showing when a barcode is fishy ([#7579](https://github.com/openfoodfacts/smooth-app/issues/7579)) ([2d2e20f](https://github.com/openfoodfacts/smooth-app/commit/2d2e20f10a8db0e2e36503b752c85552a402ab52))
* 7534 - bottom padding for folksonomy list ([#7548](https://github.com/openfoodfacts/smooth-app/issues/7548)) ([550a6dc](https://github.com/openfoodfacts/smooth-app/commit/550a6dc7879e911f1ecafa9870fed57cbeed7b48))
* 7536 - "no settings found" instead of "no product found" ([#7537](https://github.com/openfoodfacts/smooth-app/issues/7537)) ([92d89d6](https://github.com/openfoodfacts/smooth-app/commit/92d89d6f7ff4786f708bb439e6df1db46b290469))
* 7538 - fixed some dark mode issue with OxF preferences ([#7541](https://github.com/openfoodfacts/smooth-app/issues/7541)) ([ad54be2](https://github.com/openfoodfacts/smooth-app/commit/ad54be221def3b99bc100b20185a9de3ea3eb125))
* 7538 - standard color for unwanted ingredient chip ([#7555](https://github.com/openfoodfacts/smooth-app/issues/7555)) ([a2c5252](https://github.com/openfoodfacts/smooth-app/commit/a2c5252aee516fdf1ffb459333b9f35f2b8ede87))
* 7538 - standard colors for preferences, correct project icon ([#7551](https://github.com/openfoodfacts/smooth-app/issues/7551)) ([c56c573](https://github.com/openfoodfacts/smooth-app/commit/c56c573440681483ce38dd3a271d54ed49012c02))
* 7539 - configured settings flag display ([#7547](https://github.com/openfoodfacts/smooth-app/issues/7547)) ([22f2e04](https://github.com/openfoodfacts/smooth-app/commit/22f2e043faf89aae616647b08f6f86c337101e5b))
* 7539 - it's not always a slice of bread ([#7540](https://github.com/openfoodfacts/smooth-app/issues/7540)) ([5dcf011](https://github.com/openfoodfacts/smooth-app/commit/5dcf011adfbbf32b19d2bb4c74106f52ec0ef341))
* 7549 - dismiss warning when attribute searching ([#7550](https://github.com/openfoodfacts/smooth-app/issues/7550)) ([900f1e7](https://github.com/openfoodfacts/smooth-app/commit/900f1e7e09912416007625cb5d7538a099b26be6))
* 7556 - SafeArea for bottom sheet actions ([#7557](https://github.com/openfoodfacts/smooth-app/issues/7557)) ([ca5df62](https://github.com/openfoodfacts/smooth-app/commit/ca5df62dbd7c7b68b1135ef175c4ef9e6b4fc032))
* 7558 - folksonomy property edit as a page and multi-line ([#7575](https://github.com/openfoodfacts/smooth-app/issues/7575)) ([38faa8a](https://github.com/openfoodfacts/smooth-app/commit/38faa8ad86112487dcede7bdaaf01fc34612d4c6))
* 7564 - display a scrollable table for HTML "table text" (KP) ([#7632](https://github.com/openfoodfacts/smooth-app/issues/7632)) ([f553c66](https://github.com/openfoodfacts/smooth-app/commit/f553c66f35d520d1e67c151aa4de9aa522f8decb))
* 7568 - android allow restricted resizability ([#7576](https://github.com/openfoodfacts/smooth-app/issues/7576)) ([d55a6fb](https://github.com/openfoodfacts/smooth-app/commit/d55a6fb13a27412ea28cd6fc9628c2762027fb3e))
* 7586 - NOVA 1 text for NOVA 1 ([#7587](https://github.com/openfoodfacts/smooth-app/issues/7587)) ([599be3a](https://github.com/openfoodfacts/smooth-app/commit/599be3ac4a979f8b9608d5db8d784b6c2ef42cd0))
* 7590 - "add product" - correct page title and logo beyond food + category ([#7591](https://github.com/openfoodfacts/smooth-app/issues/7591)) ([bfbc5a1](https://github.com/openfoodfacts/smooth-app/commit/bfbc5a1c35b90aecc00e2afa85a9370df59f8cb0))
* 7592 - bullet-proof layout on home page ([#7593](https://github.com/openfoodfacts/smooth-app/issues/7593)) ([42a621d](https://github.com/openfoodfacts/smooth-app/commit/42a621d43e1ffbba698efea9fd05f719edcb14af))
* 7623 - cleaner UI/UX for price adding ([#7625](https://github.com/openfoodfacts/smooth-app/issues/7625)) ([ffb03d4](https://github.com/openfoodfacts/smooth-app/commit/ffb03d46dfd1b8ae412404bb39a44745420cbcbe))
* 7674 - unwanted ingredients for the relevant product type ([#7676](https://github.com/openfoodfacts/smooth-app/issues/7676)) ([8edbe7c](https://github.com/openfoodfacts/smooth-app/commit/8edbe7c6bf5fdcb286fbf3cf7af490a9997cd8a2))
* 7680 - removed dependency on torch_light ([#7686](https://github.com/openfoodfacts/smooth-app/issues/7686)) ([5cf3f8a](https://github.com/openfoodfacts/smooth-app/commit/5cf3f8ab30a4ebed89bac294ce6c40cccb08ad92))
* 7689 - persist the Matomo dispatch queue and restore the Sentry store/scanner tags ([#7691](https://github.com/openfoodfacts/smooth-app/issues/7691)) ([bac71af](https://github.com/openfoodfacts/smooth-app/commit/bac71afd115f72e379c0b501b95e5ede20ecd636))
* Add action to include issues in a new project ([f2a1988](https://github.com/openfoodfacts/smooth-app/commit/f2a19888a49d4c56d24ee9149edb20f22ad65dc2))
* Add action to include issues in Translations project ([4760cf0](https://github.com/openfoodfacts/smooth-app/commit/4760cf0f19ef0e898296b95feaeec1722ef58fce))
* Add uriHelper parameter to all Robotoff API calls ([#6624](https://github.com/openfoodfacts/smooth-app/issues/6624)) ([#7419](https://github.com/openfoodfacts/smooth-app/issues/7419)) ([b6b5d45](https://github.com/openfoodfacts/smooth-app/commit/b6b5d45d63026524ebd4b2f604e1a71508366e61))
* add view original image option in photo viewer details ([#7450](https://github.com/openfoodfacts/smooth-app/issues/7450)) ([058b314](https://github.com/openfoodfacts/smooth-app/commit/058b314ffcfec31e5af43784ddd0d9027efb7d49))
* bad epost strings ([#7602](https://github.com/openfoodfacts/smooth-app/issues/7602)) ([5577218](https://github.com/openfoodfacts/smooth-app/commit/557721866a978ee637bd6f93b4c4ce820b7bf470))
* Compress and retry image upload on 413 error ([#7435](https://github.com/openfoodfacts/smooth-app/issues/7435)) ([bb351b8](https://github.com/openfoodfacts/smooth-app/commit/bb351b8bcff3236bb13caaac70dbc2ce30d1cc53))
* Correct spelling in price metrics title ([bb6409d](https://github.com/openfoodfacts/smooth-app/commit/bb6409dee0e29a09659ecc4e27fc2675ca04bce7))
* Delete .github/workflows/github-projects-pr.yml ([5d7c03b](https://github.com/openfoodfacts/smooth-app/commit/5d7c03ba791b204b767659648a30aa3bc978b6ec))
* Delete .github/workflows/github-projects.yml ([d47dae0](https://github.com/openfoodfacts/smooth-app/commit/d47dae0eb65cd6caeafc84fe4afb190237dd975f))
* Enhance GitHub project workflow with new events and permissions ([281270f](https://github.com/openfoodfacts/smooth-app/commit/281270facc8a907a48a0ec4bc1a67ec79e571294))
* Fix typos in localization strings ([#7596](https://github.com/openfoodfacts/smooth-app/issues/7596)) ([7b694c8](https://github.com/openfoodfacts/smooth-app/commit/7b694c849c29912598164535ff0b9a9f2e329ddf))
* infinite scroll not triggering after first page in Prices ([#6815](https://github.com/openfoodfacts/smooth-app/issues/6815)) ([#7425](https://github.com/openfoodfacts/smooth-app/issues/7425)) ([f44e9d4](https://github.com/openfoodfacts/smooth-app/commit/f44e9d488c9c00d6ef9802bcba2b7787b3b9679d))
* install iOS 26.0 platform before building on macos-26 runner ([#7483](https://github.com/openfoodfacts/smooth-app/issues/7483)) ([bcacabb](https://github.com/openfoodfacts/smooth-app/commit/bcacabb16f910babe380b959c8696bb79ddaafad))
* Issue [#7413](https://github.com/openfoodfacts/smooth-app/issues/7413) fixed by placing button to right side of priceCounter widget ([#7414](https://github.com/openfoodfacts/smooth-app/issues/7414)) ([042c6c8](https://github.com/openfoodfacts/smooth-app/commit/042c6c86b1c091171305f326b54076a590cb8066))
* Learn more opens simplified panel instead of full ([#7405](https://github.com/openfoodfacts/smooth-app/issues/7405)) ([8481b9b](https://github.com/openfoodfacts/smooth-app/commit/8481b9b2e46d162215d3b5b568dfeb84d3c9490c))
* Misc UI improvements ([#7387](https://github.com/openfoodfacts/smooth-app/issues/7387)) ([7a48bf3](https://github.com/openfoodfacts/smooth-app/commit/7a48bf368e8208e9f031c3dcb7a5d962f35e2c00))
* pre-check EAN barcode checksum before display to prevent BarcodeException ([#7428](https://github.com/openfoodfacts/smooth-app/issues/7428)) ([e1242f9](https://github.com/openfoodfacts/smooth-app/commit/e1242f9f3ae84e273ab785577ca4bfbf69c1a5d7))
* recent bug introduced about price adding ([f6df424](https://github.com/openfoodfacts/smooth-app/commit/f6df424b2b742650ba751efa0558834dab0647c6))
* translation fixes ([#7607](https://github.com/openfoodfacts/smooth-app/issues/7607)) ([bd5ebe6](https://github.com/openfoodfacts/smooth-app/commit/bd5ebe67f9512b77acad6037cc465a3115d5c3ce))


### 📖 Documentation

* Add Translation QA & i18n Expert guidelines ([#7597](https://github.com/openfoodfacts/smooth-app/issues/7597)) ([8b31224](https://github.com/openfoodfacts/smooth-app/commit/8b31224eed989fd0f7e2e4b16de35e0b071ba42b))
* align Flutter version references with flutter-version.txt ([#7427](https://github.com/openfoodfacts/smooth-app/issues/7427)) ([f3294b8](https://github.com/openfoodfacts/smooth-app/commit/f3294b8532cded1c7071e7fe48b7dbd71087ed00))
* Create README.md for fastlane effort ([df0eeb6](https://github.com/openfoodfacts/smooth-app/commit/df0eeb6170554dbb09800120a926c4b379aa523b))


### 🤖 Automation

* Add README.md for GitHub Agents directory ([02ec28b](https://github.com/openfoodfacts/smooth-app/commit/02ec28b4d4a910e1dd3fc2afdb9a60f9f0ba6c9f))
* Bump version from 4.23.0 to 4.24.0 for Testflight to work ([a25941d](https://github.com/openfoodfacts/smooth-app/commit/a25941dd4a7e41a7565864b9273bd464e8a768fd))
* Delete .gemini directory as it was deprecated ([4165324](https://github.com/openfoodfacts/smooth-app/commit/41653247ded58be05dc11da53a085f9843ba24b8))
* Delete .github/workflows/README_regenerate_translations.md ([687f7e4](https://github.com/openfoodfacts/smooth-app/commit/687f7e41ab850611069fd87da2be6576b803d024))
* Delete .github/workflows/regenerate-translations.yml ([ac6b57c](https://github.com/openfoodfacts/smooth-app/commit/ac6b57cc684f9ed6e2d7353f3f40a722d51da71c))
* Move auto-triage-test.md to agents folder ([ea7c732](https://github.com/openfoodfacts/smooth-app/commit/ea7c7324057067a531ad3b3eb84f5c3b6732fe2c))
* Rename .github/copilot-instructions.md to AGENTS.md ([f48e547](https://github.com/openfoodfacts/smooth-app/commit/f48e547b330c8335f109f06bf88085a88c05320b))


### 🛠 Miscellaneous

* **deps:** bump actions/cache from 5 to 6 ([#7600](https://github.com/openfoodfacts/smooth-app/issues/7600)) ([339974c](https://github.com/openfoodfacts/smooth-app/commit/339974cbe464d287b165d2ee47475292d9f67928))
* **deps:** bump actions/checkout from 6 to 7 ([#7585](https://github.com/openfoodfacts/smooth-app/issues/7585)) ([395641f](https://github.com/openfoodfacts/smooth-app/commit/395641f611e9f19b2dfe868391f8775d3884d23f))
* **deps:** bump actions/dependency-review-action from 4 to 5 ([#7494](https://github.com/openfoodfacts/smooth-app/issues/7494)) ([4bc5ca0](https://github.com/openfoodfacts/smooth-app/commit/4bc5ca019c82d7e4eef8625ef6613bcfe33093cc))
* **deps:** bump actions/labeler from 6 to 7 ([#7646](https://github.com/openfoodfacts/smooth-app/issues/7646)) ([827d4ba](https://github.com/openfoodfacts/smooth-app/commit/827d4ba65e2a443b2113cabbdb7e795e8c8e9300))
* **deps:** bump actions/setup-java from 5.1.0 to 5.2.0 ([#7383](https://github.com/openfoodfacts/smooth-app/issues/7383)) ([9477406](https://github.com/openfoodfacts/smooth-app/commit/947740640e17f58db9424839010545ccac1fb719))
* **deps:** bump actions/setup-java from 5.2.0 to 5.3.0 ([#7584](https://github.com/openfoodfacts/smooth-app/issues/7584)) ([be7d36a](https://github.com/openfoodfacts/smooth-app/commit/be7d36a34314c126ef99a1ac24275df0941a5df7))
* **deps:** bump actions/setup-java from 5.3.0 to 5.4.0 ([#7603](https://github.com/openfoodfacts/smooth-app/issues/7603)) ([fd01766](https://github.com/openfoodfacts/smooth-app/commit/fd017668865e299c9acd23524327edd7b16b1e22))
* **deps:** bump actions/setup-java from 5.4.0 to 5.5.0 ([#7628](https://github.com/openfoodfacts/smooth-app/issues/7628)) ([739e580](https://github.com/openfoodfacts/smooth-app/commit/739e580784234925c6b4318281e56383b97fef09))
* **deps:** bump actions/setup-java from 5.5.0 to 5.6.0 ([#7639](https://github.com/openfoodfacts/smooth-app/issues/7639)) ([37f7922](https://github.com/openfoodfacts/smooth-app/commit/37f7922a83da0db0d512f28818e7f8c430a7fe40))
* **deps:** bump actions/setup-java from 5.6.0 to 5.7.0 ([#7670](https://github.com/openfoodfacts/smooth-app/issues/7670)) ([049972c](https://github.com/openfoodfacts/smooth-app/commit/049972c870f53a63a2015fbc74d5911f68bb68f6))
* **deps:** bump actions/setup-python from 6 to 7 ([#7644](https://github.com/openfoodfacts/smooth-app/issues/7644)) ([65e6986](https://github.com/openfoodfacts/smooth-app/commit/65e6986627945acf20b728f3b2a492559552047d))
* **deps:** bump actions/upload-artifact from 6 to 7 ([#7432](https://github.com/openfoodfacts/smooth-app/issues/7432)) ([897bd99](https://github.com/openfoodfacts/smooth-app/commit/897bd99bc3e32101282a6a00dd3f4beaec3572ae))
* **deps:** bump app_settings in /packages/smooth_app ([#7648](https://github.com/openfoodfacts/smooth-app/issues/7648)) ([d449bf3](https://github.com/openfoodfacts/smooth-app/commit/d449bf3a61a24c5bd4e0bf5fbbf27b7cee5c91bc))
* **deps:** bump audioplayers in /packages/smooth_app ([#7528](https://github.com/openfoodfacts/smooth-app/issues/7528)) ([a2a4a7e](https://github.com/openfoodfacts/smooth-app/commit/a2a4a7e9522913f67ed6033c0460f5165f8f63c3))
* **deps:** bump codecov/codecov-action from 5 to 6 ([#7453](https://github.com/openfoodfacts/smooth-app/issues/7453)) ([3aef04c](https://github.com/openfoodfacts/smooth-app/commit/3aef04c2f432045e96ea232bfad5788cc8d2e978))
* **deps:** bump codecov/codecov-action from 6 to 7 ([#7560](https://github.com/openfoodfacts/smooth-app/issues/7560)) ([8e549ab](https://github.com/openfoodfacts/smooth-app/commit/8e549abd1df946ed31387d0c8c70e9f7e92af73e))
* **deps:** bump connectivity_plus in /packages/smooth_app ([#7605](https://github.com/openfoodfacts/smooth-app/issues/7605)) ([e826d91](https://github.com/openfoodfacts/smooth-app/commit/e826d919e4444c75befd7d6ed1f5428fc09c00e8))
* **deps:** bump connectivity_plus in /packages/smooth_app ([#7637](https://github.com/openfoodfacts/smooth-app/issues/7637)) ([bd79756](https://github.com/openfoodfacts/smooth-app/commit/bd7975685f9d49508bc9862a1cda12098d380c02))
* **deps:** bump connectivity_plus in /packages/smooth_app ([#7653](https://github.com/openfoodfacts/smooth-app/issues/7653)) ([5eabd74](https://github.com/openfoodfacts/smooth-app/commit/5eabd74a931df36d65f045a95f1a6141d4d49c7e))
* **deps:** bump crowdin/github-action from 2.13.0 to 2.14.0 ([#7376](https://github.com/openfoodfacts/smooth-app/issues/7376)) ([8463b5a](https://github.com/openfoodfacts/smooth-app/commit/8463b5a67dc639ff88f46d5e1c420643a33dbaf0))
* **deps:** bump crowdin/github-action from 2.14.0 to 2.14.1 ([#7418](https://github.com/openfoodfacts/smooth-app/issues/7418)) ([cdbd0b8](https://github.com/openfoodfacts/smooth-app/commit/cdbd0b847325a9111fa165168968870166b69f7e))
* **deps:** bump crowdin/github-action from 2.14.1 to 2.15.0 ([#7426](https://github.com/openfoodfacts/smooth-app/issues/7426)) ([57a0589](https://github.com/openfoodfacts/smooth-app/commit/57a0589653602088f43cf067ad02f9e60c3ced4c))
* **deps:** bump crowdin/github-action from 2.15.0 to 2.15.1 ([#7445](https://github.com/openfoodfacts/smooth-app/issues/7445)) ([4fad0bd](https://github.com/openfoodfacts/smooth-app/commit/4fad0bd4ce160eedf2fc37e0c5d990363c3a381a))
* **deps:** bump crowdin/github-action from 2.15.1 to 2.15.2 ([#7446](https://github.com/openfoodfacts/smooth-app/issues/7446)) ([5819af3](https://github.com/openfoodfacts/smooth-app/commit/5819af3a7c0c802d26c45598fce8350460e3c8d8))
* **deps:** bump crowdin/github-action from 2.15.2 to 2.16.0 ([#7455](https://github.com/openfoodfacts/smooth-app/issues/7455)) ([5b8446c](https://github.com/openfoodfacts/smooth-app/commit/5b8446cf627ff701c63170d3b90a18356f16a019))
* **deps:** bump crowdin/github-action from 2.16.0 to 2.16.2 ([#7468](https://github.com/openfoodfacts/smooth-app/issues/7468)) ([b51269d](https://github.com/openfoodfacts/smooth-app/commit/b51269df0fa203e7ce0962914314b4913fe7dcc6))
* **deps:** bump crowdin/github-action from 2.16.2 to 2.16.3 ([#7570](https://github.com/openfoodfacts/smooth-app/issues/7570)) ([bf25e1e](https://github.com/openfoodfacts/smooth-app/commit/bf25e1ea6147e6d55be2081eba9b9c09956cb107))
* **deps:** bump crowdin/github-action from 2.16.3 to 2.16.4 ([#7634](https://github.com/openfoodfacts/smooth-app/issues/7634)) ([6d0c6be](https://github.com/openfoodfacts/smooth-app/commit/6d0c6be6570ffcf7e36c4c95cc2d5dd5fb5b77ef))
* **deps:** bump crowdin/github-action from 2.16.4 to 2.17.0 ([#7651](https://github.com/openfoodfacts/smooth-app/issues/7651)) ([444f6e3](https://github.com/openfoodfacts/smooth-app/commit/444f6e3b710c1b8b56ed9269a06e4234948250f7))
* **deps:** bump faraday ([#7609](https://github.com/openfoodfacts/smooth-app/issues/7609)) ([154131b](https://github.com/openfoodfacts/smooth-app/commit/154131b19053c3fbb2196238b0b3e06a361b6349))
* **deps:** bump faraday ([#7610](https://github.com/openfoodfacts/smooth-app/issues/7610)) ([a8ceec2](https://github.com/openfoodfacts/smooth-app/commit/a8ceec2a3578245caf84256b51f45f348702ae40))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7364](https://github.com/openfoodfacts/smooth-app/issues/7364)) ([2d2d70b](https://github.com/openfoodfacts/smooth-app/commit/2d2d70b7ddf01dbc0339b6165a13a86d0328e146))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7377](https://github.com/openfoodfacts/smooth-app/issues/7377)) ([2532a54](https://github.com/openfoodfacts/smooth-app/commit/2532a549ef8e4e3fcf04dee812943dea50f6c814))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7406](https://github.com/openfoodfacts/smooth-app/issues/7406)) ([39ab9f0](https://github.com/openfoodfacts/smooth-app/commit/39ab9f0940fbb413244a0b11399e2e7d0be96026))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7410](https://github.com/openfoodfacts/smooth-app/issues/7410)) ([f402454](https://github.com/openfoodfacts/smooth-app/commit/f4024543f3e27066faa528d9119d07bc4625f26c))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7433](https://github.com/openfoodfacts/smooth-app/issues/7433)) ([6576e18](https://github.com/openfoodfacts/smooth-app/commit/6576e18d07c0c706768de886b418b3a7fefc73f6))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7466](https://github.com/openfoodfacts/smooth-app/issues/7466)) ([5866384](https://github.com/openfoodfacts/smooth-app/commit/5866384fc22f72cbe4c0cb0030a5ae0e031f69c5))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7476](https://github.com/openfoodfacts/smooth-app/issues/7476)) ([d3248ec](https://github.com/openfoodfacts/smooth-app/commit/d3248ec6bbc7fd5fb02f71caa9e64f63b26573b2))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7495](https://github.com/openfoodfacts/smooth-app/issues/7495)) ([855284e](https://github.com/openfoodfacts/smooth-app/commit/855284e5c6b92c535fade48cba3d5d395d22b7e1))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7518](https://github.com/openfoodfacts/smooth-app/issues/7518)) ([0b5dc22](https://github.com/openfoodfacts/smooth-app/commit/0b5dc229447833522ffc3bb0f3bb1cee0beebd9c))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7561](https://github.com/openfoodfacts/smooth-app/issues/7561)) ([23b0c64](https://github.com/openfoodfacts/smooth-app/commit/23b0c645e4bd249076ea984fd0fc16e0057d39e3))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7572](https://github.com/openfoodfacts/smooth-app/issues/7572)) ([ce8c916](https://github.com/openfoodfacts/smooth-app/commit/ce8c916c794683a10eb05133cde3a4beb82185d5))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7621](https://github.com/openfoodfacts/smooth-app/issues/7621)) ([cffa2d3](https://github.com/openfoodfacts/smooth-app/commit/cffa2d31a20153c9c278a61c4a5c3fd2b5a8f9b0))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7702](https://github.com/openfoodfacts/smooth-app/issues/7702)) ([81ca309](https://github.com/openfoodfacts/smooth-app/commit/81ca3099b505b9fdb32cb1ddd9a063fe750203b1))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7365](https://github.com/openfoodfacts/smooth-app/issues/7365)) ([b7dd298](https://github.com/openfoodfacts/smooth-app/commit/b7dd2987512e97d99a291446d883e2fed602ff49))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7378](https://github.com/openfoodfacts/smooth-app/issues/7378)) ([068d6f4](https://github.com/openfoodfacts/smooth-app/commit/068d6f4a7df1c182b07f273aa811fd8aa42ea949))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7407](https://github.com/openfoodfacts/smooth-app/issues/7407)) ([cfcca5c](https://github.com/openfoodfacts/smooth-app/commit/cfcca5c21e8fab755e0fb12e2a94026c1119e541))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7409](https://github.com/openfoodfacts/smooth-app/issues/7409)) ([47b4f1f](https://github.com/openfoodfacts/smooth-app/commit/47b4f1fb69b7bffcdc177c0a7925963d41b67174))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7434](https://github.com/openfoodfacts/smooth-app/issues/7434)) ([80fa13f](https://github.com/openfoodfacts/smooth-app/commit/80fa13f428afa269e6c37727072656fbf909fc97))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7465](https://github.com/openfoodfacts/smooth-app/issues/7465)) ([e1d3f53](https://github.com/openfoodfacts/smooth-app/commit/e1d3f532acb5d58a8396bbc8cf991f54f83f959f))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7477](https://github.com/openfoodfacts/smooth-app/issues/7477)) ([9e1dbc6](https://github.com/openfoodfacts/smooth-app/commit/9e1dbc62c95d34cc5a6e1ec221624a16a246df84))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7496](https://github.com/openfoodfacts/smooth-app/issues/7496)) ([9555509](https://github.com/openfoodfacts/smooth-app/commit/95555099f454baf08564305f6f6c64707f8817f3))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7517](https://github.com/openfoodfacts/smooth-app/issues/7517)) ([7c5a2d7](https://github.com/openfoodfacts/smooth-app/commit/7c5a2d77b4cd0d1d13cb5600c4176808b24b3b9f))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7562](https://github.com/openfoodfacts/smooth-app/issues/7562)) ([e4b0c16](https://github.com/openfoodfacts/smooth-app/commit/e4b0c16d85a76a325e1b965e3a530cc79307bb8a))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7571](https://github.com/openfoodfacts/smooth-app/issues/7571)) ([24387ba](https://github.com/openfoodfacts/smooth-app/commit/24387bab3ee06eb8739688bb578be500c0ff1f59))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7622](https://github.com/openfoodfacts/smooth-app/issues/7622)) ([a450b72](https://github.com/openfoodfacts/smooth-app/commit/a450b72b58ca42f2a8b49a16330b0ac13a2b9a57))
* **deps:** bump file_picker in /packages/smooth_app ([#7395](https://github.com/openfoodfacts/smooth-app/issues/7395)) ([4ba32f0](https://github.com/openfoodfacts/smooth-app/commit/4ba32f053965823ffd5c2733ba4f6239e159e7a3))
* **deps:** bump file_picker in /packages/smooth_app ([#7671](https://github.com/openfoodfacts/smooth-app/issues/7671)) ([903db2c](https://github.com/openfoodfacts/smooth-app/commit/903db2cf180d0ee1b57e101b54dac956c6072289))
* **deps:** bump flutter_email_sender in /packages/smooth_app ([#7554](https://github.com/openfoodfacts/smooth-app/issues/7554)) ([c208467](https://github.com/openfoodfacts/smooth-app/commit/c2084672d80caecdab83f0204641d905e6b8d15d))
* **deps:** bump flutter_image_compress in /packages/smooth_app ([#7641](https://github.com/openfoodfacts/smooth-app/issues/7641)) ([165b01e](https://github.com/openfoodfacts/smooth-app/commit/165b01ea0a7096f02ad3c02b4e0a4dbd71f70359))
* **deps:** bump flutter_image_compress in /packages/smooth_app ([#7656](https://github.com/openfoodfacts/smooth-app/issues/7656)) ([a286f0a](https://github.com/openfoodfacts/smooth-app/commit/a286f0a932e28f4b15a3b03e6dc9eff9c14f35b1))
* **deps:** bump flutter_map in /packages/smooth_app ([#7615](https://github.com/openfoodfacts/smooth-app/issues/7615)) ([9920330](https://github.com/openfoodfacts/smooth-app/commit/9920330a2633c400d3c20946d2ce038f83ec72e9))
* **deps:** bump flutter_secure_storage in /packages/smooth_app ([#7490](https://github.com/openfoodfacts/smooth-app/issues/7490)) ([d593056](https://github.com/openfoodfacts/smooth-app/commit/d5930562e2ce07ad79d6f018d189e5a937219625))
* **deps:** bump flutter_secure_storage in /packages/smooth_app ([#7497](https://github.com/openfoodfacts/smooth-app/issues/7497)) ([fe0c797](https://github.com/openfoodfacts/smooth-app/commit/fe0c79706b87bab16fb7c234b21435b0161cffa4))
* **deps:** bump flutter_secure_storage in /packages/smooth_app ([#7516](https://github.com/openfoodfacts/smooth-app/issues/7516)) ([191444c](https://github.com/openfoodfacts/smooth-app/commit/191444c261264257bf5f9cf33308a456f2b39607))
* **deps:** bump flutter_secure_storage in /packages/smooth_app ([#7523](https://github.com/openfoodfacts/smooth-app/issues/7523)) ([af154bb](https://github.com/openfoodfacts/smooth-app/commit/af154bbf45808be4dd34993d3a15c55eaeba7167))
* **deps:** bump flutter_svg in /packages/smooth_app ([#7498](https://github.com/openfoodfacts/smooth-app/issues/7498)) ([318137f](https://github.com/openfoodfacts/smooth-app/commit/318137fa150ea387e43a874c94417b1d21a92475))
* **deps:** bump go_router in /packages/smooth_app ([#7489](https://github.com/openfoodfacts/smooth-app/issues/7489)) ([c07bc4c](https://github.com/openfoodfacts/smooth-app/commit/c07bc4cd6099d86ce47f754f9ac3d867dfe9f5ad))
* **deps:** bump go_router in /packages/smooth_app ([#7545](https://github.com/openfoodfacts/smooth-app/issues/7545)) ([20ff518](https://github.com/openfoodfacts/smooth-app/commit/20ff5184186df52a32b7db2b3088347954e4ff0e))
* **deps:** bump googleapis/release-please-action from 4.4.0 to 5.0.0 ([#7469](https://github.com/openfoodfacts/smooth-app/issues/7469)) ([b4b0b31](https://github.com/openfoodfacts/smooth-app/commit/b4b0b314af427c4828f5d81c2a1c001186108f9b))
* **deps:** bump image_picker in /packages/smooth_app ([#7488](https://github.com/openfoodfacts/smooth-app/issues/7488)) ([f7d7f0b](https://github.com/openfoodfacts/smooth-app/commit/f7d7f0b4ddf2798161a29449b33e20cdec095ba8))
* **deps:** bump image_picker in /packages/smooth_app ([#7616](https://github.com/openfoodfacts/smooth-app/issues/7616)) ([6cd3991](https://github.com/openfoodfacts/smooth-app/commit/6cd399169fb0847e1d5b3f79f18456acda1f0480))
* **deps:** bump JamesIves/github-pages-deploy-action ([#7357](https://github.com/openfoodfacts/smooth-app/issues/7357)) ([04225b0](https://github.com/openfoodfacts/smooth-app/commit/04225b02df5fa7fcd31a3a5688659d12625ed883))
* **deps:** bump JamesIves/github-pages-deploy-action ([#7697](https://github.com/openfoodfacts/smooth-app/issues/7697)) ([8705901](https://github.com/openfoodfacts/smooth-app/commit/870590165ff5bdf07114cdab7b31ecc027ce012a))
* **deps:** bump json ([#7451](https://github.com/openfoodfacts/smooth-app/issues/7451)) ([49438d8](https://github.com/openfoodfacts/smooth-app/commit/49438d8c7312d4a8e8620c7e5392247fb9b96bd9))
* **deps:** bump json ([#7452](https://github.com/openfoodfacts/smooth-app/issues/7452)) ([40e882e](https://github.com/openfoodfacts/smooth-app/commit/40e882e92650da6341d0b6e98e2ced3dab3e83e1))
* **deps:** bump l10n_countries in /packages/smooth_app ([#7629](https://github.com/openfoodfacts/smooth-app/issues/7629)) ([429d88d](https://github.com/openfoodfacts/smooth-app/commit/429d88d01ead446ae62482c8b8836a60d9e0a7be))
* **deps:** bump latlong2 from 0.9.1 to 0.10.1 in /packages/smooth_app ([#7617](https://github.com/openfoodfacts/smooth-app/issues/7617)) ([fb00764](https://github.com/openfoodfacts/smooth-app/commit/fb007641011aea63e540f5557e5a65a5686cedf8))
* **deps:** bump maierj/fastlane-action from 3.1.0 to 3.2.0 ([#7569](https://github.com/openfoodfacts/smooth-app/issues/7569)) ([7c6f510](https://github.com/openfoodfacts/smooth-app/commit/7c6f510b6c429b4bc50bbfcb4465f54aa675a3ed))
* **deps:** bump matomo_tracker in /packages/smooth_app ([#7519](https://github.com/openfoodfacts/smooth-app/issues/7519)) ([ae6f6d9](https://github.com/openfoodfacts/smooth-app/commit/ae6f6d9a03e40ccaa4f6151fd338b20ea1b064c4))
* **deps:** bump mockito from 5.6.1 to 5.6.3 in /packages/smooth_app ([#7358](https://github.com/openfoodfacts/smooth-app/issues/7358)) ([2cee7a3](https://github.com/openfoodfacts/smooth-app/commit/2cee7a3a747c0a80acab9226f4ac7d31086fb8b7))
* **deps:** bump path_provider in /packages/smooth_app ([#7581](https://github.com/openfoodfacts/smooth-app/issues/7581)) ([777172a](https://github.com/openfoodfacts/smooth-app/commit/777172a0cdb036ecbbee0d56ef613a1fb48e36a7))
* **deps:** bump path_provider_platform_interface ([#7582](https://github.com/openfoodfacts/smooth-app/issues/7582)) ([165def3](https://github.com/openfoodfacts/smooth-app/commit/165def37122caa99fe289ba1e22d91980d5e59bd))
* **deps:** bump permission_handler in /packages/smooth_app ([#7546](https://github.com/openfoodfacts/smooth-app/issues/7546)) ([25edb6e](https://github.com/openfoodfacts/smooth-app/commit/25edb6ef0c99ef4eb83ee70e14cfe87b72b6fcbd))
* **deps:** bump rive from 0.14.0 to 0.14.1 in /packages/smooth_app ([#7360](https://github.com/openfoodfacts/smooth-app/issues/7360)) ([bea30d9](https://github.com/openfoodfacts/smooth-app/commit/bea30d9b34a720c2c7bdd3df284fad607eb13350))
* **deps:** bump rive from 0.14.1 to 0.14.2 in /packages/smooth_app ([#7401](https://github.com/openfoodfacts/smooth-app/issues/7401)) ([873a6ce](https://github.com/openfoodfacts/smooth-app/commit/873a6ce4298735888bfe30311a81b8a0b67a0e7e))
* **deps:** bump rive from 0.14.10 to 0.14.11 in /packages/smooth_app ([#7688](https://github.com/openfoodfacts/smooth-app/issues/7688)) ([26752cc](https://github.com/openfoodfacts/smooth-app/commit/26752cc6fb68f146dfe2f0ae4e3322c9ee8ede44))
* **deps:** bump rive from 0.14.6 to 0.14.7 in /packages/smooth_app ([#7507](https://github.com/openfoodfacts/smooth-app/issues/7507)) ([2ecef0d](https://github.com/openfoodfacts/smooth-app/commit/2ecef0d1edd82edf9a00f8dca0b8e4260f79bfc5))
* **deps:** bump rive from 0.14.7 to 0.14.8 in /packages/smooth_app ([#7563](https://github.com/openfoodfacts/smooth-app/issues/7563)) ([37e7cf3](https://github.com/openfoodfacts/smooth-app/commit/37e7cf37c3c2649b8448addda1c6d010919ac7a7))
* **deps:** bump rive from 0.14.8 to 0.14.9 in /packages/smooth_app ([#7598](https://github.com/openfoodfacts/smooth-app/issues/7598)) ([6a88267](https://github.com/openfoodfacts/smooth-app/commit/6a88267fa85706ade1aba47a42171641dcbabdf3))
* **deps:** bump rive from 0.14.9 to 0.14.10 in /packages/smooth_app ([#7650](https://github.com/openfoodfacts/smooth-app/issues/7650)) ([26122c0](https://github.com/openfoodfacts/smooth-app/commit/26122c02ceae936517231e6e5b7f9faecf2aee13))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7348](https://github.com/openfoodfacts/smooth-app/issues/7348)) ([650e37f](https://github.com/openfoodfacts/smooth-app/commit/650e37fc8c066e91385c428f25145c13c93a6bc9))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7366](https://github.com/openfoodfacts/smooth-app/issues/7366)) ([4b3d311](https://github.com/openfoodfacts/smooth-app/commit/4b3d311500878ceaab01da5957f375e6ed5a01a0))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7491](https://github.com/openfoodfacts/smooth-app/issues/7491)) ([4adadbb](https://github.com/openfoodfacts/smooth-app/commit/4adadbb73d63280d00e31796f2c7117a8a9a7a87))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7527](https://github.com/openfoodfacts/smooth-app/issues/7527)) ([8760f56](https://github.com/openfoodfacts/smooth-app/commit/8760f56aa914d586c6f30ff065d38d2908fa552b))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7573](https://github.com/openfoodfacts/smooth-app/issues/7573)) ([7ecf977](https://github.com/openfoodfacts/smooth-app/commit/7ecf977ec4163129d48b127d22871deb88119120))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7618](https://github.com/openfoodfacts/smooth-app/issues/7618)) ([fb6562c](https://github.com/openfoodfacts/smooth-app/commit/fb6562c158b1b64a7dd45dd8d9316bba66854a94))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7627](https://github.com/openfoodfacts/smooth-app/issues/7627)) ([3716568](https://github.com/openfoodfacts/smooth-app/commit/3716568b0b11bbba4faa85c380d5002bf354bb27))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7647](https://github.com/openfoodfacts/smooth-app/issues/7647)) ([618dd3c](https://github.com/openfoodfacts/smooth-app/commit/618dd3c22555bdb6ef52365fe0593d493f9fc4ed))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7661](https://github.com/openfoodfacts/smooth-app/issues/7661)) ([c19d133](https://github.com/openfoodfacts/smooth-app/commit/c19d13361632d265e01c3a2ba82ce833211457b7))
* **deps:** bump toshimaru/auto-author-assign from 3.0.1 to 3.0.2 ([#7475](https://github.com/openfoodfacts/smooth-app/issues/7475)) ([ddf8ed2](https://github.com/openfoodfacts/smooth-app/commit/ddf8ed233bdd02cdcd88b0fba6be7c24ca545985))
* **deps:** bump toshimaru/auto-author-assign from 3.0.2 to 3.0.3 ([#7580](https://github.com/openfoodfacts/smooth-app/issues/7580)) ([0208804](https://github.com/openfoodfacts/smooth-app/commit/02088041a512210824695c5cb654341a11a8027e))
* **deps:** bump toshimaru/auto-author-assign from 3.0.3 to 3.1.0 ([#7703](https://github.com/openfoodfacts/smooth-app/issues/7703)) ([6570d04](https://github.com/openfoodfacts/smooth-app/commit/6570d0465cb132124ce581a949b95b9f64f307cf))
* **deps:** bump uuid from 4.5.3 to 4.6.0 in /packages/smooth_app ([#7636](https://github.com/openfoodfacts/smooth-app/issues/7636)) ([9d88520](https://github.com/openfoodfacts/smooth-app/commit/9d8852064f50140c38f2a5eebd6aec370ce77d9f))
* **deps:** bump vector_graphics in /packages/smooth_app ([#7485](https://github.com/openfoodfacts/smooth-app/issues/7485)) ([cc081fc](https://github.com/openfoodfacts/smooth-app/commit/cc081fc2487b2cd937417758494d6e6bf78dab5d))
* **deps:** bump vector_graphics in /packages/smooth_app ([#7499](https://github.com/openfoodfacts/smooth-app/issues/7499)) ([3bb1468](https://github.com/openfoodfacts/smooth-app/commit/3bb1468bde9e2ecce37430e455701f706d612b1c))
* **deps:** bump vector_graphics in /packages/smooth_app ([#7504](https://github.com/openfoodfacts/smooth-app/issues/7504)) ([8599624](https://github.com/openfoodfacts/smooth-app/commit/8599624b1718b0202e7adb35139f7a59d126ea84))
* **deps:** bump vector_graphics in /packages/smooth_app ([#7673](https://github.com/openfoodfacts/smooth-app/issues/7673)) ([e2bba60](https://github.com/openfoodfacts/smooth-app/commit/e2bba60fa1be00769d52c282fec714dee2094614))
* **deps:** bump webview_flutter in /packages/smooth_app ([#7352](https://github.com/openfoodfacts/smooth-app/issues/7352)) ([b2eae0f](https://github.com/openfoodfacts/smooth-app/commit/b2eae0f28ef18c86d03ca2d60930e8d91936252e))
* **deps:** bump webview_flutter in /packages/smooth_app ([#7578](https://github.com/openfoodfacts/smooth-app/issues/7578)) ([3252e56](https://github.com/openfoodfacts/smooth-app/commit/3252e56838e1318e7a898b0a0f37b327284f9376))
* **deps:** bump webview_flutter in /packages/smooth_app ([#7630](https://github.com/openfoodfacts/smooth-app/issues/7630)) ([6dd5b21](https://github.com/openfoodfacts/smooth-app/commit/6dd5b21fbac79ab3e38958a896ba21b1de1ca3b0))
* **deps:** bump webview_flutter_android in /packages/smooth_app ([#7487](https://github.com/openfoodfacts/smooth-app/issues/7487)) ([949a63a](https://github.com/openfoodfacts/smooth-app/commit/949a63a1bf9356dc36a936b4128948e2929d254e))
* **deps:** bump webview_flutter_wkwebview in /packages/smooth_app ([#7438](https://github.com/openfoodfacts/smooth-app/issues/7438)) ([15a3af3](https://github.com/openfoodfacts/smooth-app/commit/15a3af3a3bb0c6d690a5be00a6bd45462004be4e))
* Ignore generated translations files ([#7367](https://github.com/openfoodfacts/smooth-app/issues/7367)) ([ef7611c](https://github.com/openfoodfacts/smooth-app/commit/ef7611ca0eb5bc236aa61725f125bbdc8b444753))
* l10n_countries breaking change and renamed country name as "localizedName" ([#7486](https://github.com/openfoodfacts/smooth-app/issues/7486)) ([ccbe7b8](https://github.com/openfoodfacts/smooth-app/commit/ccbe7b8f2eda71833afd7d92ef573f6fd0c9b3a7))
* New translations to review and merge ([#7337](https://github.com/openfoodfacts/smooth-app/issues/7337)) ([8c9cc9d](https://github.com/openfoodfacts/smooth-app/commit/8c9cc9dca647b8da098879985b64ab76e7816370))
* New translations to review and merge ([#7385](https://github.com/openfoodfacts/smooth-app/issues/7385)) ([44551b7](https://github.com/openfoodfacts/smooth-app/commit/44551b7c9b03968cff283462adfb4dfcd2ca0cf1))
* New translations to review and merge ([#7393](https://github.com/openfoodfacts/smooth-app/issues/7393)) ([9a26133](https://github.com/openfoodfacts/smooth-app/commit/9a261334b7807922a0802410f319e232887e50e9))
* New translations to review and merge ([#7402](https://github.com/openfoodfacts/smooth-app/issues/7402)) ([a5735bf](https://github.com/openfoodfacts/smooth-app/commit/a5735bf19f4347050cb4cc20efb152d606c32557))
* New translations to review and merge ([#7631](https://github.com/openfoodfacts/smooth-app/issues/7631)) ([a69a68a](https://github.com/openfoodfacts/smooth-app/commit/a69a68ad3bfc35864f56b76bf12ad3d2467697ba))
* no more impeller explicit opt-out ([#7502](https://github.com/openfoodfacts/smooth-app/issues/7502)) ([748ab65](https://github.com/openfoodfacts/smooth-app/commit/748ab653f8e651ba5545b4a2c194d86afa5a05af))
* regenerate translation files ([#7343](https://github.com/openfoodfacts/smooth-app/issues/7343)) ([3fdd20f](https://github.com/openfoodfacts/smooth-app/commit/3fdd20fabc2fdc5fbceb4acd038c6b00fe94422b))
* upgrade to async 2.13.1 ([#7460](https://github.com/openfoodfacts/smooth-app/issues/7460)) ([8e1ba4e](https://github.com/openfoodfacts/smooth-app/commit/8e1ba4e833155170d5051a82fd4ab6ceb2028ceb))
* upgrade to flutter 3.41.8 ([#7474](https://github.com/openfoodfacts/smooth-app/issues/7474)) ([3ce5d99](https://github.com/openfoodfacts/smooth-app/commit/3ce5d991cec7c3687a4a272a09d2be44378ac15b))

## [4.23.0](https://github.com/openfoodfacts/smooth-app/compare/v4.22.3...v4.23.0) (2026-01-05)


### 🚀 Features

* 5681 - Add background tasks for folksonomy updates ([#7231](https://github.com/openfoodfacts/smooth-app/issues/7231)) ([21cae54](https://github.com/openfoodfacts/smooth-app/commit/21cae54bccfd24543abcb728de15553cfb3a8139))
* 5861 - Refresh folksonomy with product refresh ([#7253](https://github.com/openfoodfacts/smooth-app/issues/7253)) ([3cdbdbb](https://github.com/openfoodfacts/smooth-app/commit/3cdbdbbadc14f77b03dfe9c42957a842cbb5698c))
* 6916 - nutrients for pet food (and human food of course) ([#7309](https://github.com/openfoodfacts/smooth-app/issues/7309)) ([bb1259f](https://github.com/openfoodfacts/smooth-app/commit/bb1259fc1e4c36a9f4f1658b0d036cc74ab03c7f))
* Product header improvements (title/brands/qty) ([#7331](https://github.com/openfoodfacts/smooth-app/issues/7331)) ([8dbd26e](https://github.com/openfoodfacts/smooth-app/commit/8dbd26e0acf112faa35a550574ba80e7be517e6c))
* Support searching for barcodes from GS1 Sunrise 2027 ([#7266](https://github.com/openfoodfacts/smooth-app/issues/7266)) ([6713134](https://github.com/openfoodfacts/smooth-app/commit/6713134676dea5bdfce2398c8fdcd7b0823e293a))


### 🐛 Bug Fixes

* 7093 - taking changed product types into consideration ([#7226](https://github.com/openfoodfacts/smooth-app/issues/7226)) ([46d2143](https://github.com/openfoodfacts/smooth-app/commit/46d2143dd090873dc6b92db1030dafd03f7d5686))
* **ci:** Correct directory path for ml_kit pub package-ecosystem ([#7279](https://github.com/openfoodfacts/smooth-app/issues/7279)) ([0f95079](https://github.com/openfoodfacts/smooth-app/commit/0f95079f988b8531352ae47b746562efdac54e82))
* Fix pluralization logic in multiselect title ([280cabf](https://github.com/openfoodfacts/smooth-app/commit/280cabfc2298043c104a17d6e982f00bacf74007))
* grammar, spelling, and formatting errors in app_en.arb ([#7307](https://github.com/openfoodfacts/smooth-app/issues/7307)) ([ae4d7da](https://github.com/openfoodfacts/smooth-app/commit/ae4d7da733daaceedc92b417cacc63146588b687))


### 🤖 Automation

* Add price_proof_page.dart to labeler configuration ([45d1964](https://github.com/openfoodfacts/smooth-app/commit/45d19640334ea6152dede6c381920889d1d4a6c6))
* Automate release of Open Beauty Facts, Open Pet Food Facts, and Open Products Facts for Android and iOS ([#7261](https://github.com/openfoodfacts/smooth-app/issues/7261)) ([39ece14](https://github.com/openfoodfacts/smooth-app/commit/39ece14e37f2c638a8242365adb82b116ce8aed8))
* Remove disk space cleanup step from workflow ([64e0d67](https://github.com/openfoodfacts/smooth-app/commit/64e0d674e5fff55421e16fb82f30fae1ec5fbedc))
* Rename one-check.yml to translation-plural-check.yml ([7dc290f](https://github.com/openfoodfacts/smooth-app/commit/7dc290f6eba82dcb24712fe4467e791b7b353097))


### 🛠 Miscellaneous

* **deps:** bump actions/cache from 4 to 5 ([#7273](https://github.com/openfoodfacts/smooth-app/issues/7273)) ([ff879d3](https://github.com/openfoodfacts/smooth-app/commit/ff879d30bc625c152c4b7ca8efb6410ab70b5dab))
* **deps:** bump actions/checkout from 5 to 6 ([#7250](https://github.com/openfoodfacts/smooth-app/issues/7250)) ([5093bc1](https://github.com/openfoodfacts/smooth-app/commit/5093bc17958118b13181dca5aae14ed7b6e9ade2))
* **deps:** bump actions/setup-java from 5.0.0 to 5.1.0 ([#7265](https://github.com/openfoodfacts/smooth-app/issues/7265)) ([185a7c3](https://github.com/openfoodfacts/smooth-app/commit/185a7c3b4a1a6b5146ca2023ab26645b18818643))
* **deps:** bump actions/upload-artifact from 5 to 6 ([#7283](https://github.com/openfoodfacts/smooth-app/issues/7283)) ([07d7f9f](https://github.com/openfoodfacts/smooth-app/commit/07d7f9f6a7de44412d718b261d40c092befee844))
* **deps:** bump app_settings in /packages/smooth_app ([#7288](https://github.com/openfoodfacts/smooth-app/issues/7288)) ([4679497](https://github.com/openfoodfacts/smooth-app/commit/467949737b32f5a85054248635c38e164ba318b3))
* **deps:** bump aws-sdk-s3 ([#7300](https://github.com/openfoodfacts/smooth-app/issues/7300)) ([d32807e](https://github.com/openfoodfacts/smooth-app/commit/d32807e1d5bc9d140ea5ecfb2ca2e76e4ecb4f52))
* **deps:** bump crowdin/github-action from 2.12.0 to 2.13.0 ([#7262](https://github.com/openfoodfacts/smooth-app/issues/7262)) ([39a7202](https://github.com/openfoodfacts/smooth-app/commit/39a72023dca54db069a8be685fd5e7f4cca73a8a))
* **deps:** bump device_info_plus in /packages/smooth_app ([#7267](https://github.com/openfoodfacts/smooth-app/issues/7267)) ([9f2d38d](https://github.com/openfoodfacts/smooth-app/commit/9f2d38d60bfc869d6de24f3b35ad25b85dfb4679))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7255](https://github.com/openfoodfacts/smooth-app/issues/7255)) ([bf83553](https://github.com/openfoodfacts/smooth-app/commit/bf83553dccf267f2ffb8ec3b6046a622c49b1e27))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7284](https://github.com/openfoodfacts/smooth-app/issues/7284)) ([7ad9582](https://github.com/openfoodfacts/smooth-app/commit/7ad9582bb0f0a037a4de3d5f293ddc95b6ec7c0c))
* **deps:** bump fastlane in /packages/smooth_app/android ([#7297](https://github.com/openfoodfacts/smooth-app/issues/7297)) ([1ed5dce](https://github.com/openfoodfacts/smooth-app/commit/1ed5dce7cd45b3d1820cf41a5fbedda448488692))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7256](https://github.com/openfoodfacts/smooth-app/issues/7256)) ([020cf5c](https://github.com/openfoodfacts/smooth-app/commit/020cf5c6e5daab219bc1c97f5fdaf8a25dcf980b))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7285](https://github.com/openfoodfacts/smooth-app/issues/7285)) ([2b8df9a](https://github.com/openfoodfacts/smooth-app/commit/2b8df9ad63c318ad3980f47d19d084548f23233b))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#7296](https://github.com/openfoodfacts/smooth-app/issues/7296)) ([c81808e](https://github.com/openfoodfacts/smooth-app/commit/c81808e27fe6fd9f7edea36c0d4f985adb7f7d20))
* **deps:** bump file_picker in /packages/smooth_app ([#7280](https://github.com/openfoodfacts/smooth-app/issues/7280)) ([5943908](https://github.com/openfoodfacts/smooth-app/commit/59439080ccf112c103c9093b37907654238d3388))
* **deps:** bump file_picker in /packages/smooth_app ([#7298](https://github.com/openfoodfacts/smooth-app/issues/7298)) ([7085fee](https://github.com/openfoodfacts/smooth-app/commit/7085fee8a3f27feac4fbc6f92202592a18f66f7b))
* **deps:** bump flutter_custom_tabs in /packages/smooth_app ([#7290](https://github.com/openfoodfacts/smooth-app/issues/7290)) ([abe7214](https://github.com/openfoodfacts/smooth-app/commit/abe721408f1e15d6b9099a5923f9c2674612b452))
* **deps:** bump flutter_svg in /packages/smooth_app ([#7277](https://github.com/openfoodfacts/smooth-app/issues/7277)) ([0dcaa8e](https://github.com/openfoodfacts/smooth-app/commit/0dcaa8e3816d7db1abfd18abc60aeb36cf8ec6ed))
* **deps:** bump go_router in /packages/smooth_app ([#7275](https://github.com/openfoodfacts/smooth-app/issues/7275)) ([789ce5b](https://github.com/openfoodfacts/smooth-app/commit/789ce5bf6a8fc32db2c5ae08866f726d883fd742))
* **deps:** bump image from 4.5.4 to 4.6.0 in /packages/smooth_app ([#7278](https://github.com/openfoodfacts/smooth-app/issues/7278)) ([dd32e06](https://github.com/openfoodfacts/smooth-app/commit/dd32e06fa5cc88217a3dde3072257a9256faa971))
* **deps:** bump JamesIves/github-pages-deploy-action ([#7272](https://github.com/openfoodfacts/smooth-app/issues/7272)) ([c72a050](https://github.com/openfoodfacts/smooth-app/commit/c72a05053520d632effca0631ddf400573fc98aa))
* **deps:** bump mockito from 5.5.1 to 5.6.1 in /packages/smooth_app ([#7251](https://github.com/openfoodfacts/smooth-app/issues/7251)) ([05219e3](https://github.com/openfoodfacts/smooth-app/commit/05219e3ae5ee23eff7ef425fb7d13ffd8feb961f))
* **deps:** bump peter-evans/create-pull-request from 7 to 8 ([#7271](https://github.com/openfoodfacts/smooth-app/issues/7271)) ([cfd8ba5](https://github.com/openfoodfacts/smooth-app/commit/cfd8ba53e7e6ef2390f6f0e4608afdab4bd83612))
* **deps:** bump rive in /packages/smooth_app ([#7244](https://github.com/openfoodfacts/smooth-app/issues/7244)) ([a78288d](https://github.com/openfoodfacts/smooth-app/commit/a78288d89bc1f1bcd8c6b2ce587795c1e1437a29))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7292](https://github.com/openfoodfacts/smooth-app/issues/7292)) ([e84204d](https://github.com/openfoodfacts/smooth-app/commit/e84204d6e63423eb68809724ce45c376b3a4b715))
* **deps:** bump shared_preferences in /packages/smooth_app ([#7276](https://github.com/openfoodfacts/smooth-app/issues/7276)) ([5b1b3d3](https://github.com/openfoodfacts/smooth-app/commit/5b1b3d357aad871c36dad86f68534924580208b6))
* **deps:** bump toshimaru/auto-author-assign from 2.1.1 to 3.0.0 ([#7302](https://github.com/openfoodfacts/smooth-app/issues/7302)) ([5176654](https://github.com/openfoodfacts/smooth-app/commit/51766545db3d05f3157bcedd0e3af86162064aaf))
* **deps:** bump toshimaru/auto-author-assign from 3.0.0 to 3.0.1 ([#7308](https://github.com/openfoodfacts/smooth-app/issues/7308)) ([3b04c9c](https://github.com/openfoodfacts/smooth-app/commit/3b04c9c358459e9f4831f96b39f1b3167eaa6df4))
* **deps:** bump webview_flutter_android in /packages/smooth_app ([#7246](https://github.com/openfoodfacts/smooth-app/issues/7246)) ([6ca7e23](https://github.com/openfoodfacts/smooth-app/commit/6ca7e23b1a490aaf7bec4143b5f21eedde74e3e1))
* **deps:** bump webview_flutter_android in /packages/smooth_app ([#7289](https://github.com/openfoodfacts/smooth-app/issues/7289)) ([8c35563](https://github.com/openfoodfacts/smooth-app/commit/8c3556316a9f9fb01141e540cf3bc7c5f674f5bf))
* **deps:** bump webview_flutter_wkwebview in /packages/smooth_app ([#7268](https://github.com/openfoodfacts/smooth-app/issues/7268)) ([ad7d75e](https://github.com/openfoodfacts/smooth-app/commit/ad7d75eda23ed98bbaaaa6e81d6cf2aa2757156a))
* New translations to review and merge ([#7218](https://github.com/openfoodfacts/smooth-app/issues/7218)) ([aeec95f](https://github.com/openfoodfacts/smooth-app/commit/aeec95ff4f1b69e84f7a603d71c090698288ab79))
* New translations to review and merge ([#7236](https://github.com/openfoodfacts/smooth-app/issues/7236)) ([f2f690d](https://github.com/openfoodfacts/smooth-app/commit/f2f690deb89bdb7bbe623e86835ab212a50a2d15))
* New translations to review and merge ([#7318](https://github.com/openfoodfacts/smooth-app/issues/7318)) ([50ff151](https://github.com/openfoodfacts/smooth-app/commit/50ff151af4c4268032e708153e1d5249ea42e2ca))
* regenerate translation files ([#7235](https://github.com/openfoodfacts/smooth-app/issues/7235)) ([2e8e3ad](https://github.com/openfoodfacts/smooth-app/commit/2e8e3ad4626c9d5bee996092b52174b9be8ecdfe))
* regenerate translation files ([#7240](https://github.com/openfoodfacts/smooth-app/issues/7240)) ([0259afa](https://github.com/openfoodfacts/smooth-app/commit/0259afa50ce4f51b93c3947ac060336a7df95ba9))
* regenerate translation files ([#7242](https://github.com/openfoodfacts/smooth-app/issues/7242)) ([ffcf354](https://github.com/openfoodfacts/smooth-app/commit/ffcf354b6c9ab4a0bfbca0fe776cf363b77e367a))
* regenerate translation files ([#7248](https://github.com/openfoodfacts/smooth-app/issues/7248)) ([f51aa00](https://github.com/openfoodfacts/smooth-app/commit/f51aa00fa832fb0e1a6d0902e55d93e95f7b9cdb))
* regenerate translation files ([#7336](https://github.com/openfoodfacts/smooth-app/issues/7336)) ([e94ad1a](https://github.com/openfoodfacts/smooth-app/commit/e94ad1a1d0b20caecb29a66fb01590d18aa9d174))

## [4.22.3](https://github.com/openfoodfacts/smooth-app/compare/v4.22.2...v4.22.3) (2025-11-12)


### 🐛 Bug Fixes

* Hotfix: Rive animation & search bar ([#7225](https://github.com/openfoodfacts/smooth-app/issues/7225)) ([ee88ade](https://github.com/openfoodfacts/smooth-app/commit/ee88adebe7910d42da50a6cc566d1ee007d87470))


### 🛠 Miscellaneous

* **deps:** bump file_picker in /packages/smooth_app ([#7207](https://github.com/openfoodfacts/smooth-app/issues/7207)) ([1d4d217](https://github.com/openfoodfacts/smooth-app/commit/1d4d217f420dbecdf146e0098fe199e130d3c94c))
* **deps:** bump image_picker in /packages/smooth_app ([#7223](https://github.com/openfoodfacts/smooth-app/issues/7223)) ([6f5174f](https://github.com/openfoodfacts/smooth-app/commit/6f5174fad32393a2403e08eb22a41dce58b94ca7))

## [4.22.2](https://github.com/openfoodfacts/smooth-app/compare/v4.22.1...v4.22.2) (2025-11-12)


### 🐛 Bug Fixes

* Use ubuntu-latest runner for create-release job requiring Docker ([#7219](https://github.com/openfoodfacts/smooth-app/issues/7219)) ([ad46058](https://github.com/openfoodfacts/smooth-app/commit/ad46058bbaa6c8cb54808fa6622b23ef2b913498))

## [4.22.1](https://github.com/openfoodfacts/smooth-app/compare/v4.22.0...v4.22.1) (2025-11-12)


### 🐛 Bug Fixes

* Update GitHub Actions runner to use ubuntu-latest ([c37ff59](https://github.com/openfoodfacts/smooth-app/commit/c37ff59168d7262b7dc7c485a286a0661897b845))

## [4.22.0](https://github.com/openfoodfacts/smooth-app/compare/v4.21.0...v4.22.0) (2025-11-12)


### 🚀 Features

* 4679 - added a way to edit traces ([#6495](https://github.com/openfoodfacts/smooth-app/issues/6495)) ([b3b9ed8](https://github.com/openfoodfacts/smooth-app/commit/b3b9ed8ad9939e77b8e80b2b99a2f1b6c25e17c0))
* 5411 - now uses nominatim location search if it looks like OSM type/id ([#6398](https://github.com/openfoodfacts/smooth-app/issues/6398)) ([d104a39](https://github.com/openfoodfacts/smooth-app/commit/d104a39447816d53609f03ccccf60c1807dbdca0))
* 5455 - new "data quality" link in "contribute" page ([#6401](https://github.com/openfoodfacts/smooth-app/issues/6401)) ([44c43ba](https://github.com/openfoodfacts/smooth-app/commit/44c43ba179126d5b930b8cdf4b720160893ac214))
* 5553 - add prices for category products ([#6552](https://github.com/openfoodfacts/smooth-app/issues/6552)) ([9db5c5e](https://github.com/openfoodfacts/smooth-app/commit/9db5c5ef9ef82d3e5334142a12a2ca40d6a69bda))
* 5689 - separate tasks (proof upload and prices adding) ([#6781](https://github.com/openfoodfacts/smooth-app/issues/6781)) ([2396d04](https://github.com/openfoodfacts/smooth-app/commit/2396d042862df5f048308791445a989d97fab557))
* 5861 - Save folksonomy data locally for offline viewing ([#7091](https://github.com/openfoodfacts/smooth-app/issues/7091)) ([40eb643](https://github.com/openfoodfacts/smooth-app/commit/40eb64309cc1d27b6669fc842f2bea0fc9914dc6))
* 5861 - Save folksonomy updates transiently ([#7108](https://github.com/openfoodfacts/smooth-app/issues/7108)) ([405ffce](https://github.com/openfoodfacts/smooth-app/commit/405ffce392320b7275e67aa08048e398e89c60e6))
* 5963 - store nutrient order and names in database ([#6399](https://github.com/openfoodfacts/smooth-app/issues/6399)) ([205894b](https://github.com/openfoodfacts/smooth-app/commit/205894b9d9f47125db0fde65a56635e372df7cc2))
* 5988 - new "top price products" page ([#6310](https://github.com/openfoodfacts/smooth-app/issues/6310)) ([0c9eadf](https://github.com/openfoodfacts/smooth-app/commit/0c9eadfcf0258de4feb71d946d0ca453214759a7))
* 6010 - shortcut to the price contribution assistant ([#6394](https://github.com/openfoodfacts/smooth-app/issues/6394)) ([8ab1483](https://github.com/openfoodfacts/smooth-app/commit/8ab14838a5a1d4c53d2a3ea560d486c291fb85b3))
* 6017 - from proof page, show previously added prices ([#6395](https://github.com/openfoodfacts/smooth-app/issues/6395)) ([ab7c74c](https://github.com/openfoodfacts/smooth-app/commit/ab7c74c7d31da6a484e9545e2b87c70e15638872))
* 6019 - add autocompletion in the property input of folksonomy engine ([#6859](https://github.com/openfoodfacts/smooth-app/issues/6859)) ([ddc3c23](https://github.com/openfoodfacts/smooth-app/commit/ddc3c23a6e6efc42e87044d9dab5f70c97bfc203))
* 6104 - "eraser" feature for new images of "product" products ([#6388](https://github.com/openfoodfacts/smooth-app/issues/6388)) ([d1324df](https://github.com/openfoodfacts/smooth-app/commit/d1324dfabecd79fc1e33466f4ea963c8b9d02278))
* 6289 - bulk proof upload page ([#6437](https://github.com/openfoodfacts/smooth-app/issues/6437)) ([96d54b9](https://github.com/openfoodfacts/smooth-app/commit/96d54b90021182bea2ed9a209cb1279c0d353083))
* 6289 - faster bulk proof upload without cropping ([#6486](https://github.com/openfoodfacts/smooth-app/issues/6486)) ([5a88d11](https://github.com/openfoodfacts/smooth-app/commit/5a88d11396cc10c393cbe72010f52a0ce10d338e))
* 6479 - price count as badge for proof images ([#6795](https://github.com/openfoodfacts/smooth-app/issues/6795)) ([849525c](https://github.com/openfoodfacts/smooth-app/commit/849525c0c1ae5140e08ffc02736bea13aa231dd1))
* 6523 - upgrade to l10n_countries ([#6653](https://github.com/openfoodfacts/smooth-app/issues/6653)) ([281d803](https://github.com/openfoodfacts/smooth-app/commit/281d8039426f0417abb19da81a21fe91c2dd819c))
* 6591 - update OxF data with Prices data ([#6667](https://github.com/openfoodfacts/smooth-app/issues/6667)) ([9829a10](https://github.com/openfoodfacts/smooth-app/commit/9829a10cc8c83df0a21d2e712d75f97349493326))
* 6700 - display of "no barcode" data ([#6786](https://github.com/openfoodfacts/smooth-app/issues/6786)) ([222c5c4](https://github.com/openfoodfacts/smooth-app/commit/222c5c4d1e4d62ab60f68e758e52e46c645f637e))
* 6790 - reuse price tokens ([#6793](https://github.com/openfoodfacts/smooth-app/issues/6793)) ([800344f](https://github.com/openfoodfacts/smooth-app/commit/800344f2eec773ddb10cccc88d6b660a9a5aa7ec))
* 6819 - implemented KP actions edit_product and report_product_to_nutripatrol ([#7028](https://github.com/openfoodfacts/smooth-app/issues/7028)) ([91dcd7b](https://github.com/openfoodfacts/smooth-app/commit/91dcd7b00fa53354bcc022e644c16fb97d5a3f20))
* 6847 - explicit "popularity" order for Hunger Games ([#6850](https://github.com/openfoodfacts/smooth-app/issues/6850)) ([60c6fbf](https://github.com/openfoodfacts/smooth-app/commit/60c6fbffb2a37eaf9d2ecc1ba528d54fd15ba231))
* 6918 - counting how many times a background task failed ([#7057](https://github.com/openfoodfacts/smooth-app/issues/7057)) ([a122cc2](https://github.com/openfoodfacts/smooth-app/commit/a122cc27c1afb4282260a1b9b31bc03be50237c8))
* 6944 - food attribute search enabled ([#7141](https://github.com/openfoodfacts/smooth-app/issues/7141)) ([1a92414](https://github.com/openfoodfacts/smooth-app/commit/1a924140bb25e091aee47a4ae697639b8e0e48c7))
* 6955 - price location is now null by default ([#6985](https://github.com/openfoodfacts/smooth-app/issues/6985)) ([96ad909](https://github.com/openfoodfacts/smooth-app/commit/96ad909dc87f637f155f52bccfcfa984aeb502fc))
* 7017 - top products goes to price product page ([#7021](https://github.com/openfoodfacts/smooth-app/issues/7021)) ([9808deb](https://github.com/openfoodfacts/smooth-app/commit/9808deb79671712a2280ea5ed21823670373a3f9))
* 7099 - clickable folksonomy URLs ([#7123](https://github.com/openfoodfacts/smooth-app/issues/7123)) ([28b1519](https://github.com/openfoodfacts/smooth-app/commit/28b151922b0c49259ab89c0f0d471a5230223270))
* 7100 - added "edit folksonomy" to edit product page ([#7121](https://github.com/openfoodfacts/smooth-app/issues/7121)) ([5d6f62e](https://github.com/openfoodfacts/smooth-app/commit/5d6f62eef124e42b3ca54d5c47c77f4042651cf0))
* 7103 - ignore product background tasks for some products ([#7119](https://github.com/openfoodfacts/smooth-app/issues/7119)) ([44adcc8](https://github.com/openfoodfacts/smooth-app/commit/44adcc82e4710608c170be126fb20d02d939e57e))
* 7111 - count chip for folksonomy ([#7117](https://github.com/openfoodfacts/smooth-app/issues/7117)) ([9e57934](https://github.com/openfoodfacts/smooth-app/commit/9e579346b0d413798aee8cfcb5620ada845e9503))
* Add /update-goldens action and rocket reactions to on-demand workflow ([#7182](https://github.com/openfoodfacts/smooth-app/issues/7182)) ([de02385](https://github.com/openfoodfacts/smooth-app/commit/de02385230491b15267ad105a1a83ca041be5044))
* Add GitHub Action to automatically regenerate translation files ([#6893](https://github.com/openfoodfacts/smooth-app/issues/6893)) ([6627500](https://github.com/openfoodfacts/smooth-app/commit/6627500adaf845e45328e4f2183461f7bc499848))
* Add infinite scrolling to the various Open Prices ListViews. ([#6561](https://github.com/openfoodfacts/smooth-app/issues/6561)) ([3e91178](https://github.com/openfoodfacts/smooth-app/commit/3e91178f429fb13707e66777cdcaf5a11775414a))
* Add Mastodon, TikTok, and BlueSky social media accounts to links and update assets ([#6343](https://github.com/openfoodfacts/smooth-app/issues/6343)) ([dff1c58](https://github.com/openfoodfacts/smooth-app/commit/dff1c58a270e5b22970318ddb7af82dc79061b31))
* add packaging photo access in packaging components screen ([#6452](https://github.com/openfoodfacts/smooth-app/issues/6452)) ([a031602](https://github.com/openfoodfacts/smooth-app/commit/a031602e5ebad7bbb1fc1662307f08f6b03037f8))
* add properties (Folksonomy Engine) button to navbar  ([#6505](https://github.com/openfoodfacts/smooth-app/issues/6505)) ([9a23a8c](https://github.com/openfoodfacts/smooth-app/commit/9a23a8c5ba975b78f876709b635472e5ef0c8cab))
* Added ability to export and import user product lists ([#6304](https://github.com/openfoodfacts/smooth-app/issues/6304)) ([0ac763d](https://github.com/openfoodfacts/smooth-app/commit/0ac763d98a87cecf311611b5d1c673ddee785df2))
* Added Matomo event for producers signups from the app ([#6418](https://github.com/openfoodfacts/smooth-app/issues/6418)) ([12c2569](https://github.com/openfoodfacts/smooth-app/commit/12c2569b8109229152fdc5df294c8929452d11d2))
* Added Robotoff nutrition extraction to nutrition edit page ([#6366](https://github.com/openfoodfacts/smooth-app/issues/6366)) ([e93f069](https://github.com/openfoodfacts/smooth-app/commit/e93f0692c40d8c6c6030c764c84eaeb114b1e79f))
* added shortcut link for community calendar (closes [#5536](https://github.com/openfoodfacts/smooth-app/issues/5536)) ([#6472](https://github.com/openfoodfacts/smooth-app/issues/6472)) ([d9648b1](https://github.com/openfoodfacts/smooth-app/commit/d9648b14c69e34293a27c1658390f92cba915276))
* added some shortcut links in prices section ([#6408](https://github.com/openfoodfacts/smooth-app/issues/6408)) ([9850ebe](https://github.com/openfoodfacts/smooth-app/commit/9850ebe8c6be6e02e91ceb9f1491ade67ba441d5))
* Added stats view to the prices ([#6553](https://github.com/openfoodfacts/smooth-app/issues/6553)) ([4e8b6f3](https://github.com/openfoodfacts/smooth-app/commit/4e8b6f344fd73a450e578cfc353e9677fda89677))
* Adding Open Food Facts guides ([#6998](https://github.com/openfoodfacts/smooth-app/issues/6998)) ([71caf4f](https://github.com/openfoodfacts/smooth-app/commit/71caf4f858d2a41e640f541ad10d7f6454665636))
* Adding Robotoff Questions to product edition ([#6389](https://github.com/openfoodfacts/smooth-app/issues/6389)) ([95c1d51](https://github.com/openfoodfacts/smooth-app/commit/95c1d514511d658dd5a1044484bf230bc3673afc))
* Adding Robotoff Questions to product edition ([#6407](https://github.com/openfoodfacts/smooth-app/issues/6407)) ([f6284e0](https://github.com/openfoodfacts/smooth-app/commit/f6284e086135fa8b3f382309897a1989f31267a7))
* Contribute to your country link ([#5874](https://github.com/openfoodfacts/smooth-app/issues/5874)) ([63eef88](https://github.com/openfoodfacts/smooth-app/commit/63eef889bb2bde8313f8ef0c6bc057a3b8c036f5))
* Edit product page with product type + footer ([#6313](https://github.com/openfoodfacts/smooth-app/issues/6313)) ([61585ca](https://github.com/openfoodfacts/smooth-app/commit/61585caadd54083cd39e3becfdd78612423e33c4))
* Flutter 3.32 ([#6665](https://github.com/openfoodfacts/smooth-app/issues/6665)) ([dda75e2](https://github.com/openfoodfacts/smooth-app/commit/dda75e283e914caf8a509eabb5b87edac5767e1a))
* Food icons for the product page ([#6387](https://github.com/openfoodfacts/smooth-app/issues/6387)) ([19aef3b](https://github.com/openfoodfacts/smooth-app/commit/19aef3b3da1786201f49609401dd0830c55f848f))
* Food icons with NOVA groups ([#6521](https://github.com/openfoodfacts/smooth-app/issues/6521)) ([fd3ae02](https://github.com/openfoodfacts/smooth-app/commit/fd3ae027fa1a03a8884d0ed2a293854d25cba218))
* Green-Score guide ([#6887](https://github.com/openfoodfacts/smooth-app/issues/6887)) ([9f272a7](https://github.com/openfoodfacts/smooth-app/commit/9f272a75af8f3c2f7b4e0200ab53128185b758e1))
* Help text for all fields ([#6324](https://github.com/openfoodfacts/smooth-app/issues/6324)) ([8af3cc8](https://github.com/openfoodfacts/smooth-app/commit/8af3cc8876069bbcff4a1cb7b0bea858b89cc3f4))
* Improvements for Robotoff questions in Edit mode  ([#6579](https://github.com/openfoodfacts/smooth-app/issues/6579)) ([453ccf5](https://github.com/openfoodfacts/smooth-app/commit/453ccf558f3770e766c69d829c23dcfd2a881c5b))
* Improvements for the Language Selector ([#7133](https://github.com/openfoodfacts/smooth-app/issues/7133)) ([68a6721](https://github.com/openfoodfacts/smooth-app/commit/68a672199e1fd446d632203ecf618d5937b7b0f5))
* Indicator color for Health and Environment tabs ([#6715](https://github.com/openfoodfacts/smooth-app/issues/6715)) ([df7d9d7](https://github.com/openfoodfacts/smooth-app/commit/df7d9d73b3ed62eb0a3acbe7f0239d49f6e270e0))
* New preferences page design ([#6526](https://github.com/openfoodfacts/smooth-app/issues/6526)) ([de421fc](https://github.com/openfoodfacts/smooth-app/commit/de421fc4424ae5dee50401a497a1070bc73d0585))
* NOVA Guide + fixes for Green-Score ([#6911](https://github.com/openfoodfacts/smooth-app/issues/6911)) ([ac1a168](https://github.com/openfoodfacts/smooth-app/commit/ac1a168b4289ab93fccbcdace0acc5eba2632077))
* OxF Search bar ([#7205](https://github.com/openfoodfacts/smooth-app/issues/7205)) ([a3c1822](https://github.com/openfoodfacts/smooth-app/commit/a3c1822f6c47965e93cfdeef367da4b84d2537e8))
* Prices improvements ([#6838](https://github.com/openfoodfacts/smooth-app/issues/6838)) ([d0974a5](https://github.com/openfoodfacts/smooth-app/commit/d0974a5213a9f2050ba8187ba4dc0a9fd31792cd))
* Product page improvements ([#7037](https://github.com/openfoodfacts/smooth-app/issues/7037)) ([d6ae283](https://github.com/openfoodfacts/smooth-app/commit/d6ae2834d67803539e486897765101811a151d7d))
* Product page: number of prices in the tab bar ([#6864](https://github.com/openfoodfacts/smooth-app/issues/6864)) ([9bf8134](https://github.com/openfoodfacts/smooth-app/commit/9bf81346ca4331c6f383f708c404c31a148e79af))
* Product UI improvements (prices, folksonomy…) ([#7174](https://github.com/openfoodfacts/smooth-app/issues/7174)) ([cb2ca61](https://github.com/openfoodfacts/smooth-app/commit/cb2ca612adfdf1807d9e50179617d9baa91b221a))
* Profile & app UI updates ([#7016](https://github.com/openfoodfacts/smooth-app/issues/7016)) ([9886b8d](https://github.com/openfoodfacts/smooth-app/commit/9886b8de8e761e4bf371f6acc89aae75894b794c))
* Redesign of the list of prices ([#6716](https://github.com/openfoodfacts/smooth-app/issues/6716)) ([72ec278](https://github.com/openfoodfacts/smooth-app/commit/72ec27868911ff291881908a6bd342c6d7cd0120))
* Redesign the product page to integrate tabs - M2 ([#6356](https://github.com/openfoodfacts/smooth-app/issues/6356)) ([cfea953](https://github.com/openfoodfacts/smooth-app/commit/cfea9530059b78a760367f4e86681bc8eac3870c))
* UI changes (Product page, Food prefs, search bar…) ([#7179](https://github.com/openfoodfacts/smooth-app/issues/7179)) ([44401ec](https://github.com/openfoodfacts/smooth-app/commit/44401ec4bbf61b94bc38a543f42be86ec43ffa04))
* UI improvements (including price addition) ([#7085](https://github.com/openfoodfacts/smooth-app/issues/7085)) ([7e139f1](https://github.com/openfoodfacts/smooth-app/commit/7e139f1eac10d30356c372c2455a78594893774b))


### 🐛 Bug Fixes

* 5151 - accept '-' as the hidden nutrient text ([#6626](https://github.com/openfoodfacts/smooth-app/issues/6626)) ([a57704a](https://github.com/openfoodfacts/smooth-app/commit/a57704a1bf5526064c349b551be6dc4a46959de5))
* 6020 - disable automatic report of failed http connections ([#6378](https://github.com/openfoodfacts/smooth-app/issues/6378)) ([5846d30](https://github.com/openfoodfacts/smooth-app/commit/5846d304ad178f90d7f281f751b3ed751a70f2e2))
* 6150 - more generous limit to location look-ups ([#6698](https://github.com/openfoodfacts/smooth-app/issues/6698)) ([f18d6a1](https://github.com/openfoodfacts/smooth-app/commit/f18d6a19b1755023861aeead670188096fefeefc))
* 6249 - refresh of the prices of a product after a related price addition ([#6361](https://github.com/openfoodfacts/smooth-app/issues/6361)) ([75fc7b5](https://github.com/openfoodfacts/smooth-app/commit/75fc7b5d354d71b5943879bff2015c63a4af6ca7))
* 6285 - OxF filter ([#6687](https://github.com/openfoodfacts/smooth-app/issues/6687)) ([d871848](https://github.com/openfoodfacts/smooth-app/commit/d871848f7a09f06ac8842aa5556e72088a1e9dad))
* 6413 - hiding "install OxF" links ([#6435](https://github.com/openfoodfacts/smooth-app/issues/6435)) ([b9d83a4](https://github.com/openfoodfacts/smooth-app/commit/b9d83a45cec4f5fc5033ac16a830a2e1623ce076))
* 6425 - clean usage of nutriscore new icon in guide ([#6434](https://github.com/openfoodfacts/smooth-app/issues/6434)) ([d5ed22b](https://github.com/openfoodfacts/smooth-app/commit/d5ed22bd66a4374499aed8719a90bdfc68819b55))
* 6426 - remove items in comparisons from scan header ([#6433](https://github.com/openfoodfacts/smooth-app/issues/6433)) ([e765a30](https://github.com/openfoodfacts/smooth-app/commit/e765a308003a34523e8d339534b926b93d9ca36b))
* 6494 - removed "experimental" effects from prices card ([#6496](https://github.com/openfoodfacts/smooth-app/issues/6496)) ([442b9f8](https://github.com/openfoodfacts/smooth-app/commit/442b9f8a2ff6ce61cd36c47abc05f9349e3bee9b))
* 6560 - explicit readyForPriceTagValidation parameter for proof upload ([#6573](https://github.com/openfoodfacts/smooth-app/issues/6573)) ([bed4d8b](https://github.com/openfoodfacts/smooth-app/commit/bed4d8b436b93a183f7baaa719befc81a77a7ff3))
* 6565 - put back the fix about long bottom sheets ([#6618](https://github.com/openfoodfacts/smooth-app/issues/6618)) ([1f0efbf](https://github.com/openfoodfacts/smooth-app/commit/1f0efbf98936b986817f34d32551bc89178fe2f5))
* 6587 - fine tuning about prices infinite scrolling ([#6620](https://github.com/openfoodfacts/smooth-app/issues/6620)) ([c8c4101](https://github.com/openfoodfacts/smooth-app/commit/c8c41012c99a9f72cda1ce7d975e0bf577a772e4))
* 6616 - format robotoff extraction as acceptable numeric value ([#6625](https://github.com/openfoodfacts/smooth-app/issues/6625)) ([e04ed0d](https://github.com/openfoodfacts/smooth-app/commit/e04ed0d80cec9ba86e411c329ff63867eee50d52))
* 6640 - removed misleading "unsupported barcode" scan card ([#6659](https://github.com/openfoodfacts/smooth-app/issues/6659)) ([9208f66](https://github.com/openfoodfacts/smooth-app/commit/9208f6612ce8b4825032fe099ad83138e062b53c))
* 6649 - several "no barcode" products can be added in the same page ([#6650](https://github.com/openfoodfacts/smooth-app/issues/6650)) ([a8a7869](https://github.com/openfoodfacts/smooth-app/commit/a8a7869d9630b68dba17434c692367314f07a16d))
* 6654 - clean "delete" button for prices ([#6656](https://github.com/openfoodfacts/smooth-app/issues/6656)) ([49e65f6](https://github.com/openfoodfacts/smooth-app/commit/49e65f6d034ae64e09083d24959043f01f65e250))
* 6657 - explicit utf8 data for Photon API ([#6658](https://github.com/openfoodfacts/smooth-app/issues/6658)) ([d9da28d](https://github.com/openfoodfacts/smooth-app/commit/d9da28d49cb68814e6812174156699886d3c539c))
* 6685 - centered "no record found" message ([#6706](https://github.com/openfoodfacts/smooth-app/issues/6706)) ([ac5a208](https://github.com/openfoodfacts/smooth-app/commit/ac5a208ccf8c7368e6a09f89345b88139f064e1c))
* 6701 - correct price list from product page ([#6705](https://github.com/openfoodfacts/smooth-app/issues/6705)) ([7918884](https://github.com/openfoodfacts/smooth-app/commit/791888462aede0c94dc5d65ebb1b98113b1e75e6))
* 6732 - price date displayed in local timezone ([#6774](https://github.com/openfoodfacts/smooth-app/issues/6774)) ([ccfa694](https://github.com/openfoodfacts/smooth-app/commit/ccfa694e403f1cd35588eacd931959089f998228))
* 6759 - changed bulk proof uploading display ([#6766](https://github.com/openfoodfacts/smooth-app/issues/6766)) ([5cb90d9](https://github.com/openfoodfacts/smooth-app/commit/5cb90d9ecd0999ff49a79fbfbc936470ca9219b4))
* 6761 - improved number format for discount ([#6773](https://github.com/openfoodfacts/smooth-app/issues/6773)) ([dbbc9fb](https://github.com/openfoodfacts/smooth-app/commit/dbbc9fb8a1199d85a5b5b25b2bf86b67910cdfba))
* 6784 - readyForPriceTagValidation true only for priceTag and bulk ([#6794](https://github.com/openfoodfacts/smooth-app/issues/6794)) ([1b70203](https://github.com/openfoodfacts/smooth-app/commit/1b70203d0bc94a28aeeb9c67a19d8d3c3c125e2d))
* 6785 - no useless progress indicator ([#6787](https://github.com/openfoodfacts/smooth-app/issues/6787)) ([0b63457](https://github.com/openfoodfacts/smooth-app/commit/0b63457c3592f2cca0acd37abc5fd2d4c2f9635f))
* 6840 - Display purchased date in card, added date in tooltip ([#7013](https://github.com/openfoodfacts/smooth-app/issues/7013)) ([a80d18d](https://github.com/openfoodfacts/smooth-app/commit/a80d18d382b6aa2b3ba0a0df38a895bc99c71cf2))
* 6852 - make price_without_discount always greater than price ([#6905](https://github.com/openfoodfacts/smooth-app/issues/6905)) ([a035702](https://github.com/openfoodfacts/smooth-app/commit/a03570264f3f440dd133c78fdc826507673b5814))
* 6857 - explicitly no robotoff for traces ([#6867](https://github.com/openfoodfacts/smooth-app/issues/6867)) ([98b115b](https://github.com/openfoodfacts/smooth-app/commit/98b115b340b79bfedeebc0c2bd0a6c2d802616ec))
* 6888 - Move contribute dialogs to bottom sheets ([#7038](https://github.com/openfoodfacts/smooth-app/issues/7038)) ([ef98172](https://github.com/openfoodfacts/smooth-app/commit/ef981729670c62a386b52a6a424b96dafe0c4bf4))
* 6888 - Move enroll alpha dialog to bottom-sheet ([#7058](https://github.com/openfoodfacts/smooth-app/issues/7058)) ([af3847a](https://github.com/openfoodfacts/smooth-app/commit/af3847a555e4209185d22c7111ce231fbb047492))
* 6937 - use "Smooth" scaffold for "Hunger Games" ([#7001](https://github.com/openfoodfacts/smooth-app/issues/7001)) ([8f8c1b2](https://github.com/openfoodfacts/smooth-app/commit/8f8c1b274cdfe7db3eb568b23508d77fab18632d))
* 6939 - Redirect products modified and prices added buttons to their resp. screens ([#7004](https://github.com/openfoodfacts/smooth-app/issues/7004)) ([ca5ba44](https://github.com/openfoodfacts/smooth-app/commit/ca5ba441bfd662f919f47f4b3e599a3a25eb4a19))
* 6946 - Fix dark mode icon color in food preferences, update .fvmrc ([#6995](https://github.com/openfoodfacts/smooth-app/issues/6995)) ([7116932](https://github.com/openfoodfacts/smooth-app/commit/711693258601591c88494a89fe8b78d71962d9ee))
* 6962 - manual refresh of pages of products instead of all at once ([#6983](https://github.com/openfoodfacts/smooth-app/issues/6983)) ([e6daec5](https://github.com/openfoodfacts/smooth-app/commit/e6daec5f3974aad1448f6aa1cdf47ffb5a255897))
* 6976 - isolates for all multi product search ([#6981](https://github.com/openfoodfacts/smooth-app/issues/6981)) ([c5619fb](https://github.com/openfoodfacts/smooth-app/commit/c5619fbd30083c7f26c0385cebf207146f427546))
* 7019 - "donate" is now accessible; no webview for most URLs ([#7061](https://github.com/openfoodfacts/smooth-app/issues/7061)) ([073c529](https://github.com/openfoodfacts/smooth-app/commit/073c5293e286131c2f6da2cc930bd0e804f3b537))
* 7032 - correct nutripatrol link ([#7033](https://github.com/openfoodfacts/smooth-app/issues/7033)) ([627330c](https://github.com/openfoodfacts/smooth-app/commit/627330c50e919bfdb057ab3be25bd3b829df3f58))
* 7046 - Show all folksonomy props. to logged out users ([#7064](https://github.com/openfoodfacts/smooth-app/issues/7064)) ([813668f](https://github.com/openfoodfacts/smooth-app/commit/813668f70607858540bedba62fa56b2c57d9d465))
* 7060 - removed preferences v1 ([#7110](https://github.com/openfoodfacts/smooth-app/issues/7110)) ([c577d44](https://github.com/openfoodfacts/smooth-app/commit/c577d442e7e611a4f0400d08710bad51a26f5385))
* 7069 - no more "temporaty location search" in DEV MODE ([#7071](https://github.com/openfoodfacts/smooth-app/issues/7071)) ([0470192](https://github.com/openfoodfacts/smooth-app/commit/0470192e2466071c8ced020d3eb1114d05b9ad5b))
* 7070 - 12-digit barcodes now displayed as UPC-A instead of EAN13 ([#7072](https://github.com/openfoodfacts/smooth-app/issues/7072)) ([9b4666f](https://github.com/openfoodfacts/smooth-app/commit/9b4666f170769f6e2511c44bc7c42a3a4e351e7d))
* 7073 - moved "user ordered KP" options in DEV MODE ([#7076](https://github.com/openfoodfacts/smooth-app/issues/7076)) ([282b915](https://github.com/openfoodfacts/smooth-app/commit/282b9152b71604d112a2e6a0ea9dfedd8ea785aa))
* 7101 - nutripatrol now using flavor instead of product type ([#7120](https://github.com/openfoodfacts/smooth-app/issues/7120)) ([18780f5](https://github.com/openfoodfacts/smooth-app/commit/18780f51f96fc5bab430003ed46bf362ad682eb0))
* 7107 - remove the "example" product only at the end of the on-boarding ([#7112](https://github.com/openfoodfacts/smooth-app/issues/7112)) ([00a97eb](https://github.com/openfoodfacts/smooth-app/commit/00a97eb62c16edd43ee6fab9c363f9764549b5b6))
* 7109 - removed the empty "for me" tab ([#7116](https://github.com/openfoodfacts/smooth-app/issues/7116)) ([7e0bec5](https://github.com/openfoodfacts/smooth-app/commit/7e0bec510e54992832e0ab5f352f39ec2932090d))
* 7146 - support google play 16k memory page ([#7154](https://github.com/openfoodfacts/smooth-app/issues/7154)) ([a836732](https://github.com/openfoodfacts/smooth-app/commit/a836732ba2f8b0104c1265b8519bb6d25edd2ab3))
* Add explicit Chinese language mapping to prevent translation swapping ([#7194](https://github.com/openfoodfacts/smooth-app/issues/7194)) ([36c9adb](https://github.com/openfoodfacts/smooth-app/commit/36c9adbc92b2a862ce0874f0a150d880ab6d38a4))
* Added dynamic padding to reach Sign Up button and Create Account button with the keyboard open ([#6467](https://github.com/openfoodfacts/smooth-app/issues/6467)) ([d424ddf](https://github.com/openfoodfacts/smooth-app/commit/d424ddf6730130e6cfb207e362d0242ef944a13d))
* adjust padding logic in product image gallery layout ([#6516](https://github.com/openfoodfacts/smooth-app/issues/6516)) ([f3af118](https://github.com/openfoodfacts/smooth-app/commit/f3af1188202c0ebc9e1cd54394ae9c8c555204ad))
* App UI updates (bis) ([#7044](https://github.com/openfoodfacts/smooth-app/issues/7044)) ([24f8723](https://github.com/openfoodfacts/smooth-app/commit/24f872359dc94b1a10dc24f8fe1c7050ed02b50d))
* Back gesture on Android ([#7195](https://github.com/openfoodfacts/smooth-app/issues/7195)) ([fa8bef0](https://github.com/openfoodfacts/smooth-app/commit/fa8bef0424c51cef9f2dfd645e052ba9ae6b5389))
* Background tasks and support dirs on iOS devices ([#6722](https://github.com/openfoodfacts/smooth-app/issues/6722)) ([033f2e5](https://github.com/openfoodfacts/smooth-app/commit/033f2e567b9936d3a7581ede61216b710b635c25))
* center loading indicator alignment ([#6429](https://github.com/openfoodfacts/smooth-app/issues/6429)) ([8f65496](https://github.com/openfoodfacts/smooth-app/commit/8f65496c0f0c1de7f07b8a13b4ff4255cc2d611f))
* Center loading indicator in "My proofs" screen issue ([#6465](https://github.com/openfoodfacts/smooth-app/issues/6465)) ([9caeaee](https://github.com/openfoodfacts/smooth-app/commit/9caeaee542afe017d6862115ff0f93ecfeb5aed4))
* Change GitHub search URL to query issues instead of repositories ([8ab0c54](https://github.com/openfoodfacts/smooth-app/commit/8ab0c5417c6fdd8705aef86b97cf5e16cdb0e548))
* Change permissions from read to write for contents ([b3cf78f](https://github.com/openfoodfacts/smooth-app/commit/b3cf78fdc7742b7a15755923dc1596705021f165))
* Change profile navbar label from 'Profile' to 'Community' ([e442451](https://github.com/openfoodfacts/smooth-app/commit/e442451013bb1ad43cd7de79752bebc4e3b8285b))
* corrupted app_en.arb file ([#6393](https://github.com/openfoodfacts/smooth-app/issues/6393)) ([cdacaa9](https://github.com/openfoodfacts/smooth-app/commit/cdacaa9486b97fedcb5d143573a6170fce189fc8))
* dark mode issue in feedback page ([#6576](https://github.com/openfoodfacts/smooth-app/issues/6576)) ([d1ba3f8](https://github.com/openfoodfacts/smooth-app/commit/d1ba3f8ca65d44ebbdafdb301ab87f085122e3f5))
* Delete packages/smooth_app/lib/l10n/intl_en.arb ([184a30b](https://github.com/openfoodfacts/smooth-app/commit/184a30b30615db5258d3feb0998216e2858b443b))
* design promo ([#6563](https://github.com/openfoodfacts/smooth-app/issues/6563)) ([ea22089](https://github.com/openfoodfacts/smooth-app/commit/ea22089d47307791e20e129d66d4257b0cd3c70b))
* disable gemini without explicit invocation ([ee1e5a5](https://github.com/openfoodfacts/smooth-app/commit/ee1e5a5447cce41276cc9daa57ef3a3d29781ed4))
* Display readable scanner type in debug info instead of object instance ([#6439](https://github.com/openfoodfacts/smooth-app/issues/6439)) ([8ed5e02](https://github.com/openfoodfacts/smooth-app/commit/8ed5e0210370b07ab7e205780cdba32d632c3a65))
* First wave of preferences fixes to address [#6920](https://github.com/openfoodfacts/smooth-app/issues/6920) ([#6951](https://github.com/openfoodfacts/smooth-app/issues/6951)) ([71b7d7a](https://github.com/openfoodfacts/smooth-app/commit/71b7d7a592738a8f8d7411435a5a1af142ace1c1))
* Fix Android icon & tagline logo ([#6885](https://github.com/openfoodfacts/smooth-app/issues/6885)) ([c804ed6](https://github.com/openfoodfacts/smooth-app/commit/c804ed6c2e1a1800a4a68adae2f11d710d7c6ebe))
* Fixed negative amount issue ([#6477](https://github.com/openfoodfacts/smooth-app/issues/6477)) ([86821ec](https://github.com/openfoodfacts/smooth-app/commit/86821ec7ef834bc302d7ee225d36916c0eda4242))
* Hotfixes on 4.20.0 ([#6600](https://github.com/openfoodfacts/smooth-app/issues/6600)) ([6b1c383](https://github.com/openfoodfacts/smooth-app/commit/6b1c38369ae7368ffc8bd8a02377d19fd0e01053))
* ICU syntax warnings in translation files ([#6903](https://github.com/openfoodfacts/smooth-app/issues/6903)) ([aeb4303](https://github.com/openfoodfacts/smooth-app/commit/aeb4303b8da85e4a65dfa625104fcfd8b002d235))
* improve fallback navigation in WillPopScope2 widget ([#7043](https://github.com/openfoodfacts/smooth-app/issues/7043)) ([e4b1cae](https://github.com/openfoodfacts/smooth-app/commit/e4b1cae8a57d025a30c6052c01cf540bc7c96d10))
* Infinite redraw in the gallery ([#6355](https://github.com/openfoodfacts/smooth-app/issues/6355)) ([740ea86](https://github.com/openfoodfacts/smooth-app/commit/740ea86acbeba49a5513f60a00bb48221d4d4c72))
* issue where very important nutrient does not appear at all in the preview ([#6533](https://github.com/openfoodfacts/smooth-app/issues/6533)) ([ea8a147](https://github.com/openfoodfacts/smooth-app/commit/ea8a147a2d099255f6bf8f07e03ea4920b9e068c))
* language filter to include English names ([#6498](https://github.com/openfoodfacts/smooth-app/issues/6498)) ([6935ed8](https://github.com/openfoodfacts/smooth-app/commit/6935ed85f72d50b7e7bdc7b853e0a4e1f7323fd5))
* Last minute fixes ([#7213](https://github.com/openfoodfacts/smooth-app/issues/7213)) ([0951dfd](https://github.com/openfoodfacts/smooth-app/commit/0951dfdd20c7d409d2449422906ea0b4de2b947e))
* missing discount indicator ([#6540](https://github.com/openfoodfacts/smooth-app/issues/6540)) ([f41eb43](https://github.com/openfoodfacts/smooth-app/commit/f41eb4382da4561ae50b82a05ae409bdbaed61b1))
* more verbose failing image background operations ([#6880](https://github.com/openfoodfacts/smooth-app/issues/6880)) ([f4e386f](https://github.com/openfoodfacts/smooth-app/commit/f4e386fcbdc3bc8ec794565ca806f7eea0ef7030))
* Move Hunger Games to a real view instead of overlay ([#4681](https://github.com/openfoodfacts/smooth-app/issues/4681)) ([#6555](https://github.com/openfoodfacts/smooth-app/issues/6555)) ([11bf06d](https://github.com/openfoodfacts/smooth-app/commit/11bf06d23243e06314cdbd39610530cc9f811893))
* New UI for the food preferences ([#6466](https://github.com/openfoodfacts/smooth-app/issues/6466)) ([db036a4](https://github.com/openfoodfacts/smooth-app/commit/db036a4c4f7b7e17beac33f6ab5ed16a961c8166))
* non-vectorial images show an infinite loader ([#7075](https://github.com/openfoodfacts/smooth-app/issues/7075)) ([db8f0a4](https://github.com/openfoodfacts/smooth-app/commit/db8f0a4655fb3668423bed2354a39d92620ec2a3))
* Null check operator used on a null ([#6547](https://github.com/openfoodfacts/smooth-app/issues/6547)) ([ebaa946](https://github.com/openfoodfacts/smooth-app/commit/ebaa9467992f0e405412f00b0947e692563540d6))
* Nutrition extract missing nutrients and traces ([#6623](https://github.com/openfoodfacts/smooth-app/issues/6623)) ([d9e8f0e](https://github.com/openfoodfacts/smooth-app/commit/d9e8f0e21a9837e2878d3c3c1e3d66437bdb4498))
* Nutrition extraction fix ([#6469](https://github.com/openfoodfacts/smooth-app/issues/6469)) ([bdfccff](https://github.com/openfoodfacts/smooth-app/commit/bdfccff009ca9ea5dd60142987913b1df1ccb9dc))
* Only set the product language on addition ([#6386](https://github.com/openfoodfacts/smooth-app/issues/6386)) ([8306848](https://github.com/openfoodfacts/smooth-app/commit/8306848574626f5d377a50f2fe15c1461ca8261b))
* Product edition UI improvements ([#6320](https://github.com/openfoodfacts/smooth-app/issues/6320)) ([cdf637d](https://github.com/openfoodfacts/smooth-app/commit/cdf637d960d29e02430056e81c1816311c7b0452))
* pt-BR and pt-PT in the Crowdin config to avoid rotating languages ([d2f0286](https://github.com/openfoodfacts/smooth-app/commit/d2f0286b9d6ba109eb2050902cabc2db428f5540))
* pt-BR and pt-PT in the Crowdin config to avoid rotating languages ([#6121](https://github.com/openfoodfacts/smooth-app/issues/6121)) ([d2f0286](https://github.com/openfoodfacts/smooth-app/commit/d2f0286b9d6ba109eb2050902cabc2db428f5540))
* Queries are lost when opening the browser from a deep link ([#6328](https://github.com/openfoodfacts/smooth-app/issues/6328)) ([ea92939](https://github.com/openfoodfacts/smooth-app/commit/ea9293911fa9b8c0db8dbb2b52d59bd475d606a7))
* Removed the option to add an item through barcode from Add a Price page ([#6525](https://github.com/openfoodfacts/smooth-app/issues/6525)) ([44e4e5a](https://github.com/openfoodfacts/smooth-app/commit/44e4e5a08f6517cbb8af8452d432cd6715a3d9f7))
* Rename config.yml to config.yaml ([9ae6456](https://github.com/openfoodfacts/smooth-app/commit/9ae6456c33e0e9dfaf517583287623e54352f781))
* resolve layout overflow in first-time price privacy dialog ([#6402](https://github.com/openfoodfacts/smooth-app/issues/6402)) ([c63e24a](https://github.com/openfoodfacts/smooth-app/commit/c63e24a97370aebc94b56606cf1f9f99e83a4d28))
* rive and ndk, again ([#7162](https://github.com/openfoodfacts/smooth-app/issues/7162)) ([41bc627](https://github.com/openfoodfacts/smooth-app/commit/41bc627df9ae8a1e61c67a2e6ab40576063dd1eb))
* Scroll inside bottom sheet ([#6693](https://github.com/openfoodfacts/smooth-app/issues/6693)) ([a0eb340](https://github.com/openfoodfacts/smooth-app/commit/a0eb3407325c7db8eae86cf047c92a37554d3a02))
* Search Results Not Updating After Changing Country Without App Restart ([#6602](https://github.com/openfoodfacts/smooth-app/issues/6602)) ([a8e3947](https://github.com/openfoodfacts/smooth-app/commit/a8e39472b9d9b4b57ce0459837b28f59a936ca90))
* Swipe to refresh in ingredients sub-knowledge panel ([#6438](https://github.com/openfoodfacts/smooth-app/issues/6438)) ([61e421c](https://github.com/openfoodfacts/smooth-app/commit/61e421cba242f9382aeba8d44d40c794409b2e95))
* typo for KP in ru ([#6760](https://github.com/openfoodfacts/smooth-app/issues/6760)) ([e6379a0](https://github.com/openfoodfacts/smooth-app/commit/e6379a09ede83136166bc503f3c65e1a49ccb9dd))
* UI fixes (guides, product page, icons…) ([#7090](https://github.com/openfoodfacts/smooth-app/issues/7090)) ([d4656ef](https://github.com/openfoodfacts/smooth-app/commit/d4656ef6f1efc4f6efafbf14c85f26e452a0ffdc))
* UI improvements ([#7067](https://github.com/openfoodfacts/smooth-app/issues/7067)) ([1377c8a](https://github.com/openfoodfacts/smooth-app/commit/1377c8aa1c7296deaa9c78faeff0ea3c4504c39a))
* UI padding for better layout ([#6509](https://github.com/openfoodfacts/smooth-app/issues/6509)) ([f0340fc](https://github.com/openfoodfacts/smooth-app/commit/f0340fc4491cdf895fa8cb01d7ed08c1489c86b1))
* UI Styling Issue in Compatibility Percentage Display [#6431](https://github.com/openfoodfacts/smooth-app/issues/6431) ([#6432](https://github.com/openfoodfacts/smooth-app/issues/6432)) ([0d43e3e](https://github.com/openfoodfacts/smooth-app/commit/0d43e3e07d8db4cff6eeb32ee538168a1914c11c))
* Update .gitignore with kaa.arb ([4cf4c65](https://github.com/openfoodfacts/smooth-app/commit/4cf4c650a965260b86567a3554b0b079dc68eb96))
* Update dartdoc.yml ([1ad9e9f](https://github.com/openfoodfacts/smooth-app/commit/1ad9e9f8e9c793f5cbdb69675aa1b7690eccf361))
* Update dartdoc.yml ([913d888](https://github.com/openfoodfacts/smooth-app/commit/913d8883a020c3a2d22c9aeeccc5c6321dc57e61))
* Update dartdoc.yml ([dcf31fa](https://github.com/openfoodfacts/smooth-app/commit/dcf31fa17613cf3ad1191b94b4fd501a566455dd))
* Update dartdoc.yml ([aca2b47](https://github.com/openfoodfacts/smooth-app/commit/aca2b47a3d88c90a6aa1b0a0dc9e1a0bde5dca2d))
* Update dartdoc.yml ([4049d8f](https://github.com/openfoodfacts/smooth-app/commit/4049d8ff03144950b890680a5f1aae09eafab344))
* Update dartdoc.yml ([cdd93b9](https://github.com/openfoodfacts/smooth-app/commit/cdd93b9451848dbeb9f4af55107509028b33faf6))
* Update dartdoc.yml ([df0343e](https://github.com/openfoodfacts/smooth-app/commit/df0343edb4f333df5a02571ec9ff3d722b5c05db))
* Update GitHub Actions runner to ubuntu-latest ([4740821](https://github.com/openfoodfacts/smooth-app/commit/47408216e61afc33e24fc7deb732ff045867afb5))
* Update plural formatting in localization files for Greek and Dutch ([#6564](https://github.com/openfoodfacts/smooth-app/issues/6564)) ([1d895ff](https://github.com/openfoodfacts/smooth-app/commit/1d895ffe8d1082527bf0fbe04eb6e0fe7b1edfbd))
* Update pluralization rules in Dutch localization strings ([#6606](https://github.com/openfoodfacts/smooth-app/issues/6606)) ([334a5f8](https://github.com/openfoodfacts/smooth-app/commit/334a5f8064252998ce5ecb80dcc2480f6cbd09d2))
* update product search label for clarity ([#6515](https://github.com/openfoodfacts/smooth-app/issues/6515)) ([3c38d07](https://github.com/openfoodfacts/smooth-app/commit/3c38d07b916ea7095ad554e2e250c5159b58c72c))
* Update README.md ([7897374](https://github.com/openfoodfacts/smooth-app/commit/789737459f0ba10362430f3bc2e86bfa64c29776))
* Update README.md for calendar-fix ([#6818](https://github.com/openfoodfacts/smooth-app/issues/6818)) ([94fdb1b](https://github.com/openfoodfacts/smooth-app/commit/94fdb1b2bc209489a2c5687ff2cca3a95564201e))
* Update share links for various guides ([4b032c1](https://github.com/openfoodfacts/smooth-app/commit/4b032c140695de97488c3fbc6f6cf6167e67e992))
* Update share links in app_en.arb ([#7130](https://github.com/openfoodfacts/smooth-app/issues/7130)) ([837fa8c](https://github.com/openfoodfacts/smooth-app/commit/837fa8c50be39c0218c22734abacc3912caffd7f))
* Update update-assets.yml to include GITHUB_TOKEN ([b1d0081](https://github.com/openfoodfacts/smooth-app/commit/b1d008101b80090f10e0696a4322aa19a50d0fcd))
* updated new nutri score page labels ([#6455](https://github.com/openfoodfacts/smooth-app/issues/6455)) ([d3696eb](https://github.com/openfoodfacts/smooth-app/commit/d3696eb855d7fa71d6b2b80c0b903522508b63de))
* Visual glitches ([#6724](https://github.com/openfoodfacts/smooth-app/issues/6724)) ([e74f94a](https://github.com/openfoodfacts/smooth-app/commit/e74f94abc37c27b29717e61bd31b258a498dd1eb))
* Visual UI fixes (onboarding mainly) ([#7189](https://github.com/openfoodfacts/smooth-app/issues/7189)) ([3a77511](https://github.com/openfoodfacts/smooth-app/commit/3a7751148603caa83edf31e210633754dba096c5))


### 📖 Documentation

* Add comprehensive GitHub Copilot instructions for Flutter development ([#6862](https://github.com/openfoodfacts/smooth-app/issues/6862)) ([039d731](https://github.com/openfoodfacts/smooth-app/commit/039d731942715cd9dcb4c99c0cabc19a567a3233))
* Create README.md about background tasks debugging and documentation of background tasks ([#6745](https://github.com/openfoodfacts/smooth-app/issues/6745)) ([2862f48](https://github.com/openfoodfacts/smooth-app/commit/2862f488c32addac2e0006428ca8bfd76faaf94e))
* README refresh ([#6548](https://github.com/openfoodfacts/smooth-app/issues/6548)) ([cf1596f](https://github.com/openfoodfacts/smooth-app/commit/cf1596fc6c98e01e758bf3b8b66ad03282e21a5a))
* Update config.yaml ([a0917eb](https://github.com/openfoodfacts/smooth-app/commit/a0917eb1545e88c0286d048bc09a0e7601a3e927))
* Update CONTRIBUTING.md to remove deprecated design file ([#6778](https://github.com/openfoodfacts/smooth-app/issues/6778)) ([d909d30](https://github.com/openfoodfacts/smooth-app/commit/d909d30852ce6c9ce71a3f122782b1e5fad8f0ac))
* Update Flutter version in README ([#6964](https://github.com/openfoodfacts/smooth-app/issues/6964)) ([4368ade](https://github.com/openfoodfacts/smooth-app/commit/4368ade76669a9d1d4b3b50bddc08b90dcbc3190))
* Update README.md ([490e763](https://github.com/openfoodfacts/smooth-app/commit/490e763e9f69af6686a6288f9f9d1c1f7bb53860))
* Update README.md ([c50512a](https://github.com/openfoodfacts/smooth-app/commit/c50512aa9badfb6e6c0e0f1cfef6d25fea2450f8))
* Update README.md with sketch link ([#6492](https://github.com/openfoodfacts/smooth-app/issues/6492)) ([17f81e8](https://github.com/openfoodfacts/smooth-app/commit/17f81e89e12455a9c79af68ba60621158cfeb3bd))


### 🤖 Automation

* Add 'greenscore' to user dictionary ([64ca978](https://github.com/openfoodfacts/smooth-app/commit/64ca978a0baddb574530982bc2fa82965121d7ea))
* Add action to include issues in Releases project ([17b90a8](https://github.com/openfoodfacts/smooth-app/commit/17b90a843ee6f6dba890a42334ac50054f738d97))
* Add condition to validate translations job ([6a0e662](https://github.com/openfoodfacts/smooth-app/commit/6a0e6626c7064b4e5b6e9f068431df7ecb6c8137))
* Add GitHub Action for non-blocking translation validation on PRs ([#7025](https://github.com/openfoodfacts/smooth-app/issues/7025)) ([21dfce0](https://github.com/openfoodfacts/smooth-app/commit/21dfce0b4f699e9eb83a5bd2c9a7730680d753e1))
* Add reactions to comments in on-demand workflow ([#7026](https://github.com/openfoodfacts/smooth-app/issues/7026)) ([9f2f477](https://github.com/openfoodfacts/smooth-app/commit/9f2f477247078bee30e4d1335baa600018ba9cde))
* Add release manifest for version 4.21.0 ([82fe037](https://github.com/openfoodfacts/smooth-app/commit/82fe0371d35a51d3c6e31ba411bcadd54444c8b2))
* Add release-please configuration file ([0bc935e](https://github.com/openfoodfacts/smooth-app/commit/0bc935e5e1aca87f2af8065328c51fba82583dca))
* Add Rive dependency setup step to workflow ([e60ea15](https://github.com/openfoodfacts/smooth-app/commit/e60ea157df2e2c6a7101b013649c320489abc716))
* Create one-check.yml ([#6570](https://github.com/openfoodfacts/smooth-app/issues/6570)) ([0e8aecb](https://github.com/openfoodfacts/smooth-app/commit/0e8aecb3bc4ef5a0f0942328ccc6fda881a8dba3))
* dartdoc + mkdocs ([#5717](https://github.com/openfoodfacts/smooth-app/issues/5717)) ([8ca9d82](https://github.com/openfoodfacts/smooth-app/commit/8ca9d822d25447a81066bf1fe63233c73b5b00eb))
* Extend translation validation to Open Beauty/Products/Pet Food Facts domains ([#7170](https://github.com/openfoodfacts/smooth-app/issues/7170)) ([15b6714](https://github.com/openfoodfacts/smooth-app/commit/15b671497180ac07522656ecdbe89430d314d764))
* Fix on-demand.yml workflow git fetch and deprecated commands ([#7181](https://github.com/openfoodfacts/smooth-app/issues/7181)) ([d4609e0](https://github.com/openfoodfacts/smooth-app/commit/d4609e026ea048bde1294b9c5b8940ddfe4db604))
* Fix reproducible builds by using pub get instead of pub upgrade in CI workflows ([#7066](https://github.com/openfoodfacts/smooth-app/issues/7066)) ([d406853](https://github.com/openfoodfacts/smooth-app/commit/d40685397e3e659a10eb2c0a787bf04ccc10bae8))
* Flutter + Xcode upgrade ([#7077](https://github.com/openfoodfacts/smooth-app/issues/7077)) ([57bb8bc](https://github.com/openfoodfacts/smooth-app/commit/57bb8bce2738ffb98d74b44717c5177a092bb864))
* Link to revert the perfect product if needed ([#6384](https://github.com/openfoodfacts/smooth-app/issues/6384)) ([6e9d16e](https://github.com/openfoodfacts/smooth-app/commit/6e9d16e402da99477a0ce2741360e101425e4725))
* migrate xcversion to xcodes ([#6979](https://github.com/openfoodfacts/smooth-app/issues/6979)) ([4176432](https://github.com/openfoodfacts/smooth-app/commit/417643252177ce3e53a78e1a03644d25b793ed7b))
* Modify .gitignore to include new localization paths ([6504dcf](https://github.com/openfoodfacts/smooth-app/commit/6504dcf5d557afd38c29c4242a830e2fc27af7ba))
* Move Rive dependency setup to a new location ([4164a70](https://github.com/openfoodfacts/smooth-app/commit/4164a70bba2283c870ba7956f39571f8446bad9c))
* nutripatrol-labeler ([#6333](https://github.com/openfoodfacts/smooth-app/issues/6333)) ([0f58240](https://github.com/openfoodfacts/smooth-app/commit/0f58240ca246fafcc6cee447c39046ff2edd95ce))
* Potential fix for code scanning alert no. 27: Workflow does not contain permissions ([#6733](https://github.com/openfoodfacts/smooth-app/issues/6733)) ([d854d5e](https://github.com/openfoodfacts/smooth-app/commit/d854d5eba0271c2473f6aeb7d11138a0d5d921bb))
* Replace ubuntu-latest with ubuntu-slim in lightweight workflow runners ([#7126](https://github.com/openfoodfacts/smooth-app/issues/7126)) ([29b7d10](https://github.com/openfoodfacts/smooth-app/commit/29b7d100b30284692482c9822239839e97a6e53e))
* Update android-release-to-org-openfoodfacts-scanner.yml ([d23b07a](https://github.com/openfoodfacts/smooth-app/commit/d23b07a55476e27022c13fc9d806b7d815149dd1))
* Update config.yaml ([15d374d](https://github.com/openfoodfacts/smooth-app/commit/15d374d38b92dacc21f0c3e9bcfe32be8ce00a9d))
* Update dartdoc.yml ([d2624fc](https://github.com/openfoodfacts/smooth-app/commit/d2624fc23888f88b9e9472742371c96261fe6b30))
* Update dartdoc.yml ([b94a8e9](https://github.com/openfoodfacts/smooth-app/commit/b94a8e9d81365526e57e0d8304d40f57813299f9))
* Update folksonomy section in labeler configuration ([2074788](https://github.com/openfoodfacts/smooth-app/commit/207478856faa46b6b84fa47ba7ffa3aa278b2d46))
* Update github-projects-ventilation.yml ([048d144](https://github.com/openfoodfacts/smooth-app/commit/048d144d3a3321761b8b9cd319a3644bb79be80f))
* Update labeler.yml ([1cdb339](https://github.com/openfoodfacts/smooth-app/commit/1cdb3394822fc3d1831fb69a9a35f441a472ebd8))
* Update labeler.yml to include folksonomy labels ([64c3fda](https://github.com/openfoodfacts/smooth-app/commit/64c3fda42c962510249af3e5b68d30df5199fa89))
* Update labeler.yml to include onboarding_loader.dart ([fe9d556](https://github.com/openfoodfacts/smooth-app/commit/fe9d556606b28fe8dcb6ec3c3ffc1b5e902380de))
* Update macOS version for TestFlight release job ([6cb441e](https://github.com/openfoodfacts/smooth-app/commit/6cb441e7133e6a644b2125fa3cef9724d47dd428))
* Update mkdocs.yml ([c68b4d1](https://github.com/openfoodfacts/smooth-app/commit/c68b4d10e8b651858ae9b8f7cb8becab954c18bb))
* Update mkdocs.yml by adding edit button ([943db63](https://github.com/openfoodfacts/smooth-app/commit/943db6302ebcb4b53ae7e079749dd9e1ff975133))
* Update release-please.yml ([8e06f93](https://github.com/openfoodfacts/smooth-app/commit/8e06f935f28aa7006f2d8a1be4aa6dd8468ef46c))
* Update release-please.yml configuration ([292c7f8](https://github.com/openfoodfacts/smooth-app/commit/292c7f83050e309f4188618a81bafb2ee4cfd0ac))
* Update share links in app_en.arb file ([e45437a](https://github.com/openfoodfacts/smooth-app/commit/e45437a96b18f4bb06417f2354a21452a9effe2b))
* Update version.txt ([d99869f](https://github.com/openfoodfacts/smooth-app/commit/d99869f59c57ae1625e6e3a6174dafd3fd5a3a76))
* Update version.txt ([120d810](https://github.com/openfoodfacts/smooth-app/commit/120d810382e6b54e26989814fd085e19617f0426))
* Update workflow names and commit titles ([4e43597](https://github.com/openfoodfacts/smooth-app/commit/4e4359743efd96cd1f7dfe765c8aa63a6ae4011c))
* Update Xcode version from 16.3 to 16.4 ([8ab7cc1](https://github.com/openfoodfacts/smooth-app/commit/8ab7cc16908453f69dfe8f0ae04f4d13c8f6ab27))
* Update xcversion in fastfile ([f943f18](https://github.com/openfoodfacts/smooth-app/commit/f943f180003fe79c413020239d3bb44f34a1f682))


### 🛠 Miscellaneous

* 🌐 Regenerate translation files ([#6919](https://github.com/openfoodfacts/smooth-app/issues/6919)) ([366c20c](https://github.com/openfoodfacts/smooth-app/commit/366c20cda33cbe07d18533bda05ccd0071d5e3ce))
* 🌐 Regenerate translation files ([#6973](https://github.com/openfoodfacts/smooth-app/issues/6973)) ([c3767d6](https://github.com/openfoodfacts/smooth-app/commit/c3767d68d760ce95c6ec457c53163c9db23d30d5))
* 🌐 Regenerate translation files ([#6977](https://github.com/openfoodfacts/smooth-app/issues/6977)) ([71df4a6](https://github.com/openfoodfacts/smooth-app/commit/71df4a6766e7c8cf48b9fa84a9001a331487141c))
* 🌐 Regenerate translation files ([#7144](https://github.com/openfoodfacts/smooth-app/issues/7144)) ([fb1512e](https://github.com/openfoodfacts/smooth-app/commit/fb1512e1d235a1a905ec7170aa8fd9ea09295bb7))
* Adding fvm support to ease the use of Flutter 3.27 ([#6593](https://github.com/openfoodfacts/smooth-app/issues/6593)) ([8a7d263](https://github.com/openfoodfacts/smooth-app/commit/8a7d263400e0d973fe13265d63d985b3a5af761b))
* allow me to launch internal release ([#6637](https://github.com/openfoodfacts/smooth-app/issues/6637)) ([a51f6c0](https://github.com/openfoodfacts/smooth-app/commit/a51f6c08a12370f6a9e7fb1a5e6d82afe3028e4b))
* **deps:** bump actions/checkout from 3 to 4 ([#6584](https://github.com/openfoodfacts/smooth-app/issues/6584)) ([f1820a8](https://github.com/openfoodfacts/smooth-app/commit/f1820a846ead10f7701c1f276f5f0899d2a7fb30))
* **deps:** bump actions/checkout from 4 to 5 ([#6831](https://github.com/openfoodfacts/smooth-app/issues/6831)) ([9dbfa37](https://github.com/openfoodfacts/smooth-app/commit/9dbfa37b27506fd7a600b646c3341f0c8c79f7e4))
* **deps:** bump actions/labeler from 5 to 6 ([#6910](https://github.com/openfoodfacts/smooth-app/issues/6910)) ([908a449](https://github.com/openfoodfacts/smooth-app/commit/908a44976b86528a84b836e6d785be1e3ac65e63))
* **deps:** bump actions/setup-java from 4.6.0 to 4.7.0 ([#6311](https://github.com/openfoodfacts/smooth-app/issues/6311)) ([fb1e63e](https://github.com/openfoodfacts/smooth-app/commit/fb1e63e27cac7cf7806f49512003c698a58d40ba))
* **deps:** bump actions/setup-java from 4.7.0 to 4.7.1 ([#6538](https://github.com/openfoodfacts/smooth-app/issues/6538)) ([3642fb9](https://github.com/openfoodfacts/smooth-app/commit/3642fb9e224e800c1f70efb9509e52597ffb9f46))
* **deps:** bump actions/setup-java from 4.7.1 to 5.0.0 ([#6865](https://github.com/openfoodfacts/smooth-app/issues/6865)) ([fd932d8](https://github.com/openfoodfacts/smooth-app/commit/fd932d86bcd603230b6ac75a5319091671bb7f50))
* **deps:** bump actions/setup-python from 5 to 6 ([#7177](https://github.com/openfoodfacts/smooth-app/issues/7177)) ([af8630a](https://github.com/openfoodfacts/smooth-app/commit/af8630a03aedd22d80b714fb86b0d78d44f638b0))
* **deps:** bump actions/upload-artifact from 4 to 5 ([#7098](https://github.com/openfoodfacts/smooth-app/issues/7098)) ([f6423d6](https://github.com/openfoodfacts/smooth-app/commit/f6423d6753b9e6b8f452b2c5ccbc7c74b809ae12))
* **deps:** bump amannn/action-semantic-pull-request from 5 to 6 ([#6835](https://github.com/openfoodfacts/smooth-app/issues/6835)) ([c35d644](https://github.com/openfoodfacts/smooth-app/commit/c35d64495da9f299588be3bba8435f73d9693928))
* **deps:** bump app_settings in /packages/smooth_app ([#6357](https://github.com/openfoodfacts/smooth-app/issues/6357)) ([0957d10](https://github.com/openfoodfacts/smooth-app/commit/0957d108d182c4baaec26572fd233ecde2a3a655))
* **deps:** bump audioplayers in /packages/smooth_app ([#6319](https://github.com/openfoodfacts/smooth-app/issues/6319)) ([4bf763c](https://github.com/openfoodfacts/smooth-app/commit/4bf763c99e652906363a1152042a6dbaea84fd81))
* **deps:** bump audioplayers in /packages/smooth_app ([#6676](https://github.com/openfoodfacts/smooth-app/issues/6676)) ([289cf0f](https://github.com/openfoodfacts/smooth-app/commit/289cf0fcd8ab5bb20b7f7927e59d6c9f9aada165))
* **deps:** bump audioplayers in /packages/smooth_app ([#6897](https://github.com/openfoodfacts/smooth-app/issues/6897)) ([0179bc1](https://github.com/openfoodfacts/smooth-app/commit/0179bc183c527f59942bdf6cfa56ae26158e4bb4))
* **deps:** bump camera from 0.11.2 to 0.11.3 in /packages/smooth_app ([#7113](https://github.com/openfoodfacts/smooth-app/issues/7113)) ([4e6d1ab](https://github.com/openfoodfacts/smooth-app/commit/4e6d1ab3dc69e5a06422ca0bdf4d08748bfa28e6))
* **deps:** bump connectivity_plus in /packages/smooth_app ([#6832](https://github.com/openfoodfacts/smooth-app/issues/6832)) ([9c51b5d](https://github.com/openfoodfacts/smooth-app/commit/9c51b5d7ef7323a82908ff27df0ed797b0caa6d1))
* **deps:** bump crop_image in /packages/smooth_app ([#6674](https://github.com/openfoodfacts/smooth-app/issues/6674)) ([16a7b10](https://github.com/openfoodfacts/smooth-app/commit/16a7b105729d5f205d4d4aa51d1f97579de49d0b))
* **deps:** bump crowdin/github-action from 2.10.0 to 2.11.0 ([#6898](https://github.com/openfoodfacts/smooth-app/issues/6898)) ([70f5406](https://github.com/openfoodfacts/smooth-app/commit/70f54066ab748a0c2b69ea5cb4f4b66386d3f7ee))
* **deps:** bump crowdin/github-action from 2.11.0 to 2.12.0 ([#7078](https://github.com/openfoodfacts/smooth-app/issues/7078)) ([3781c50](https://github.com/openfoodfacts/smooth-app/commit/3781c508ca891be7379fda6e2c0a9468241bafac))
* **deps:** bump crowdin/github-action from 2.5.2 to 2.6.0 ([#6373](https://github.com/openfoodfacts/smooth-app/issues/6373)) ([558ac0e](https://github.com/openfoodfacts/smooth-app/commit/558ac0e9967c358d93397048082fdd58dbb13c19))
* **deps:** bump crowdin/github-action from 2.6.0 to 2.6.1 ([#6390](https://github.com/openfoodfacts/smooth-app/issues/6390)) ([6d9ca01](https://github.com/openfoodfacts/smooth-app/commit/6d9ca019759b3335afaf67070c21b55df1a706b9))
* **deps:** bump crowdin/github-action from 2.6.1 to 2.7.0 ([#6503](https://github.com/openfoodfacts/smooth-app/issues/6503)) ([d516cbd](https://github.com/openfoodfacts/smooth-app/commit/d516cbd1bc3aa725e85c4c6657a2fccc9745846b))
* **deps:** bump crowdin/github-action from 2.7.0 to 2.7.1 ([#6636](https://github.com/openfoodfacts/smooth-app/issues/6636)) ([84a9a41](https://github.com/openfoodfacts/smooth-app/commit/84a9a41cd998e600b0c8ee113554de3aa5f76121))
* **deps:** bump crowdin/github-action from 2.7.1 to 2.8.0 ([#6678](https://github.com/openfoodfacts/smooth-app/issues/6678)) ([a6a0e0f](https://github.com/openfoodfacts/smooth-app/commit/a6a0e0f990cc2c32b2422f2331007c275a6cd573))
* **deps:** bump crowdin/github-action from 2.8.0 to 2.9.0 ([#6752](https://github.com/openfoodfacts/smooth-app/issues/6752)) ([e3cc0b7](https://github.com/openfoodfacts/smooth-app/commit/e3cc0b7ea70b2e721b2d274038d4772ef14cf4b6))
* **deps:** bump crowdin/github-action from 2.9.0 to 2.9.1 ([#6811](https://github.com/openfoodfacts/smooth-app/issues/6811)) ([7bf48c0](https://github.com/openfoodfacts/smooth-app/commit/7bf48c0877027d0b8445f275542fba4b2977f763))
* **deps:** bump crowdin/github-action from 2.9.1 to 2.10.0 ([#6871](https://github.com/openfoodfacts/smooth-app/issues/6871)) ([0921859](https://github.com/openfoodfacts/smooth-app/commit/0921859bc62a60ef0aeb1222834e282ae114652b))
* **deps:** bump device_info_plus and matomo_tracker in /packages/smooth_app ([#6672](https://github.com/openfoodfacts/smooth-app/issues/6672)) ([9ea2029](https://github.com/openfoodfacts/smooth-app/commit/9ea20291915c9940cfee9a34e95e5361eee3a6ed))
* **deps:** bump device_info_plus in /packages/smooth_app ([#7080](https://github.com/openfoodfacts/smooth-app/issues/7080)) ([9e48d0c](https://github.com/openfoodfacts/smooth-app/commit/9e48d0cdb05b3cd0804021ffe16bd12009345120))
* **deps:** bump fastlane in /packages/smooth_app/android ([#6447](https://github.com/openfoodfacts/smooth-app/issues/6447)) ([b2ecc8c](https://github.com/openfoodfacts/smooth-app/commit/b2ecc8cd17953cea3e0af3c3df93e4360d2b8dc2))
* **deps:** bump fastlane in /packages/smooth_app/android ([#6537](https://github.com/openfoodfacts/smooth-app/issues/6537)) ([4e235c2](https://github.com/openfoodfacts/smooth-app/commit/4e235c275376b2d761638ddfa2c08e7b59cccb0c))
* **deps:** bump fastlane in /packages/smooth_app/android ([#6583](https://github.com/openfoodfacts/smooth-app/issues/6583)) ([23c4abd](https://github.com/openfoodfacts/smooth-app/commit/23c4abd25da857c129ba650bef599f5be6b7d20e))
* **deps:** bump fastlane in /packages/smooth_app/android ([#6643](https://github.com/openfoodfacts/smooth-app/issues/6643)) ([a83a573](https://github.com/openfoodfacts/smooth-app/commit/a83a5735d15bad5305a625bc9d8600d7319b7b6f))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#6446](https://github.com/openfoodfacts/smooth-app/issues/6446)) ([12caac0](https://github.com/openfoodfacts/smooth-app/commit/12caac037ca8999030a2e2b4decc9a188f071957))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#6536](https://github.com/openfoodfacts/smooth-app/issues/6536)) ([eefcb3a](https://github.com/openfoodfacts/smooth-app/commit/eefcb3a405e2588e4a6a6a0d30e3fac7f4a38e1b))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#6582](https://github.com/openfoodfacts/smooth-app/issues/6582)) ([6ca6a0b](https://github.com/openfoodfacts/smooth-app/commit/6ca6a0b984da26618add3b38060c9a39400fc842))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#6642](https://github.com/openfoodfacts/smooth-app/issues/6642)) ([78459d6](https://github.com/openfoodfacts/smooth-app/commit/78459d60723e24db31c99fb3f74cbc8d95103538))
* **deps:** bump file_picker in /packages/smooth_app ([#6812](https://github.com/openfoodfacts/smooth-app/issues/6812)) ([450b461](https://github.com/openfoodfacts/smooth-app/commit/450b461f1e1eef5ea65502ac989cd9cb37bc87e6))
* **deps:** bump file_picker in /packages/smooth_app ([#6833](https://github.com/openfoodfacts/smooth-app/issues/6833)) ([c7af758](https://github.com/openfoodfacts/smooth-app/commit/c7af7585e3484c4f074e0ee5b0875f7f04df5992))
* **deps:** bump file_picker in /packages/smooth_app ([#6870](https://github.com/openfoodfacts/smooth-app/issues/6870)) ([ae17878](https://github.com/openfoodfacts/smooth-app/commit/ae17878b8d423f80689b640741a2eacc98005908))
* **deps:** bump file_picker in /packages/smooth_app ([#6957](https://github.com/openfoodfacts/smooth-app/issues/6957)) ([8adec07](https://github.com/openfoodfacts/smooth-app/commit/8adec071424cffd19706bd2fe679e2d4592aeec7))
* **deps:** bump flutter_email_sender in /packages/smooth_app ([#6690](https://github.com/openfoodfacts/smooth-app/issues/6690)) ([e4accfb](https://github.com/openfoodfacts/smooth-app/commit/e4accfb7769e44cf483cf3efcbc0a7e56575913e))
* **deps:** bump flutter_map in /packages/smooth_app ([#6695](https://github.com/openfoodfacts/smooth-app/issues/6695)) ([1c7f3e8](https://github.com/openfoodfacts/smooth-app/commit/1c7f3e81ec9646a02d986fd2a6b82bdb970bac20))
* **deps:** bump flutter_map in /packages/smooth_app ([#6830](https://github.com/openfoodfacts/smooth-app/issues/6830)) ([1649a05](https://github.com/openfoodfacts/smooth-app/commit/1649a0541404a8e683bb8cd813066b1f8e7a3597))
* **deps:** bump flutter_map in /packages/smooth_app ([#7009](https://github.com/openfoodfacts/smooth-app/issues/7009)) ([16180d8](https://github.com/openfoodfacts/smooth-app/commit/16180d8dacf8cf346cf077dd40e874d7eee9423b))
* **deps:** bump flutter_native_splash in /packages/smooth_app ([#7063](https://github.com/openfoodfacts/smooth-app/issues/7063)) ([c07beb2](https://github.com/openfoodfacts/smooth-app/commit/c07beb2a8fddb69e1c7ba1ba9035e915e7334b7e))
* **deps:** bump flutter_svg from 2.0.16 to 2.0.17 in /packages/scanner/shared ([#6166](https://github.com/openfoodfacts/smooth-app/issues/6166)) ([b8e0041](https://github.com/openfoodfacts/smooth-app/commit/b8e00413d81a69c95dbee7b5f1112233ad0948fd))
* **deps:** bump flutter_svg from 2.0.17 to 2.1.0 in /packages/scanner/shared ([#6557](https://github.com/openfoodfacts/smooth-app/issues/6557)) ([6ce17c3](https://github.com/openfoodfacts/smooth-app/commit/6ce17c3bed49c04a266cfebd53ca4b043f8d3d26))
* **deps:** bump flutter_svg from 2.2.0 to 2.2.1 in /packages/scanner/shared ([#6896](https://github.com/openfoodfacts/smooth-app/issues/6896)) ([5ed3660](https://github.com/openfoodfacts/smooth-app/commit/5ed36608b8f92e940883ff0b04dd1d6983f09484))
* **deps:** bump flutter_svg in /packages/smooth_app ([#7152](https://github.com/openfoodfacts/smooth-app/issues/7152)) ([8993921](https://github.com/openfoodfacts/smooth-app/commit/89939218ec484b471942cd66a5896953210f6d6e))
* **deps:** bump flutter_widget_from_html_core in /packages/smooth_app ([#6772](https://github.com/openfoodfacts/smooth-app/issues/6772)) ([f098253](https://github.com/openfoodfacts/smooth-app/commit/f098253541f4d8500ff91a5573a97fc0b46add52))
* **deps:** bump go_router in /packages/smooth_app ([#6348](https://github.com/openfoodfacts/smooth-app/issues/6348)) ([af4fc8f](https://github.com/openfoodfacts/smooth-app/commit/af4fc8fde560ce8e0fe80008d90e026b6fff5928))
* **deps:** bump go_router in /packages/smooth_app ([#6814](https://github.com/openfoodfacts/smooth-app/issues/6814)) ([1ea57dd](https://github.com/openfoodfacts/smooth-app/commit/1ea57ddfe48bc4388ba70aab7484d8d26a4c8597))
* **deps:** bump go_router in /packages/smooth_app ([#6849](https://github.com/openfoodfacts/smooth-app/issues/6849)) ([972d323](https://github.com/openfoodfacts/smooth-app/commit/972d3236b255616d9f322e56dd2e96ac19b61bfb))
* **deps:** bump go_router in /packages/smooth_app ([#6890](https://github.com/openfoodfacts/smooth-app/issues/6890)) ([e0cca2e](https://github.com/openfoodfacts/smooth-app/commit/e0cca2ecd63ad98f83b6b2dddc3bcc2034085eda))
* **deps:** bump go_router in /packages/smooth_app ([#7007](https://github.com/openfoodfacts/smooth-app/issues/7007)) ([d1aa439](https://github.com/openfoodfacts/smooth-app/commit/d1aa43960329a2ac58f22293e85de25d784361be))
* **deps:** bump go_router in /packages/smooth_app ([#7059](https://github.com/openfoodfacts/smooth-app/issues/7059)) ([fef829e](https://github.com/openfoodfacts/smooth-app/commit/fef829efd2ef3502a64ac3c5eb8162ec23b18b08))
* **deps:** bump go_router in /packages/smooth_app ([#7087](https://github.com/openfoodfacts/smooth-app/issues/7087)) ([7a8e9bd](https://github.com/openfoodfacts/smooth-app/commit/7a8e9bd4645221cbfbfcccfde56d2fe40f5a0531))
* **deps:** bump go_router in /packages/smooth_app ([#7160](https://github.com/openfoodfacts/smooth-app/issues/7160)) ([7e224a3](https://github.com/openfoodfacts/smooth-app/commit/7e224a30874b5d452deb1c6479e20c59e1000b19))
* **deps:** bump googleapis/release-please-action from 4.1.3 to 4.1.4 ([#6405](https://github.com/openfoodfacts/smooth-app/issues/6405)) ([b108ab0](https://github.com/openfoodfacts/smooth-app/commit/b108ab034a7edbbd3842b768276f0a47181a5a7e))
* **deps:** bump googleapis/release-please-action from 4.1.4 to 4.1.5 ([#6420](https://github.com/openfoodfacts/smooth-app/issues/6420)) ([60b0260](https://github.com/openfoodfacts/smooth-app/commit/60b0260f3e818f0fe55174ec219f2bca6af632e9))
* **deps:** bump googleapis/release-please-action from 4.1.5 to 4.2.0 ([#6440](https://github.com/openfoodfacts/smooth-app/issues/6440)) ([ff1ad43](https://github.com/openfoodfacts/smooth-app/commit/ff1ad430ef7ad6639f334584d69eb6077fb52604))
* **deps:** bump googleapis/release-please-action from 4.2.0 to 4.3.0 ([#6866](https://github.com/openfoodfacts/smooth-app/issues/6866)) ([836d05c](https://github.com/openfoodfacts/smooth-app/commit/836d05ca8cc4919dcba96d6b1e7ca2c541e286bb))
* **deps:** bump googleapis/release-please-action from 4.3.0 to 4.4.0 ([#7089](https://github.com/openfoodfacts/smooth-app/issues/7089)) ([61a3736](https://github.com/openfoodfacts/smooth-app/commit/61a3736ffc59f0aa799643a080944aaf08b50391))
* **deps:** bump html from 0.15.5 to 0.15.6 in /packages/smooth_app ([#6707](https://github.com/openfoodfacts/smooth-app/issues/6707)) ([3087b0b](https://github.com/openfoodfacts/smooth-app/commit/3087b0b795ecb7b988ae0832855e007baa0683cf))
* **deps:** bump http from 1.3.0 to 1.4.0 in /packages/smooth_app ([#6702](https://github.com/openfoodfacts/smooth-app/issues/6702)) ([5fb4bb7](https://github.com/openfoodfacts/smooth-app/commit/5fb4bb70fc22a8cfed365988f7d579936f875768))
* **deps:** bump http from 1.4.0 to 1.5.0 in /packages/smooth_app ([#6824](https://github.com/openfoodfacts/smooth-app/issues/6824)) ([e55dc44](https://github.com/openfoodfacts/smooth-app/commit/e55dc4439ace709a96760be4c3210d0efa628fce))
* **deps:** bump image_picker in /packages/smooth_app ([#6845](https://github.com/openfoodfacts/smooth-app/issues/6845)) ([c2f9d6c](https://github.com/openfoodfacts/smooth-app/commit/c2f9d6c91bf8fc7315cc59395a52b17a3b905149))
* **deps:** bump JamesIves/github-pages-deploy-action ([#6391](https://github.com/openfoodfacts/smooth-app/issues/6391)) ([cd76501](https://github.com/openfoodfacts/smooth-app/commit/cd7650170545fb237cb86c593fa7c140c41a78a2))
* **deps:** bump JamesIves/github-pages-deploy-action ([#7147](https://github.com/openfoodfacts/smooth-app/issues/7147)) ([af26afb](https://github.com/openfoodfacts/smooth-app/commit/af26afb15023c0b6347c765f90dfc661d5ae6566))
* **deps:** bump l10n_countries in /packages/smooth_app ([#6808](https://github.com/openfoodfacts/smooth-app/issues/6808)) ([8a56743](https://github.com/openfoodfacts/smooth-app/commit/8a56743a72a797db329f5e5820ee1cd582de60bb))
* **deps:** bump l10n_countries in /packages/smooth_app ([#7036](https://github.com/openfoodfacts/smooth-app/issues/7036)) ([c43ed61](https://github.com/openfoodfacts/smooth-app/commit/c43ed6147b0c1681c60b94b4e23d0ef52356019b))
* **deps:** bump matomo_tracker in /packages/smooth_app ([#6986](https://github.com/openfoodfacts/smooth-app/issues/6986)) ([0822d80](https://github.com/openfoodfacts/smooth-app/commit/0822d80ee80e50de4358fa51c9275a46f115258c))
* **deps:** bump mockito from 5.4.6 to 5.5.0 in /packages/smooth_app ([#6797](https://github.com/openfoodfacts/smooth-app/issues/6797)) ([19d7658](https://github.com/openfoodfacts/smooth-app/commit/19d765871a5cdedb5785fdf1456570382489a1c3))
* **deps:** bump mockito from 5.5.0 to 5.5.1 in /packages/smooth_app ([#6900](https://github.com/openfoodfacts/smooth-app/issues/6900)) ([2b2c44d](https://github.com/openfoodfacts/smooth-app/commit/2b2c44d2fdc8ae87ee80c99e5df6b94912090427))
* **deps:** bump openfoodfacts from 3.22.0 to 3.23.0 in /packages/smooth_app ([#6754](https://github.com/openfoodfacts/smooth-app/issues/6754)) ([216750e](https://github.com/openfoodfacts/smooth-app/commit/216750e6669c4af3881959153d352408aa49f3a6))
* **deps:** bump openfoodfacts in /packages/smooth_app ([#6798](https://github.com/openfoodfacts/smooth-app/issues/6798)) ([d45e760](https://github.com/openfoodfacts/smooth-app/commit/d45e760feee968d53a0f2391a86358c0623664a1))
* **deps:** bump openfoodfacts in /packages/smooth_app ([#6917](https://github.com/openfoodfacts/smooth-app/issues/6917)) ([b6e0ea3](https://github.com/openfoodfacts/smooth-app/commit/b6e0ea3b060e7bef577437de67a17bc20d9061aa))
* **deps:** bump package_info_plus in /packages/smooth_app ([#6359](https://github.com/openfoodfacts/smooth-app/issues/6359)) ([9b54654](https://github.com/openfoodfacts/smooth-app/commit/9b546542b240d282b9492395a096b1d3e7a187f1))
* **deps:** bump package_info_plus in /packages/smooth_app ([#6834](https://github.com/openfoodfacts/smooth-app/issues/6834)) ([3715a7c](https://github.com/openfoodfacts/smooth-app/commit/3715a7cbe0353805c8727660de1b5f61d350844b))
* **deps:** bump package_info_plus in /packages/smooth_app ([#7006](https://github.com/openfoodfacts/smooth-app/issues/7006)) ([a2730f0](https://github.com/openfoodfacts/smooth-app/commit/a2730f0f9c9763e2b8fc87c558f3fd6aabf82399))
* **deps:** bump peter-evans/create-or-update-comment from 4 to 5 ([#7029](https://github.com/openfoodfacts/smooth-app/issues/7029)) ([7dd2845](https://github.com/openfoodfacts/smooth-app/commit/7dd2845dcad023aa7acd2db6977ab11bbeb4f52d))
* **deps:** bump peter-evans/create-or-update-comment from 4 to 5 ([#7178](https://github.com/openfoodfacts/smooth-app/issues/7178)) ([7798915](https://github.com/openfoodfacts/smooth-app/commit/7798915024a3a557798d7f33a07174103f986da0))
* **deps:** bump peter-evans/find-comment from 3 to 4 ([#7176](https://github.com/openfoodfacts/smooth-app/issues/7176)) ([06178bc](https://github.com/openfoodfacts/smooth-app/commit/06178bc8045e230dabee29fe87edfa4505cbd64e))
* **deps:** bump provider from 6.1.2 to 6.1.4 in /packages/scanner/shared ([#6483](https://github.com/openfoodfacts/smooth-app/issues/6483)) ([8447c18](https://github.com/openfoodfacts/smooth-app/commit/8447c1831948b61c0b0f839acd8660ce31e312f9))
* **deps:** bump rexml ([#6970](https://github.com/openfoodfacts/smooth-app/issues/6970)) ([0deadb1](https://github.com/openfoodfacts/smooth-app/commit/0deadb1573d8127988652f8d6581eeeae0bca06d))
* **deps:** bump rexml ([#6971](https://github.com/openfoodfacts/smooth-app/issues/6971)) ([dfa09cf](https://github.com/openfoodfacts/smooth-app/commit/dfa09cf7e1c3fce25658b93b6a453ed43571d793))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#6753](https://github.com/openfoodfacts/smooth-app/issues/6753)) ([b717cc0](https://github.com/openfoodfacts/smooth-app/commit/b717cc025c8634c5be668906406134cd17fd6911))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#6770](https://github.com/openfoodfacts/smooth-app/issues/6770)) ([4e3ab4e](https://github.com/openfoodfacts/smooth-app/commit/4e3ab4eff4d22d7d213af37699ef44acbaa1597c))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#6813](https://github.com/openfoodfacts/smooth-app/issues/6813)) ([9ef789b](https://github.com/openfoodfacts/smooth-app/commit/9ef789bdfb4cf383e394cb8e4e3682d670f4b319))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7030](https://github.com/openfoodfacts/smooth-app/issues/7030)) ([79a64f7](https://github.com/openfoodfacts/smooth-app/commit/79a64f7e28cb2a63525314e4a57eb0439e1c8eca))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#7140](https://github.com/openfoodfacts/smooth-app/issues/7140)) ([d0ad650](https://github.com/openfoodfacts/smooth-app/commit/d0ad650dd2a4869e1af2163a7009684244589465))
* **deps:** bump share_plus in /packages/smooth_app ([#6843](https://github.com/openfoodfacts/smooth-app/issues/6843)) ([1dd5206](https://github.com/openfoodfacts/smooth-app/commit/1dd5206f3fe9bdf92355275f96370949bb6847f7))
* **deps:** bump share_plus in /packages/smooth_app ([#7079](https://github.com/openfoodfacts/smooth-app/issues/7079)) ([435a76b](https://github.com/openfoodfacts/smooth-app/commit/435a76b7a47ca7bdb8a65865efc2c442582f3ccb))
* **deps:** bump shared_preferences in /packages/smooth_app ([#6371](https://github.com/openfoodfacts/smooth-app/issues/6371)) ([0712f5f](https://github.com/openfoodfacts/smooth-app/commit/0712f5f163e98eab6ad9630bbfc832ea440fc24a))
* **deps:** bump sqflite from 2.4.1 to 2.4.2 in /packages/smooth_app ([#6673](https://github.com/openfoodfacts/smooth-app/issues/6673)) ([b107cb9](https://github.com/openfoodfacts/smooth-app/commit/b107cb90f63fd6e5dc40bcbc7912f00aa0c11cd5))
* **deps:** bump sqflite_common_ffi in /packages/smooth_app ([#6709](https://github.com/openfoodfacts/smooth-app/issues/6709)) ([f5cd8ea](https://github.com/openfoodfacts/smooth-app/commit/f5cd8ea7b0d1f7d75262c1576a800a14ace0acdc))
* **deps:** bump stefanzweifel/git-auto-commit-action from 5 to 6 ([#6644](https://github.com/openfoodfacts/smooth-app/issues/6644)) ([3d5dad9](https://github.com/openfoodfacts/smooth-app/commit/3d5dad9046a591a4e09e1d9e78bf36ce8a15c881))
* **deps:** bump stefanzweifel/git-auto-commit-action from 6 to 7 ([#7050](https://github.com/openfoodfacts/smooth-app/issues/7050)) ([44d632c](https://github.com/openfoodfacts/smooth-app/commit/44d632c9bc56c364c0ecdcea842f31052b843958))
* **deps:** bump uuid from 4.5.1 to 4.5.2 in /packages/smooth_app ([#7139](https://github.com/openfoodfacts/smooth-app/issues/7139)) ([8e27797](https://github.com/openfoodfacts/smooth-app/commit/8e27797f51ca053d9a96c6ccb065499de02764ef))
* **deps:** bump webview_flutter_android in /packages/smooth_app ([#6372](https://github.com/openfoodfacts/smooth-app/issues/6372)) ([598b191](https://github.com/openfoodfacts/smooth-app/commit/598b191e671f803e94a8efddc7072b335b6a233a))
* **deps:** bump webview_flutter_android in /packages/smooth_app ([#6677](https://github.com/openfoodfacts/smooth-app/issues/6677)) ([658a67c](https://github.com/openfoodfacts/smooth-app/commit/658a67cae72ff1ba47a930633c1f77723128a3a5))
* **deps:** bump webview_flutter_android in /packages/smooth_app ([#6776](https://github.com/openfoodfacts/smooth-app/issues/6776)) ([0a178b8](https://github.com/openfoodfacts/smooth-app/commit/0a178b81a884a1fb91d24574e9bbbdf92b748502))
* **deps:** bump webview_flutter_android in /packages/smooth_app ([#6783](https://github.com/openfoodfacts/smooth-app/issues/6783)) ([7666c65](https://github.com/openfoodfacts/smooth-app/commit/7666c65a6a0a488b5ffd432a887a8660dd0399c1))
* **deps:** bump webview_flutter_android in /packages/smooth_app ([#7040](https://github.com/openfoodfacts/smooth-app/issues/7040)) ([540e504](https://github.com/openfoodfacts/smooth-app/commit/540e5048d8130496b15ec14c8c3ca9c403cf3c09))
* **deps:** bump webview_flutter_wkwebview in /packages/smooth_app ([#6777](https://github.com/openfoodfacts/smooth-app/issues/6777)) ([a05b1e3](https://github.com/openfoodfacts/smooth-app/commit/a05b1e3829da7110229139b43d5ad81a5368043b))
* **deps:** bump webview_flutter_wkwebview in /packages/smooth_app ([#6822](https://github.com/openfoodfacts/smooth-app/issues/6822)) ([b67b7a8](https://github.com/openfoodfacts/smooth-app/commit/b67b7a827422a434da9893b25cb274b29d2ab058))
* **deps:** bump webview_flutter_wkwebview in /packages/smooth_app ([#7008](https://github.com/openfoodfacts/smooth-app/issues/7008)) ([ec67a95](https://github.com/openfoodfacts/smooth-app/commit/ec67a95f9fb482d32748358cb387bd4aecf81c7c))
* **deps:** bump webview_flutter_wkwebview in /packages/smooth_app ([#7122](https://github.com/openfoodfacts/smooth-app/issues/7122)) ([a687cdb](https://github.com/openfoodfacts/smooth-app/commit/a687cdbf4107a7f15dcf17ad8e7c5dfe394f49e4))
* **develop:** release 4.19.0 ([#6224](https://github.com/openfoodfacts/smooth-app/issues/6224)) ([d67a8b9](https://github.com/openfoodfacts/smooth-app/commit/d67a8b9d33377fad3f9af96301f61951da26d9c0))
* **develop:** release 4.20.0 ([#6442](https://github.com/openfoodfacts/smooth-app/issues/6442)) ([6d40452](https://github.com/openfoodfacts/smooth-app/commit/6d40452f9e8214a1dfb66c47aaf48b4ac0ed2058))
* Green Score without a precise category + some new icons ([#6868](https://github.com/openfoodfacts/smooth-app/issues/6868)) ([3bd016c](https://github.com/openfoodfacts/smooth-app/commit/3bd016c9e9a24a2e148ac5f76dbf6b5e68e1ff7a))
* Migration to Dart 3.8 ([#6668](https://github.com/openfoodfacts/smooth-app/issues/6668)) ([e3bc40f](https://github.com/openfoodfacts/smooth-app/commit/e3bc40fdf31b8425e5c742a0fabac83cae4b54ad))
* Migration to Flutter 3.35.1 ([#6837](https://github.com/openfoodfacts/smooth-app/issues/6837)) ([6b305d1](https://github.com/openfoodfacts/smooth-app/commit/6b305d1024fdcf2d8945ba22f732bbb3873b14c2))
* New icons for the Photo details + Crop pages ([#7185](https://github.com/openfoodfacts/smooth-app/issues/7185)) ([68fdedf](https://github.com/openfoodfacts/smooth-app/commit/68fdedff8db0297b31982456136721fe7881c63b))
* New translations to review and merge ([#6400](https://github.com/openfoodfacts/smooth-app/issues/6400)) ([d20c0ca](https://github.com/openfoodfacts/smooth-app/commit/d20c0ca42d44decb24a71259b81ffc5ce5ef6b0c))
* New translations to review and merge ([#6415](https://github.com/openfoodfacts/smooth-app/issues/6415)) ([bccedb7](https://github.com/openfoodfacts/smooth-app/commit/bccedb7196ff46531db5d2c5b04d4331574af509))
* New translations to review and merge ([#6534](https://github.com/openfoodfacts/smooth-app/issues/6534)) ([8ed470b](https://github.com/openfoodfacts/smooth-app/commit/8ed470b320775983a033e0b664ab95e8f24dd66f))
* New translations to review and merge ([#6569](https://github.com/openfoodfacts/smooth-app/issues/6569)) ([798a8d5](https://github.com/openfoodfacts/smooth-app/commit/798a8d5cd6e81d7dd8cb2fad38f6a60324198d5b))
* New translations to review and merge ([#6599](https://github.com/openfoodfacts/smooth-app/issues/6599)) ([0fc73c5](https://github.com/openfoodfacts/smooth-app/commit/0fc73c53981de8a8354ac20e758752b05755df00))
* New translations to review and merge ([#6646](https://github.com/openfoodfacts/smooth-app/issues/6646)) ([9a01662](https://github.com/openfoodfacts/smooth-app/commit/9a016621ab6a6de2fbb96edb2a3cd9192b51853d))
* New translations to review and merge ([#6756](https://github.com/openfoodfacts/smooth-app/issues/6756)) ([4c7e4e2](https://github.com/openfoodfacts/smooth-app/commit/4c7e4e2092029057cf8ff9f127c512723f4a3389))
* New translations to review and merge ([#6767](https://github.com/openfoodfacts/smooth-app/issues/6767)) ([c599a64](https://github.com/openfoodfacts/smooth-app/commit/c599a648322b4d2d754365b4dfa9043a59c1614a))
* New translations to review and merge ([#6816](https://github.com/openfoodfacts/smooth-app/issues/6816)) ([8e68e29](https://github.com/openfoodfacts/smooth-app/commit/8e68e29a6a87e323dbb780fa1813a971c7f10a6e))
* New translations to review and merge ([#6817](https://github.com/openfoodfacts/smooth-app/issues/6817)) ([5e1d6b8](https://github.com/openfoodfacts/smooth-app/commit/5e1d6b81e93df800b51e84155cea31c70dfe7f8a))
* New translations to review and merge ([#6828](https://github.com/openfoodfacts/smooth-app/issues/6828)) ([ded6414](https://github.com/openfoodfacts/smooth-app/commit/ded64149217ed7e9ec51389872f9087b2444933f))
* New translations to review and merge ([#6836](https://github.com/openfoodfacts/smooth-app/issues/6836)) ([1e3590a](https://github.com/openfoodfacts/smooth-app/commit/1e3590acca3eea984750283382dfbc152b191a20))
* New translations to review and merge ([#6839](https://github.com/openfoodfacts/smooth-app/issues/6839)) ([e020eba](https://github.com/openfoodfacts/smooth-app/commit/e020ebaf140e254a9ac77f70ba876c1a55647da6))
* New translations to review and merge ([#6848](https://github.com/openfoodfacts/smooth-app/issues/6848)) ([9c42b69](https://github.com/openfoodfacts/smooth-app/commit/9c42b69929395123a009f07803b1f01a2e2e6bee))
* New translations to review and merge ([#6891](https://github.com/openfoodfacts/smooth-app/issues/6891)) ([f6d82e8](https://github.com/openfoodfacts/smooth-app/commit/f6d82e8ed3afbb66696eafb2363f305aca14226b))
* New translations to review and merge ([#6904](https://github.com/openfoodfacts/smooth-app/issues/6904)) ([bffdf11](https://github.com/openfoodfacts/smooth-app/commit/bffdf11e8644aa25e59299a381aefd3c431ed906))
* New translations to review and merge ([#6908](https://github.com/openfoodfacts/smooth-app/issues/6908)) ([88124c2](https://github.com/openfoodfacts/smooth-app/commit/88124c27becf6a64a6ebf79f5340479a309a026c))
* New translations to review and merge ([#6915](https://github.com/openfoodfacts/smooth-app/issues/6915)) ([49a519c](https://github.com/openfoodfacts/smooth-app/commit/49a519c160853aa9a56ceaa3dcdabd2a0552b219))
* New translations to review and merge ([#6974](https://github.com/openfoodfacts/smooth-app/issues/6974)) ([f166b2b](https://github.com/openfoodfacts/smooth-app/commit/f166b2b7de66416bbc6044fdbd29cae26b2d48fc))
* New translations to review and merge ([#6980](https://github.com/openfoodfacts/smooth-app/issues/6980)) ([2e1160a](https://github.com/openfoodfacts/smooth-app/commit/2e1160aa6466dbad9a06772c658d0fc67a4077b1))
* New translations to review and merge ([#6993](https://github.com/openfoodfacts/smooth-app/issues/6993)) ([3639b76](https://github.com/openfoodfacts/smooth-app/commit/3639b7696edd89266e0a9c7cc9b4ec71797fcae6))
* New translations to review and merge ([#6994](https://github.com/openfoodfacts/smooth-app/issues/6994)) ([0902b59](https://github.com/openfoodfacts/smooth-app/commit/0902b592a7e987307e309dd5c12d5413791ebfac))
* New translations to review and merge ([#7015](https://github.com/openfoodfacts/smooth-app/issues/7015)) ([e92c352](https://github.com/openfoodfacts/smooth-app/commit/e92c3525400452be3165909a5ae1d7ebc56c2d0b))
* New translations to review and merge ([#7020](https://github.com/openfoodfacts/smooth-app/issues/7020)) ([f004d35](https://github.com/openfoodfacts/smooth-app/commit/f004d359ddd626f54e29aa2b334a93750108c401))
* New translations to review and merge ([#7034](https://github.com/openfoodfacts/smooth-app/issues/7034)) ([ee16fb6](https://github.com/openfoodfacts/smooth-app/commit/ee16fb688887a702cc587924f8b368d5e67eac79))
* New translations to review and merge ([#7049](https://github.com/openfoodfacts/smooth-app/issues/7049)) ([f591a45](https://github.com/openfoodfacts/smooth-app/commit/f591a457502a92819a4dfe448f30f287dc28e7af))
* New translations to review and merge ([#7115](https://github.com/openfoodfacts/smooth-app/issues/7115)) ([403a2e1](https://github.com/openfoodfacts/smooth-app/commit/403a2e184b644d2b95945028e9d28221843590ec))
* New translations to review and merge ([#7134](https://github.com/openfoodfacts/smooth-app/issues/7134)) ([9df8366](https://github.com/openfoodfacts/smooth-app/commit/9df836620d14fcb166335fedcf79f5f5a4ad2006))
* New translations to review and merge ([#7145](https://github.com/openfoodfacts/smooth-app/issues/7145)) ([7c8f333](https://github.com/openfoodfacts/smooth-app/commit/7c8f33315506392195d83c5b999d9b587dc0f5a8))
* New translations to review and merge ([#7155](https://github.com/openfoodfacts/smooth-app/issues/7155)) ([99a1417](https://github.com/openfoodfacts/smooth-app/commit/99a1417f1ead6437b6bb3d07fa1aefc07cfe45ca))
* New translations to review and merge ([#7159](https://github.com/openfoodfacts/smooth-app/issues/7159)) ([e73df75](https://github.com/openfoodfacts/smooth-app/commit/e73df75d21f8571eda428d4fd2c24e2ef78e806f))
* New translations to review and merge ([#7166](https://github.com/openfoodfacts/smooth-app/issues/7166)) ([fe65eaf](https://github.com/openfoodfacts/smooth-app/commit/fe65eaf7e3166f0762fb2997e0d8cc02107f5437))
* New translations to review and merge ([#7175](https://github.com/openfoodfacts/smooth-app/issues/7175)) ([75e2483](https://github.com/openfoodfacts/smooth-app/commit/75e2483a3733e312db6f1bada8de06b2bc53bec5))
* New translations to review and merge ([#7193](https://github.com/openfoodfacts/smooth-app/issues/7193)) ([a9f76ce](https://github.com/openfoodfacts/smooth-app/commit/a9f76ce84e3679b4ba472be97eff76bb23da4c6d))
* New translations to review and merge ([#7197](https://github.com/openfoodfacts/smooth-app/issues/7197)) ([db73bb8](https://github.com/openfoodfacts/smooth-app/commit/db73bb89ec017e12013e477a30e5bba357861c49))
* New translations to review and merge ([#7201](https://github.com/openfoodfacts/smooth-app/issues/7201)) ([178aa97](https://github.com/openfoodfacts/smooth-app/commit/178aa9795503f11f7c05d4214052b0c675dcefd6))
* New translations to review and merge ([#7204](https://github.com/openfoodfacts/smooth-app/issues/7204)) ([a23caec](https://github.com/openfoodfacts/smooth-app/commit/a23caeca57ce4bb3efc36bd6afdb4ddcd02b312f))
* New translations to review and merge ([#7210](https://github.com/openfoodfacts/smooth-app/issues/7210)) ([2a79b56](https://github.com/openfoodfacts/smooth-app/commit/2a79b56880a83f0abb1039c49a203eb47a5b7580))
* New translations to review and merge ([#7212](https://github.com/openfoodfacts/smooth-app/issues/7212)) ([fbad890](https://github.com/openfoodfacts/smooth-app/commit/fbad89051d2ab956406d8df006c56b580d22b6c1))
* package upgrades ([#6996](https://github.com/openfoodfacts/smooth-app/issues/6996)) ([f9ccf5a](https://github.com/openfoodfacts/smooth-app/commit/f9ccf5ad1a7ae23f4293737257cc3670d1fa5286))
* regenerate translation files ([#6901](https://github.com/openfoodfacts/smooth-app/issues/6901)) ([4e553ef](https://github.com/openfoodfacts/smooth-app/commit/4e553ef3839c56604402b58d0af8cf2a111f7359))
* regenerate translation files ([#6907](https://github.com/openfoodfacts/smooth-app/issues/6907)) ([82810cd](https://github.com/openfoodfacts/smooth-app/commit/82810cd73e01588dd9ca0f6d5d9301dfdc16eee4))
* regenerate translation files ([#6989](https://github.com/openfoodfacts/smooth-app/issues/6989)) ([7007b14](https://github.com/openfoodfacts/smooth-app/commit/7007b14f0da85581dc87157cc90a96fcbda0fb1f))
* regenerate translation files ([#6992](https://github.com/openfoodfacts/smooth-app/issues/6992)) ([3380fe2](https://github.com/openfoodfacts/smooth-app/commit/3380fe28622784ecdffd1ca6bc0f2d73af603ffc))
* regenerate translation files ([#7011](https://github.com/openfoodfacts/smooth-app/issues/7011)) ([b860375](https://github.com/openfoodfacts/smooth-app/commit/b86037515161f3553081b21e53d11a70b682cc3f))
* regenerate translation files ([#7018](https://github.com/openfoodfacts/smooth-app/issues/7018)) ([4c720ce](https://github.com/openfoodfacts/smooth-app/commit/4c720cee22cc3f472bf239ddd54007bfa502da25))
* regenerate translation files ([#7027](https://github.com/openfoodfacts/smooth-app/issues/7027)) ([5fafe38](https://github.com/openfoodfacts/smooth-app/commit/5fafe38080b23e38939b6adfaa035db9a475c623))
* regenerate translation files ([#7047](https://github.com/openfoodfacts/smooth-app/issues/7047)) ([6373e92](https://github.com/openfoodfacts/smooth-app/commit/6373e928b3fb711c879c446c95d8f3098db2413d))
* regenerate translation files ([#7051](https://github.com/openfoodfacts/smooth-app/issues/7051)) ([7c6fd79](https://github.com/openfoodfacts/smooth-app/commit/7c6fd799f7c2c391c2092bed615531d3e6067905))
* regenerate translation files ([#7088](https://github.com/openfoodfacts/smooth-app/issues/7088)) ([3aaf3c8](https://github.com/openfoodfacts/smooth-app/commit/3aaf3c8603d7cefa5498a7e56defcefca89cf024))
* regenerate translation files ([#7131](https://github.com/openfoodfacts/smooth-app/issues/7131)) ([a375edf](https://github.com/openfoodfacts/smooth-app/commit/a375edf5c482cf61bed5cc4ce2663fb27eaf3cac))
* regenerate translation files ([#7132](https://github.com/openfoodfacts/smooth-app/issues/7132)) ([08aa318](https://github.com/openfoodfacts/smooth-app/commit/08aa31829c88b9ad17ad7324d0e47c4610f92b9e))
* regenerate translation files ([#7149](https://github.com/openfoodfacts/smooth-app/issues/7149)) ([e8fabf5](https://github.com/openfoodfacts/smooth-app/commit/e8fabf551d74be67ad97d871858f690acfb3155c))
* regenerate translation files ([#7153](https://github.com/openfoodfacts/smooth-app/issues/7153)) ([d675519](https://github.com/openfoodfacts/smooth-app/commit/d675519fc32cbe6618615371eb6da0c41c7e2d9f))
* regenerate translation files ([#7157](https://github.com/openfoodfacts/smooth-app/issues/7157)) ([a023267](https://github.com/openfoodfacts/smooth-app/commit/a02326723223103a00a14e0576cc9ee4d4069595))
* regenerate translation files ([#7161](https://github.com/openfoodfacts/smooth-app/issues/7161)) ([fd1e241](https://github.com/openfoodfacts/smooth-app/commit/fd1e241666d52285f74e79a78ed013972e1956c9))
* regenerate translation files ([#7165](https://github.com/openfoodfacts/smooth-app/issues/7165)) ([269311c](https://github.com/openfoodfacts/smooth-app/commit/269311c3633f36561e1bd6c0796f621df10678a4))
* regenerate translation files ([#7168](https://github.com/openfoodfacts/smooth-app/issues/7168)) ([d9eae43](https://github.com/openfoodfacts/smooth-app/commit/d9eae435d96031ec423d9ec53ec3ae8a2d768cd7))
* regenerate translation files ([#7169](https://github.com/openfoodfacts/smooth-app/issues/7169)) ([2e8afe5](https://github.com/openfoodfacts/smooth-app/commit/2e8afe5fbb633f55c4aa950924b7230c01979f73))
* regenerate translation files ([#7173](https://github.com/openfoodfacts/smooth-app/issues/7173)) ([2eb2457](https://github.com/openfoodfacts/smooth-app/commit/2eb24576fe0e41aedcd178e4ef46dca600d16359))
* regenerate translation files ([#7191](https://github.com/openfoodfacts/smooth-app/issues/7191)) ([211d048](https://github.com/openfoodfacts/smooth-app/commit/211d0480411b4712660002a30960080a272d4234))
* regenerate translation files ([#7196](https://github.com/openfoodfacts/smooth-app/issues/7196)) ([ee0cc16](https://github.com/openfoodfacts/smooth-app/commit/ee0cc16b4dc558490347b45848ba317a077c523e))
* regenerate translation files ([#7200](https://github.com/openfoodfacts/smooth-app/issues/7200)) ([c86a9ef](https://github.com/openfoodfacts/smooth-app/commit/c86a9ef6bf7fda49947dba5b98e5aa0d4afc78e0))
* regenerate translation files ([#7203](https://github.com/openfoodfacts/smooth-app/issues/7203)) ([f014cee](https://github.com/openfoodfacts/smooth-app/commit/f014ceef21ce081cb4d1797780c2ce41ff38465e))
* regenerate translation files ([#7209](https://github.com/openfoodfacts/smooth-app/issues/7209)) ([1af1e9e](https://github.com/openfoodfacts/smooth-app/commit/1af1e9e66c966397211541eeb4bc7eeeeb7de4d6))
* regenerate translation files ([#7211](https://github.com/openfoodfacts/smooth-app/issues/7211)) ([2d4803b](https://github.com/openfoodfacts/smooth-app/commit/2d4803bf23caf31232adf414f57b6e7b6bfd3756))
* regenerate translation files ([#7215](https://github.com/openfoodfacts/smooth-app/issues/7215)) ([603260a](https://github.com/openfoodfacts/smooth-app/commit/603260aaff740227c9edede6ebac43bf9f470637))
* UI/UX for Robotoff suggestions improved ([#6585](https://github.com/openfoodfacts/smooth-app/issues/6585)) ([6450b6d](https://github.com/openfoodfacts/smooth-app/commit/6450b6d3cdf58cb164bbe56017e9e715f622cc23))

## [4.20.0](https://github.com/openfoodfacts/smooth-app/compare/v4.19.0...v4.20.0) (2025-05-15)


### Features

* 4679 - added a way to edit traces ([#6495](https://github.com/openfoodfacts/smooth-app/issues/6495)) ([b3b9ed8](https://github.com/openfoodfacts/smooth-app/commit/b3b9ed8ad9939e77b8e80b2b99a2f1b6c25e17c0))
* 6289 - bulk proof upload page ([#6437](https://github.com/openfoodfacts/smooth-app/issues/6437)) ([96d54b9](https://github.com/openfoodfacts/smooth-app/commit/96d54b90021182bea2ed9a209cb1279c0d353083))
* 6289 - faster bulk proof upload without cropping ([#6486](https://github.com/openfoodfacts/smooth-app/issues/6486)) ([5a88d11](https://github.com/openfoodfacts/smooth-app/commit/5a88d11396cc10c393cbe72010f52a0ce10d338e))
* Add infinite scrolling to the various Open Prices ListViews. ([#6561](https://github.com/openfoodfacts/smooth-app/issues/6561)) ([3e91178](https://github.com/openfoodfacts/smooth-app/commit/3e91178f429fb13707e66777cdcaf5a11775414a))
* add packaging photo access in packaging components screen ([#6452](https://github.com/openfoodfacts/smooth-app/issues/6452)) ([a031602](https://github.com/openfoodfacts/smooth-app/commit/a031602e5ebad7bbb1fc1662307f08f6b03037f8))
* add properties (Folksonomy Engine) button to navbar  ([#6505](https://github.com/openfoodfacts/smooth-app/issues/6505)) ([9a23a8c](https://github.com/openfoodfacts/smooth-app/commit/9a23a8c5ba975b78f876709b635472e5ef0c8cab))
* added shortcut link for community calendar (closes [#5536](https://github.com/openfoodfacts/smooth-app/issues/5536)) ([#6472](https://github.com/openfoodfacts/smooth-app/issues/6472)) ([d9648b1](https://github.com/openfoodfacts/smooth-app/commit/d9648b14c69e34293a27c1658390f92cba915276))
* added some shortcut links in prices section ([#6408](https://github.com/openfoodfacts/smooth-app/issues/6408)) ([9850ebe](https://github.com/openfoodfacts/smooth-app/commit/9850ebe8c6be6e02e91ceb9f1491ade67ba441d5))
* Added stats view to the prices ([#6553](https://github.com/openfoodfacts/smooth-app/issues/6553)) ([4e8b6f3](https://github.com/openfoodfacts/smooth-app/commit/4e8b6f344fd73a450e578cfc353e9677fda89677))
* Adding Robotoff Questions to product edition ([#6407](https://github.com/openfoodfacts/smooth-app/issues/6407)) ([f6284e0](https://github.com/openfoodfacts/smooth-app/commit/f6284e086135fa8b3f382309897a1989f31267a7))
* Food icons for the product page ([#6387](https://github.com/openfoodfacts/smooth-app/issues/6387)) ([19aef3b](https://github.com/openfoodfacts/smooth-app/commit/19aef3b3da1786201f49609401dd0830c55f848f))
* Food icons with NOVA groups ([#6521](https://github.com/openfoodfacts/smooth-app/issues/6521)) ([fd3ae02](https://github.com/openfoodfacts/smooth-app/commit/fd3ae027fa1a03a8884d0ed2a293854d25cba218))
* Improvements for Robotoff questions in Edit mode  ([#6579](https://github.com/openfoodfacts/smooth-app/issues/6579)) ([453ccf5](https://github.com/openfoodfacts/smooth-app/commit/453ccf558f3770e766c69d829c23dcfd2a881c5b))


### Bug Fixes

* 6426 - remove items in comparisons from scan header ([#6433](https://github.com/openfoodfacts/smooth-app/issues/6433)) ([e765a30](https://github.com/openfoodfacts/smooth-app/commit/e765a308003a34523e8d339534b926b93d9ca36b))
* 6494 - removed "experimental" effects from prices card ([#6496](https://github.com/openfoodfacts/smooth-app/issues/6496)) ([442b9f8](https://github.com/openfoodfacts/smooth-app/commit/442b9f8a2ff6ce61cd36c47abc05f9349e3bee9b))
* 6560 - explicit readyForPriceTagValidation parameter for proof upload ([#6573](https://github.com/openfoodfacts/smooth-app/issues/6573)) ([bed4d8b](https://github.com/openfoodfacts/smooth-app/commit/bed4d8b436b93a183f7baaa719befc81a77a7ff3))
* Added dynamic padding to reach Sign Up button and Create Account button with the keyboard open ([#6467](https://github.com/openfoodfacts/smooth-app/issues/6467)) ([d424ddf](https://github.com/openfoodfacts/smooth-app/commit/d424ddf6730130e6cfb207e362d0242ef944a13d))
* adjust padding logic in product image gallery layout ([#6516](https://github.com/openfoodfacts/smooth-app/issues/6516)) ([f3af118](https://github.com/openfoodfacts/smooth-app/commit/f3af1188202c0ebc9e1cd54394ae9c8c555204ad))
* Center loading indicator in "My proofs" screen issue ([#6465](https://github.com/openfoodfacts/smooth-app/issues/6465)) ([9caeaee](https://github.com/openfoodfacts/smooth-app/commit/9caeaee542afe017d6862115ff0f93ecfeb5aed4))
* dark mode issue in feedback page ([#6576](https://github.com/openfoodfacts/smooth-app/issues/6576)) ([d1ba3f8](https://github.com/openfoodfacts/smooth-app/commit/d1ba3f8ca65d44ebbdafdb301ab87f085122e3f5))
* design promo ([#6563](https://github.com/openfoodfacts/smooth-app/issues/6563)) ([ea22089](https://github.com/openfoodfacts/smooth-app/commit/ea22089d47307791e20e129d66d4257b0cd3c70b))
* Fixed negative amount issue ([#6477](https://github.com/openfoodfacts/smooth-app/issues/6477)) ([86821ec](https://github.com/openfoodfacts/smooth-app/commit/86821ec7ef834bc302d7ee225d36916c0eda4242))
* issue where very important nutrient does not appear at all in the preview ([#6533](https://github.com/openfoodfacts/smooth-app/issues/6533)) ([ea8a147](https://github.com/openfoodfacts/smooth-app/commit/ea8a147a2d099255f6bf8f07e03ea4920b9e068c))
* language filter to include English names ([#6498](https://github.com/openfoodfacts/smooth-app/issues/6498)) ([6935ed8](https://github.com/openfoodfacts/smooth-app/commit/6935ed85f72d50b7e7bdc7b853e0a4e1f7323fd5))
* missing discount indicator ([#6540](https://github.com/openfoodfacts/smooth-app/issues/6540)) ([f41eb43](https://github.com/openfoodfacts/smooth-app/commit/f41eb4382da4561ae50b82a05ae409bdbaed61b1))
* Move Hunger Games to a real view instead of overlay ([#4681](https://github.com/openfoodfacts/smooth-app/issues/4681)) ([#6555](https://github.com/openfoodfacts/smooth-app/issues/6555)) ([11bf06d](https://github.com/openfoodfacts/smooth-app/commit/11bf06d23243e06314cdbd39610530cc9f811893))
* Null check operator used on a null ([#6547](https://github.com/openfoodfacts/smooth-app/issues/6547)) ([ebaa946](https://github.com/openfoodfacts/smooth-app/commit/ebaa9467992f0e405412f00b0947e692563540d6))
* Nutrition extraction fix ([#6469](https://github.com/openfoodfacts/smooth-app/issues/6469)) ([bdfccff](https://github.com/openfoodfacts/smooth-app/commit/bdfccff009ca9ea5dd60142987913b1df1ccb9dc))
* Removed the option to add an item through barcode from Add a Price page ([#6525](https://github.com/openfoodfacts/smooth-app/issues/6525)) ([44e4e5a](https://github.com/openfoodfacts/smooth-app/commit/44e4e5a08f6517cbb8af8452d432cd6715a3d9f7))
* resolve layout overflow in first-time price privacy dialog ([#6402](https://github.com/openfoodfacts/smooth-app/issues/6402)) ([c63e24a](https://github.com/openfoodfacts/smooth-app/commit/c63e24a97370aebc94b56606cf1f9f99e83a4d28))
* UI padding for better layout ([#6509](https://github.com/openfoodfacts/smooth-app/issues/6509)) ([f0340fc](https://github.com/openfoodfacts/smooth-app/commit/f0340fc4491cdf895fa8cb01d7ed08c1489c86b1))
* Update .gitignore with kaa.arb ([4cf4c65](https://github.com/openfoodfacts/smooth-app/commit/4cf4c650a965260b86567a3554b0b079dc68eb96))
* Update dartdoc.yml ([1ad9e9f](https://github.com/openfoodfacts/smooth-app/commit/1ad9e9f8e9c793f5cbdb69675aa1b7690eccf361))
* Update dartdoc.yml ([913d888](https://github.com/openfoodfacts/smooth-app/commit/913d8883a020c3a2d22c9aeeccc5c6321dc57e61))
* Update dartdoc.yml ([dcf31fa](https://github.com/openfoodfacts/smooth-app/commit/dcf31fa17613cf3ad1191b94b4fd501a566455dd))
* Update dartdoc.yml ([aca2b47](https://github.com/openfoodfacts/smooth-app/commit/aca2b47a3d88c90a6aa1b0a0dc9e1a0bde5dca2d))
* Update dartdoc.yml ([4049d8f](https://github.com/openfoodfacts/smooth-app/commit/4049d8ff03144950b890680a5f1aae09eafab344))
* Update dartdoc.yml ([cdd93b9](https://github.com/openfoodfacts/smooth-app/commit/cdd93b9451848dbeb9f4af55107509028b33faf6))
* Update dartdoc.yml ([df0343e](https://github.com/openfoodfacts/smooth-app/commit/df0343edb4f333df5a02571ec9ff3d722b5c05db))
* Update plural formatting in localization files for Greek and Dutch ([#6564](https://github.com/openfoodfacts/smooth-app/issues/6564)) ([1d895ff](https://github.com/openfoodfacts/smooth-app/commit/1d895ffe8d1082527bf0fbe04eb6e0fe7b1edfbd))
* Update README.md ([7897374](https://github.com/openfoodfacts/smooth-app/commit/789737459f0ba10362430f3bc2e86bfa64c29776))
* updated new nutri score page labels ([#6455](https://github.com/openfoodfacts/smooth-app/issues/6455)) ([d3696eb](https://github.com/openfoodfacts/smooth-app/commit/d3696eb855d7fa71d6b2b80c0b903522508b63de))

## [4.19.0](https://github.com/openfoodfacts/smooth-app/compare/v4.18.1...v4.19.0) (2025-03-10)


### Features

* 5411 - now uses nominatim location search if it looks like OSM type/id ([#6398](https://github.com/openfoodfacts/smooth-app/issues/6398)) ([d104a39](https://github.com/openfoodfacts/smooth-app/commit/d104a39447816d53609f03ccccf60c1807dbdca0))
* 5455 - new "data quality" link in "contribute" page ([#6401](https://github.com/openfoodfacts/smooth-app/issues/6401)) ([44c43ba](https://github.com/openfoodfacts/smooth-app/commit/44c43ba179126d5b930b8cdf4b720160893ac214))
* 5963 - store nutrient order and names in database ([#6399](https://github.com/openfoodfacts/smooth-app/issues/6399)) ([205894b](https://github.com/openfoodfacts/smooth-app/commit/205894b9d9f47125db0fde65a56635e372df7cc2))
* 5988 - new "top price products" page ([#6310](https://github.com/openfoodfacts/smooth-app/issues/6310)) ([0c9eadf](https://github.com/openfoodfacts/smooth-app/commit/0c9eadfcf0258de4feb71d946d0ca453214759a7))
* 6010 - shortcut to the price contribution assistant ([#6394](https://github.com/openfoodfacts/smooth-app/issues/6394)) ([8ab1483](https://github.com/openfoodfacts/smooth-app/commit/8ab14838a5a1d4c53d2a3ea560d486c291fb85b3))
* 6017 - from proof page, show previously added prices ([#6395](https://github.com/openfoodfacts/smooth-app/issues/6395)) ([ab7c74c](https://github.com/openfoodfacts/smooth-app/commit/ab7c74c7d31da6a484e9545e2b87c70e15638872))
* 6104 - "eraser" feature for new images of "product" products ([#6388](https://github.com/openfoodfacts/smooth-app/issues/6388)) ([d1324df](https://github.com/openfoodfacts/smooth-app/commit/d1324dfabecd79fc1e33466f4ea963c8b9d02278))
* A modal sheet for price proof selector ([#6238](https://github.com/openfoodfacts/smooth-app/issues/6238)) ([e62f147](https://github.com/openfoodfacts/smooth-app/commit/e62f1470a57aba44d86385bc0f1ca12bad73f2fc))
* Add infos about the photo in the modal sheet (gallery) ([#6229](https://github.com/openfoodfacts/smooth-app/issues/6229)) ([0020264](https://github.com/openfoodfacts/smooth-app/commit/0020264c406679ced83579ce18c5064911770607))
* Add Mastodon, TikTok, and BlueSky social media accounts to links and update assets ([#6343](https://github.com/openfoodfacts/smooth-app/issues/6343)) ([dff1c58](https://github.com/openfoodfacts/smooth-app/commit/dff1c58a270e5b22970318ddb7af82dc79061b31))
* Added ability to export and import user product lists ([#6304](https://github.com/openfoodfacts/smooth-app/issues/6304)) ([0ac763d](https://github.com/openfoodfacts/smooth-app/commit/0ac763d98a87cecf311611b5d1c673ddee785df2))
* Added Robotoff nutrition extraction to nutrition edit page ([#6366](https://github.com/openfoodfacts/smooth-app/issues/6366)) ([e93f069](https://github.com/openfoodfacts/smooth-app/commit/e93f0692c40d8c6c6030c764c84eaeb114b1e79f))
* Adding Robotoff Questions to product edition ([#6389](https://github.com/openfoodfacts/smooth-app/issues/6389)) ([95c1d51](https://github.com/openfoodfacts/smooth-app/commit/95c1d514511d658dd5a1044484bf230bc3673afc))
* Contribute to your country link ([#5874](https://github.com/openfoodfacts/smooth-app/issues/5874)) ([63eef88](https://github.com/openfoodfacts/smooth-app/commit/63eef889bb2bde8313f8ef0c6bc057a3b8c036f5))
* Convert Privacy warning to bottom sheet ([#6213](https://github.com/openfoodfacts/smooth-app/issues/6213)) ([dfdda4e](https://github.com/openfoodfacts/smooth-app/commit/dfdda4e898eb32ebfc66111f9b9558e5766c0790))
* Edit product page with product type + footer ([#6313](https://github.com/openfoodfacts/smooth-app/issues/6313)) ([61585ca](https://github.com/openfoodfacts/smooth-app/commit/61585caadd54083cd39e3becfdd78612423e33c4))
* Help text for all fields ([#6324](https://github.com/openfoodfacts/smooth-app/issues/6324)) ([8af3cc8](https://github.com/openfoodfacts/smooth-app/commit/8af3cc8876069bbcff4a1cb7b0bea858b89cc3f4))
* Improved nutrition input ([#6261](https://github.com/openfoodfacts/smooth-app/issues/6261)) ([8324456](https://github.com/openfoodfacts/smooth-app/commit/83244568189e579797e1dc73d45258047f4fbf0f))
* Multi-lingual input for product name + help banner ([#6286](https://github.com/openfoodfacts/smooth-app/issues/6286)) ([74fe856](https://github.com/openfoodfacts/smooth-app/commit/74fe8560be8ddc2430e5251e8f316017dbf37e80))
* Nutrition page (auto-focus on new fields + owner field) ([#6218](https://github.com/openfoodfacts/smooth-app/issues/6218)) ([db1d0b8](https://github.com/openfoodfacts/smooth-app/commit/db1d0b8caba9ed1e74f21c917b66dad7d797c4c1))
* Same layout between country/language pickers (settings) ([#6231](https://github.com/openfoodfacts/smooth-app/issues/6231)) ([4e8209d](https://github.com/openfoodfacts/smooth-app/commit/4e8209d4e74d334e55d261f1d6ee07ffd8998759))
* Use a WebView for OFF links ([#6211](https://github.com/openfoodfacts/smooth-app/issues/6211)) ([0c6cf07](https://github.com/openfoodfacts/smooth-app/commit/0c6cf073d4143ae1f0b32cda949135d658d654a5))
* Use the photo banner for all photos + OCR pages ([#6298](https://github.com/openfoodfacts/smooth-app/issues/6298)) ([aab292a](https://github.com/openfoodfacts/smooth-app/commit/aab292a1f4c234b924a1fd2fc69bf2a40ffd6996))


### Bug Fixes

* 6020 - disable automatic report of failed http connections ([#6378](https://github.com/openfoodfacts/smooth-app/issues/6378)) ([5846d30](https://github.com/openfoodfacts/smooth-app/commit/5846d304ad178f90d7f281f751b3ed751a70f2e2))
* 6249 - refresh of the prices of a product after a related price addition ([#6361](https://github.com/openfoodfacts/smooth-app/issues/6361)) ([75fc7b5](https://github.com/openfoodfacts/smooth-app/commit/75fc7b5d354d71b5943879bff2015c63a4af6ca7))
* 6281 LateError: LateInitializationError  ([#6287](https://github.com/openfoodfacts/smooth-app/issues/6287)) ([4cef8f0](https://github.com/openfoodfacts/smooth-app/commit/4cef8f04e734e262f8eb0a0f259c7d485e6ecfae))
* 6413 - hiding "install OxF" links ([#6435](https://github.com/openfoodfacts/smooth-app/issues/6435)) ([b9d83a4](https://github.com/openfoodfacts/smooth-app/commit/b9d83a45cec4f5fc5033ac16a830a2e1623ce076))
* 6425 - clean usage of nutriscore new icon in guide ([#6434](https://github.com/openfoodfacts/smooth-app/issues/6434)) ([d5ed22b](https://github.com/openfoodfacts/smooth-app/commit/d5ed22bd66a4374499aed8719a90bdfc68819b55))
* center loading indicator alignment ([#6429](https://github.com/openfoodfacts/smooth-app/issues/6429)) ([8f65496](https://github.com/openfoodfacts/smooth-app/commit/8f65496c0f0c1de7f07b8a13b4ff4255cc2d611f))
* Correct Finnish language translation ([#6215](https://github.com/openfoodfacts/smooth-app/issues/6215)) ([72a98a4](https://github.com/openfoodfacts/smooth-app/commit/72a98a4df34224304df8e131d819fe4850ea2a12))
* corrupted app_en.arb file ([#6393](https://github.com/openfoodfacts/smooth-app/issues/6393)) ([cdacaa9](https://github.com/openfoodfacts/smooth-app/commit/cdacaa9486b97fedcb5d143573a6170fce189fc8))
* disable gemini without explicit invocation ([ee1e5a5](https://github.com/openfoodfacts/smooth-app/commit/ee1e5a5447cce41276cc9daa57ef3a3d29781ed4))
* Display readable scanner type in debug info instead of object instance ([#6439](https://github.com/openfoodfacts/smooth-app/issues/6439)) ([8ed5e02](https://github.com/openfoodfacts/smooth-app/commit/8ed5e0210370b07ab7e205780cdba32d632c3a65))
* Hide more interesting photo if nothing is available ([#6251](https://github.com/openfoodfacts/smooth-app/issues/6251)) ([0e45c57](https://github.com/openfoodfacts/smooth-app/commit/0e45c574d4d47f82393ca682e319ce98746551a4))
* Infinite redraw in the gallery ([#6355](https://github.com/openfoodfacts/smooth-app/issues/6355)) ([740ea86](https://github.com/openfoodfacts/smooth-app/commit/740ea86acbeba49a5513f60a00bb48221d4d4c72))
* Only set the product language on addition ([#6386](https://github.com/openfoodfacts/smooth-app/issues/6386)) ([8306848](https://github.com/openfoodfacts/smooth-app/commit/8306848574626f5d377a50f2fe15c1461ca8261b))
* Per 100g -&gt; Per 100g/100ml ([#6291](https://github.com/openfoodfacts/smooth-app/issues/6291)) ([09da3ee](https://github.com/openfoodfacts/smooth-app/commit/09da3ee646b3d8cab44bfa86ad8ffc152d5f60e8))
* Product edition UI improvements ([#6320](https://github.com/openfoodfacts/smooth-app/issues/6320)) ([cdf637d](https://github.com/openfoodfacts/smooth-app/commit/cdf637d960d29e02430056e81c1816311c7b0452))
* Queries are lost when opening the browser from a deep link ([#6328](https://github.com/openfoodfacts/smooth-app/issues/6328)) ([ea92939](https://github.com/openfoodfacts/smooth-app/commit/ea9293911fa9b8c0db8dbb2b52d59bd475d606a7))
* Rename config.yml to config.yaml ([9ae6456](https://github.com/openfoodfacts/smooth-app/commit/9ae6456c33e0e9dfaf517583287623e54352f781))
* Swipe to refresh in ingredients sub-knowledge panel ([#6438](https://github.com/openfoodfacts/smooth-app/issues/6438)) ([61e421c](https://github.com/openfoodfacts/smooth-app/commit/61e421cba242f9382aeba8d44d40c794409b2e95))
* Themed icon for iOS ([#6288](https://github.com/openfoodfacts/smooth-app/issues/6288)) ([e9c8a8b](https://github.com/openfoodfacts/smooth-app/commit/e9c8a8bfed837d65f0568e2b6e2b2d0497f0408c))
* UI Styling Issue in Compatibility Percentage Display [#6431](https://github.com/openfoodfacts/smooth-app/issues/6431) ([#6432](https://github.com/openfoodfacts/smooth-app/issues/6432)) ([0d43e3e](https://github.com/openfoodfacts/smooth-app/commit/0d43e3e07d8db4cff6eeb32ee538168a1914c11c))

## [4.18.1](https://github.com/openfoodfacts/smooth-app/compare/v4.18.0...v4.18.1) (2025-01-16)


### Features

* Editable brands ([#6203](https://github.com/openfoodfacts/smooth-app/issues/6203)) ([ed9ee6b](https://github.com/openfoodfacts/smooth-app/commit/ed9ee6bf03902e89177aefafc5eb44e1330667f1))


### Bug Fixes

* Fix issues with the menu on lists ([#6202](https://github.com/openfoodfacts/smooth-app/issues/6202)) ([29bc107](https://github.com/openfoodfacts/smooth-app/commit/29bc10768f0e18bbc3f092653abb3b87dab39aa8))


### Miscellaneous Chores

* release 4.18.1 ([2d749a5](https://github.com/openfoodfacts/smooth-app/commit/2d749a5c10348d528ef85b0cf4c1481a20c6bc78))
* release 4.18.1 ([c51071f](https://github.com/openfoodfacts/smooth-app/commit/c51071f648a48f389e09a4e369776dc9e5a3415c))

## [4.18.0](https://github.com/openfoodfacts/smooth-app/compare/v4.17.1...v4.18.0) (2025-01-13)


### Features

* "Quit without saving?" in a modal sheet ([#6192](https://github.com/openfoodfacts/smooth-app/issues/6192)) ([14da48d](https://github.com/openfoodfacts/smooth-app/commit/14da48d3993d9b148bec129a3a5989108b21fc33))
* 4 bugfixes (URLs, language selector icon & unknown lng) ([#6185](https://github.com/openfoodfacts/smooth-app/issues/6185)) ([f718444](https://github.com/openfoodfacts/smooth-app/commit/f7184441859dc84e0aab6cacdc45cb19aca5b57c))
* 5594 - multi product scan mode as a dev mode option for price receipt input ([#6008](https://github.com/openfoodfacts/smooth-app/issues/6008)) ([fdf1d03](https://github.com/openfoodfacts/smooth-app/commit/fdf1d03f10fe8a9cf517fb5c6a157b4ffd2563d2))
* 5952 - better image compression for Prices ([#6048](https://github.com/openfoodfacts/smooth-app/issues/6048)) ([a7a9990](https://github.com/openfoodfacts/smooth-app/commit/a7a99909a968b87566ee19df11e7bc162653f679))
* 5986 - "top price locations" page ([#5998](https://github.com/openfoodfacts/smooth-app/issues/5998)) ([70395f3](https://github.com/openfoodfacts/smooth-app/commit/70395f3c8af55a9dd406236cec567f4ac6b76b3c))
* 5987 - count badge and preload of product prices ([#6022](https://github.com/openfoodfacts/smooth-app/issues/6022)) ([30a0384](https://github.com/openfoodfacts/smooth-app/commit/30a0384ef84b412f28a37975ea32c2aff60acea4))
* Brands edition in a list + reorderable items ([#6167](https://github.com/openfoodfacts/smooth-app/issues/6167)) ([4e08f2f](https://github.com/openfoodfacts/smooth-app/commit/4e08f2fd7a5b6957403db98f69152ee4ab7cbe4c))
* Disable gestures on the KP map ([#6081](https://github.com/openfoodfacts/smooth-app/issues/6081)) ([7a02b57](https://github.com/openfoodfacts/smooth-app/commit/7a02b57fd0db6a1159b8be3603d3bae05031e730))
* Folksonomy Editor (updated UI, modal sheet…) ([#6194](https://github.com/openfoodfacts/smooth-app/issues/6194)) ([995cb1b](https://github.com/openfoodfacts/smooth-app/commit/995cb1b73b1ff7a25f5e8177e4fe7c2cf22c2018))
* Improve KP tables layout ([#6080](https://github.com/openfoodfacts/smooth-app/issues/6080)) ([f53938c](https://github.com/openfoodfacts/smooth-app/commit/f53938c8e9b62a0f24f0121bb6217a7f3bb68156))
* Ingredients edition with tabs ([#6115](https://github.com/openfoodfacts/smooth-app/issues/6115)) ([e419e74](https://github.com/openfoodfacts/smooth-app/commit/e419e745852da6dd8fbec184c6c6da7db20848a1))
* Less annoying floating spam ([#6190](https://github.com/openfoodfacts/smooth-app/issues/6190)) ([23288df](https://github.com/openfoodfacts/smooth-app/commit/23288dfc449c40b728af9e7fe77f110310f31046))
* Migration to the latest camera/mobile_scanner ([#6075](https://github.com/openfoodfacts/smooth-app/issues/6075)) ([a89f7a5](https://github.com/openfoodfacts/smooth-app/commit/a89f7a54b839e50636d08efeeabea020f97b7088))
* New layout when a product is found ([#6073](https://github.com/openfoodfacts/smooth-app/issues/6073)) ([db6ccda](https://github.com/openfoodfacts/smooth-app/commit/db6ccda32d5ae0798821cb2f0e595f9fcb3165df))
* New UI for history/search lists ([#6161](https://github.com/openfoodfacts/smooth-app/issues/6161)) ([019e319](https://github.com/openfoodfacts/smooth-app/commit/019e319384d6085eff4ca1a3f71bc3039ecf997b))
* UI improvements for the edit mode ([#6132](https://github.com/openfoodfacts/smooth-app/issues/6132)) ([d1ebb68](https://github.com/openfoodfacts/smooth-app/commit/d1ebb689d97cc840448c83e680eed42817aeac6b))
* UI improvements for the edit mode (bis) ([#6147](https://github.com/openfoodfacts/smooth-app/issues/6147)) ([1f8ad04](https://github.com/openfoodfacts/smooth-app/commit/1f8ad04833b85146600c915f6c049e9b08b6d0a5))


### Bug Fixes

* 2 bugfixes (brand not removable + minor issue) ([#6199](https://github.com/openfoodfacts/smooth-app/issues/6199)) ([d488eeb](https://github.com/openfoodfacts/smooth-app/commit/d488eeb3528ec9d77302b0fd186dbef48fd0ab41))
* 5 bugfixes (icons color, better network mgmt / Japanese…) ([#6127](https://github.com/openfoodfacts/smooth-app/issues/6127)) ([43d282a](https://github.com/openfoodfacts/smooth-app/commit/43d282a241489caddbb8e820e8a04b895f3c5dbb))
* 5933 - less greedy language refresh ([#6038](https://github.com/openfoodfacts/smooth-app/issues/6038)) ([d7b876c](https://github.com/openfoodfacts/smooth-app/commit/d7b876cd4522e1ecf60e72c2af1e8a8c2e0248bd))
* 6021 - resilience for svg and 'Connection reset by peer' ([#6053](https://github.com/openfoodfacts/smooth-app/issues/6053)) ([f745d15](https://github.com/openfoodfacts/smooth-app/commit/f745d1595416ef93afcd5888e76c494b15f0d57e))
* 6041 - remove deleted items from selection ([#6042](https://github.com/openfoodfacts/smooth-app/issues/6042)) ([7c4c142](https://github.com/openfoodfacts/smooth-app/commit/7c4c1426413c309dac9a4f8a4b8dea3c4910ac14))
* 6061 - "my proofs" are "my" proofs ([#6062](https://github.com/openfoodfacts/smooth-app/issues/6062)) ([9da0055](https://github.com/openfoodfacts/smooth-app/commit/9da005545b59457f616a6d62b6d9effcc9d8bb86))
* 6063 - no "edit proof" on existing proof ([#6064](https://github.com/openfoodfacts/smooth-app/issues/6064)) ([a373cec](https://github.com/openfoodfacts/smooth-app/commit/a373cecdfb2ab6547c45a0be699c0ad31b0d87d8))
* FAQ: Open the correct variant of the website ([#6134](https://github.com/openfoodfacts/smooth-app/issues/6134)) ([eb0a8bf](https://github.com/openfoodfacts/smooth-app/commit/eb0a8bf2b149365571e11fea0938579ddfab51ad))
* Fix cloud animation ([#6144](https://github.com/openfoodfacts/smooth-app/issues/6144)) ([40e9dd4](https://github.com/openfoodfacts/smooth-app/commit/40e9dd4c46786812f712c0a4e2205ff5449e9e5e))
* Harmonize owner field icon + bugfixes ([#6175](https://github.com/openfoodfacts/smooth-app/issues/6175)) ([af4e8c3](https://github.com/openfoodfacts/smooth-app/commit/af4e8c3aa3d6e62297358e97f0dca49436e3ef76))
* KP UI improvements (font size/font height…) ([#6155](https://github.com/openfoodfacts/smooth-app/issues/6155)) ([d389367](https://github.com/openfoodfacts/smooth-app/commit/d3893675d5585a8b14d7011765075b1e05b94b60))
* Language selector + ingredients (text field + outdated) ([#6170](https://github.com/openfoodfacts/smooth-app/issues/6170)) ([863aa76](https://github.com/openfoodfacts/smooth-app/commit/863aa76e62087f493b344b434cb3f8e70b3e1693))
* Robotoff banner on the product page ([#6078](https://github.com/openfoodfacts/smooth-app/issues/6078)) ([a929cf3](https://github.com/openfoodfacts/smooth-app/commit/a929cf337ca736f6f6a7c21c143a8a2e71af0acd))
* scan card button not working ([#6074](https://github.com/openfoodfacts/smooth-app/issues/6074)) ([7e514ba](https://github.com/openfoodfacts/smooth-app/commit/7e514ba29ffc2048a8f8e5c31f75c094610ca7e7))
* Update app_en.arb ([#6168](https://github.com/openfoodfacts/smooth-app/issues/6168)) ([13f5594](https://github.com/openfoodfacts/smooth-app/commit/13f559484e81d516392c68d3bb6599d8c4d13fab))

## [4.17.1](https://github.com/openfoodfacts/smooth-app/compare/v4.17.0...v4.17.1) (2024-12-12)


### Features

* 6001 - cached impact-co2.svg ([#6005](https://github.com/openfoodfacts/smooth-app/issues/6005)) ([3e7468a](https://github.com/openfoodfacts/smooth-app/commit/3e7468ac4592cc716ac787ea2d5b546ec30efdbd))
* 6025 - settings for the folksonomy server ([#6027](https://github.com/openfoodfacts/smooth-app/issues/6027)) ([736f08c](https://github.com/openfoodfacts/smooth-app/commit/736f08c8ac41fac5f33b62d666eb6e19413dabe0))


### Bug Fixes

* Improvements for small screens ([#6036](https://github.com/openfoodfacts/smooth-app/issues/6036)) ([43fe60a](https://github.com/openfoodfacts/smooth-app/commit/43fe60afbd75539924ae2b0ee3c840cb63f2dd3a))


### Miscellaneous Chores

* release 4.17.1 ([ddbdb29](https://github.com/openfoodfacts/smooth-app/commit/ddbdb2927217488167bdf08d8f88a546939156a8))

## [4.17.0](https://github.com/openfoodfacts/smooth-app/compare/v4.16.0...v4.17.0) (2024-12-04)


### Features

* "Use photo as" available directly in the gallery (+ a fix) ([#5916](https://github.com/openfoodfacts/smooth-app/issues/5916)) ([b54e461](https://github.com/openfoodfacts/smooth-app/commit/b54e461256971f18460d225b5fe171be64d0905c))
* (5291) Add section for doing CRUD on product tags (Folksonomy)  ([#5768](https://github.com/openfoodfacts/smooth-app/issues/5768)) ([93451cf](https://github.com/openfoodfacts/smooth-app/commit/93451cf4908ef23c95378dfac9890d08e069d608))
* 1392 - added "select all" and "select none" actions for product lists ([#5842](https://github.com/openfoodfacts/smooth-app/issues/5842)) ([2784043](https://github.com/openfoodfacts/smooth-app/commit/2784043abe78c8af8c012c9fe2ad8d66d9114c89))
* 28 new icons ([#5805](https://github.com/openfoodfacts/smooth-app/issues/5805)) ([b7d4ecf](https://github.com/openfoodfacts/smooth-app/commit/b7d4ecffa9aed3ec857346b268c87450b682a62b))
* 5326 - add prices to proof from gallery (and thumbnails) ([#5670](https://github.com/openfoodfacts/smooth-app/issues/5670)) ([19ed4f0](https://github.com/openfoodfacts/smooth-app/commit/19ed4f0e74e7487662822f483d9c06f38eaad4eb))
* 5326 - users can now select proof from gallery in "add price" page ([#5679](https://github.com/openfoodfacts/smooth-app/issues/5679)) ([449ae5a](https://github.com/openfoodfacts/smooth-app/commit/449ae5a9283903a82b488b6a393eabdd835d0345))
* 5335 - owner field icon/info for "categories" ([#5845](https://github.com/openfoodfacts/smooth-app/issues/5845)) ([8fc4174](https://github.com/openfoodfacts/smooth-app/commit/8fc4174a143b6f85db736ce021d256d3b03f8484))
* 5405 - 3 queues for background tasks (fast, slow, long haul) ([#5743](https://github.com/openfoodfacts/smooth-app/issues/5743)) ([69bb171](https://github.com/openfoodfacts/smooth-app/commit/69bb171a20809d9b7665d00570e2de2da62efc5f))
* 5418 - Prices - "Are you sure you want to exit?" feature ([#5737](https://github.com/openfoodfacts/smooth-app/issues/5737)) ([44ce678](https://github.com/openfoodfacts/smooth-app/commit/44ce678042294d046feac7cc7c100f878c6c563c))
* 5428 - page dedicated to prices ([#5730](https://github.com/openfoodfacts/smooth-app/issues/5730)) ([4b8489d](https://github.com/openfoodfacts/smooth-app/commit/4b8489d6e598db84ff0b15135a52a481ff06de6c))
* 5430 - "producer provided" icon for nutrients and 4 product fields ([#5777](https://github.com/openfoodfacts/smooth-app/issues/5777)) ([45b7e7b](https://github.com/openfoodfacts/smooth-app/commit/45b7e7b39e0d8040ab3a85d5b41c8856de93dac2))
* 5568 - optimized search for price locations ([#5587](https://github.com/openfoodfacts/smooth-app/issues/5587)) ([8e5ea75](https://github.com/openfoodfacts/smooth-app/commit/8e5ea75f615531a7d4407840e67e027ce7a0fb80))
* 5586 - added explicit product type to all relevant background tasks ([#5721](https://github.com/openfoodfacts/smooth-app/issues/5721)) ([be05e60](https://github.com/openfoodfacts/smooth-app/commit/be05e6004e916a4760a76d092729c8edc6e815de))
* 5586 - explicit call to "food" server for user login actions ([#5662](https://github.com/openfoodfacts/smooth-app/issues/5662)) ([778b3fb](https://github.com/openfoodfacts/smooth-app/commit/778b3fbf2a7b37903cf819df00c8cfe21f36eb79))
* 5586 - OxF filter for term searches ([#5637](https://github.com/openfoodfacts/smooth-app/issues/5637)) ([077bf5e](https://github.com/openfoodfacts/smooth-app/commit/077bf5ef8c1b51335118a9b88bc11e89dd89f9cd))
* 5621 - "road to scores" label now depends on OxF ([#5772](https://github.com/openfoodfacts/smooth-app/issues/5772)) ([66a3492](https://github.com/openfoodfacts/smooth-app/commit/66a3492531a84c0fa1593e0b2e9ef8526386d613))
* 5638 - 5 dimensions for matomo ([#5837](https://github.com/openfoodfacts/smooth-app/issues/5837)) ([bab4fd8](https://github.com/openfoodfacts/smooth-app/commit/bab4fd879b910b445692119c2d2206c1442ccc02))
* 5639 - storing the latest selected product type ([#5752](https://github.com/openfoodfacts/smooth-app/issues/5752)) ([446a8c0](https://github.com/openfoodfacts/smooth-app/commit/446a8c09d12d4823412446b57fedeb56ebc4af34))
* 5643 - edit of products of any product type ([#5661](https://github.com/openfoodfacts/smooth-app/issues/5661)) ([899cb0f](https://github.com/openfoodfacts/smooth-app/commit/899cb0f4acbfd6217d65c41683420f1b308c7c88))
* 5643 - removed irrelevant editors for non-FOOD products ([#5663](https://github.com/openfoodfacts/smooth-app/issues/5663)) ([3c12fe0](https://github.com/openfoodfacts/smooth-app/commit/3c12fe0245058048c0c8bc09c60d802bbdf3f488))
* 5648 - deep link for Prices (+ OxF fixes) ([#5734](https://github.com/openfoodfacts/smooth-app/issues/5734)) ([b988dc6](https://github.com/openfoodfacts/smooth-app/commit/b988dc6d1ef488cbe3af6c9de854a27b8cca91be))
* 5700 - no click for KP title without additional elements ([#5709](https://github.com/openfoodfacts/smooth-app/issues/5709)) ([29f433c](https://github.com/openfoodfacts/smooth-app/commit/29f433c8069487147d7854871788da1c0de757ab))
* 5741 - respecting the "search products" access limitations ([#5810](https://github.com/openfoodfacts/smooth-app/issues/5810)) ([4d48671](https://github.com/openfoodfacts/smooth-app/commit/4d48671e3c47fb4638cce2e5ab15615571356b24))
* 5855 - no visible product type filter by default ([#5878](https://github.com/openfoodfacts/smooth-app/issues/5878)) ([5a0ba55](https://github.com/openfoodfacts/smooth-app/commit/5a0ba55e9616a71457d66881db71f88d518f3cf5))
* 5903 - shop icon for "find shop" in prices ([#5929](https://github.com/openfoodfacts/smooth-app/issues/5929)) ([df2c083](https://github.com/openfoodfacts/smooth-app/commit/df2c083bcf3c727b854a5291be17fb7a0697bf5a))
* 5905 - toggle instead of check box for "discount" price ([#5930](https://github.com/openfoodfacts/smooth-app/issues/5930)) ([d4507d0](https://github.com/openfoodfacts/smooth-app/commit/d4507d03cb71d6a7d74a1dfa0dc99198c9e6f8e7))
* Action bar for the product (+ light redesign) ([#5749](https://github.com/openfoodfacts/smooth-app/issues/5749)) ([b07b942](https://github.com/openfoodfacts/smooth-app/commit/b07b94207699a93ea8a9901084e48b32a3540a30))
* Allow to reorder the action bar ([#5826](https://github.com/openfoodfacts/smooth-app/issues/5826)) ([d6446ba](https://github.com/openfoodfacts/smooth-app/commit/d6446baeb9242b80cee36ecac76f97b144b854c1))
* An indicator if the photo may be locked by the producer ([#5974](https://github.com/openfoodfacts/smooth-app/issues/5974)) ([e53b0f3](https://github.com/openfoodfacts/smooth-app/commit/e53b0f3c09f7db8e7e3e5b0a7d038675e9159e01))
* Basic details: explanations about the producer are in a b… ([#5870](https://github.com/openfoodfacts/smooth-app/issues/5870)) ([c102a0e](https://github.com/openfoodfacts/smooth-app/commit/c102a0edd00dd56a45b0d485092141728e2b6d4c))
* Change UI of new product type cards ([#5857](https://github.com/openfoodfacts/smooth-app/issues/5857)) ([f81af45](https://github.com/openfoodfacts/smooth-app/commit/f81af45047555637f4aa7defba76d8ac14d21ba8))
* Improvements for the product page (Part 2) ([#5764](https://github.com/openfoodfacts/smooth-app/issues/5764)) ([688ddc2](https://github.com/openfoodfacts/smooth-app/commit/688ddc214f15fbba95954835d9c0e26a876aef68))
* JDK 21 for Android ([#5763](https://github.com/openfoodfacts/smooth-app/issues/5763)) ([1ce92df](https://github.com/openfoodfacts/smooth-app/commit/1ce92df2c2d25cf8a33820422b5f848d6d280eb8))
* Many improvements for the photo gallery ([#5895](https://github.com/openfoodfacts/smooth-app/issues/5895)) ([b44a5f5](https://github.com/openfoodfacts/smooth-app/commit/b44a5f546c793169f480114e1e831ba63c893a81))
* Min/max version for the tagline ([#5917](https://github.com/openfoodfacts/smooth-app/issues/5917)) ([6c6eae0](https://github.com/openfoodfacts/smooth-app/commit/6c6eae01b6626d041c09485e957430fc034c82c2))
* Photo gallery: if a photo is missing → take it directly ([#5885](https://github.com/openfoodfacts/smooth-app/issues/5885)) ([2c99540](https://github.com/openfoodfacts/smooth-app/commit/2c9954078e20f94f3f2c2443e1729e6743640158))
* Product page - manage user lists in a bottom sheet  ([#5778](https://github.com/openfoodfacts/smooth-app/issues/5778)) ([0662041](https://github.com/openfoodfacts/smooth-app/commit/066204153f0b26ae6e604892ca763594646d6a89))
* Product page with the status bar from the POC ([#5808](https://github.com/openfoodfacts/smooth-app/issues/5808)) ([cc874d2](https://github.com/openfoodfacts/smooth-app/commit/cc874d23f6bf2a0f08fc4f336391d4398f3e7eff))
* Product page: add to list counter + appbar shadow ([#5869](https://github.com/openfoodfacts/smooth-app/issues/5869)) ([d7836ba](https://github.com/openfoodfacts/smooth-app/commit/d7836ba43035a541c77f8003e8cb561ef0da4343))
* Product page: notify when there are pending operations ([#5947](https://github.com/openfoodfacts/smooth-app/issues/5947)) ([57e13ea](https://github.com/openfoodfacts/smooth-app/commit/57e13ea16466d5b38f731c17aedbab9be72a4d8e))
* Scan cards share the same UI ([#5866](https://github.com/openfoodfacts/smooth-app/issues/5866)) ([3655c3b](https://github.com/openfoodfacts/smooth-app/commit/3655c3b3005d108d050468b8217a004faf412a7d))
* Some enhancements for the Bottom Sheet ([#5803](https://github.com/openfoodfacts/smooth-app/issues/5803)) ([b1005ce](https://github.com/openfoodfacts/smooth-app/commit/b1005cebd88eeebec73d38f1c2950e7ad062f367))
* Switch to Material 3 ([#5736](https://github.com/openfoodfacts/smooth-app/issues/5736)) ([388e4d0](https://github.com/openfoodfacts/smooth-app/commit/388e4d0b902b0b23525d5ae6034924ba6120ef96))
* The front picture is now fully visible on the product page ([#5828](https://github.com/openfoodfacts/smooth-app/issues/5828)) ([2168ab1](https://github.com/openfoodfacts/smooth-app/commit/2168ab1051368ccef4d3e65be1458b41c34d9644))
* The modal sheet for the 4 main photos with the date ([#5957](https://github.com/openfoodfacts/smooth-app/issues/5957)) ([18b3f08](https://github.com/openfoodfacts/smooth-app/commit/18b3f08816f865bd2b22fb1b0f920ee27507c439))
* UI Improvements for the photo gallery ([#5852](https://github.com/openfoodfacts/smooth-app/issues/5852)) ([9eba6ae](https://github.com/openfoodfacts/smooth-app/commit/9eba6ae3be3387cfa4f4d34a9b042005144b9428))
* Upgrade the Flutter version to 3.24 ([#5613](https://github.com/openfoodfacts/smooth-app/issues/5613)) ([a656986](https://github.com/openfoodfacts/smooth-app/commit/a6569866d4e5202a3d21782e24c5321d481d28dc))
* upgrade to off-dart 3.18.0 ([#5973](https://github.com/openfoodfacts/smooth-app/issues/5973)) ([3aadddf](https://github.com/openfoodfacts/smooth-app/commit/3aadddf0f9df1ed0a098594a353dc88d347534aa))


### Bug Fixes

* 5556 - try to display the questions when in button mode ([#5795](https://github.com/openfoodfacts/smooth-app/issues/5795)) ([5fb4dc3](https://github.com/openfoodfacts/smooth-app/commit/5fb4dc3a7f7d0a5782634116281338188dcd0b5a))
* 5570 - no nutriscore ecoscore for non-food products ([#5629](https://github.com/openfoodfacts/smooth-app/issues/5629)) ([50a64f8](https://github.com/openfoodfacts/smooth-app/commit/50a64f8a58a80d78e4d24a033bf4276a9010e43e))
* 5576 - first step towards multi product types ([#5593](https://github.com/openfoodfacts/smooth-app/issues/5593)) ([93fc899](https://github.com/openfoodfacts/smooth-app/commit/93fc89930154f73f0e320c7def0f6f703b4c2fb0))
* 5627 - remove focus from price amount after adding product ([#5729](https://github.com/openfoodfacts/smooth-app/issues/5729)) ([ccbe094](https://github.com/openfoodfacts/smooth-app/commit/ccbe094d2374be75fa0343b911dff374e2279b00))
* 5630 - changed button order for prices "new product" ([#5633](https://github.com/openfoodfacts/smooth-app/issues/5633)) ([72056fc](https://github.com/openfoodfacts/smooth-app/commit/72056fc827effeb44d4b044b65230e41a687d8d2))
* 5634 - refresh of price lazy counters when accessing lists ([#5678](https://github.com/openfoodfacts/smooth-app/issues/5678)) ([db080d2](https://github.com/openfoodfacts/smooth-app/commit/db080d2d095f1600dcf7d872660c7aa81c71cfca))
* 5665 - display "add nutrition facts" button only for relevant types ([#5674](https://github.com/openfoodfacts/smooth-app/issues/5674)) ([3185c72](https://github.com/openfoodfacts/smooth-app/commit/3185c72a36c2dc1cc96369941f92f62a16ad6fd7))
* 5681 - startActivityAndCollapse + android 14 ([#5684](https://github.com/openfoodfacts/smooth-app/issues/5684)) ([fc38f6e](https://github.com/openfoodfacts/smooth-app/commit/fc38f6ed644bdb63d2c95d67cec9f521760c21ae))
* 5682 - "Connection timed out" as possible gentle error for svg files ([#5683](https://github.com/openfoodfacts/smooth-app/issues/5683)) ([43c773b](https://github.com/openfoodfacts/smooth-app/commit/43c773b02aceccf8e00302d004c49d7a3d126a12))
* 5691 - fallback when "nulls last" not supported by db ([#5695](https://github.com/openfoodfacts/smooth-app/issues/5695)) ([e9eba42](https://github.com/openfoodfacts/smooth-app/commit/e9eba42552a4adece44e27f063dcdfbda59132c1))
* 5693 - able to run tasks without minimum duration wait ([#5694](https://github.com/openfoodfacts/smooth-app/issues/5694)) ([a8cfcd0](https://github.com/openfoodfacts/smooth-app/commit/a8cfcd02ce8fd71289971513e744897f6f857bbe))
* 5742 - centered tooltip after detail changes ([#5751](https://github.com/openfoodfacts/smooth-app/issues/5751)) ([3260024](https://github.com/openfoodfacts/smooth-app/commit/3260024a561c8e59d5324dd65b995eb574d75be3))
* 5789 - catching database exceptions not supposed to happen ([#5799](https://github.com/openfoodfacts/smooth-app/issues/5799)) ([0ec7dec](https://github.com/openfoodfacts/smooth-app/commit/0ec7decbc5e956101b2b81e1b1272089540c8c2c))
* 5830 - sorted "more photos" by timestamp ([#5843](https://github.com/openfoodfacts/smooth-app/issues/5843)) ([3665f05](https://github.com/openfoodfacts/smooth-app/commit/3665f05ef6741e32e372d36339ac6cf27b9da68d))
* 5864 - more verbose error message for details ([#5892](https://github.com/openfoodfacts/smooth-app/issues/5892)) ([5a38f01](https://github.com/openfoodfacts/smooth-app/commit/5a38f01f51369146b6d90d7ca9724aca9baf9a77))
* 5970 - SQLITE error "typo" ([#5971](https://github.com/openfoodfacts/smooth-app/issues/5971)) ([43c6743](https://github.com/openfoodfacts/smooth-app/commit/43c6743b5ce7f6cd27c2fce1bfcf7abd7f0acbbe))
* Fix external links ([#5754](https://github.com/openfoodfacts/smooth-app/issues/5754)) ([3475631](https://github.com/openfoodfacts/smooth-app/commit/3475631930725ff45e9a0b2a7b54a2bf524b2610))
* Harmonization between modal sheets ([#5875](https://github.com/openfoodfacts/smooth-app/issues/5875)) ([a32fde1](https://github.com/openfoodfacts/smooth-app/commit/a32fde1bd0682bc0757a672213963cf39089aabc))
* Image gallery language not selectable (+ too long AppBar title ([#5968](https://github.com/openfoodfacts/smooth-app/issues/5968)) ([47b6ee3](https://github.com/openfoodfacts/smooth-app/commit/47b6ee38abb0a719b81eb53c976c7c31351f43cd))
* Improvements for devices with text scale multipliers ([#5995](https://github.com/openfoodfacts/smooth-app/issues/5995)) ([8bf8299](https://github.com/openfoodfacts/smooth-app/commit/8bf82997167cb0847c19c8d98f37906f1300e5cf))
* Invisible loading animation ([#5641](https://github.com/openfoodfacts/smooth-app/issues/5641)) ([3c8c299](https://github.com/openfoodfacts/smooth-app/commit/3c8c299d2819a53ff406289f886f2c4ce2d4dd54))
* material 3 / elevatedbutton ([#5745](https://github.com/openfoodfacts/smooth-app/issues/5745)) ([c8eee2e](https://github.com/openfoodfacts/smooth-app/commit/c8eee2ed3c18fcdde0a03ff8df5e0c227b1dd7de))
* Misc visual improvements ([#5829](https://github.com/openfoodfacts/smooth-app/issues/5829)) ([054ac0d](https://github.com/openfoodfacts/smooth-app/commit/054ac0d6c210050d51ad3b8ccdd3d87c9082c3dd))
* Optimized version of the scan cards for small screens ([#5928](https://github.com/openfoodfacts/smooth-app/issues/5928)) ([c8d5392](https://github.com/openfoodfacts/smooth-app/commit/c8d5392b4242529ab9e16d066cc61859b9f20495))
* osm_key duplicate column name ([#5960](https://github.com/openfoodfacts/smooth-app/issues/5960)) ([0430192](https://github.com/openfoodfacts/smooth-app/commit/0430192bc361f61659114042f41f39685e11e886))
* Robotoff banner: bring back the pre-Material 3 visual ([#5774](https://github.com/openfoodfacts/smooth-app/issues/5774)) ([8608fa4](https://github.com/openfoodfacts/smooth-app/commit/8608fa4ad3db76d57e50f59d6b4878fbac1be74f))
* Typo in prices_add_n_prices string ([#5896](https://github.com/openfoodfacts/smooth-app/issues/5896)) ([1c10df2](https://github.com/openfoodfacts/smooth-app/commit/1c10df2cb8c6fad4a21125d74decb4d0cf124d8d))
* UI changes for the homepage ([#5911](https://github.com/openfoodfacts/smooth-app/issues/5911)) ([f877ece](https://github.com/openfoodfacts/smooth-app/commit/f877ecefa43b7b3594269e8547df402ccfbc3835))

## [4.16.0](https://github.com/openfoodfacts/smooth-app/compare/v4.15.0...v4.16.0) (2024-09-25)


### Features

* 5400 - flagging stores as favorite ([#5533](https://github.com/openfoodfacts/smooth-app/issues/5533)) ([e7154a6](https://github.com/openfoodfacts/smooth-app/commit/e7154a66dc69e4fb7ce222f01ad26681950d503d))
* 5526 - new Prices prod/test url flag ([#5528](https://github.com/openfoodfacts/smooth-app/issues/5528)) ([a8bce8a](https://github.com/openfoodfacts/smooth-app/commit/a8bce8ac40238d1bf2610cc929681d4480079eb9))
* Add the outdated indicator to the photo grid ([#5491](https://github.com/openfoodfacts/smooth-app/issues/5491)) ([a797ebd](https://github.com/openfoodfacts/smooth-app/commit/a797ebde6de4d0d2a1496e0a8145618d836346cb))
* Country selector redesign ([#5483](https://github.com/openfoodfacts/smooth-app/issues/5483)) ([1573d32](https://github.com/openfoodfacts/smooth-app/commit/1573d329491cb49ddf9c6f275ee2a32284855b4b))
* Disallow emojis on brand name ([#5461](https://github.com/openfoodfacts/smooth-app/issues/5461)) ([9cbcf75](https://github.com/openfoodfacts/smooth-app/commit/9cbcf75d5ddc27e4237fb7cf44dc008c2c85ed42))
* improved price product selection ([#5564](https://github.com/openfoodfacts/smooth-app/issues/5564)) ([45b8b33](https://github.com/openfoodfacts/smooth-app/commit/45b8b3357aa494f57b303cd375eca5b8c2820cbe))
* Improvements for the search experience ([#5519](https://github.com/openfoodfacts/smooth-app/issues/5519)) ([30ca6b6](https://github.com/openfoodfacts/smooth-app/commit/30ca6b64b2e3a4fd9834d150a43a9ce95858c0ad))
* new parameters for uploadProof ([#5480](https://github.com/openfoodfacts/smooth-app/issues/5480)) ([3a4c0c9](https://github.com/openfoodfacts/smooth-app/commit/3a4c0c94170bc68c1f606a1eda143281737f7ba6))
* Photo gallery for "Others" ([#5501](https://github.com/openfoodfacts/smooth-app/issues/5501)) ([344518d](https://github.com/openfoodfacts/smooth-app/commit/344518d048a9e5f9291055978ae2f9e06e62a079))
* Popup Menu now uses the iOS actions sheet ([#5494](https://github.com/openfoodfacts/smooth-app/issues/5494)) ([a9e216c](https://github.com/openfoodfacts/smooth-app/commit/a9e216c72d467533da9ea815eb69131f5cc909bf))
* Spellchecker on product name 5415 ([#5451](https://github.com/openfoodfacts/smooth-app/issues/5451)) ([1ff9a0a](https://github.com/openfoodfacts/smooth-app/commit/1ff9a0a9b01c39439b258b5b1aa9db3b8123c051))
* User lists: change the way to switch between lists ([#5521](https://github.com/openfoodfacts/smooth-app/issues/5521)) ([7b3cfab](https://github.com/openfoodfacts/smooth-app/commit/7b3cfab9d5dd08f2b108ce6aabc02887046a0b5d))


### Bug Fixes

* 5437 - fine-tuning about price result display ([#5531](https://github.com/openfoodfacts/smooth-app/issues/5531)) ([3e2bc4b](https://github.com/openfoodfacts/smooth-app/commit/3e2bc4b1e11e6823240f70e2014791c0ee6ae7b5))
* 5554 - display of cached counts on user page ([#5573](https://github.com/openfoodfacts/smooth-app/issues/5573)) ([74660f8](https://github.com/openfoodfacts/smooth-app/commit/74660f80d012486b0e07361e7ebf1be72ae519f6))
* 5560 - proof files from PROD/DEV ([#5561](https://github.com/openfoodfacts/smooth-app/issues/5561)) ([c50a10c](https://github.com/openfoodfacts/smooth-app/commit/c50a10ccffe6ebb5e602722119042900db95ee64))
* 5591 - added a call to initialize rive ([#5592](https://github.com/openfoodfacts/smooth-app/issues/5592)) ([2b47024](https://github.com/openfoodfacts/smooth-app/commit/2b47024f8e07d58280b6bddc3e3d9451b4100a11))
* plurals for hebrew and dutch ([#5496](https://github.com/openfoodfacts/smooth-app/issues/5496)) ([737d359](https://github.com/openfoodfacts/smooth-app/commit/737d3591dee4082f031d927424f939a9a17862ab))
* Raster cache should support `ErrorBuilder` ([#5475](https://github.com/openfoodfacts/smooth-app/issues/5475)) ([68e8140](https://github.com/openfoodfacts/smooth-app/commit/68e814064a229ffcf31057ee98fb7c634f90f4b6))

## [4.15.0](https://github.com/openfoodfacts/smooth-app/compare/v4.14.0...v4.15.0) (2024-06-28)


### Features

* 5 new icons: chicken / fish / milk / soda happy / soda unhappy ([#5268](https://github.com/openfoodfacts/smooth-app/issues/5268)) ([74cf6c6](https://github.com/openfoodfacts/smooth-app/commit/74cf6c6a2349c5eaa3a599a4556e10aadf39a505))
* 5079 - new deeplink to the Country Eco-Score ([#5152](https://github.com/openfoodfacts/smooth-app/issues/5152)) ([2ee3cd8](https://github.com/openfoodfacts/smooth-app/commit/2ee3cd840551bc9cc90668b75315cb7cf9b11c67))
* 5095 - matomo anonymous visitor id now starts with a persistent letter ([#5107](https://github.com/openfoodfacts/smooth-app/issues/5107)) ([f1d0992](https://github.com/openfoodfacts/smooth-app/commit/f1d09923cc0c1c24d6248c4bbc2e34f1eb7469fc))
* 5099 - new dev mode item to refresh all the products from the server ([#5100](https://github.com/openfoodfacts/smooth-app/issues/5100)) ([c6077dc](https://github.com/openfoodfacts/smooth-app/commit/c6077dce33609e06cd69993cb949d258766d8da5))
* 5128 - visible dates on raw image grid items ([#5144](https://github.com/openfoodfacts/smooth-app/issues/5144)) ([1922d39](https://github.com/openfoodfacts/smooth-app/commit/1922d39f073c813dde606f9254ca4453279eb56c))
* 5191 - knowledge panel image card now clickable ([#5220](https://github.com/openfoodfacts/smooth-app/issues/5220)) ([db20b51](https://github.com/openfoodfacts/smooth-app/commit/db20b51cb6dc968a87af2d48956a53fbbdc9536e))
* 5195 - location search, as a preliminary step ([#5274](https://github.com/openfoodfacts/smooth-app/issues/5274)) ([5a95ca6](https://github.com/openfoodfacts/smooth-app/commit/5a95ca688a99f2e1bb9ac0c7a4718b50227ab2bb))
* 5195 - new "add one product price" page with background task ([#5292](https://github.com/openfoodfacts/smooth-app/issues/5292)) ([db223b5](https://github.com/openfoodfacts/smooth-app/commit/db223b5db58039d24b6cade67b1ad4a79f8c57bd))
* 5197 - first product price page ([#5271](https://github.com/openfoodfacts/smooth-app/issues/5271)) ([004ec9c](https://github.com/openfoodfacts/smooth-app/commit/004ec9c411027c9890917d563d970db4d6e1eb5b))
* 5198 - added a local "latest prices" page ([#5351](https://github.com/openfoodfacts/smooth-app/issues/5351)) ([39c9c43](https://github.com/openfoodfacts/smooth-app/commit/39c9c434b9ebc5a2aef2a85309eb9b8a5ca30a76))
* 5200 - currency selector ([#5236](https://github.com/openfoodfacts/smooth-app/issues/5236)) ([e3f01ce](https://github.com/openfoodfacts/smooth-app/commit/e3f01ce061b1df91bcdefdc995f4f70c754051a6))
* 5201 - change currency with country when relevant ([#5238](https://github.com/openfoodfacts/smooth-app/issues/5238)) ([5f7966c](https://github.com/openfoodfacts/smooth-app/commit/5f7966c7f880611d5114876ada463f189cd473b0))
* 5203 - "add receipt" and "add price tags", even offline or not found ([#5392](https://github.com/openfoodfacts/smooth-app/issues/5392)) ([b9f83c4](https://github.com/openfoodfacts/smooth-app/commit/b9f83c414073e5a0c42b86f3226d6e2ee3c50bad))
* 5204 - multi-product price addition ([#5375](https://github.com/openfoodfacts/smooth-app/issues/5375)) ([b300955](https://github.com/openfoodfacts/smooth-app/commit/b3009557eca4aba1f184aac1abd56250e36c5067))
* 5204 - preliminary step for multi-product price addition ([#5367](https://github.com/openfoodfacts/smooth-app/issues/5367)) ([7bf53e8](https://github.com/openfoodfacts/smooth-app/commit/7bf53e894dba429dc9e7ba8d0f2dca4176fd6181))
* 5205 - added 4 links to prices app ([#5329](https://github.com/openfoodfacts/smooth-app/issues/5329)) ([27259c0](https://github.com/openfoodfacts/smooth-app/commit/27259c0b3c271e30fd299d114ac5ff389f78263f))
* 5205 - added a "My prices" item linking to the web app ([#5317](https://github.com/openfoodfacts/smooth-app/issues/5317)) ([722c2f4](https://github.com/openfoodfacts/smooth-app/commit/722c2f498d6dbc8190ee9c50def38e9ffc3799c6))
* 5205 - new "my prices" page ([#5347](https://github.com/openfoodfacts/smooth-app/issues/5347)) ([13072eb](https://github.com/openfoodfacts/smooth-app/commit/13072eb0864d79a5e9775ef42de6fe618816edc0))
* 5207 - new "My proofs" and "Proof" pages ([#5389](https://github.com/openfoodfacts/smooth-app/issues/5389)) ([4fbf020](https://github.com/openfoodfacts/smooth-app/commit/4fbf0203acb366f6d797b20a4b22f3a2c3a89523))
* 5301 - added an erasing tool for proofs ([#5341](https://github.com/openfoodfacts/smooth-app/issues/5341)) ([036bda1](https://github.com/openfoodfacts/smooth-app/commit/036bda1fec0371b690b8e4488a5626439bc3c24c))
* 5301 - price proofs can be cropped and will be displayed ([#5305](https://github.com/openfoodfacts/smooth-app/issues/5305)) ([529fe8f](https://github.com/openfoodfacts/smooth-app/commit/529fe8f5e1e18e9b52782e66e6dd8072f2fed11b))
* 5318 - added a "price privacy warning" dialog ([#5343](https://github.com/openfoodfacts/smooth-app/issues/5343)) ([e94d61f](https://github.com/openfoodfacts/smooth-app/commit/e94d61fa11ef9e210147f91034431296180a87b7))
* 5323 - generic way to display product images, with timestamp ([#5333](https://github.com/openfoodfacts/smooth-app/issues/5333)) ([c26528c](https://github.com/openfoodfacts/smooth-app/commit/c26528c9b9a9243800180ade71ac4f5b9b79db6e))
* 5352 - now opening the related product price page from count button ([#5353](https://github.com/openfoodfacts/smooth-app/issues/5353)) ([536eae4](https://github.com/openfoodfacts/smooth-app/commit/536eae48b1d780e9d77d08c101dec271f32300fd))
* A feedback form for the prices page ([#5442](https://github.com/openfoodfacts/smooth-app/issues/5442)) ([b110334](https://github.com/openfoodfacts/smooth-app/commit/b110334c3d577683969270baddae6e6d9ad9046b))
* Add NutriScore V2 into cache + semantics ([#5264](https://github.com/openfoodfacts/smooth-app/issues/5264)) ([d2d8d0a](https://github.com/openfoodfacts/smooth-app/commit/d2d8d0a6df41da1551f9728808b5da8194ef1c08))
* added deeplinking for the sign up page [#4169](https://github.com/openfoodfacts/smooth-app/issues/4169) ([#5332](https://github.com/openfoodfacts/smooth-app/issues/5332)) ([2e44edb](https://github.com/openfoodfacts/smooth-app/commit/2e44edb5669eedfb8331d6b7fd06a8dacc2172be))
* Better error message for search screen ([#5298](https://github.com/openfoodfacts/smooth-app/issues/5298)) ([4b6ed1e](https://github.com/openfoodfacts/smooth-app/commit/4b6ed1e8b66e64d0af7a49f7f3ae13afab35c28a))
* Crop page: increase paddings ([#5279](https://github.com/openfoodfacts/smooth-app/issues/5279)) ([ebb90b1](https://github.com/openfoodfacts/smooth-app/commit/ebb90b171a87657b7ab6ac5f8aefca74211908ea))
* currency symbols ([#5311](https://github.com/openfoodfacts/smooth-app/issues/5311)) ([4db1d6c](https://github.com/openfoodfacts/smooth-app/commit/4db1d6c25cbb4b2f4b2b24c201987d4eb9066536))
* Custom domain + environment support for the TagLine ([#5364](https://github.com/openfoodfacts/smooth-app/issues/5364)) ([08071d2](https://github.com/openfoodfacts/smooth-app/commit/08071d273b048753b1a1c1d9ada51d224c60873c))
* Extract ingredients/packaging: loading / loaded / extracting states ([#5384](https://github.com/openfoodfacts/smooth-app/issues/5384)) ([65ce9c4](https://github.com/openfoodfacts/smooth-app/commit/65ce9c45ce40ab6f2caa7dfadc57be4092174e37))
* Guide for Nutri-Score V2 ([#5273](https://github.com/openfoodfacts/smooth-app/issues/5273)) ([dbd23f5](https://github.com/openfoodfacts/smooth-app/commit/dbd23f50f8b3a00974ffd37bf3ce491b41aad9b1))
* Improve photo gallery accessibility + internationalization ([#5366](https://github.com/openfoodfacts/smooth-app/issues/5366)) ([64d38f1](https://github.com/openfoodfacts/smooth-app/commit/64d38f17dafb715499857fc4611bb3f25cdbb524))
* Inject all colors from palette in an extension ([#5267](https://github.com/openfoodfacts/smooth-app/issues/5267)) ([f9797bc](https://github.com/openfoodfacts/smooth-app/commit/f9797bc8325f9300954cf0cbfb9f7d6aed8c4cac))
* Knowledge Panel details page accessibility improvements ([#5290](https://github.com/openfoodfacts/smooth-app/issues/5290)) ([44e4774](https://github.com/openfoodfacts/smooth-app/commit/44e47749367d74b7b9cf19a795a848f6e9471b88))
* OCR: Better explain why the photo is still loading ([#5426](https://github.com/openfoodfacts/smooth-app/issues/5426)) ([ad9c06e](https://github.com/openfoodfacts/smooth-app/commit/ad9c06eaf8d69989afde97181ef5ac1c885161f5))
* prices - barcode reader for additional products ([#5381](https://github.com/openfoodfacts/smooth-app/issues/5381)) ([35a4ab0](https://github.com/openfoodfacts/smooth-app/commit/35a4ab03c027406af6946ed024f7d53c3e86d322))
* prices - top contributors now within the app ([#5383](https://github.com/openfoodfacts/smooth-app/issues/5383)) ([7809854](https://github.com/openfoodfacts/smooth-app/commit/780985462a773ca63fd7db8ed101541347fd3441))
* Snap scrolling for guides ([#5283](https://github.com/openfoodfacts/smooth-app/issues/5283)) ([8338e90](https://github.com/openfoodfacts/smooth-app/commit/8338e90aac218441e168c376db3fd105b50e8324))
* Spellchecker for OCR screens ([#5409](https://github.com/openfoodfacts/smooth-app/issues/5409)) ([f6ec9df](https://github.com/openfoodfacts/smooth-app/commit/f6ec9dfee59f2a622ee109eea90f1b504dfddf3d))
* Tagline V3 ([#5350](https://github.com/openfoodfacts/smooth-app/issues/5350)) ([41abf73](https://github.com/openfoodfacts/smooth-app/commit/41abf730fe09139ee68ce765eff00a72f47d9999))


### Bug Fixes

* `ThemeProvider` properly resync the theme ([#5363](https://github.com/openfoodfacts/smooth-app/issues/5363)) ([b5b308c](https://github.com/openfoodfacts/smooth-app/commit/b5b308c99d8d73ac7218efd82c839a00348454b5))
* 2 bugfixes for the tagline (empty content + image in error) ([#5421](https://github.com/openfoodfacts/smooth-app/issues/5421)) ([4deb0b4](https://github.com/openfoodfacts/smooth-app/commit/4deb0b42a47db7dee4cb8025a20ad3e6c29fed03))
* 4957 - SVG icons are now correctly refreshed when their URL change ([#5133](https://github.com/openfoodfacts/smooth-app/issues/5133)) ([6ac205c](https://github.com/openfoodfacts/smooth-app/commit/6ac205cc4b8adb8c49a1cbb5a4c31a20edfbe983))
* 5102 - fixed the path of the database to backup ([#5103](https://github.com/openfoodfacts/smooth-app/issues/5103)) ([cd563f5](https://github.com/openfoodfacts/smooth-app/commit/cd563f5d12627f86d253d6d6737a6d9b83342147))
* 5104 - fixed the position of the "Failed lookup" string ([#5105](https://github.com/openfoodfacts/smooth-app/issues/5105)) ([98de444](https://github.com/openfoodfacts/smooth-app/commit/98de4446344d825aa9aae5ee397c65b4ec16da44))
* 5121 - more relevant choice of nutrients to display (edit page) ([#5150](https://github.com/openfoodfacts/smooth-app/issues/5150)) ([3217dfe](https://github.com/openfoodfacts/smooth-app/commit/3217dfe63e6cd51cc98b599c327694a936ab81ed))
* 5145 - bold style for unknown ingredients in KP ([#5149](https://github.com/openfoodfacts/smooth-app/issues/5149)) ([0e3eee2](https://github.com/openfoodfacts/smooth-app/commit/0e3eee2c3ed2aa6482a3287005f5fa58a7223576))
* 5217 - no check on cookie as it's always null ([#5222](https://github.com/openfoodfacts/smooth-app/issues/5222)) ([d744fab](https://github.com/openfoodfacts/smooth-app/commit/d744fab3344fed5e86caf9be47c01429d18356d9))
* 5221 - downgrade to previous connectivity_plus package version ([#5223](https://github.com/openfoodfacts/smooth-app/issues/5223)) ([2594b38](https://github.com/openfoodfacts/smooth-app/commit/2594b38fec4b2fa470b6cd0e80acaaa7cfe4729d))
* 5247 - now "unselect"ing for the correct language ([#5266](https://github.com/openfoodfacts/smooth-app/issues/5266)) ([8758b0e](https://github.com/openfoodfacts/smooth-app/commit/8758b0e818922d7adc1579deac37fb0b41cd86c0))
* 5288 - added svg files to cache ([#5299](https://github.com/openfoodfacts/smooth-app/issues/5299)) ([dcd70ea](https://github.com/openfoodfacts/smooth-app/commit/dcd70eacc417f48daa3870fae6dceb5e78408a11))
* 5330 - updated link to the skill pool ([#5334](https://github.com/openfoodfacts/smooth-app/issues/5334)) ([1ce24e8](https://github.com/openfoodfacts/smooth-app/commit/1ce24e8f2d31dbf96b77c2a0530dfcaf09e8a20d))
* 5345 ([#5346](https://github.com/openfoodfacts/smooth-app/issues/5346)) ([2dd4575](https://github.com/openfoodfacts/smooth-app/commit/2dd4575b96baa33fb659bc4fd56478906445740f))
* 5371 - less ambiguous currency symbol ([#5376](https://github.com/openfoodfacts/smooth-app/issues/5376)) ([18505dd](https://github.com/openfoodfacts/smooth-app/commit/18505ddc0e09ec7bf6f048dd7b0f1eb7a33a04db))
* adjusting onTap call ([#5113](https://github.com/openfoodfacts/smooth-app/issues/5113)) ([f57c0c0](https://github.com/openfoodfacts/smooth-app/commit/f57c0c00c72f341595d036a7f94bc9c1d8951520))
* Fix issues with themes ([#5410](https://github.com/openfoodfacts/smooth-app/issues/5410)) ([6026fbc](https://github.com/openfoodfacts/smooth-app/commit/6026fbc91bdad67d84cdffd8c8cbefa1b15914aa))
* Fix performances on the photos gallery ([#5447](https://github.com/openfoodfacts/smooth-app/issues/5447)) ([1c4b959](https://github.com/openfoodfacts/smooth-app/commit/1c4b95954eda5150fbdb846afa94be8f65ca1d1e))
* Guide: Rewrite newline character from translations ([#5365](https://github.com/openfoodfacts/smooth-app/issues/5365)) ([f5973da](https://github.com/openfoodfacts/smooth-app/commit/f5973da76964a31a498e1e546f8566948b3b44fa))
* Prices feedback form missing SafeArea-like ([#5448](https://github.com/openfoodfacts/smooth-app/issues/5448)) ([08a8df1](https://github.com/openfoodfacts/smooth-app/commit/08a8df14f464a6abbe5ec92b99bd84ab6d310687))
* RankingFloatingActionButton partially off-screen for some translations ([#5117](https://github.com/openfoodfacts/smooth-app/issues/5117)) ([9075fdc](https://github.com/openfoodfacts/smooth-app/commit/9075fdc3430fbb37351f8e42992feaca36e62927))
* Support for photos in a different language than the default one (green buttons) ([#5278](https://github.com/openfoodfacts/smooth-app/issues/5278)) ([ffe90e7](https://github.com/openfoodfacts/smooth-app/commit/ffe90e76528d1dcb3731ddd87ec4d6871c18a7d1))
* Update dependabot.yml ([49998ec](https://github.com/openfoodfacts/smooth-app/commit/49998eca6a20663604eff5d6592c4681f2468ad4))
* Update tagline_provider.dart ([e4cb2f2](https://github.com/openfoodfacts/smooth-app/commit/e4cb2f26a10cf7a8b269c03bfadb82ccaef40b4e))

## [4.14.0](https://github.com/openfoodfacts/smooth-app/compare/v4.13.0...v4.14.0) (2024-03-02)


### Features

* 4068 - autocomplete for brands ([#4871](https://github.com/openfoodfacts/smooth-app/issues/4871)) ([2554848](https://github.com/openfoodfacts/smooth-app/commit/255484897eaa88df18d600e6f34cd76a4136241e))
* 4510 - new "enroll in the beta" contribute item ([#4938](https://github.com/openfoodfacts/smooth-app/issues/4938)) ([642892e](https://github.com/openfoodfacts/smooth-app/commit/642892e1b3ad5038e08d517891ee5d9b968963df))
* 4674 - immediate access to "other" pictures if possible ([#4928](https://github.com/openfoodfacts/smooth-app/issues/4928)) ([89cea10](https://github.com/openfoodfacts/smooth-app/commit/89cea10a42427d855fd3f02cf158e434f94fb682))
* 4836 - clickable link to "open new issue" when relevant ([#4875](https://github.com/openfoodfacts/smooth-app/issues/4875)) ([542c4c2](https://github.com/openfoodfacts/smooth-app/commit/542c4c21c60907436654ce336c3f1ca8bdb344b5))
* 4941 - refresh products when switching app language ([#5016](https://github.com/openfoodfacts/smooth-app/issues/5016)) ([f98bce1](https://github.com/openfoodfacts/smooth-app/commit/f98bce19776cd641f5514fa593121a5cf267e64a))
* 4947 - added "download language" to product table ([#4951](https://github.com/openfoodfacts/smooth-app/issues/4951)) ([e0b3111](https://github.com/openfoodfacts/smooth-app/commit/e0b3111596b12e5479b029fa34e0c0b8f7b31f67))
* 4947 - added local "last access" timestamp for products ([#4969](https://github.com/openfoodfacts/smooth-app/issues/4969)) ([1807968](https://github.com/openfoodfacts/smooth-app/commit/1807968706e3f69c71716854a84eda3611815e74))
* 4973 - "shortcut to prices app" button controlled by dev mode ([#4976](https://github.com/openfoodfacts/smooth-app/issues/4976)) ([5f72b28](https://github.com/openfoodfacts/smooth-app/commit/5f72b2832be86f73bb1503a6af76436b2afc8ebd))
* 4996 - reordering product languages ([#5025](https://github.com/openfoodfacts/smooth-app/issues/5025)) ([4d9c7fc](https://github.com/openfoodfacts/smooth-app/commit/4d9c7fc48c4d4c1f1a5b3f2b62d48d3f044e2200))
* 5005 - "obsolete product" matomo event ([#5042](https://github.com/openfoodfacts/smooth-app/issues/5042)) ([432e9bb](https://github.com/openfoodfacts/smooth-app/commit/432e9bbf0dd3536984d7b41161df1ea8b98332b6))
* 5014 - track all READ server queries when consented ([#5057](https://github.com/openfoodfacts/smooth-app/issues/5057)) ([7a81c0c](https://github.com/openfoodfacts/smooth-app/commit/7a81c0c69f266454b54b785d6c97d2a1a3c9a205))
* 5020 - unselect+edit buttons on OCR page ([#5027](https://github.com/openfoodfacts/smooth-app/issues/5027)) ([154efe3](https://github.com/openfoodfacts/smooth-app/commit/154efe339b12d560e83a95219df7859720c437c2))
* 5077 - "open prices" button available for all users ([#5078](https://github.com/openfoodfacts/smooth-app/issues/5078)) ([5b84b70](https://github.com/openfoodfacts/smooth-app/commit/5b84b7053605cbc52742aa9961ad64e021fb1e42))
* Add a feature to paste from the clipboard in the search page ([#5021](https://github.com/openfoodfacts/smooth-app/issues/5021)) ([65bf8b4](https://github.com/openfoodfacts/smooth-app/commit/65bf8b4c1ab36a29cc25ca7c3557b321a5943265))
* Added neutral action to Smooth Alert dialog and updated app review dialog in login page ([#5086](https://github.com/openfoodfacts/smooth-app/issues/5086)) ([d704b58](https://github.com/openfoodfacts/smooth-app/commit/d704b587fe22ec1e10e0585f9a54b27ca50ba2cd))
* Invoke the main Navigator when GoRouter is empty ([#5085](https://github.com/openfoodfacts/smooth-app/issues/5085)) ([e3aea8c](https://github.com/openfoodfacts/smooth-app/commit/e3aea8c42c5513950fb7d2902284d4e3b3e2a865))
* Support for '-' in nutritional values ([#4909](https://github.com/openfoodfacts/smooth-app/issues/4909)) ([2e22987](https://github.com/openfoodfacts/smooth-app/commit/2e22987aa631ff626f97c40548411adc1f2f2fd4))
* Use the Slivers mechanism with the Gallery view ([#4913](https://github.com/openfoodfacts/smooth-app/issues/4913)) ([f81ba98](https://github.com/openfoodfacts/smooth-app/commit/f81ba98ec195111837f9e6a4dab78a3d1cf9b4c5))


### Bug Fixes

* 4228 - max lines 2 and tooltip for edit image buttons ([#4939](https://github.com/openfoodfacts/smooth-app/issues/4939)) ([46271ca](https://github.com/openfoodfacts/smooth-app/commit/46271ca3c7fe7ffd404d10c3d362925bc31b4dfc))
* 4627 - no more nutrients wiped out ([#4902](https://github.com/openfoodfacts/smooth-app/issues/4902)) ([e5757e7](https://github.com/openfoodfacts/smooth-app/commit/e5757e75abc0f5e7755703235caf2f8895018b51))
* 4663 - use the latest password for background tasks + refactoring ([#4869](https://github.com/openfoodfacts/smooth-app/issues/4869)) ([28262ca](https://github.com/openfoodfacts/smooth-app/commit/28262ca1ce76b9f3cad9db163d82e85d6663799a))
* 4697 - no more redundant "complete category" button ([#4937](https://github.com/openfoodfacts/smooth-app/issues/4937)) ([bcf9356](https://github.com/openfoodfacts/smooth-app/commit/bcf9356723554f38c1f536ae6158e455cd0e5f12))
* 4820 - ChangeNotifierProvider already disposes ([#4933](https://github.com/openfoodfacts/smooth-app/issues/4933)) ([56eba91](https://github.com/openfoodfacts/smooth-app/commit/56eba91a4be4500c8a18637a597443a5b2d23e53))
* 4900 - backup_scheme.xml type fix ([#4901](https://github.com/openfoodfacts/smooth-app/issues/4901)) ([3020a4d](https://github.com/openfoodfacts/smooth-app/commit/3020a4de163bacada7e3b64477a7ea6b69d0b0d2))
* 4923 - added a padding for banner ([#4927](https://github.com/openfoodfacts/smooth-app/issues/4927)) ([b6f97cd](https://github.com/openfoodfacts/smooth-app/commit/b6f97cd320106a8bef87d5d05ef9f51bf4b91fd7))
* 4924 - OCR page minor UI improvements ([#5017](https://github.com/openfoodfacts/smooth-app/issues/5017)) ([7e711d1](https://github.com/openfoodfacts/smooth-app/commit/7e711d1850a03cc6b8702a863f5ad29b48739da4))
* 4925 - consistency for "edit product" app bars ([#4931](https://github.com/openfoodfacts/smooth-app/issues/4931)) ([c76715d](https://github.com/openfoodfacts/smooth-app/commit/c76715dad40f8caecec045f876c1b431af2f6a30))
* 4940 - also try the URL in the /dist/ subfolder for SVG ([#4942](https://github.com/openfoodfacts/smooth-app/issues/4942)) ([de9e6f2](https://github.com/openfoodfacts/smooth-app/commit/de9e6f2620d383e44da291386ed0249826cafb2a))
* 4943 - new nutrients, including polyols ([#5012](https://github.com/openfoodfacts/smooth-app/issues/5012)) ([974022d](https://github.com/openfoodfacts/smooth-app/commit/974022d5528a0cc29456b7d496965e528fdf87f5))
* 5028 - no more "forever loop" when logging in ([#5039](https://github.com/openfoodfacts/smooth-app/issues/5039)) ([3ae6624](https://github.com/openfoodfacts/smooth-app/commit/3ae66241d2d83eee4f2fdb4085ba36b0d59c97de))
* Add hunger game analytics event and track it ([#5004](https://github.com/openfoodfacts/smooth-app/issues/5004)) ([0ea1967](https://github.com/openfoodfacts/smooth-app/commit/0ea1967d1d8121cfd98a66081c70156033a96083))
* change contact email ([#5063](https://github.com/openfoodfacts/smooth-app/issues/5063)) ([5541add](https://github.com/openfoodfacts/smooth-app/commit/5541addd18f018e011ab4afaceb2ed16941f95eb))
* changing the language of countries when changing the Food App language. ([#4920](https://github.com/openfoodfacts/smooth-app/issues/4920)) ([ecaba8e](https://github.com/openfoodfacts/smooth-app/commit/ecaba8ea0587ba92db5a6c8596bb1e6135e031bc))
* Don't rely on `removeDiacritics` to highlight text ([#4636](https://github.com/openfoodfacts/smooth-app/issues/4636)) ([e904b05](https://github.com/openfoodfacts/smooth-app/commit/e904b056301b259b35461bd0c14e3d02e2bd23c6))
* If a "panel summary widget" is incomplete, the app shouldn't crash ([#4987](https://github.com/openfoodfacts/smooth-app/issues/4987)) ([735ae8c](https://github.com/openfoodfacts/smooth-app/commit/735ae8cf473c99ad89c3204908ae8f4d60c2dd04))
* ios-release-to-org-openfoodfacts-scanner.yml ([365d910](https://github.com/openfoodfacts/smooth-app/commit/365d910dead9745ea5e8ccc12fa3b876d0949f2d))
* labeler v5 compat ([#4906](https://github.com/openfoodfacts/smooth-app/issues/4906)) ([02a9942](https://github.com/openfoodfacts/smooth-app/commit/02a99424fa1c39147b4670f970746a458c7fa8ed))
* Light on the light issue in light mode on dark mode device  ([#5093](https://github.com/openfoodfacts/smooth-app/issues/5093)) ([be2453e](https://github.com/openfoodfacts/smooth-app/commit/be2453e5726ed1f7b360cd23d9f410a3a0d43e92))
* properly refresh food preferences language ([#4956](https://github.com/openfoodfacts/smooth-app/issues/4956)) ([64481bb](https://github.com/openfoodfacts/smooth-app/commit/64481bbd58e5c6ba3012309ff809c53ebcac3da3))
* renderbox may be null when sharing ([#4975](https://github.com/openfoodfacts/smooth-app/issues/4975)) ([03b747c](https://github.com/openfoodfacts/smooth-app/commit/03b747cf3425a6b500299ff871cf885e82bf51b8))
* small rewording in Hunger Games ([#5054](https://github.com/openfoodfacts/smooth-app/issues/5054)) ([d85df9e](https://github.com/openfoodfacts/smooth-app/commit/d85df9e132085cdffb08cd77d52ed69ec8bb2a11))
* Update labeler.yml ([#4988](https://github.com/openfoodfacts/smooth-app/issues/4988)) ([45b372e](https://github.com/openfoodfacts/smooth-app/commit/45b372e0299ec259dcd9ecc1c820b927a3ab5991))

## [4.13.0](https://github.com/openfoodfacts/smooth-app/compare/v4.12.0...v4.13.0) (2023-12-11)


### 🚀 Features

* 3297 - added an "add pics" button to the "edit origins" widget ([#4863](https://github.com/openfoodfacts/smooth-app/issues/4863)) ([2b8d592](https://github.com/openfoodfacts/smooth-app/commit/2b8d592a75dc776db83042bfdcce1b087642059b))
* 4628 - new "reorder KP" feature from dev mode ([#4778](https://github.com/openfoodfacts/smooth-app/issues/4778)) ([60971d1](https://github.com/openfoodfacts/smooth-app/commit/60971d1344f7b41eaf793de2c46c1efeb0ec9de3))
* 4674 - added the "other photos" section ([#4866](https://github.com/openfoodfacts/smooth-app/issues/4866)) ([f0c26da](https://github.com/openfoodfacts/smooth-app/commit/f0c26da28474380c2901ce3af3fd73b09f1e14cc))
* Support light and dark modes for the eye animation ([#4885](https://github.com/openfoodfacts/smooth-app/issues/4885)) ([05a1328](https://github.com/openfoodfacts/smooth-app/commit/05a1328b1d997f81560b5e8ab351cfe0d5bedf28))
* Use the search eye animation from the POC ([#4833](https://github.com/openfoodfacts/smooth-app/issues/4833)) ([09d32c1](https://github.com/openfoodfacts/smooth-app/commit/09d32c12a6d9d41ef2ae58d9921225878cace3fe))


### 🐛 Bug Fixes

* 4853 - new "dist" subfolder for server attribute images ([#4854](https://github.com/openfoodfacts/smooth-app/issues/4854)) ([34f0001](https://github.com/openfoodfacts/smooth-app/commit/34f00017739a8dc5a9265848792ed60c02de5020))
* 4870 - more verbose error message for detail background tasks ([#4877](https://github.com/openfoodfacts/smooth-app/issues/4877)) ([408ef49](https://github.com/openfoodfacts/smooth-app/commit/408ef4935e1e228a4db9c0d492ee7994b07912f8))
* app_ar.arb typo ([#4857](https://github.com/openfoodfacts/smooth-app/issues/4857)) ([6f237f8](https://github.com/openfoodfacts/smooth-app/commit/6f237f88e33d44a08b6c107401b210b56ead7ac2))
* productName best localized choice ([#4746](https://github.com/openfoodfacts/smooth-app/issues/4746)) ([b60caf2](https://github.com/openfoodfacts/smooth-app/commit/b60caf2853d1a0569364cdb1cdb5b3c5aa070c5f))
* Remove unnecessary ending comma on `Share` or `View on the web` ([#4887](https://github.com/openfoodfacts/smooth-app/issues/4887)) ([5ffdca3](https://github.com/openfoodfacts/smooth-app/commit/5ffdca3d86cd6fd77d7b91e125c7fd69dbd0f7db))


### 🤖 Automation

* more icons for labeler ([#4832](https://github.com/openfoodfacts/smooth-app/issues/4832)) ([ac3037d](https://github.com/openfoodfacts/smooth-app/commit/ac3037d7ffa439970bd001f954cb282cc327d41f))
* Update labeler.yml ([109e721](https://github.com/openfoodfacts/smooth-app/commit/109e72192b1c3c812b34b713b8d6be7ff2355ecb))


### 🛠 Miscellaneous

* Bump macOS version to 10.15 ([#4825](https://github.com/openfoodfacts/smooth-app/issues/4825)) ([5eb9db7](https://github.com/openfoodfacts/smooth-app/commit/5eb9db7ee95efea1a40057e25f585ff64494d986))
* **deps:** bump actions/setup-java from 3.13.0 to 4.0.0 ([#4864](https://github.com/openfoodfacts/smooth-app/issues/4864)) ([49d5a65](https://github.com/openfoodfacts/smooth-app/commit/49d5a65881e49a6363c2549b8f87691a65486e77))
* **deps:** bump fastlane-plugin-flutter_version ([#4867](https://github.com/openfoodfacts/smooth-app/issues/4867)) ([434a617](https://github.com/openfoodfacts/smooth-app/commit/434a6176d461f7c32faf90584dfa8a702c0aa910))
* **deps:** bump fastlane-plugin-flutter_version ([#4868](https://github.com/openfoodfacts/smooth-app/issues/4868)) ([4dcb8f7](https://github.com/openfoodfacts/smooth-app/commit/4dcb8f7a6d106a8cf71d4d82e15337c300906402))
* New translations to review and merge ([#4800](https://github.com/openfoodfacts/smooth-app/issues/4800)) ([1a03403](https://github.com/openfoodfacts/smooth-app/commit/1a03403c1c46db032a5f8376d256c97e2434c846))
* New translations to review and merge ([#4855](https://github.com/openfoodfacts/smooth-app/issues/4855)) ([63a06b9](https://github.com/openfoodfacts/smooth-app/commit/63a06b974f608a955f66d6a94114e5c77993bb22))
* package upgrades ([#4865](https://github.com/openfoodfacts/smooth-app/issues/4865)) ([8b62ef8](https://github.com/openfoodfacts/smooth-app/commit/8b62ef84494fc1cfa312f7c754fd4b4396cee877))
* Upgrade GoRouter to the latest version (7.x -&gt; 12.x) ([#4851](https://github.com/openfoodfacts/smooth-app/issues/4851)) ([9822fd6](https://github.com/openfoodfacts/smooth-app/commit/9822fd6c4c470788a67ae4e63f8eb89841a7186e))
* upgraded app_settings to 5.1.1 ([#4816](https://github.com/openfoodfacts/smooth-app/issues/4816)) ([40f4c0e](https://github.com/openfoodfacts/smooth-app/commit/40f4c0ed367c25787e0f4fab9c5848a966f31c54))

## [4.12.0](https://github.com/openfoodfacts/smooth-app/compare/v4.11.0...v4.12.0) (2023-11-19)


### 🚀 Features

* 4628 - refactoring as preparatory work ([#4641](https://github.com/openfoodfacts/smooth-app/issues/4641)) ([e463ca3](https://github.com/openfoodfacts/smooth-app/commit/e463ca37a877a0e1779ee1df9c4413a73742f753))
* 4674 - new UI for main image page; fallback image only for product icon ([#4738](https://github.com/openfoodfacts/smooth-app/issues/4738)) ([efb0483](https://github.com/openfoodfacts/smooth-app/commit/efb0483f60eef10100fc02e60058d1b9bf7ac372))
* 4789 - new "add ingredients" button for nutriscore ([#4808](https://github.com/openfoodfacts/smooth-app/issues/4808)) ([a91a360](https://github.com/openfoodfacts/smooth-app/commit/a91a3600f9f58117ee6c042f78f2a73227ba38a0))
* Add btn to finish adding new product ([#4706](https://github.com/openfoodfacts/smooth-app/issues/4706)) ([9f713f5](https://github.com/openfoodfacts/smooth-app/commit/9f713f5c20f469f07adfa9e34bebeabd724153c3))
* Create a screen listing all attributes for a product ([#4714](https://github.com/openfoodfacts/smooth-app/issues/4714)) ([21469af](https://github.com/openfoodfacts/smooth-app/commit/21469afdab18936db76126834870748a109743af))
* New Crowdin translations to review and merge ([#4733](https://github.com/openfoodfacts/smooth-app/issues/4733)) ([073e9c5](https://github.com/openfoodfacts/smooth-app/commit/073e9c55ec0a30424b4d677262d8905aac67c47f))
* Step-by-step fast-track ([#4698](https://github.com/openfoodfacts/smooth-app/issues/4698)) ([bbf84d1](https://github.com/openfoodfacts/smooth-app/commit/bbf84d17d999ca7c503aeb4cc939ba1f84d109c5))


### 🐛 Bug Fixes

* 1815 - around context.mounted ([#4768](https://github.com/openfoodfacts/smooth-app/issues/4768)) ([346c6e3](https://github.com/openfoodfacts/smooth-app/commit/346c6e30c4931afe54eb0fcc6335fd9e270624d8))
* 4335 - "check" icon for "done" details - instead of "edit" ([#4739](https://github.com/openfoodfacts/smooth-app/issues/4739)) ([8b01257](https://github.com/openfoodfacts/smooth-app/commit/8b01257be8af35e188638ce002befd72b116f298))
* 4630 - no more sentry cluttering when downloading svg without internet ([#4642](https://github.com/openfoodfacts/smooth-app/issues/4642)) ([8f00dff](https://github.com/openfoodfacts/smooth-app/commit/8f00dff3d94563c9e53f3b337594bc21228f338f))
* 4637 - verbose exception with user data ([#4741](https://github.com/openfoodfacts/smooth-app/issues/4741)) ([8261f92](https://github.com/openfoodfacts/smooth-app/commit/8261f92e5b6bece30479cfaee1b75871e7467ef8))
* 4725 - refresh of the ios folder for background tasks ([#4772](https://github.com/openfoodfacts/smooth-app/issues/4772)) ([ba9c347](https://github.com/openfoodfacts/smooth-app/commit/ba9c3478ef76122405dee3b799dfb0e2adafa334))
* 4766 - when logging in, show adequate error messages ([#4783](https://github.com/openfoodfacts/smooth-app/issues/4783)) ([a6faac0](https://github.com/openfoodfacts/smooth-app/commit/a6faac096c73dd64fadd4bf02011bdffb696aeee))
* 4807 - putting back a useless hive table, just in case ([#4821](https://github.com/openfoodfacts/smooth-app/issues/4821)) ([0a5b18d](https://github.com/openfoodfacts/smooth-app/commit/0a5b18ddcf223295374f9b888195c2e642534c7e))
* 4812 - check mounted before setState ([#4814](https://github.com/openfoodfacts/smooth-app/issues/4814)) ([122aceb](https://github.com/openfoodfacts/smooth-app/commit/122aceb64231a08da4f3abe24eb81b21b448ee5c))
* add l10n type ([f064912](https://github.com/openfoodfacts/smooth-app/commit/f0649122d54cf8b8daad172be8467b666ddd9c3a))
* labeler ([7ffdf18](https://github.com/openfoodfacts/smooth-app/commit/7ffdf18ee16a38a49d841cce2a0767c3627f1f82))
* release-please.yml ([296c070](https://github.com/openfoodfacts/smooth-app/commit/296c070fe5bd1eec13655ffdcc4d29bf70fd2e01))
* typo in app_en.arb ([ecdfda9](https://github.com/openfoodfacts/smooth-app/commit/ecdfda9c51935b8dc6d7120baacfe03b78094b38))


### 🛠 Miscellaneous

* capitalize method for String ([#4734](https://github.com/openfoodfacts/smooth-app/issues/4734)) ([37ef119](https://github.com/openfoodfacts/smooth-app/commit/37ef1199141cab6df17bb656e3d14af116563f3a))
* **deps:** bump assorted_layout_widgets in /packages/smooth_app ([#4742](https://github.com/openfoodfacts/smooth-app/issues/4742)) ([1d9b365](https://github.com/openfoodfacts/smooth-app/commit/1d9b36583491d8da64089ab48d8c498e7199f76c))
* **deps:** bump audioplayers in /packages/smooth_app ([#4685](https://github.com/openfoodfacts/smooth-app/issues/4685)) ([5fe5e90](https://github.com/openfoodfacts/smooth-app/commit/5fe5e908ef7026182169dcd10b8bab09f1f38a5b))
* **deps:** bump barcode_widget in /packages/smooth_app ([#4744](https://github.com/openfoodfacts/smooth-app/issues/4744)) ([f9c2d1d](https://github.com/openfoodfacts/smooth-app/commit/f9c2d1d220123ba18e711cc03ce9e7d99413f754))
* **deps:** bump connectivity_plus in /packages/smooth_app ([#4776](https://github.com/openfoodfacts/smooth-app/issues/4776)) ([1bd71a6](https://github.com/openfoodfacts/smooth-app/commit/1bd71a64fe8d7760565a9b63751f6f5e7d0a7f60))
* **deps:** bump crowdin/github-action from 1.14.0 to 1.14.1 ([#4763](https://github.com/openfoodfacts/smooth-app/issues/4763)) ([ca252b3](https://github.com/openfoodfacts/smooth-app/commit/ca252b3332926753704416ccf064f46b05776e01))
* **deps:** bump crowdin/github-action from 1.14.1 to 1.15.1 ([#4788](https://github.com/openfoodfacts/smooth-app/issues/4788)) ([3ad22bf](https://github.com/openfoodfacts/smooth-app/commit/3ad22bff846f524191dc1003984f2078f4d385ba))
* **deps:** bump crowdin/github-action from 1.15.1 to 1.15.2 ([#4809](https://github.com/openfoodfacts/smooth-app/issues/4809)) ([c85f0bd](https://github.com/openfoodfacts/smooth-app/commit/c85f0bd6ceed8a2e5b1987459ac77a6f9ca85bb2))
* **deps:** bump cupertino_icons in /packages/smooth_app ([#4774](https://github.com/openfoodfacts/smooth-app/issues/4774)) ([b91ba63](https://github.com/openfoodfacts/smooth-app/commit/b91ba63932579371cb7afd498571a44dec228c55))
* **deps:** bump device_info_plus in /packages/smooth_app ([#4736](https://github.com/openfoodfacts/smooth-app/issues/4736)) ([84a761c](https://github.com/openfoodfacts/smooth-app/commit/84a761c123c41718cd10e69be71aff5519476d7c))
* **deps:** bump fastlane in /packages/smooth_app/android ([#4798](https://github.com/openfoodfacts/smooth-app/issues/4798)) ([6c2dafe](https://github.com/openfoodfacts/smooth-app/commit/6c2dafee2c40048f40985f99d9cf95c760a42583))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#4797](https://github.com/openfoodfacts/smooth-app/issues/4797)) ([cd81469](https://github.com/openfoodfacts/smooth-app/commit/cd81469a5a451f6d717fdcbc7822baa97d876dc4))
* **deps:** bump fastlane-plugin-flutter_version ([#4760](https://github.com/openfoodfacts/smooth-app/issues/4760)) ([540dd69](https://github.com/openfoodfacts/smooth-app/commit/540dd69b96323b4157049941f6e51e34ed95d79e))
* **deps:** bump fastlane-plugin-flutter_version ([#4761](https://github.com/openfoodfacts/smooth-app/issues/4761)) ([c1d3233](https://github.com/openfoodfacts/smooth-app/commit/c1d32330cfb43154f4380c643f4898d1b8d2909b))
* **deps:** bump flutter_email_sender in /packages/smooth_app ([#4750](https://github.com/openfoodfacts/smooth-app/issues/4750)) ([cecf0c6](https://github.com/openfoodfacts/smooth-app/commit/cecf0c6e135639f11e534697bb78a2383c78af27))
* **deps:** bump flutter_native_splash in /packages/smooth_app ([#4715](https://github.com/openfoodfacts/smooth-app/issues/4715)) ([d51bb4e](https://github.com/openfoodfacts/smooth-app/commit/d51bb4eb2ff7d7724f4ccc929b28eeee9dcff16b))
* **deps:** bump flutter_svg from 2.0.8 to 2.0.9 in /packages/scanner/shared ([#4759](https://github.com/openfoodfacts/smooth-app/issues/4759)) ([c9fe4d3](https://github.com/openfoodfacts/smooth-app/commit/c9fe4d392749a5024db10f62744da540476f38c5))
* **deps:** bump openfoodfacts in /packages/smooth_app ([#4784](https://github.com/openfoodfacts/smooth-app/issues/4784)) ([1024559](https://github.com/openfoodfacts/smooth-app/commit/1024559aaa339de6b0cb75c0c08724d2d24cee0b))
* **deps:** bump path_provider_platform_interface, collection and intl ([#4605](https://github.com/openfoodfacts/smooth-app/issues/4605)) ([ac7b74b](https://github.com/openfoodfacts/smooth-app/commit/ac7b74b83bc0841cd4ed93d26a6072e585346dbc))
* **deps:** bump provider from 6.0.5 to 6.1.0 in /packages/scanner/shared ([#4773](https://github.com/openfoodfacts/smooth-app/issues/4773)) ([ae64157](https://github.com/openfoodfacts/smooth-app/commit/ae641570dde453e485598bb3e550f29e19933701))
* **deps:** bump provider from 6.1.0 to 6.1.1 in /packages/scanner/shared ([#4777](https://github.com/openfoodfacts/smooth-app/issues/4777)) ([9ee3c93](https://github.com/openfoodfacts/smooth-app/commit/9ee3c93e060268fc51b2a927f930ff5d4fd7966f))
* Formatting issue + dependencies upgraded ([#4802](https://github.com/openfoodfacts/smooth-app/issues/4802)) ([fc5daa6](https://github.com/openfoodfacts/smooth-app/commit/fc5daa6bfd603e4ae904e7af1f4a0858c1f3e0e7))
* Goodbye little Data Importer 👋 ([#4781](https://github.com/openfoodfacts/smooth-app/issues/4781)) ([9d03d4b](https://github.com/openfoodfacts/smooth-app/commit/9d03d4b7f879393cb27473e9c9a314c49b2860f6))
* Import icons from the POC ([#4747](https://github.com/openfoodfacts/smooth-app/issues/4747)) ([dceeee7](https://github.com/openfoodfacts/smooth-app/commit/dceeee7cb2f53b1968dd1242f2feb9c5fb9c7a23))
* New Crowdin translations to review and merge ([#4740](https://github.com/openfoodfacts/smooth-app/issues/4740)) ([06ec998](https://github.com/openfoodfacts/smooth-app/commit/06ec9984ca78a5c2cc8ec908ead7d2d06b7ecfe8))
* old TODOs ([#4758](https://github.com/openfoodfacts/smooth-app/issues/4758)) ([4ab2150](https://github.com/openfoodfacts/smooth-app/commit/4ab2150a60ef97dd603359c9b189c38877178d04))
* package upgrades ([#4817](https://github.com/openfoodfacts/smooth-app/issues/4817)) ([6e0034b](https://github.com/openfoodfacts/smooth-app/commit/6e0034b7474a59177a5b48073d83a09d19774fe9))
* Remove the link to "Next mobile app" ([#4792](https://github.com/openfoodfacts/smooth-app/issues/4792)) ([6ebb822](https://github.com/openfoodfacts/smooth-app/commit/6ebb822056eeae12bbbee58ac051de807157a29e))
* upgrade flutter_svg to 2.0.8 ([#4735](https://github.com/openfoodfacts/smooth-app/issues/4735)) ([17774c8](https://github.com/openfoodfacts/smooth-app/commit/17774c8aaf0dce22fb244663e4965da26d2ad959))
* upgrade to flutter_map 4.0.0 ([#4752](https://github.com/openfoodfacts/smooth-app/issues/4752)) ([b3f73c0](https://github.com/openfoodfacts/smooth-app/commit/b3f73c061b741fd36457c6e8cccf2c79a04811ab))
* upgraded flutter_map to 6.0.1 ([#4757](https://github.com/openfoodfacts/smooth-app/issues/4757)) ([0ddd5c6](https://github.com/openfoodfacts/smooth-app/commit/0ddd5c653803f716da5103ab7a57f77a2109b708))

## [4.11.0](https://github.com/openfoodfacts/smooth-app/compare/v4.10.0...v4.11.0) (2023-10-26)


### 🚀 Features

* 3919 - select languages for new product images ([#4255](https://github.com/openfoodfacts/smooth-app/issues/4255)) ([75683db](https://github.com/openfoodfacts/smooth-app/commit/75683db4af67cf9e54a8b2c29a3011d02b3b46ad))
* 4223 - comparison page for 3 random products on dev mode ([#4444](https://github.com/openfoodfacts/smooth-app/issues/4444)) ([d4bdca2](https://github.com/openfoodfacts/smooth-app/commit/d4bdca2a911d5dcab2d81f840044502424ea0e9e))
* 4423 - specific "Not connected to internet" displayed error ([#4455](https://github.com/openfoodfacts/smooth-app/issues/4455)) ([f79bae6](https://github.com/openfoodfacts/smooth-app/commit/f79bae611fece28e0b2da25f6340b4063fa5fda6))
* 4513 - new "preferences search" page from dev mode ([#4640](https://github.com/openfoodfacts/smooth-app/issues/4640)) ([1096948](https://github.com/openfoodfacts/smooth-app/commit/1096948f0d474c515e690f07116264d20dfa3aac))
* 4513 - user preferences pages simple refactoring ([#4620](https://github.com/openfoodfacts/smooth-app/issues/4620)) ([05d0490](https://github.com/openfoodfacts/smooth-app/commit/05d0490080ab6a00aa404c8ad14b0bff62675bb0))
* 4533 - new twitter logo and label ([#4539](https://github.com/openfoodfacts/smooth-app/issues/4539)) ([c532180](https://github.com/openfoodfacts/smooth-app/commit/c5321805dc5d368efc9746f3ce0b9344cc3f92b6))
* 4551 - minor cosmetic changes on settings display ([#4589](https://github.com/openfoodfacts/smooth-app/issues/4589)) ([8193cf1](https://github.com/openfoodfacts/smooth-app/commit/8193cf1364a7d489fd5091fbead590bd81159323))
* 4554 - new links in FAQ ([#4572](https://github.com/openfoodfacts/smooth-app/issues/4572)) ([369f145](https://github.com/openfoodfacts/smooth-app/commit/369f14599c5613c110d1c92897abf0891828002f))
* Improvements for a11n on preferences ([#4550](https://github.com/openfoodfacts/smooth-app/issues/4550)) ([e265e75](https://github.com/openfoodfacts/smooth-app/commit/e265e75dbd0d8bfbf9fe440a24f3b916898929e5))
* New Crowdin updates ([#4512](https://github.com/openfoodfacts/smooth-app/issues/4512)) ([1d10cbc](https://github.com/openfoodfacts/smooth-app/commit/1d10cbc00036596e727f19de039dc7799747d9b3))
* New Crowdin updates ([#4557](https://github.com/openfoodfacts/smooth-app/issues/4557)) ([3894656](https://github.com/openfoodfacts/smooth-app/commit/38946567c5a8fdbc81dd8d01d65a759f2a0ad04e))
* New translations for ar, bg, cs, id, lt, ro and th ([#4600](https://github.com/openfoodfacts/smooth-app/issues/4600)) ([e97b0b7](https://github.com/openfoodfacts/smooth-app/commit/e97b0b7632d12ee1d238bf3f852c29cf8d767b70))
* Support non-english languages for Signup errors ([#4474](https://github.com/openfoodfacts/smooth-app/issues/4474)) ([023d8e5](https://github.com/openfoodfacts/smooth-app/commit/023d8e58d28bc1d8c43439df5db90705baac0d6f))
* translation updates ([#4548](https://github.com/openfoodfacts/smooth-app/issues/4548)) ([ff10b44](https://github.com/openfoodfacts/smooth-app/commit/ff10b44c70ee029d6229c3008bd4495c0a839484))
* Use Open Sans as the default font ([#4676](https://github.com/openfoodfacts/smooth-app/issues/4676)) ([9a1ba90](https://github.com/openfoodfacts/smooth-app/commit/9a1ba90edf9904ea24abc8b996b79267d7a84720))


### 🐛 Bug Fixes

* .gitignore ([65a7b0b](https://github.com/openfoodfacts/smooth-app/commit/65a7b0b294b1d60cc065c84dbe35dcacba9dc4ff))
* "Stores" field to not show loading spinner ([#4669](https://github.com/openfoodfacts/smooth-app/issues/4669)) ([#4678](https://github.com/openfoodfacts/smooth-app/issues/4678)) ([6fb5e18](https://github.com/openfoodfacts/smooth-app/commit/6fb5e1824b17b928ddd9eba6e8ce50bc57343ee3))
* 4466 - icons for list page popup items ([#4515](https://github.com/openfoodfacts/smooth-app/issues/4515)) ([214be11](https://github.com/openfoodfacts/smooth-app/commit/214be117bb581e3c7610c449e68a456300ec9a03))
* 4549 - correct "forgot password" checks ([#4558](https://github.com/openfoodfacts/smooth-app/issues/4558)) ([524dd04](https://github.com/openfoodfacts/smooth-app/commit/524dd0462091736de452a20003f3619a67da2499))
* 4549 - correct detection of errors for resetPassword ([#4573](https://github.com/openfoodfacts/smooth-app/issues/4573)) ([5c2dc8e](https://github.com/openfoodfacts/smooth-app/commit/5c2dc8e27557ddf0680e067fceaaf5a179af09fb))
* 4564 - product immediately visible even if not on the server yet ([#4584](https://github.com/openfoodfacts/smooth-app/issues/4584)) ([e84826b](https://github.com/openfoodfacts/smooth-app/commit/e84826b24fbde60aa2e788ab4b57c3774da79109))
* 4571 - android targetSdkVersion 33 ([#4574](https://github.com/openfoodfacts/smooth-app/issues/4574)) ([c6d8aec](https://github.com/openfoodfacts/smooth-app/commit/c6d8aecfba1ebffd4773c1f93dd7e853d347cc2e))
* 4575 - country is now always populated ([#4591](https://github.com/openfoodfacts/smooth-app/issues/4591)) ([d804222](https://github.com/openfoodfacts/smooth-app/commit/d8042224f3a128d3b28d864d6243f2280f90fba0))
* 4595 - no fast track if nutriscore is not applicable ([#4599](https://github.com/openfoodfacts/smooth-app/issues/4599)) ([5bac720](https://github.com/openfoodfacts/smooth-app/commit/5bac72068a50bd8e96fd0e072043ff25392031ae))
* 4601 - more robust management of product pending changes ([#4602](https://github.com/openfoodfacts/smooth-app/issues/4602)) ([0a64d60](https://github.com/openfoodfacts/smooth-app/commit/0a64d60ef553641b972b69d3f074d2ab058abb1b))
* 4606 - translucent top status bar on on-boarding page 1 ([#4615](https://github.com/openfoodfacts/smooth-app/issues/4615)) ([c71e0b9](https://github.com/openfoodfacts/smooth-app/commit/c71e0b9eb1654f06e75e417c00d15bfd4f88f814))
* 4655 - crashed with null brand ([#4659](https://github.com/openfoodfacts/smooth-app/issues/4659)) ([2b23dac](https://github.com/openfoodfacts/smooth-app/commit/2b23dac703fa98d098b55ddb20b0e536384a94eb))
* Add the brand name in the AppBar and sub screens ([#4578](https://github.com/openfoodfacts/smooth-app/issues/4578)) ([dadef33](https://github.com/openfoodfacts/smooth-app/commit/dadef3366a02a42f0490897e553c31c34f918d86))
* Added a close button to the tooltip in Onboarding ([#4619](https://github.com/openfoodfacts/smooth-app/issues/4619)) ([b530a37](https://github.com/openfoodfacts/smooth-app/commit/b530a370152eeafdde73e15d55ee8c8917f517a4))
* codecov to 3 (4 does not exist) ([c68f3dc](https://github.com/openfoodfacts/smooth-app/commit/c68f3dc2b6fb548cd54024491f7bf52a6437e966))
* codecov to 3 (4 does not exist) ([97f9140](https://github.com/openfoodfacts/smooth-app/commit/97f914029c67535103e0057ce11b0fe14fa47dbd))
* emojification ([#4560](https://github.com/openfoodfacts/smooth-app/issues/4560)) ([58aa82c](https://github.com/openfoodfacts/smooth-app/commit/58aa82cc354ebc3c7c5b44766a62131204146010))
* Exceptions when product brands are null ([#4699](https://github.com/openfoodfacts/smooth-app/issues/4699)) ([25068e5](https://github.com/openfoodfacts/smooth-app/commit/25068e598e2d8741aa174f844d80f28c35ebf033))
* fix crowdin ([571bdb8](https://github.com/openfoodfacts/smooth-app/commit/571bdb8ad703cf0e29b3ccbaac828242cecabd03))
* for ios ([9dd2e2a](https://github.com/openfoodfacts/smooth-app/commit/9dd2e2a0cb744205d6f640b7924bb40ddc190b35))
* Let's try to fix a crash with a null variable in the `CameraScannerPageState` ([#4713](https://github.com/openfoodfacts/smooth-app/issues/4713)) ([f87e257](https://github.com/openfoodfacts/smooth-app/commit/f87e257c84dc5fadec227cfa4ce3686221b15a73))
* Made the notification bar of the scanner transluent ([#4611](https://github.com/openfoodfacts/smooth-app/issues/4611)) ([78bc096](https://github.com/openfoodfacts/smooth-app/commit/78bc0962e7b2853ec3b0e8aa2dcf231a9453b628))
* more wording fixes ([#4590](https://github.com/openfoodfacts/smooth-app/issues/4590)) ([36cd216](https://github.com/openfoodfacts/smooth-app/commit/36cd2165662f8d4b9fa732cf60c7c814e5a3bbef))
* Product card template ([#4680](https://github.com/openfoodfacts/smooth-app/issues/4680)) ([8ac2fa9](https://github.com/openfoodfacts/smooth-app/commit/8ac2fa95abb0ffb495a5f5ba479e051923efcc4f)), closes [#4668](https://github.com/openfoodfacts/smooth-app/issues/4668)
* Product name/brands exception ([#4705](https://github.com/openfoodfacts/smooth-app/issues/4705)) ([34f3364](https://github.com/openfoodfacts/smooth-app/commit/34f33640f70e0b263e457db886c3922bd8af4404))
* Tagline link opening ([#4683](https://github.com/openfoodfacts/smooth-app/issues/4683)) ([830720d](https://github.com/openfoodfacts/smooth-app/commit/830720d8732122c7a5b10d363fc2c5cb48ab25b8))
* Truncated button text [#4240](https://github.com/openfoodfacts/smooth-app/issues/4240) ([#4677](https://github.com/openfoodfacts/smooth-app/issues/4677)) ([6820165](https://github.com/openfoodfacts/smooth-app/commit/68201655eb74cc5a2065afc90b1a66ec66f2a644))
* Use the email variant for the virtual keyboard on the login page ([#4712](https://github.com/openfoodfacts/smooth-app/issues/4712)) ([2d90250](https://github.com/openfoodfacts/smooth-app/commit/2d9025023baffdfac41931fc9789c58c2cd5d61f))
* When there is no browser, the app shouldn't crash ([#4729](https://github.com/openfoodfacts/smooth-app/issues/4729)) ([e32f566](https://github.com/openfoodfacts/smooth-app/commit/e32f5667801e5efcbc907b3d9f37209ad537b7ac))
* wording-fixes ([#4583](https://github.com/openfoodfacts/smooth-app/issues/4583)) ([e945b38](https://github.com/openfoodfacts/smooth-app/commit/e945b38b9e7702eb54e0902bb5dc5061806a69b7))


### 📖 Documentation

* first-jab at the release process ([#4567](https://github.com/openfoodfacts/smooth-app/issues/4567)) ([d584f8d](https://github.com/openfoodfacts/smooth-app/commit/d584f8d49506ee9b97dbc72b89d2cb1a46dace52))


### 🤖 Automation

* add a little rocket for release ([#4582](https://github.com/openfoodfacts/smooth-app/issues/4582)) ([30de224](https://github.com/openfoodfacts/smooth-app/commit/30de224f17e2decea27b7a86304cd8302e6dd48a))
* Update .gitignore for 3 letter locales ([#4654](https://github.com/openfoodfacts/smooth-app/issues/4654)) ([45b5ca6](https://github.com/openfoodfacts/smooth-app/commit/45b5ca6837f59a46f3dc86426d3857f3821497c6))


### 🛠 Miscellaneous

* **deps:** bump actions/checkout from 3 to 4 ([#4622](https://github.com/openfoodfacts/smooth-app/issues/4622)) ([42c4af2](https://github.com/openfoodfacts/smooth-app/commit/42c4af2181a0a9c7df21686e58c93f6b558a2fad))
* **deps:** bump actions/setup-java from 3.12.0 to 3.13.0 ([#4651](https://github.com/openfoodfacts/smooth-app/issues/4651)) ([f605d88](https://github.com/openfoodfacts/smooth-app/commit/f605d887d6acca85197ef16f6aa037e0a2a00885))
* **deps:** bump archive from 3.3.7 to 3.3.8 in /packages/smooth_app ([#4730](https://github.com/openfoodfacts/smooth-app/issues/4730)) ([06da6ea](https://github.com/openfoodfacts/smooth-app/commit/06da6ea671836bca8629067f30eac8e606ede883))
* **deps:** bump codecov/codecov-action from 3 to 4 ([#4634](https://github.com/openfoodfacts/smooth-app/issues/4634)) ([f2556b4](https://github.com/openfoodfacts/smooth-app/commit/f2556b4d4cfe74e4b382d2887c709b6985d79810))
* **deps:** bump collection, intl and image_picker ([#4569](https://github.com/openfoodfacts/smooth-app/issues/4569)) ([243a974](https://github.com/openfoodfacts/smooth-app/commit/243a9748f90b623394e755554b548bce5811d064))
* **deps:** bump crop_image in /packages/smooth_app ([#4684](https://github.com/openfoodfacts/smooth-app/issues/4684)) ([bde4950](https://github.com/openfoodfacts/smooth-app/commit/bde4950ae716962a0bf5e9b8b4caf05f01657f59))
* **deps:** bump crowdin/github-action from 1.12.0 to 1.13.1 ([#4644](https://github.com/openfoodfacts/smooth-app/issues/4644)) ([9cf1952](https://github.com/openfoodfacts/smooth-app/commit/9cf1952f9290c3ec906f1c99c1453861ba21c600))
* **deps:** bump crowdin/github-action from 1.13.1 to 1.14.0 ([#4731](https://github.com/openfoodfacts/smooth-app/issues/4731)) ([c5d0a1a](https://github.com/openfoodfacts/smooth-app/commit/c5d0a1aaac202cacb10b2fd05319117d769119a4))
* **deps:** bump fastlane in /packages/smooth_app/android ([#4649](https://github.com/openfoodfacts/smooth-app/issues/4649)) ([83f85b3](https://github.com/openfoodfacts/smooth-app/commit/83f85b3effd68916c731bc4941e9a38377a7ff0d))
* **deps:** bump fastlane in /packages/smooth_app/android ([#4652](https://github.com/openfoodfacts/smooth-app/issues/4652)) ([add942b](https://github.com/openfoodfacts/smooth-app/commit/add942ba16b572c98d79407912257c779527f5be))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#4648](https://github.com/openfoodfacts/smooth-app/issues/4648)) ([c557f2f](https://github.com/openfoodfacts/smooth-app/commit/c557f2f3c6993fc633706c5ce1bda983c4c93b53))
* **deps:** bump fastlane-plugin-flutter_version ([#4621](https://github.com/openfoodfacts/smooth-app/issues/4621)) ([e421da3](https://github.com/openfoodfacts/smooth-app/commit/e421da38fc49992caa7992423563dc481bcefdf0))
* **deps:** bump fastlane-plugin-flutter_version ([#4623](https://github.com/openfoodfacts/smooth-app/issues/4623)) ([6945685](https://github.com/openfoodfacts/smooth-app/commit/694568575d1c8a09697e1f69f21b4403baa32fda))
* **deps:** bump fastlane-plugin-flutter_version ([#4709](https://github.com/openfoodfacts/smooth-app/issues/4709)) ([250ee62](https://github.com/openfoodfacts/smooth-app/commit/250ee62040b57456b34f268c4bd0e6df778624c2))
* **deps:** bump fastlane-plugin-flutter_version ([#4710](https://github.com/openfoodfacts/smooth-app/issues/4710)) ([9deb1fd](https://github.com/openfoodfacts/smooth-app/commit/9deb1fdf9f5d3dafdfc0ddce43b6c2895b152018))
* **deps:** bump flutter_lints in /packages/scanner/shared ([#4610](https://github.com/openfoodfacts/smooth-app/issues/4610)) ([b861a16](https://github.com/openfoodfacts/smooth-app/commit/b861a1641ffe047f802d59860d8834c878b1ae01))
* **deps:** bump flutter_lints in /packages/scanner/zxing ([#4613](https://github.com/openfoodfacts/smooth-app/issues/4613)) ([b5461f6](https://github.com/openfoodfacts/smooth-app/commit/b5461f63a36e3f9b7aae3a325363d56d5138d0fd))
* **deps:** bump toshimaru/auto-author-assign from 1.6.2 to 2.0.0 ([#4660](https://github.com/openfoodfacts/smooth-app/issues/4660)) ([53a75a3](https://github.com/openfoodfacts/smooth-app/commit/53a75a334318445637e0af2b2c7005fbd525d92c))
* **deps:** bump toshimaru/auto-author-assign from 2.0.0 to 2.0.1 ([#4661](https://github.com/openfoodfacts/smooth-app/issues/4661)) ([da78240](https://github.com/openfoodfacts/smooth-app/commit/da782406f4e52b7394a28a8a58ff441158bc31f5))
* Migration to Flutter 3.13 ([#4579](https://github.com/openfoodfacts/smooth-app/issues/4579)) ([c31e458](https://github.com/openfoodfacts/smooth-app/commit/c31e4582a46bb96f20d43ec8fa2dcc5e8e7dd3f2))
* Upgrade Sentry + add screenshots ([#4566](https://github.com/openfoodfacts/smooth-app/issues/4566)) ([d1a7e9e](https://github.com/openfoodfacts/smooth-app/commit/d1a7e9e3d9f954a15bb8eee7d69927e48e4883ea))
* upgrade to off-dart 3.0.0 ([#4686](https://github.com/openfoodfacts/smooth-app/issues/4686)) ([2b49c87](https://github.com/openfoodfacts/smooth-app/commit/2b49c87dafd27d4229ee0838230763a2575aa110))

## [4.9.1](https://github.com/openfoodfacts/smooth-app/compare/v4.9.0...v4.9.1) (2023-08-14)


### 🚀 Features

* New Crowdin updates ([#4502](https://github.com/openfoodfacts/smooth-app/issues/4502)) ([06c503c](https://github.com/openfoodfacts/smooth-app/commit/06c503c385a390448aa17b8d53005517133d1bee))


### 🛠 Miscellaneous

* **deps:** bump diacritic from 0.1.3 to 0.1.4 in /packages/smooth_app ([#4478](https://github.com/openfoodfacts/smooth-app/issues/4478)) ([568f23e](https://github.com/openfoodfacts/smooth-app/commit/568f23e36bd04a94b9d644781a58d2340e0bf3dc))
* **deps:** bump latlong2 from 0.8.1 to 0.8.2 in /packages/smooth_app ([#4477](https://github.com/openfoodfacts/smooth-app/issues/4477)) ([ccab7d5](https://github.com/openfoodfacts/smooth-app/commit/ccab7d567832804979fe733fef0a71a7245cabe0))
* **deps:** bump permission_handler in /packages/smooth_app ([#4476](https://github.com/openfoodfacts/smooth-app/issues/4476)) ([439aeb4](https://github.com/openfoodfacts/smooth-app/commit/439aeb4b3f104a5cc25df53bfb07df33fda2db81))
* release 4.9.1 ([#4521](https://github.com/openfoodfacts/smooth-app/issues/4521)) ([b719fcc](https://github.com/openfoodfacts/smooth-app/commit/b719fcc78cc524eb3811660b08f78135015334be))

## [4.9.0](https://github.com/openfoodfacts/smooth-app/compare/v4.8.0...v4.9.0) (2023-08-09)


### 🚀 Features

* "Contributors" &gt;> "Mobile app contributors" + a11n ([#4434](https://github.com/openfoodfacts/smooth-app/issues/4434)) ([cb4a729](https://github.com/openfoodfacts/smooth-app/commit/cb4a729dac7ab58b092113499e02d522a6788077))
* 3941 - refactoring about up-to-date product data for StatefulWidgets ([#4262](https://github.com/openfoodfacts/smooth-app/issues/4262)) ([4f35708](https://github.com/openfoodfacts/smooth-app/commit/4f35708f748f16664d140ef23db6df1521825753))
* 4041 - now displaying user lists in "List" nav tab ([#4298](https://github.com/openfoodfacts/smooth-app/issues/4298)) ([aa73434](https://github.com/openfoodfacts/smooth-app/commit/aa734347de7b22e22302048347325ba80ff2a53b))
* 4041 - removed redundant and misplaced "user lists" ([#4303](https://github.com/openfoodfacts/smooth-app/issues/4303)) ([1cd22a6](https://github.com/openfoodfacts/smooth-app/commit/1cd22a61afdf9ba0dbd24382bd51d1851f51216a))
* 4041 - renamed "history" bottom item as "lists", w/ access to other lists ([#4277](https://github.com/openfoodfacts/smooth-app/issues/4277)) ([cac58a2](https://github.com/openfoodfacts/smooth-app/commit/cac58a2084f8e8e066468367fba316b7a6989561))
* A haptic feedback for the close button ([#4319](https://github.com/openfoodfacts/smooth-app/issues/4319)) ([b060d44](https://github.com/openfoodfacts/smooth-app/commit/b060d4484c229934dc10daa431b771d5a6dd631d))
* A nice animation for the onboarding ([#4311](https://github.com/openfoodfacts/smooth-app/issues/4311)) ([8e80d42](https://github.com/openfoodfacts/smooth-app/commit/8e80d4239bc45e4f055ca6a3e272b3cadb34093d))
* Add an action to upload APKs to Waldo ([#4272](https://github.com/openfoodfacts/smooth-app/issues/4272)) ([66ba6cd](https://github.com/openfoodfacts/smooth-app/commit/66ba6cdf8927959f7e98bbe9d1911b15e5d1ee75))
* Add an always visible placeholder + error builder for Images ([#4339](https://github.com/openfoodfacts/smooth-app/issues/4339)) ([4c0d0a4](https://github.com/openfoodfacts/smooth-app/commit/4c0d0a4ef6c6adbea255fa4e7dfbc0572fb6bc94))
* Add some config files for iOS translations ([#4479](https://github.com/openfoodfacts/smooth-app/issues/4479)) ([6c705c2](https://github.com/openfoodfacts/smooth-app/commit/6c705c206384c8b0f0fd27cfa6d308847ab1cc5d))
* Add some consistency between dialogs in the profile ([#4458](https://github.com/openfoodfacts/smooth-app/issues/4458)) ([7815266](https://github.com/openfoodfacts/smooth-app/commit/7815266a2fdc0342f568933f2bef7c2a46f1ef00))
* Allow to show a floating message (replacement for `SnackBar`) ([#4382](https://github.com/openfoodfacts/smooth-app/issues/4382)) ([b03cf26](https://github.com/openfoodfacts/smooth-app/commit/b03cf26833f7155a076a75d34c05f2786fab2aa8))
* App review in the "scan card" ([#4450](https://github.com/openfoodfacts/smooth-app/issues/4450)) ([78884a6](https://github.com/openfoodfacts/smooth-app/commit/78884a6ad25df41ca41682011d76ee28fed8bd72))
* Better suggestions in product edition (UI/UX) + debounce feature ([#4351](https://github.com/openfoodfacts/smooth-app/issues/4351)) ([5fdbc12](https://github.com/openfoodfacts/smooth-app/commit/5fdbc12f14efc21799a97c1e3f5ba6bd9770c6b1))
* Better support error when saving the picture locally ([#4305](https://github.com/openfoodfacts/smooth-app/issues/4305)) ([5a72a46](https://github.com/openfoodfacts/smooth-app/commit/5a72a46fbfbabc76c1aa084f5f6b05693ad617d4))
* Better support errors on the forgot password page ([#4493](https://github.com/openfoodfacts/smooth-app/issues/4493)) ([c9fb89a](https://github.com/openfoodfacts/smooth-app/commit/c9fb89a808a3737fcaa103e0fb1239eda0e0413e))
* Better support RTL languages ([#4310](https://github.com/openfoodfacts/smooth-app/issues/4310)) ([b03f60b](https://github.com/openfoodfacts/smooth-app/commit/b03f60b085728117033bcfd2f28b9120e3988540))
* Bring the "Hot reload" feature back ([#4279](https://github.com/openfoodfacts/smooth-app/issues/4279)) ([fa68745](https://github.com/openfoodfacts/smooth-app/commit/fa68745906a29e9d90c1f83b4bc0768df1cf9bc3))
* Camera Visor: force icons to always be white ([#4340](https://github.com/openfoodfacts/smooth-app/issues/4340)) ([46b6faa](https://github.com/openfoodfacts/smooth-app/commit/46b6faa508d96a47558060c50d12cfb1b5eb4837))
* Ensure Country / Language / Nutrient picker look the same ([#4389](https://github.com/openfoodfacts/smooth-app/issues/4389)) ([fe31fd9](https://github.com/openfoodfacts/smooth-app/commit/fe31fd9cdfc6dcf7eb2a9db86174ab4a70a64b1d))
* Ensure the `SmoothSimpleButton` has a border on AMOLED theme ([#4440](https://github.com/openfoodfacts/smooth-app/issues/4440)) ([390aa65](https://github.com/openfoodfacts/smooth-app/commit/390aa65826df1bc4e32fb9225bfc71d9c2a225e4))
* Ensure the deeplink '/open-food-facts-mobile-app' will open our homepage ([#4297](https://github.com/openfoodfacts/smooth-app/issues/4297)) ([296a0d2](https://github.com/openfoodfacts/smooth-app/commit/296a0d2a4789a858aec676e22fb2c5bd17c3498b))
* Hunger games: a better loading view + we finally support errors… ([#4448](https://github.com/openfoodfacts/smooth-app/issues/4448)) ([01ae1fa](https://github.com/openfoodfacts/smooth-app/commit/01ae1fac25faf7ce7f48a8fa30327189005da2c3))
* Improve a11n by forcing a label on Nutri-Score / Eco-score / NOVA buttons ([#4356](https://github.com/openfoodfacts/smooth-app/issues/4356)) ([fe7189c](https://github.com/openfoodfacts/smooth-app/commit/fe7189c9db95264041085c6589e35d067381d1f8))
* Improve the Nutrition Facts screen ([#4278](https://github.com/openfoodfacts/smooth-app/issues/4278)) ([829e2a1](https://github.com/openfoodfacts/smooth-app/commit/829e2a1e3c877ebcf1babb7cea739d37687c5839))
* Improved country picker ([#4300](https://github.com/openfoodfacts/smooth-app/issues/4300)) ([6290fa3](https://github.com/openfoodfacts/smooth-app/commit/6290fa3d529d1d8d53fae7793767cc02a39b5771))
* Input Source picker in a bottom sheet ([#4281](https://github.com/openfoodfacts/smooth-app/issues/4281)) ([a5fb0e1](https://github.com/openfoodfacts/smooth-app/commit/a5fb0e1a4fd6c22cf0eadd2c467f30a1ebaaf84c))
* Nutrition facts array in a bottom sheet ([#4362](https://github.com/openfoodfacts/smooth-app/issues/4362)) ([c2c904d](https://github.com/openfoodfacts/smooth-app/commit/c2c904df584e31b07f49b86f94088c21ed6fbdc6))
* On iOS, the camera was never stopped after being resumed in some edge cases ([#4292](https://github.com/openfoodfacts/smooth-app/issues/4292)) ([00f42ae](https://github.com/openfoodfacts/smooth-app/commit/00f42aee647aa501610df9eb28747313b8f7a27f))
* Onboarding improvements (country picker + Authorize buttons) ([#4291](https://github.com/openfoodfacts/smooth-app/issues/4291)) ([452b30e](https://github.com/openfoodfacts/smooth-app/commit/452b30e8eddf31fecc446e55d66d851135645dd5))
* Product loading card ([#4318](https://github.com/openfoodfacts/smooth-app/issues/4318)) ([41e9191](https://github.com/openfoodfacts/smooth-app/commit/41e919129a57022da0b356c773755948adaf7e42))
* Re-enable analytics on FDroid builds ([#4289](https://github.com/openfoodfacts/smooth-app/issues/4289)) ([7dd3983](https://github.com/openfoodfacts/smooth-app/commit/7dd3983f357c99ebbed45774dffb100e44bb2d63))
* Robotoff question as a banner or a button ([#4280](https://github.com/openfoodfacts/smooth-app/issues/4280)) ([a699773](https://github.com/openfoodfacts/smooth-app/commit/a6997733affcf155d04ad8e2cab8149179c8e948))
* Search page: ([#4338](https://github.com/openfoodfacts/smooth-app/issues/4338)) ([0876d77](https://github.com/openfoodfacts/smooth-app/commit/0876d7764f304f9effd2337a77e6d5fc0c1354d4))
* Settings now use Modal Sheets 🤩 ([#4307](https://github.com/openfoodfacts/smooth-app/issues/4307)) ([ef15cab](https://github.com/openfoodfacts/smooth-app/commit/ef15cab269bdae8cb46410cec412ad83ed9b23b2))
* Sign up request with the country and the language of the user ([#4329](https://github.com/openfoodfacts/smooth-app/issues/4329)) ([8051788](https://github.com/openfoodfacts/smooth-app/commit/8051788d3e6221623468fd89dfedf2d22a34c91a))
* Some updates to make the app work again on macOS ([#4309](https://github.com/openfoodfacts/smooth-app/issues/4309)) ([75dd24e](https://github.com/openfoodfacts/smooth-app/commit/75dd24e6e9e7182028f681591c98693e97561b27))
* Tiny UI tweaks for the product edition ([#4456](https://github.com/openfoodfacts/smooth-app/issues/4456)) ([a4998cd](https://github.com/openfoodfacts/smooth-app/commit/a4998cd88780e96177c614cb363995f7d823e90a))
* Tweak the location of the floating messages (ex-Snackbar) ([#4401](https://github.com/openfoodfacts/smooth-app/issues/4401)) ([e3b4768](https://github.com/openfoodfacts/smooth-app/commit/e3b4768d75fd38caa6bb4dd10a884aef798a157a))
* User lists picker in a modal sheet ([#4364](https://github.com/openfoodfacts/smooth-app/issues/4364)) ([d00f9a0](https://github.com/openfoodfacts/smooth-app/commit/d00f9a07e41f1a447a0569050c08c0d668bfd53a))


### 🐛 Bug Fixes

* 4206 - search page misalignment in search-history_view.dart ([#4210](https://github.com/openfoodfacts/smooth-app/issues/4210)) ([#4266](https://github.com/openfoodfacts/smooth-app/issues/4266)) ([505c0d1](https://github.com/openfoodfacts/smooth-app/commit/505c0d1020d149e21e0656217260950271772b5c))
* 4241 - remove shimmering box if connection fails ([#4346](https://github.com/openfoodfacts/smooth-app/issues/4346)) ([c0d0834](https://github.com/openfoodfacts/smooth-app/commit/c0d0834a44beb470106522b33fe039f4516b94c9))
* 4301 - "other lists" button always visible ([#4302](https://github.com/openfoodfacts/smooth-app/issues/4302)) ([bd38e61](https://github.com/openfoodfacts/smooth-app/commit/bd38e617de01d06e1f14fae34ff2b6d2e058a338))
* 4301 - new "up-to-date" provider for product list ([#4321](https://github.com/openfoodfacts/smooth-app/issues/4321)) ([d9e49df](https://github.com/openfoodfacts/smooth-app/commit/d9e49dfc14c5d40c69b5e70d35aad802d5e4e504))
* 4304 - save images as async instead of isolate (fallback) ([#4323](https://github.com/openfoodfacts/smooth-app/issues/4323)) ([d05bbd7](https://github.com/openfoodfacts/smooth-app/commit/d05bbd74d9d0b528776e266e9233e5984114281f))
* 4348 - simplified app navigator code ([#4355](https://github.com/openfoodfacts/smooth-app/issues/4355)) ([a08a2f9](https://github.com/openfoodfacts/smooth-app/commit/a08a2f92168dfe098d3dad60f496aa2f823dc9fd))
* 4424 - longer label for "empty the list" + refactoring ([#4447](https://github.com/openfoodfacts/smooth-app/issues/4447)) ([fe79c7b](https://github.com/openfoodfacts/smooth-app/commit/fe79c7bc1329bcb0c3c1e6f592aab00dd0ab5875))
* Added text 'compare to category' for the comparison page ([#4221](https://github.com/openfoodfacts/smooth-app/issues/4221)) ([899cea6](https://github.com/openfoodfacts/smooth-app/commit/899cea68cbf5ffb4708ad5209423775d387f2e50))
* Additives Page: Button text on additives page is not centered. ([#4216](https://github.com/openfoodfacts/smooth-app/issues/4216)) ([75ee103](https://github.com/openfoodfacts/smooth-app/commit/75ee10349c8960eaf16752de48ab2068c1b0d7d9))
* Amoled color picker not working on non-english languages ([#4386](https://github.com/openfoodfacts/smooth-app/issues/4386)) ([1a8e7cf](https://github.com/openfoodfacts/smooth-app/commit/1a8e7cf1c0845c949fa4113ed117fae647a4747e))
* crowdin config ([dde2cfe](https://github.com/openfoodfacts/smooth-app/commit/dde2cfe64ac41216308bc39c298c7e58b28ea126))
* Fix a regression with Matomo ([#4326](https://github.com/openfoodfacts/smooth-app/issues/4326)) ([b8b0a8f](https://github.com/openfoodfacts/smooth-app/commit/b8b0a8f58b5d8a60c60fbfcbe6d8e32534c097c2))
* Fixed spacing below website card ([#4349](https://github.com/openfoodfacts/smooth-app/issues/4349)) ([6861cb1](https://github.com/openfoodfacts/smooth-app/commit/6861cb1b3cab70f2802477ad42d44a39ff956eb4))
* food preferences redirecting to a 404 page ([#4348](https://github.com/openfoodfacts/smooth-app/issues/4348)) ([580b822](https://github.com/openfoodfacts/smooth-app/commit/580b8221a6c823258e00cf658c463120011e377d))
* improve the edit form ([#4442](https://github.com/openfoodfacts/smooth-app/issues/4442)) ([05df745](https://github.com/openfoodfacts/smooth-app/commit/05df745ed70adee3697748a876291c12cf81fd79))
* Improvement for the dialog to create a new list, when there is none ([#4296](https://github.com/openfoodfacts/smooth-app/issues/4296)) ([79aad85](https://github.com/openfoodfacts/smooth-app/commit/79aad8560d02a4c6c6590cd4a1696dec44821e09))
* New Crowdin updates ([#4428](https://github.com/openfoodfacts/smooth-app/issues/4428)) ([e9a67b1](https://github.com/openfoodfacts/smooth-app/commit/e9a67b10c37414869db1939a96e81b3e9aa128e3))
* New Crowdin updates ([#4500](https://github.com/openfoodfacts/smooth-app/issues/4500)) ([0e63128](https://github.com/openfoodfacts/smooth-app/commit/0e6312827f312ea7f007418f7ce387ebb893eb91))
* New Crowdin updates ([#4501](https://github.com/openfoodfacts/smooth-app/issues/4501)) ([427d163](https://github.com/openfoodfacts/smooth-app/commit/427d16352b2c994dad9fef1af25f3e40e50f46f6))
* On iOS, the "beep" sound was silent ([#4480](https://github.com/openfoodfacts/smooth-app/issues/4480)) ([de837d3](https://github.com/openfoodfacts/smooth-app/commit/de837d35f877f3721b1ed454ca36586592a37f62))
* Permissions page: use "a well balanced" style to ensure we have bigger line height ([#4341](https://github.com/openfoodfacts/smooth-app/issues/4341)) ([b9c6be7](https://github.com/openfoodfacts/smooth-app/commit/b9c6be7082cc3d93f69bcd748d1b99c10373ce41))
* smooth_error_card_test.dart ([#4451](https://github.com/openfoodfacts/smooth-app/issues/4451)) ([aa6632d](https://github.com/openfoodfacts/smooth-app/commit/aa6632d0b8a621bab2c7b10043c1648cb602a9b4))
* The nutrition page is unusable on iOS ([#4265](https://github.com/openfoodfacts/smooth-app/issues/4265)) ([faf9863](https://github.com/openfoodfacts/smooth-app/commit/faf986315e6cbada4c2a86110adbae640d26bc25))
* updated Crowdin translations ([#4473](https://github.com/openfoodfacts/smooth-app/issues/4473)) ([f8385e5](https://github.com/openfoodfacts/smooth-app/commit/f8385e53c1b6835541ad8a00a11efe6117ba1310))
* upgrade to flutter_image_compress 2.0.3 ([#4314](https://github.com/openfoodfacts/smooth-app/issues/4314)) ([e213cbc](https://github.com/openfoodfacts/smooth-app/commit/e213cbcfcc39d2d14a5e450bdd8489a624d904dc))
* wording fix lists ([#4495](https://github.com/openfoodfacts/smooth-app/issues/4495)) ([5dfbbd1](https://github.com/openfoodfacts/smooth-app/commit/5dfbbd1d2ff8738977e52edeae463f5ad40c8701))


### 📖 Documentation

* Mostly correct spaces and new lines usage in `CONTRIBUTING.md`, `README.md` and `packages/smooth_app/fastlane/metadata/en-US/full_description.txt` ([#4273](https://github.com/openfoodfacts/smooth-app/issues/4273)) ([d6b9501](https://github.com/openfoodfacts/smooth-app/commit/d6b9501f9316eec4c9cc0dc4e562432e6e8c312b))


### 🤖 Automation

* avoid concurrent runs of actions ([#4378](https://github.com/openfoodfacts/smooth-app/issues/4378)) ([6d9df88](https://github.com/openfoodfacts/smooth-app/commit/6d9df8850fc529c35e0923f418f0ac2e6fc53c8d))
* Bump flutter_secure_storage to the latest version available ([#4487](https://github.com/openfoodfacts/smooth-app/issues/4487)) ([061918e](https://github.com/openfoodfacts/smooth-app/commit/061918eb68583bb92fe9c2c0c66c368228fe3dfe))
* Change "Release please" to be manually triggered ([#4453](https://github.com/openfoodfacts/smooth-app/issues/4453)) ([8ee0f87](https://github.com/openfoodfacts/smooth-app/commit/8ee0f87da50b5fc82e726d10c3dc06d3a893d7a7))
* fix crowdin attempt ([a5e1808](https://github.com/openfoodfacts/smooth-app/commit/a5e1808e1dc3e88eeb282347007e448c26cd87fc))
* remove cron for Crowdin ([#4377](https://github.com/openfoodfacts/smooth-app/issues/4377)) ([2cb0211](https://github.com/openfoodfacts/smooth-app/commit/2cb0211139f6740e63afaaec8e524c80cdf0789f))


### 👷 Refactoring

* 4415 - removed useless code ([#4418](https://github.com/openfoodfacts/smooth-app/issues/4418)) ([de1fdb3](https://github.com/openfoodfacts/smooth-app/commit/de1fdb34d9c62b72e8cbff35f69ea869e96f10ee))


### 🛠 Miscellaneous

* Add a few comments about macOS development ([#4327](https://github.com/openfoodfacts/smooth-app/issues/4327)) ([b368f37](https://github.com/openfoodfacts/smooth-app/commit/b368f377cceeec9e281d5c161b1bf4a5fc4b95b8))
* Add links to F-Droid and Amazon AppStore on README.md ([#4316](https://github.com/openfoodfacts/smooth-app/issues/4316)) ([25229d5](https://github.com/openfoodfacts/smooth-app/commit/25229d53655f2bac36844dc29f6f33fedca605d3))
* **deps:** bump actions/setup-java from 3.11.0 to 3.12.0 ([#4374](https://github.com/openfoodfacts/smooth-app/issues/4374)) ([a5febd4](https://github.com/openfoodfacts/smooth-app/commit/a5febd49a4f28b607b72cfc94543030555389d64))
* **deps:** bump crowdin/github-action from 1.11.0 to 1.12.0 ([#4373](https://github.com/openfoodfacts/smooth-app/issues/4373)) ([480938e](https://github.com/openfoodfacts/smooth-app/commit/480938eb30b1a3d6bea90f49964fdc483cbf56cb))
* **deps:** bump fastlane in /packages/smooth_app/android ([#4306](https://github.com/openfoodfacts/smooth-app/issues/4306)) ([0cf1c03](https://github.com/openfoodfacts/smooth-app/commit/0cf1c03532027e02c46c01307eebf1b98b033432))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#4308](https://github.com/openfoodfacts/smooth-app/issues/4308)) ([1b7440c](https://github.com/openfoodfacts/smooth-app/commit/1b7440c5f7db17f4dd3eccbe0a531a4d77c1a1e4))
* **deps:** bump fastlane-plugin-versioning ([#4330](https://github.com/openfoodfacts/smooth-app/issues/4330)) ([23956fa](https://github.com/openfoodfacts/smooth-app/commit/23956fa8660b8473c0de14f6a31e15543ed2b2eb))
* **deps:** bump fastlane-plugin-versioning in /packages/smooth_app/ios ([#4331](https://github.com/openfoodfacts/smooth-app/issues/4331)) ([32709e7](https://github.com/openfoodfacts/smooth-app/commit/32709e76cd4bc6c5211a5be255d14fa8a57cc72b))
* **deps:** bump flutter_image_compress in /packages/smooth_app ([#4345](https://github.com/openfoodfacts/smooth-app/issues/4345)) ([6a8b179](https://github.com/openfoodfacts/smooth-app/commit/6a8b179a909983f53dc1f2b4cf07394e080f0da8))
* **deps:** bump flutter_lints in /packages/scanner/shared ([#4246](https://github.com/openfoodfacts/smooth-app/issues/4246)) ([51453a4](https://github.com/openfoodfacts/smooth-app/commit/51453a4d1a623b94a13d794327eb015885229638))
* **deps:** bump flutter_lints in /packages/scanner/zxing ([#4245](https://github.com/openfoodfacts/smooth-app/issues/4245)) ([3714197](https://github.com/openfoodfacts/smooth-app/commit/371419705dbc56e8aabcf069816ee2079daa658f))
* **deps:** bump flutter_native_splash in /packages/smooth_app ([#4430](https://github.com/openfoodfacts/smooth-app/issues/4430)) ([139ebf6](https://github.com/openfoodfacts/smooth-app/commit/139ebf6373d86298c32e6843b1a3576ee5e4bf50))
* **deps:** bump image_picker in /packages/smooth_app ([#4433](https://github.com/openfoodfacts/smooth-app/issues/4433)) ([292939b](https://github.com/openfoodfacts/smooth-app/commit/292939b0d927ab049d4517d61e1c225e57556dda))
* **deps:** bump path_provider in /packages/smooth_app ([#4431](https://github.com/openfoodfacts/smooth-app/issues/4431)) ([8062d6f](https://github.com/openfoodfacts/smooth-app/commit/8062d6f6abd4cbbbac9c1f9cb2ada7a733d23af5))
* **deps:** bump sensors_plus in /packages/smooth_app ([#4429](https://github.com/openfoodfacts/smooth-app/issues/4429)) ([f33c4bc](https://github.com/openfoodfacts/smooth-app/commit/f33c4bc1b833e2cc408d26545de2c45ee502ee16))
* iOS/macOS: "App Uses Non-Exempt Encryption" ([#4344](https://github.com/openfoodfacts/smooth-app/issues/4344)) ([109b417](https://github.com/openfoodfacts/smooth-app/commit/109b417e80754ae192fbbd95f4279397baeeba10))
* New Crowdin translations ([#4247](https://github.com/openfoodfacts/smooth-app/issues/4247)) ([b66a986](https://github.com/openfoodfacts/smooth-app/commit/b66a986d22db77fb1394cbaeab83ef9343823c10))
* New Crowdin translations ([#4263](https://github.com/openfoodfacts/smooth-app/issues/4263)) ([bb74c5a](https://github.com/openfoodfacts/smooth-app/commit/bb74c5a3ed61c5ed3486639625e099641d8fee65))
* New Crowdin translations ([#4271](https://github.com/openfoodfacts/smooth-app/issues/4271)) ([c818bb1](https://github.com/openfoodfacts/smooth-app/commit/c818bb14b70521cea4ec26ea35141eac467f3d75))
* New Crowdin translations to review and merge ([#4275](https://github.com/openfoodfacts/smooth-app/issues/4275)) ([965ee71](https://github.com/openfoodfacts/smooth-app/commit/965ee71cd0ad30e07ec7d6c438902e8375b1d21b))
* offDart270 - removed code now duplicate with off-dart 2.7.0 ([#4343](https://github.com/openfoodfacts/smooth-app/issues/4343)) ([4a5cc50](https://github.com/openfoodfacts/smooth-app/commit/4a5cc50d899f28283e71686abba087c2f266275b))
* Remove the old fork link from CONTRIBUTING.md ([#4299](https://github.com/openfoodfacts/smooth-app/issues/4299)) ([5046b43](https://github.com/openfoodfacts/smooth-app/commit/5046b43cbe55ae80e9d63b3763e224f554cf5caf))
* Rename "Ingredients and Origins" to "Ingredients" ([#4336](https://github.com/openfoodfacts/smooth-app/issues/4336)) ([5b376d0](https://github.com/openfoodfacts/smooth-app/commit/5b376d094a4f2335fbee2f27e57988e3a64e99d1))
* Rename Tab_for_more =&gt; tap_for_more ([#4324](https://github.com/openfoodfacts/smooth-app/issues/4324)) ([4e13ebf](https://github.com/openfoodfacts/smooth-app/commit/4e13ebf0dae8eeb319183fb5b586cf730645c1a5))
* Replace the icon used on macOS and windows builds ([#4317](https://github.com/openfoodfacts/smooth-app/issues/4317)) ([323f520](https://github.com/openfoodfacts/smooth-app/commit/323f520736458b9a785c1b5d9557577c0e3a601c))
* Update waldo_sessions.yml ([#4376](https://github.com/openfoodfacts/smooth-app/issues/4376)) ([2b4ff6e](https://github.com/openfoodfacts/smooth-app/commit/2b4ff6e465a0f50a48b3180ed83d069800796f17))
* Upgrade Matomo to 3.1 ([#4000](https://github.com/openfoodfacts/smooth-app/issues/4000)) ([7487b72](https://github.com/openfoodfacts/smooth-app/commit/7487b72af039baadbb9e02390ccf3125da56a7a7))
* upgrade to off-dart 2.7.4 ([#4426](https://github.com/openfoodfacts/smooth-app/issues/4426)) ([da53ee1](https://github.com/openfoodfacts/smooth-app/commit/da53ee1edff99338fd15d1a1915d89148ce5bbed))

## [4.8.0](https://github.com/openfoodfacts/smooth-app/compare/v4.7.0...v4.8.0) (2023-06-28)


### 👷 Refactoring

* off-dart upgrade and new enum KnowledgePanelAction ([#4075](https://github.com/openfoodfacts/smooth-app/issues/4075)) ([6c292c0](https://github.com/openfoodfacts/smooth-app/commit/6c292c087d108754afe11c4ac490a52c23ae24a7))
* reorder menuitems on history page ([#4181](https://github.com/openfoodfacts/smooth-app/issues/4181)) ([42b8788](https://github.com/openfoodfacts/smooth-app/commit/42b8788d91a53646a9407990e20ae0ebb391805a))


### 🐛 Bug Fixes

* [#4025](https://github.com/openfoodfacts/smooth-app/issues/4025) translate the offline data page ([#4055](https://github.com/openfoodfacts/smooth-app/issues/4055)) ([efb8c0c](https://github.com/openfoodfacts/smooth-app/commit/efb8c0ca2b581eef33c42bed79861747bbb6c100))
* [iOS] Ensure the status bar is OK with the light theme ([#4144](https://github.com/openfoodfacts/smooth-app/issues/4144)) ([409a85f](https://github.com/openfoodfacts/smooth-app/commit/409a85f1e825c725f72758288226d45dfcb74c6d))
* `The Scrollbar's ScrollController has no ScrollPosition attached` ([#3808](https://github.com/openfoodfacts/smooth-app/issues/3808)) ([939b0d9](https://github.com/openfoodfacts/smooth-app/commit/939b0d9dc1fb9716b25f8a096f399284ce03c692))
* 2987 - The section header are smaller and not as color flashy as the titles of the individual settings. ([#3696](https://github.com/openfoodfacts/smooth-app/issues/3696)) ([b88c45f](https://github.com/openfoodfacts/smooth-app/commit/b88c45fd8560060c626044193418f98dbc63fc12))
* 3595 - transient file refactoring and fixes ([#3939](https://github.com/openfoodfacts/smooth-app/issues/3939)) ([6e72ff0](https://github.com/openfoodfacts/smooth-app/commit/6e72ff099107efdb890461b66cdacadae694f3ce))
* 3865 Insufficient contrast for the error banner ([#3940](https://github.com/openfoodfacts/smooth-app/issues/3940)) ([7d26df6](https://github.com/openfoodfacts/smooth-app/commit/7d26df6d4dc190d43451c8a41ffb5584efbdad5f))
* 3899 - back to the main photo page after cropping from gallery ([#3938](https://github.com/openfoodfacts/smooth-app/issues/3938)) ([72f3396](https://github.com/openfoodfacts/smooth-app/commit/72f33964ab2f60b12076fffffde8103416db077c))
* 3951 - left-aligned icons for KP action buttons ([#3952](https://github.com/openfoodfacts/smooth-app/issues/3952)) ([5c82e23](https://github.com/openfoodfacts/smooth-app/commit/5c82e23227a8db0428d2e1dbc27bd8baba330b95))
* 3953 - explicitly using flutter 3.7.12 as 3.10 is available ([#3956](https://github.com/openfoodfacts/smooth-app/issues/3956)) ([2701975](https://github.com/openfoodfacts/smooth-app/commit/2701975bc1f64de599dcaf2fe6bd21501df8facb))
* 3964 - text messages instead of circular indicator for crop page + isolate ([#3965](https://github.com/openfoodfacts/smooth-app/issues/3965)) ([1af41f2](https://github.com/openfoodfacts/smooth-app/commit/1af41f27ff0a6bf477f9697929e5c43ace5a14f1))
* 3980 - refresh of the ordered nutrients ([#3997](https://github.com/openfoodfacts/smooth-app/issues/3997)) ([ec7113d](https://github.com/openfoodfacts/smooth-app/commit/ec7113d6f2143a217d9d816636f2271d80d7941f))
* 4032 - better paddings for login page ([#4037](https://github.com/openfoodfacts/smooth-app/issues/4037)) ([c60f2a5](https://github.com/openfoodfacts/smooth-app/commit/c60f2a54c44d78ecda2c861fe3c6e27a63b49af7))
* 4056 - fixed List syntax for offline data ([#4059](https://github.com/openfoodfacts/smooth-app/issues/4059)) ([e1a2afe](https://github.com/openfoodfacts/smooth-app/commit/e1a2afe1ed25fd975ec37b8a1a0c730c1c9c246d))
* 4066 - predownload and top 1K download as background tasks ([#4131](https://github.com/openfoodfacts/smooth-app/issues/4131)) ([55b4894](https://github.com/openfoodfacts/smooth-app/commit/55b4894edb64412e356bf96c9b14ead4fb7b4fa3))
* 4066 - top n product download split in smaller robust parts ([#4166](https://github.com/openfoodfacts/smooth-app/issues/4166)) ([95c3a67](https://github.com/openfoodfacts/smooth-app/commit/95c3a675a9949cc0598670b78875d2040854a08a))
* 4074 - added explicit isolate/ui settings ([#4080](https://github.com/openfoodfacts/smooth-app/issues/4080)) ([2db6770](https://github.com/openfoodfacts/smooth-app/commit/2db67702ca75afac3f59e5a9c71a103a22905c36))
* 4098 - new enum value from iOS 12 ([#4100](https://github.com/openfoodfacts/smooth-app/issues/4100)) ([154e59c](https://github.com/openfoodfacts/smooth-app/commit/154e59c44980d11680003abed1658e89f0c8325c))
* 4121 - text selectable only if not clickable ([#4138](https://github.com/openfoodfacts/smooth-app/issues/4138)) ([57cd4a8](https://github.com/openfoodfacts/smooth-app/commit/57cd4a829694ff3515f81206b01184ebeb55ea27))
* 4122 - added a country filter for hunger games ([#4168](https://github.com/openfoodfacts/smooth-app/issues/4168)) ([79ec954](https://github.com/openfoodfacts/smooth-app/commit/79ec95447264cd038b26848e51f19d38a6b59d71))
* 4123 - dedicated widget and page for robotoff question images ([#4135](https://github.com/openfoodfacts/smooth-app/issues/4135)) ([e1912c8](https://github.com/openfoodfacts/smooth-app/commit/e1912c85dbb76cd5dfc21cd915b86d34e2973f00))
* 4123 - question image full page improvements ([#4137](https://github.com/openfoodfacts/smooth-app/issues/4137)) ([ff5f6b3](https://github.com/openfoodfacts/smooth-app/commit/ff5f6b34f2941c107c2ce3b79ccbb533849b8451))
* 4140 : rounded rectangle for the language selector ([#4154](https://github.com/openfoodfacts/smooth-app/issues/4154)) ([595fb75](https://github.com/openfoodfacts/smooth-app/commit/595fb7558d501813f23cd1facd3da2a7c47106cf))
* 4146 - ios build on flutter stable version ([#4151](https://github.com/openfoodfacts/smooth-app/issues/4151)) ([81bfcb6](https://github.com/openfoodfacts/smooth-app/commit/81bfcb61adca9601911e65f0ae580b7f47e0d310))
* 4155 - check when the user leaves the product addition page if something was input ([#4156](https://github.com/openfoodfacts/smooth-app/issues/4156)) ([03d2dcb](https://github.com/openfoodfacts/smooth-app/commit/03d2dcb84b05bedba200b09ff34ecb4ccf43d4ce))
* 4165 - new cases of default language for OCR ([#4227](https://github.com/openfoodfacts/smooth-app/issues/4227)) ([dc5806a](https://github.com/openfoodfacts/smooth-app/commit/dc5806a9258012a9dd907203dac44b12a4ab1b8d))
* 4176 - border for some edit image buttons ([#4218](https://github.com/openfoodfacts/smooth-app/issues/4218)) ([25eb15b](https://github.com/openfoodfacts/smooth-app/commit/25eb15bc46a16acece435599d5a80b66b505cda3))
* 4219 - check if new picture is big enough before server upload ([#4224](https://github.com/openfoodfacts/smooth-app/issues/4224)) ([57eff45](https://github.com/openfoodfacts/smooth-app/commit/57eff4524e81d27ae1d993eccb77b7ab90d80425))
* 4222 - top barcode task refactoring ([#4226](https://github.com/openfoodfacts/smooth-app/issues/4226)) ([25264c9](https://github.com/openfoodfacts/smooth-app/commit/25264c9f22319ed661114cf9dc5c1bdbefc790bc))
* 4231 - "new product" scan card with display flexibility ([#4232](https://github.com/openfoodfacts/smooth-app/issues/4232)) ([a281b6c](https://github.com/openfoodfacts/smooth-app/commit/a281b6cc6444d371ecd500b2ec28c3fa25f87e59))
* add a missing Material Widget ([#4111](https://github.com/openfoodfacts/smooth-app/issues/4111)) ([6a8edbe](https://github.com/openfoodfacts/smooth-app/commit/6a8edbe9fce1e26bbd90114bed9a4030adf37e80))
* add fastlane for English, before we can find a more i18n solution for F-Droid ([#3960](https://github.com/openfoodfacts/smooth-app/issues/3960)) ([b59d19f](https://github.com/openfoodfacts/smooth-app/commit/b59d19f6de84e921c8839fa87f58bb984567b0a0))
* brazilian string ([4397b6a](https://github.com/openfoodfacts/smooth-app/commit/4397b6a1fd7f07f7f8b39a68116b5abc59d8adaa))
* Ensure we always use the `SmoothAppBar` and not the regular `AppBar` ([#4184](https://github.com/openfoodfacts/smooth-app/issues/4184)) ([29bdad3](https://github.com/openfoodfacts/smooth-app/commit/29bdad3f5b45757ff9eea17462b767128b11c1f3))
* Improve the website card ([#4002](https://github.com/openfoodfacts/smooth-app/issues/4002)) ([c1b1211](https://github.com/openfoodfacts/smooth-app/commit/c1b12118452af31f04930e648c4a16d1042b1649))
* On the product page, the Ripple on the back button doesn't work ([#3998](https://github.com/openfoodfacts/smooth-app/issues/3998)) ([950c18b](https://github.com/openfoodfacts/smooth-app/commit/950c18b70bc10334962fc128bd196b28be7a920b))
* Remove the unused permission to record the audio (android.permission.RECORD_AUDIO) ([#4085](https://github.com/openfoodfacts/smooth-app/issues/4085)) ([e0d823e](https://github.com/openfoodfacts/smooth-app/commit/e0d823e61d6e931c4efcc785d1ccd79ddfc4cc3f))
* unable to change the portion size ([#4203](https://github.com/openfoodfacts/smooth-app/issues/4203)) ([e87143e](https://github.com/openfoodfacts/smooth-app/commit/e87143eaf0cd209b741d39b7cacbc18a23400264))
* wording in dev mode ([#4179](https://github.com/openfoodfacts/smooth-app/issues/4179)) ([412f2da](https://github.com/openfoodfacts/smooth-app/commit/412f2daf7e8229bd92b0f5e510a208d7b861dde7))


### 🛠 Miscellaneous

* 3943 - removed unused package from pubspec.yaml ([#3944](https://github.com/openfoodfacts/smooth-app/issues/3944)) ([5fc9a8d](https://github.com/openfoodfacts/smooth-app/commit/5fc9a8da987ecbedaf82864dcdf856073f77e5ef))
* **deps:** bump crowdin/github-action from 1.10.0 to 1.11.0 ([#4189](https://github.com/openfoodfacts/smooth-app/issues/4189)) ([38b2b8a](https://github.com/openfoodfacts/smooth-app/commit/38b2b8a0f413fbabf7539659c635922d346ecc2e))
* **deps:** bump crowdin/github-action from 1.8.0 to 1.8.1 ([#3969](https://github.com/openfoodfacts/smooth-app/issues/3969)) ([278f06d](https://github.com/openfoodfacts/smooth-app/commit/278f06df20f801cf588630408a178feb63d06667))
* **deps:** bump crowdin/github-action from 1.8.1 to 1.9.0 ([#4053](https://github.com/openfoodfacts/smooth-app/issues/4053)) ([f7d91a2](https://github.com/openfoodfacts/smooth-app/commit/f7d91a272dedcd62e501723a897bd5b6ce639a11))
* **deps:** bump crowdin/github-action from 1.9.0 to 1.10.0 ([#4136](https://github.com/openfoodfacts/smooth-app/issues/4136)) ([d7df30c](https://github.com/openfoodfacts/smooth-app/commit/d7df30c380764b4d773effa7987cb7f3ff03e5ea))
* **deps:** bump fastlane in /packages/smooth_app/android ([#4010](https://github.com/openfoodfacts/smooth-app/issues/4010)) ([b3fc75b](https://github.com/openfoodfacts/smooth-app/commit/b3fc75b5c45aff95c1e4ae3f1f18c7d3aece7a52))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#4009](https://github.com/openfoodfacts/smooth-app/issues/4009)) ([00dfc5f](https://github.com/openfoodfacts/smooth-app/commit/00dfc5f518e8eedbae1e231cb8b27b42ca0a30d5))
* **deps:** bump fastlane-plugin-flutter_version ([#4081](https://github.com/openfoodfacts/smooth-app/issues/4081)) ([b4c4594](https://github.com/openfoodfacts/smooth-app/commit/b4c459462dfe590edbab0af386265c71c4d32eea))
* **deps:** bump fastlane-plugin-flutter_version ([#4082](https://github.com/openfoodfacts/smooth-app/issues/4082)) ([1289d9d](https://github.com/openfoodfacts/smooth-app/commit/1289d9deda8ebc23839a16e00abc08dacc3e649d))
* **deps:** bump flutter_email_sender in /packages/smooth_app ([#4091](https://github.com/openfoodfacts/smooth-app/issues/4091)) ([c434341](https://github.com/openfoodfacts/smooth-app/commit/c434341b9c06cb15588da65757858fd05e74031b))
* **deps:** bump image from 4.0.16 to 4.0.17 in /packages/smooth_app ([#4049](https://github.com/openfoodfacts/smooth-app/issues/4049)) ([6cd6933](https://github.com/openfoodfacts/smooth-app/commit/6cd6933931be413b20ad73f83547684464c603ae))
* **deps:** bump image_picker in /packages/smooth_app ([#4178](https://github.com/openfoodfacts/smooth-app/issues/4178)) ([3e61782](https://github.com/openfoodfacts/smooth-app/commit/3e617824154a0c44e5e1966ee82e2e20c8236104))
* **deps:** bump share_plus from 6.3.1 to 6.3.4 in /packages/smooth_app ([#3916](https://github.com/openfoodfacts/smooth-app/issues/3916)) ([dbe66b5](https://github.com/openfoodfacts/smooth-app/commit/dbe66b5f966503d787413b31f2882581fce72623))
* **deps:** bump shared_preferences from 2.0.18 to 2.1.1 in /packages/smooth_app ([#4008](https://github.com/openfoodfacts/smooth-app/issues/4008)) ([b419832](https://github.com/openfoodfacts/smooth-app/commit/b419832b62e942d541b8c957b0498367e1cc7a84))
* **deps:** bump shimmer from 2.0.0 to 3.0.0 in /packages/smooth_app ([#4070](https://github.com/openfoodfacts/smooth-app/issues/4070)) ([b33118a](https://github.com/openfoodfacts/smooth-app/commit/b33118ae3e922d9d1bc094d71a320eb82236e272))
* fix the "one {}" translation bugs ([#3988](https://github.com/openfoodfacts/smooth-app/issues/3988)) ([9d17997](https://github.com/openfoodfacts/smooth-app/commit/9d17997c80cb356d1f0fb1515064c5aaea6ea762))
* New Crowdin translations to review and merge ([#3932](https://github.com/openfoodfacts/smooth-app/issues/3932)) ([efb492e](https://github.com/openfoodfacts/smooth-app/commit/efb492e838582ea6b0319af75e291ad67067f015))
* New Crowdin translations to review and merge ([#3992](https://github.com/openfoodfacts/smooth-app/issues/3992)) ([886bd70](https://github.com/openfoodfacts/smooth-app/commit/886bd7066bbdd7f246490b33c195bdb9d4c5e125))
* New Crowdin translations to review and merge ([#4097](https://github.com/openfoodfacts/smooth-app/issues/4097)) ([f6cb9a6](https://github.com/openfoodfacts/smooth-app/commit/f6cb9a6a6d8b9d3968b7f8384ad6625cb0c8bc6c))
* New Crowdin translations to review and merge ([#4101](https://github.com/openfoodfacts/smooth-app/issues/4101)) ([c90381a](https://github.com/openfoodfacts/smooth-app/commit/c90381af56d139f0315a41ac46e162ecb21e5edb))
* New Crowdin translations to review and merge ([#4107](https://github.com/openfoodfacts/smooth-app/issues/4107)) ([802acd8](https://github.com/openfoodfacts/smooth-app/commit/802acd8e608aa60acc6d09ae34a3d6bb160de767))
* New Crowdin translations to review and merge ([#4120](https://github.com/openfoodfacts/smooth-app/issues/4120)) ([5e3eee9](https://github.com/openfoodfacts/smooth-app/commit/5e3eee9e41f700bdc4ed42b85fee25215742a01b))
* New Crowdin translations to review and merge ([#4220](https://github.com/openfoodfacts/smooth-app/issues/4220)) ([aa55567](https://github.com/openfoodfacts/smooth-app/commit/aa5556705a1acae8e3fb9e72186fe99fd1defc34))
* New Crowdin translations to review and merge ([#4239](https://github.com/openfoodfacts/smooth-app/issues/4239)) ([f5fa0bf](https://github.com/openfoodfacts/smooth-app/commit/f5fa0bf886f7e7387c35bfcf19cfc0de9097e254))
* New Crowdin translations to review and merge ([#4242](https://github.com/openfoodfacts/smooth-app/issues/4242)) ([b72c8e2](https://github.com/openfoodfacts/smooth-app/commit/b72c8e222d9481cbd9601d9b752c2f75086b646e))
* upgrade - flutter_svg, camera ([#3945](https://github.com/openfoodfacts/smooth-app/issues/3945)) ([cd04135](https://github.com/openfoodfacts/smooth-app/commit/cd04135b01408477a060aeeb3c520b77c790574a))


### 🚀 Features

* 2910 - big UI/UX refactoring ([#4054](https://github.com/openfoodfacts/smooth-app/issues/4054)) ([dbf4c32](https://github.com/openfoodfacts/smooth-app/commit/dbf4c32f90187eeadbc50c5934040e41c952fdfb))
* 2910 - refreshed the "no product found" dialog ([#3973](https://github.com/openfoodfacts/smooth-app/issues/3973)) ([76762b1](https://github.com/openfoodfacts/smooth-app/commit/76762b13a34ee2a008c21dd3330b4edd4e2def66))
* 3719 - new "scan history" page among the account product lists ([#4029](https://github.com/openfoodfacts/smooth-app/issues/4029)) ([e2197d1](https://github.com/openfoodfacts/smooth-app/commit/e2197d167cbb84d922c89929173f939b43c10dc2))
* 3835 - country selector similar to language selector ([#3936](https://github.com/openfoodfacts/smooth-app/issues/3936)) ([fb164cb](https://github.com/openfoodfacts/smooth-app/commit/fb164cbce252415e3de10e874dc3edc782fe2b65))
* 3843 - matomo for new product page ([#4217](https://github.com/openfoodfacts/smooth-app/issues/4217)) ([7ac86dc](https://github.com/openfoodfacts/smooth-app/commit/7ac86dc4f8ee11046345d69ab91fad98813373e6))
* 3880 - added a "get photo" button on the edit packaging component page ([#3942](https://github.com/openfoodfacts/smooth-app/issues/3942)) ([72e98df](https://github.com/openfoodfacts/smooth-app/commit/72e98df762831d4e7145f40a2f26f5dde21d54ca))
* 3987 - now KP opens the new packaging page ([#3989](https://github.com/openfoodfacts/smooth-app/issues/3989)) ([72c55f6](https://github.com/openfoodfacts/smooth-app/commit/72c55f64e63340bc6bf9793f8ccc21f2770ecdaa))
* 4020 - instant answers for hunger games ([#4099](https://github.com/openfoodfacts/smooth-app/issues/4099)) ([cb815b0](https://github.com/openfoodfacts/smooth-app/commit/cb815b0cac5cbb390af09f64ed44358dca7c2712))
* 4031 - different layout for "empty" product list page ([#4052](https://github.com/openfoodfacts/smooth-app/issues/4052)) ([e48599d](https://github.com/openfoodfacts/smooth-app/commit/e48599d546914939854aa69bf63a1ef936311680))
* 4058 - expand/collapse for additional ecoscore fields ([#4071](https://github.com/openfoodfacts/smooth-app/issues/4071)) ([30be338](https://github.com/openfoodfacts/smooth-app/commit/30be3388a411435fb8c8430536124a438d64be3c))
* 4058 - new UI for "add product" ([#4060](https://github.com/openfoodfacts/smooth-app/issues/4060)) ([fa570d4](https://github.com/openfoodfacts/smooth-app/commit/fa570d459933f12f0659abb573cf3150a9b00e92))
* 4061 - activate hunger games by default ([#4077](https://github.com/openfoodfacts/smooth-app/issues/4077)) ([4a5f8fc](https://github.com/openfoodfacts/smooth-app/commit/4a5f8fc0d6804e3dc8784f9c333636c309a5a8a8))
* 4102 - bigger hunger games batch (10) ([#4104](https://github.com/openfoodfacts/smooth-app/issues/4104)) ([af9f28b](https://github.com/openfoodfacts/smooth-app/commit/af9f28bf2c3fdb6461fd4d52227f72854f0b4f28))
* 4163 - "incomplete product" card added to product summary ([#4236](https://github.com/openfoodfacts/smooth-app/issues/4236)) ([9250543](https://github.com/openfoodfacts/smooth-app/commit/92505439c4c576d6e7a1d0e6582d99c9d72d788b))
* 4164 - added a nova section for add new product page ([#4167](https://github.com/openfoodfacts/smooth-app/issues/4167)) ([c4c2929](https://github.com/openfoodfacts/smooth-app/commit/c4c2929d5c3a0fc048ff5b9f4cb6a6c850f17069))
* Add labels for camera selection and flash ([#4119](https://github.com/openfoodfacts/smooth-app/issues/4119)) ([882c7fb](https://github.com/openfoodfacts/smooth-app/commit/882c7fb2b86a5d6c33e2525a3be00654af24ddb4))
* Allow to animate lists (in the product edition flow) ([#4195](https://github.com/openfoodfacts/smooth-app/issues/4195)) ([d518c85](https://github.com/openfoodfacts/smooth-app/commit/d518c85e5e654e23ee1099d57d81dae12f919302))
* Allow to remove a product not found from the carousel ([#4126](https://github.com/openfoodfacts/smooth-app/issues/4126)) ([74c00ae](https://github.com/openfoodfacts/smooth-app/commit/74c00ae50ff8edd4ce4b4518eb1b1c9a8620d01c))
* An exhaustive list of supported URLs ([#4072](https://github.com/openfoodfacts/smooth-app/issues/4072)) ([fbb6fd3](https://github.com/openfoodfacts/smooth-app/commit/fbb6fd303fa784ea9af1f14c2cbf021dd4b78b31))
* Better support deep links with unsupported URLs ([#4007](https://github.com/openfoodfacts/smooth-app/issues/4007)) ([d5d86b4](https://github.com/openfoodfacts/smooth-app/commit/d5d86b46e1cde912b871547daef2becc3f98ed46))
* Fully working lifecycle for the Robotoff question in the Product page ([#4198](https://github.com/openfoodfacts/smooth-app/issues/4198)) ([9e232c6](https://github.com/openfoodfacts/smooth-app/commit/9e232c6aa7ce2cd569c7022c6a5551d7b209c604))
* Improve the animation and the accessibility of the `ExplanationWidget` ([#4196](https://github.com/openfoodfacts/smooth-app/issues/4196)) ([6ce7f75](https://github.com/openfoodfacts/smooth-app/commit/6ce7f75975114bbc1203a97a7ad914d040cffe2b))
* make delete product feature more accessible ([#4201](https://github.com/openfoodfacts/smooth-app/issues/4201)) ([bf10257](https://github.com/openfoodfacts/smooth-app/commit/bf1025768222b0e26dc9e14492d5bfc203dcfd45))
* Migration to Flutter 3.10 ([#4142](https://github.com/openfoodfacts/smooth-app/issues/4142)) ([7002a12](https://github.com/openfoodfacts/smooth-app/commit/7002a123a411155b92deadef1b5af1cb9c182189))
* Only load the minimum tabs on startup ([#4115](https://github.com/openfoodfacts/smooth-app/issues/4115)) ([d716a56](https://github.com/openfoodfacts/smooth-app/commit/d716a56f471b2ddbefb4a361cad224807733029b))
* Question page in a Dialog-like container (+ some fixes) ([#4109](https://github.com/openfoodfacts/smooth-app/issues/4109)) ([386e6b6](https://github.com/openfoodfacts/smooth-app/commit/386e6b68dc2be8ee71a55f29a36383f22d284b1a))
* Some improvements for the carousel (changing pages, a11n…) ([#4225](https://github.com/openfoodfacts/smooth-app/issues/4225)) ([097a905](https://github.com/openfoodfacts/smooth-app/commit/097a905393ca6e3ff7480cc85bfa2399d0756828))
* Support for deep links ([#3995](https://github.com/openfoodfacts/smooth-app/issues/3995)) ([4c44b06](https://github.com/openfoodfacts/smooth-app/commit/4c44b06bcd434b7ff88caed91bd9b00cebe9b8f0))
* The compare feature only accepts two existing products ([#4139](https://github.com/openfoodfacts/smooth-app/issues/4139)) ([421661c](https://github.com/openfoodfacts/smooth-app/commit/421661ca412805e994c40114116c20938df18da7))


### 🤖 Automation

* a11y-github-project ([#3929](https://github.com/openfoodfacts/smooth-app/issues/3929)) ([cc3222b](https://github.com/openfoodfacts/smooth-app/commit/cc3222b343d64aa069ce3bc004f203c9e5b606b3))
* F-Droid iteration ([#4244](https://github.com/openfoodfacts/smooth-app/issues/4244)) ([08acce7](https://github.com/openfoodfacts/smooth-app/commit/08acce7205a4b589b168c9a6bab073fcb05998d0))

## [4.7.0](https://github.com/openfoodfacts/smooth-app/compare/v4.6.0...v4.7.0) (2023-05-06)

 
### 🐛 Bug Fixes

* [#3712](https://github.com/openfoodfacts/smooth-app/issues/3712) - upgraded mlkit (bug fix) ([#3779](https://github.com/openfoodfacts/smooth-app/issues/3779)) ([805ca0d](https://github.com/openfoodfacts/smooth-app/commit/805ca0d3f7363636a0a9e859e80bb77dddcf46c4))
* 3042 - saving explicitly product name in the correct language ([#3862](https://github.com/openfoodfacts/smooth-app/issues/3862)) ([fe68ea5](https://github.com/openfoodfacts/smooth-app/commit/fe68ea5173cec9a2998dc94703dd1b2bc163e630))
* 3436 - no more "serving size" jump ([#3921](https://github.com/openfoodfacts/smooth-app/issues/3921)) ([9ed1cdc](https://github.com/openfoodfacts/smooth-app/commit/9ed1cdc97a3bf46cff2fccd44dc81869d519dd12))
* 3679 - reporting with a 000000000000 matomo user id ([#3840](https://github.com/openfoodfacts/smooth-app/issues/3840)) ([54560ff](https://github.com/openfoodfacts/smooth-app/commit/54560fffdbac6404bae0c23faf2ce467c4519835))
* 3773 - minor text fix ([#3925](https://github.com/openfoodfacts/smooth-app/issues/3925)) ([454548a](https://github.com/openfoodfacts/smooth-app/commit/454548a23bac23347e2a5597ad238350ca11090d))
* 3780 - testing ios compilation with mobile_scanner ([#3822](https://github.com/openfoodfacts/smooth-app/issues/3822)) ([b1df237](https://github.com/openfoodfacts/smooth-app/commit/b1df237f932f9c1a686dab79c7db166cc158b151))
* 3782 - more relevant check and matomo message ([#3787](https://github.com/openfoodfacts/smooth-app/issues/3787)) ([0bf2794](https://github.com/openfoodfacts/smooth-app/commit/0bf279473b38625cd0080a34689ec9df72a581d4))
* 3816 - commented camerawesome ([#3824](https://github.com/openfoodfacts/smooth-app/issues/3824)) ([f22cf52](https://github.com/openfoodfacts/smooth-app/commit/f22cf521821f7596b1121a7c23de133749939ca5))
* 3816 - pod update mlkit ([#3832](https://github.com/openfoodfacts/smooth-app/issues/3832)) ([17adbad](https://github.com/openfoodfacts/smooth-app/commit/17adbad3e9df8eaaa45bfb149bbb3d498d047b21))
* 3816 - upgrade to mlkit 4.0.0 and clean rebuild of the pods ([#3837](https://github.com/openfoodfacts/smooth-app/issues/3837)) ([77c676a](https://github.com/openfoodfacts/smooth-app/commit/77c676a2bf6fe184f2a14af4b0caa2ebf22c5f93))
* 3816 - use a 3.2.0 mlkit version of mobile_scanner ([#3833](https://github.com/openfoodfacts/smooth-app/issues/3833)) ([bc5feed](https://github.com/openfoodfacts/smooth-app/commit/bc5feedce9d66aa6e008f8ef56c8ccf75bb1d6e6))
* 3842 - use Xcode 14.2 ([#3853](https://github.com/openfoodfacts/smooth-app/issues/3853)) ([9d15114](https://github.com/openfoodfacts/smooth-app/commit/9d1511421be4b22cb3e710690ad45992884dbbdd))
* 3844 - same "picture not found" widget for OCR and gallery ([#3846](https://github.com/openfoodfacts/smooth-app/issues/3846)) ([3451ac2](https://github.com/openfoodfacts/smooth-app/commit/3451ac2c12b78317419aac0cca178c85523f863b))
* 3854 - fastlane - use "xcodes" syntax instead of "xcversion" ([#3855](https://github.com/openfoodfacts/smooth-app/issues/3855)) ([441305b](https://github.com/openfoodfacts/smooth-app/commit/441305bca539f794cf71d29507c501c00d9cd5a5))
* 3854 - fastlane - use back "xcversion" instead of "xcodes" ([#3861](https://github.com/openfoodfacts/smooth-app/issues/3861)) ([6eba351](https://github.com/openfoodfacts/smooth-app/commit/6eba351e319e0c3a45a601fdedab8e39eebf1fe6))
* 3858 - display nothing if no KP widget children found ([#3859](https://github.com/openfoodfacts/smooth-app/issues/3859)) ([11f9c3d](https://github.com/openfoodfacts/smooth-app/commit/11f9c3d3ccb24065df629031afff96e69bf27c6f))
* 3868 - add basic and other details page with "may exit page" feature ([#3869](https://github.com/openfoodfacts/smooth-app/issues/3869)) ([a613620](https://github.com/openfoodfacts/smooth-app/commit/a613620a4741beadfb3b6096a55679c4e669d788))
* 3912 - packaging weight now works ([#3914](https://github.com/openfoodfacts/smooth-app/issues/3914)) ([cff5c2c](https://github.com/openfoodfacts/smooth-app/commit/cff5c2c830f0df5e1bee16e89440b933eb8d8333))
* added new pubspec to deps ([#3901](https://github.com/openfoodfacts/smooth-app/issues/3901)) ([a54a128](https://github.com/openfoodfacts/smooth-app/commit/a54a128a267f60b9e460c4bd66c63fba2498b035))
* Android signing config ([#3793](https://github.com/openfoodfacts/smooth-app/issues/3793)) ([5849ece](https://github.com/openfoodfacts/smooth-app/commit/5849ecef79b782a2e7aeb122adeca2cd4a3d675c))
* Edit product page: ensure the barcode is not truncated on iOS ([#3829](https://github.com/openfoodfacts/smooth-app/issues/3829)) ([a7f9071](https://github.com/openfoodfacts/smooth-app/commit/a7f9071484ec31da3c3a7ab65efc828435df788e))
* Ensure all translations use `…` and not `...` ([#3812](https://github.com/openfoodfacts/smooth-app/issues/3812)) ([0d48729](https://github.com/openfoodfacts/smooth-app/commit/0d48729efcc7d9a20008ff01f616bc1866a893c0))
* localizations 3.7 ([#3841](https://github.com/openfoodfacts/smooth-app/issues/3841)) ([00d8450](https://github.com/openfoodfacts/smooth-app/commit/00d8450194ebf879f07db19e72ded7ef81ded8e0))
* moved robotoff questions on product page ([#3549](https://github.com/openfoodfacts/smooth-app/issues/3549)) ([4b3f2e7](https://github.com/openfoodfacts/smooth-app/commit/4b3f2e7ef393f4f13b2535be190b01908629ec5b))
* remove validation check for basic info fields ([#3794](https://github.com/openfoodfacts/smooth-app/issues/3794)) ([9ccfcf1](https://github.com/openfoodfacts/smooth-app/commit/9ccfcf15558ff152613eea53871f9923810e6307))
* Stronger F-Droid analytics rules ([#3902](https://github.com/openfoodfacts/smooth-app/issues/3902)) ([63b65e6](https://github.com/openfoodfacts/smooth-app/commit/63b65e6f794d983b886eb08d3fbfc24376e90298))
* The wrong theme is used for the Edit Product Page title ([#3805](https://github.com/openfoodfacts/smooth-app/issues/3805)) ([475d228](https://github.com/openfoodfacts/smooth-app/commit/475d228978be12db48600dd5e668de1eea135fba))
* Try/catch the exception that may be raised when changing the flash state ([#3878](https://github.com/openfoodfacts/smooth-app/issues/3878)) ([92e361e](https://github.com/openfoodfacts/smooth-app/commit/92e361e11ec5c8a42d16ab1c2015ac87d93e6a37))
* visual inconsistency in app_settings ([#3818](https://github.com/openfoodfacts/smooth-app/issues/3818)) ([7abb9b9](https://github.com/openfoodfacts/smooth-app/commit/7abb9b9bd3c90002784da392740bab6be4111927))


### 🚀 Features

* 3712 - new mlkit and zxing scanners on flutter 3.7 ([#3767](https://github.com/openfoodfacts/smooth-app/issues/3767)) ([87d9280](https://github.com/openfoodfacts/smooth-app/commit/87d928039c9dfe106373d4794d3c9f44dba5f37b))
* 3765 - "red rectangle" possible side-effect fix ([#3920](https://github.com/openfoodfacts/smooth-app/issues/3920)) ([4634f5b](https://github.com/openfoodfacts/smooth-app/commit/4634f5b2f2c0749a2c7f0eaced7474104eb40539))
* 3765 - now using the "crop_image" package ([#3926](https://github.com/openfoodfacts/smooth-app/issues/3926)) ([2115b8b](https://github.com/openfoodfacts/smooth-app/commit/2115b8b65203985b56bf9a197209c7fd3ffccdc1))
* 3771 - ingredient page now uses the same local/server buttons as gallery ([#3852](https://github.com/openfoodfacts/smooth-app/issues/3852)) ([d2191ee](https://github.com/openfoodfacts/smooth-app/commit/d2191eeda5ea82b9b0517ae786fd95883f06546a))
* 3772 - access to nutrion photo from nutrition page ([#3851](https://github.com/openfoodfacts/smooth-app/issues/3851)) ([d5a4d27](https://github.com/openfoodfacts/smooth-app/commit/d5a4d2796f3312a914c9c975cf238d3959cffe0a))
* 3783 - now using the same padded visor for MLKit and ZXing ([#3848](https://github.com/openfoodfacts/smooth-app/issues/3848)) ([1bb4a47](https://github.com/openfoodfacts/smooth-app/commit/1bb4a474ff27913b7f1e9bf4fe5925ec00f8893e))
* 3863 - multilingual input for product name ([#3890](https://github.com/openfoodfacts/smooth-app/issues/3890)) ([011336f](https://github.com/openfoodfacts/smooth-app/commit/011336f0eb790e1359a89a2949e19dc312d02038))
* 3897 - ingredients and packaging with mulitlingual OCR image+text ([#3911](https://github.com/openfoodfacts/smooth-app/issues/3911)) ([e5bf1cb](https://github.com/openfoodfacts/smooth-app/commit/e5bf1cbc0de7906743f2caea39f142a968b65de3))
* 3897 - mutilingual gallery and swipeable images - read only ([#3917](https://github.com/openfoodfacts/smooth-app/issues/3917)) ([558034f](https://github.com/openfoodfacts/smooth-app/commit/558034fb6fe2d997e0ae7c7c4795c4ee531e4e5c))
* 3897 - no language selector for gallery, only for swipeable page ([#3924](https://github.com/openfoodfacts/smooth-app/issues/3924)) ([a8366fd](https://github.com/openfoodfacts/smooth-app/commit/a8366fd49f2e0fa95860ab726926c37d9dd309aa))
* 3897 - now we display localized images ([#3900](https://github.com/openfoodfacts/smooth-app/issues/3900)) ([9679de7](https://github.com/openfoodfacts/smooth-app/commit/9679de7fda1aa39708c08d94092b3cd88505f8fa))
* add forum link to preferences ([#3839](https://github.com/openfoodfacts/smooth-app/issues/3839)) ([c232320](https://github.com/openfoodfacts/smooth-app/commit/c2323202799673529d88b82e4e8978eb5b084cb5))
* Camera awesome ([#3790](https://github.com/openfoodfacts/smooth-app/issues/3790)) ([5c95929](https://github.com/openfoodfacts/smooth-app/commit/5c959299bc799151646aa7ca9822cffa7c1730a6))
* make nutrient search accentuation insensitive ([#3792](https://github.com/openfoodfacts/smooth-app/issues/3792)) ([cd61afa](https://github.com/openfoodfacts/smooth-app/commit/cd61afac5dfd89f4c33343356c786f5afd980cb5))
* now we can switch the camera in the dev mode ([#3784](https://github.com/openfoodfacts/smooth-app/issues/3784)) ([08fd134](https://github.com/openfoodfacts/smooth-app/commit/08fd1349e62e00827470ee25efcf8a726421d32e))
* Use a "well spaced" text style when there are many lines ([#3825](https://github.com/openfoodfacts/smooth-app/issues/3825)) ([dc6f12f](https://github.com/openfoodfacts/smooth-app/commit/dc6f12f5d94ad4af2f8e13445181621ea3f147b2))


### 🛠 Miscellaneous

* **deps:** bump actions/setup-java from 3.10.0 to 3.11.0 ([#3820](https://github.com/openfoodfacts/smooth-app/issues/3820)) ([1d566cf](https://github.com/openfoodfacts/smooth-app/commit/1d566cff2cf999cf61701c5e762986ca793ae297))
* **deps:** bump crowdin/github-action from 1.7.1 to 1.8.0 ([#3910](https://github.com/openfoodfacts/smooth-app/issues/3910)) ([4e9349c](https://github.com/openfoodfacts/smooth-app/commit/4e9349c5c111703c6c2024ddbb16193036919777))
* **deps:** bump fastlane in /packages/smooth_app/android ([#3881](https://github.com/openfoodfacts/smooth-app/issues/3881)) ([5495561](https://github.com/openfoodfacts/smooth-app/commit/549556182bf91c423f7084bba32ccaa40a29c969))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#3882](https://github.com/openfoodfacts/smooth-app/issues/3882)) ([e010b4e](https://github.com/openfoodfacts/smooth-app/commit/e010b4e572a438a446cae51c9b5387f970ce51b4))
* **deps:** bump fastlane-plugin-flutter_version ([#3799](https://github.com/openfoodfacts/smooth-app/issues/3799)) ([9d2db67](https://github.com/openfoodfacts/smooth-app/commit/9d2db67c795a53218685be89ca527969346eb795))
* **deps:** bump fastlane-plugin-flutter_version ([#3800](https://github.com/openfoodfacts/smooth-app/issues/3800)) ([c7c60ed](https://github.com/openfoodfacts/smooth-app/commit/c7c60ede89b7cdb1143a8570a899100e46c42b30))
* **deps:** bump fastlane-plugin-flutter_version ([#3802](https://github.com/openfoodfacts/smooth-app/issues/3802)) ([eece912](https://github.com/openfoodfacts/smooth-app/commit/eece9121573265509ac036bd0cacec9bb92c5d71))
* **deps:** bump fastlane-plugin-flutter_version ([#3803](https://github.com/openfoodfacts/smooth-app/issues/3803)) ([64a0acc](https://github.com/openfoodfacts/smooth-app/commit/64a0accdb3e531eeabf42d4d93927df23f631686))
* **deps:** bump fastlane-plugin-flutter_version ([#3907](https://github.com/openfoodfacts/smooth-app/issues/3907)) ([1b4aafe](https://github.com/openfoodfacts/smooth-app/commit/1b4aafeaa3d0bc64e120198936aac1f76dd60533))
* **deps:** bump fastlane-plugin-flutter_version ([#3908](https://github.com/openfoodfacts/smooth-app/issues/3908)) ([f5e6fd8](https://github.com/openfoodfacts/smooth-app/commit/f5e6fd8397af21d0634b78a66cd831ca2b728817))
* **deps:** bump fastlane-plugin-flutter_version ([#3927](https://github.com/openfoodfacts/smooth-app/issues/3927)) ([d5c474a](https://github.com/openfoodfacts/smooth-app/commit/d5c474aeb8933f884248f688f6c2186200d00a55))
* **deps:** bump fastlane-plugin-flutter_version ([#3928](https://github.com/openfoodfacts/smooth-app/issues/3928)) ([c74a693](https://github.com/openfoodfacts/smooth-app/commit/c74a693258daafc4bdac0b94aa574fff179def81))
* **deps:** bump peter-evans/create-pull-request from 4 to 5 ([#3849](https://github.com/openfoodfacts/smooth-app/issues/3849)) ([97b05b0](https://github.com/openfoodfacts/smooth-app/commit/97b05b085328d30b384b09601c76da39563ccfe0))
* New Crowdin translations ([#3781](https://github.com/openfoodfacts/smooth-app/issues/3781)) ([7e7a607](https://github.com/openfoodfacts/smooth-app/commit/7e7a60762f4b49d7dbeb4e3b55db2bce200c7d83))
* New Crowdin translations ([#3789](https://github.com/openfoodfacts/smooth-app/issues/3789)) ([989e3ea](https://github.com/openfoodfacts/smooth-app/commit/989e3ea99caf2a0bc823ee145fd355bfa3dcacb1))
* New Crowdin translations ([#3801](https://github.com/openfoodfacts/smooth-app/issues/3801)) ([fa2df18](https://github.com/openfoodfacts/smooth-app/commit/fa2df1861d8366c7b44a881ac138ee8c4cfacb80))
* New Crowdin translations ([#3817](https://github.com/openfoodfacts/smooth-app/issues/3817)) ([23377d9](https://github.com/openfoodfacts/smooth-app/commit/23377d9668de67d0e42a53bdb000aa7d635443c9))
* New Crowdin translations to review and merge ([#3836](https://github.com/openfoodfacts/smooth-app/issues/3836)) ([5fb218f](https://github.com/openfoodfacts/smooth-app/commit/5fb218f6722c39b55ef596ad95f3ec3896878c43))
* ProductQuery.getLanguage() is now not nullable ([#3896](https://github.com/openfoodfacts/smooth-app/issues/3896)) ([d8a5fb5](https://github.com/openfoodfacts/smooth-app/commit/d8a5fb5fbb8b78b6f1b016bfc681d790adc1ba67))
* Shared common scanner ([#3883](https://github.com/openfoodfacts/smooth-app/issues/3883)) ([f7e42c7](https://github.com/openfoodfacts/smooth-app/commit/f7e42c762b97e1ae0ab5c047601535a4c43a9ca6))
* Update README.md for the "Towards 1 million users" project ([#3884](https://github.com/openfoodfacts/smooth-app/issues/3884)) ([179ea63](https://github.com/openfoodfacts/smooth-app/commit/179ea633e5d2ae7fa9462f98d3536c9653a06e17))
* upgraded to off-dart 2.5.0 ([#3876](https://github.com/openfoodfacts/smooth-app/issues/3876)) ([26b456e](https://github.com/openfoodfacts/smooth-app/commit/26b456e2c0334e2f066ae0206426d4a40aa4775d))


### 🤖 Automation

* First step towards F-Droid ([#3922](https://github.com/openfoodfacts/smooth-app/issues/3922)) ([623e306](https://github.com/openfoodfacts/smooth-app/commit/623e30698b9d0efba5ef6e79477ba8cb9f3ee468))
* Return to entrypoint based scanner ([#3874](https://github.com/openfoodfacts/smooth-app/issues/3874)) ([1734a20](https://github.com/openfoodfacts/smooth-app/commit/1734a20381ea6bef43c55803cbeed1ba01de2cc8))
* trying to turbocharge ios build ([04a53b4](https://github.com/openfoodfacts/smooth-app/commit/04a53b49bd486ccd9a6189c387ddbb5c8abb9046))

## [4.6.0](https://github.com/openfoodfacts/smooth-app/compare/v4.5.0...v4.6.0) (2023-03-17)


### 🐛 Bug Fixes

* 3459 - Added a shortcut in app settings to In-app settings ([#3726](https://github.com/openfoodfacts/smooth-app/issues/3726)) ([9113c4a](https://github.com/openfoodfacts/smooth-app/commit/9113c4a09f1278f1d68c93865e0c09a0f097552d))
* 3600 - user may be null for robotoff random questions ([#3758](https://github.com/openfoodfacts/smooth-app/issues/3758)) ([c5871a7](https://github.com/openfoodfacts/smooth-app/commit/c5871a75836babdb4db047d4935b48f732409dd0))
* 3723 - additional tests ([#3737](https://github.com/openfoodfacts/smooth-app/issues/3737)) ([c281395](https://github.com/openfoodfacts/smooth-app/commit/c281395bdc3b0154557015653243799ed43ced13))
* 3724 - Fixed bottom overflowed on the history page in small devices ([#3727](https://github.com/openfoodfacts/smooth-app/issues/3727)) ([f23d60b](https://github.com/openfoodfacts/smooth-app/commit/f23d60be3e984cef709c5cc5a1cc47ccebac6792))
* Clicking outside the suggestion popup should close it ([#3754](https://github.com/openfoodfacts/smooth-app/issues/3754)) ([2b0fe2b](https://github.com/openfoodfacts/smooth-app/commit/2b0fe2b5a8476cd9efa1ed199b8215694d666f4a))


### 🚀 Features

* 3749 - improvements for packaging suggestions ([#3750](https://github.com/openfoodfacts/smooth-app/issues/3750)) ([90a9bc5](https://github.com/openfoodfacts/smooth-app/commit/90a9bc546d5489acf358413bc56a59f7a123527b))
* Allow to share and view lists on web ([#3757](https://github.com/openfoodfacts/smooth-app/issues/3757)) ([777f54c](https://github.com/openfoodfacts/smooth-app/commit/777f54cdf337a8e6470f1c2683e3a23a2bd72dff))
* AMOLED Dark Mode ([#3703](https://github.com/openfoodfacts/smooth-app/issues/3703)) ([0363aff](https://github.com/openfoodfacts/smooth-app/commit/0363affc81ffe03e4ad7e62a7b5b16d7a9d94d14))
* Clearer 'Packaging components' preview and modified the maximum size of the autocomplete tab. ([#3744](https://github.com/openfoodfacts/smooth-app/issues/3744)) ([79e205d](https://github.com/openfoodfacts/smooth-app/commit/79e205d781599f510c5ed8d91cacd838982a0320))
* new localized label 'sep' as separator before colon (especially in French) ([#3753](https://github.com/openfoodfacts/smooth-app/issues/3753)) ([edc2b69](https://github.com/openfoodfacts/smooth-app/commit/edc2b69c42d4b51167b3a050047a20ab66140193))


### 🛠 Miscellaneous

* **deps:** bump crowdin/github-action from 1.7.0 to 1.7.1 ([#3766](https://github.com/openfoodfacts/smooth-app/issues/3766)) ([965113e](https://github.com/openfoodfacts/smooth-app/commit/965113e82317e127cd0b3e04a178c070b45abeb5))
* **deps:** bump fastlane in /packages/smooth_app/android ([#3739](https://github.com/openfoodfacts/smooth-app/issues/3739)) ([77b421c](https://github.com/openfoodfacts/smooth-app/commit/77b421c08831c629bbf686055ca7a4e929c78893))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#3738](https://github.com/openfoodfacts/smooth-app/issues/3738)) ([2ebfe4c](https://github.com/openfoodfacts/smooth-app/commit/2ebfe4cd4ab0ea00222588cf3e3bdbd4d6dcac18))
* **deps:** bump fastlane-plugin-flutter_version ([#3752](https://github.com/openfoodfacts/smooth-app/issues/3752)) ([7b71f58](https://github.com/openfoodfacts/smooth-app/commit/7b71f5827b50f2af737585c3ee6964b299dc973f))
* **deps:** bump fastlane-plugin-flutter_version ([#3759](https://github.com/openfoodfacts/smooth-app/issues/3759)) ([d0aa318](https://github.com/openfoodfacts/smooth-app/commit/d0aa318f5888a8b9a66f60c5fe3b8832fab741cf))
* **deps:** bump fastlane-plugin-flutter_version ([#3760](https://github.com/openfoodfacts/smooth-app/issues/3760)) ([c93f3e4](https://github.com/openfoodfacts/smooth-app/commit/c93f3e4697bb6218ccf472d8d7b46a30bf90d197))
* New Crowdin translations ([#3736](https://github.com/openfoodfacts/smooth-app/issues/3736)) ([9f035b8](https://github.com/openfoodfacts/smooth-app/commit/9f035b8c1dd5b4150b281da9f6b6c2d17c894b9c))
* New Crowdin translations ([#3776](https://github.com/openfoodfacts/smooth-app/issues/3776)) ([1fe5d1b](https://github.com/openfoodfacts/smooth-app/commit/1fe5d1ba4f88c8c68349850312f07c9b28e01d15))
* New Crowdin translations to review and merge ([#3761](https://github.com/openfoodfacts/smooth-app/issues/3761)) ([31df491](https://github.com/openfoodfacts/smooth-app/commit/31df491c72f159b05c77d917ab1d0809ffcc6eb8))
* Track edit events ([#3755](https://github.com/openfoodfacts/smooth-app/issues/3755)) ([cd04400](https://github.com/openfoodfacts/smooth-app/commit/cd04400194d98e8c31d5a579f3e7d753fde8e4ef))
* Trnaslation updated fix of ar and suggestions from translators ([#3763](https://github.com/openfoodfacts/smooth-app/issues/3763)) ([ee831e5](https://github.com/openfoodfacts/smooth-app/commit/ee831e566396cde8707436e0b3aee922774099fa))

## [4.5.0](https://github.com/openfoodfacts/smooth-app/compare/v4.4.0...v4.5.0) (2023-02-23)


### 👷 Refactoring

* Flutter v3.7.0 ([#3642](https://github.com/openfoodfacts/smooth-app/issues/3642)) ([ad7ac77](https://github.com/openfoodfacts/smooth-app/commit/ad7ac7732aa1a3498ddb366ad7aabbb7e2245792))


### 🚀 Features

* 2484 - now when editing we go to the full image with the cropped area on top ([#3658](https://github.com/openfoodfacts/smooth-app/issues/3658)) ([8b38a72](https://github.com/openfoodfacts/smooth-app/commit/8b38a72be74505118f75e56b21929c530fb486aa))
* 3585 - upgrade to flutter 3.7 ([#3666](https://github.com/openfoodfacts/smooth-app/issues/3666)) ([ad46236](https://github.com/openfoodfacts/smooth-app/commit/ad46236bdf77afea18b12cc69b3ee64a6752ee73))
* 3656 - optimized JPEG compression ([#3682](https://github.com/openfoodfacts/smooth-app/issues/3682)) ([0fd2b6b](https://github.com/openfoodfacts/smooth-app/commit/0fd2b6bb8a56c0126cc6e1115e553d331743b379))
* 3656 - privacy compliance for cropped new images ([#3673](https://github.com/openfoodfacts/smooth-app/issues/3673)) ([c9935da](https://github.com/openfoodfacts/smooth-app/commit/c9935da9b6a7b75ffca64f85ce5bf7dc9e81964e))
* 3657 - blue banner on bottom end when in "TEST ENV" ([#3660](https://github.com/openfoodfacts/smooth-app/issues/3660)) ([e9236a4](https://github.com/openfoodfacts/smooth-app/commit/e9236a43a8ee99b47aa1cb3226414f8944979247))
* add copy to clipboard button for email ([#3651](https://github.com/openfoodfacts/smooth-app/issues/3651)) ([3a0e71a](https://github.com/openfoodfacts/smooth-app/commit/3a0e71af094be7a1f83113afc355e48c6e92657f))
* add rate the app link and share the app link in the settings page! ([#3704](https://github.com/openfoodfacts/smooth-app/issues/3704)) ([05fe427](https://github.com/openfoodfacts/smooth-app/commit/05fe4277b72d1029dbdb2539c4ae45fee61ec12a))
* Add undo option when product in list deleted! ([#3648](https://github.com/openfoodfacts/smooth-app/issues/3648)) ([b013a9a](https://github.com/openfoodfacts/smooth-app/commit/b013a9a58374974dae008f81ce15910c2ca53c18))
* added dialog if users click on unselect image button [#2427](https://github.com/openfoodfacts/smooth-app/issues/2427) ([#3707](https://github.com/openfoodfacts/smooth-app/issues/3707)) ([0dd30c4](https://github.com/openfoodfacts/smooth-app/commit/0dd30c4bae256aa17cc9df25b1927a866a91d6c9))
* format sign_up_errors to normal texts instead of HTML format ([#3692](https://github.com/openfoodfacts/smooth-app/issues/3692)) ([86f2200](https://github.com/openfoodfacts/smooth-app/commit/86f22001b8c6b2ce2d8fe6f2d2be4d9ddfc0514a))
* Improve user profile UI ([#3693](https://github.com/openfoodfacts/smooth-app/issues/3693)) ([a2f40d2](https://github.com/openfoodfacts/smooth-app/commit/a2f40d2d14a3b7d01d61d0f2e533b2ae62fbfc70))
* Wrap list names on product page ([#3647](https://github.com/openfoodfacts/smooth-app/issues/3647)) ([bf1fe91](https://github.com/openfoodfacts/smooth-app/commit/bf1fe91bc1a9fad798dce6450338d59acea26d7f))


### 🛠 Miscellaneous

* **deps:** bump actions/setup-java from 3.9.0 to 3.10.0 ([#3681](https://github.com/openfoodfacts/smooth-app/issues/3681)) ([27a18ec](https://github.com/openfoodfacts/smooth-app/commit/27a18ecf37e536bdfd7f8b6a8d52e070e2ccfa0f))
* **deps:** bump crowdin/github-action from 1.6.0 to 1.7.0 ([#3710](https://github.com/openfoodfacts/smooth-app/issues/3710)) ([70bdceb](https://github.com/openfoodfacts/smooth-app/commit/70bdceb84a90d2e4abc7e0e5be576143b76d8439))
* **deps:** bump fastlane in /packages/smooth_app/android ([#3722](https://github.com/openfoodfacts/smooth-app/issues/3722)) ([d0177ea](https://github.com/openfoodfacts/smooth-app/commit/d0177eaf503bea89dabd506ca6a2f0b94a3d2e2d))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#3721](https://github.com/openfoodfacts/smooth-app/issues/3721)) ([36d7824](https://github.com/openfoodfacts/smooth-app/commit/36d7824f9e23bede8c7e54ecb5b2e78c1b609f6f))
* **deps:** bump fastlane-plugin-flutter_version ([#3684](https://github.com/openfoodfacts/smooth-app/issues/3684)) ([f2ede98](https://github.com/openfoodfacts/smooth-app/commit/f2ede98491c66c7eae89b010df080d0fad8e652a))
* **deps:** bump fastlane-plugin-flutter_version ([#3685](https://github.com/openfoodfacts/smooth-app/issues/3685)) ([b5b2854](https://github.com/openfoodfacts/smooth-app/commit/b5b2854cba245efadf410a148c6ef174e06e3525))
* New Crowdin translations ([#3655](https://github.com/openfoodfacts/smooth-app/issues/3655)) ([7a2cb1a](https://github.com/openfoodfacts/smooth-app/commit/7a2cb1af423e65773071d16f63ea4ed62b44effa))
* New Crowdin translations to review and merge ([#3733](https://github.com/openfoodfacts/smooth-app/issues/3733)) ([7b9793b](https://github.com/openfoodfacts/smooth-app/commit/7b9793b62ca3c8bc415dcf9b6b43a2dc1c04f0d6))
* off-dart 2.3.1 and its new sorted suggestions ([#3717](https://github.com/openfoodfacts/smooth-app/issues/3717)) ([e5bf964](https://github.com/openfoodfacts/smooth-app/commit/e5bf964baaa8720a653422e3e9ddd9d6d890cfe9))
* Revert "feat: 3585 - upgrade to flutter 3.7 ([#3666](https://github.com/openfoodfacts/smooth-app/issues/3666))" ([#3702](https://github.com/openfoodfacts/smooth-app/issues/3702)) ([dd0d548](https://github.com/openfoodfacts/smooth-app/commit/dd0d548413e4adee60680c3b49406eeaa129da0d))
* Warning when running out of  main.dart ([#3687](https://github.com/openfoodfacts/smooth-app/issues/3687)) ([ad94f80](https://github.com/openfoodfacts/smooth-app/commit/ad94f80f9318c66dd44e470d5a4a8a6d15d71c52))


### 🐛 Bug Fixes

* 3622 - no autofocus and clean FocusNode management ([#3716](https://github.com/openfoodfacts/smooth-app/issues/3716)) ([87ac56d](https://github.com/openfoodfacts/smooth-app/commit/87ac56d29462cd4a67da2f19a8a37c778b80f18b))
* 3663 - packaging number of units and weight as nums ([#3676](https://github.com/openfoodfacts/smooth-app/issues/3676)) ([b46362e](https://github.com/openfoodfacts/smooth-app/commit/b46362ecd91b1eea1aaac5e306d632ea83a2f7ef))
* 3700 - Fixed widget overflow issues in product editing page ([#3714](https://github.com/openfoodfacts/smooth-app/issues/3714)) ([7159773](https://github.com/openfoodfacts/smooth-app/commit/71597735eac008793dac56c70495861daf6479b3))
* 3723 - now always replaces decimal separator for number format ([#3734](https://github.com/openfoodfacts/smooth-app/issues/3734)) ([fd868c7](https://github.com/openfoodfacts/smooth-app/commit/fd868c7783287c6dd531bf49a0228eaaea018de3))
* checkBox ([#3725](https://github.com/openfoodfacts/smooth-app/issues/3725)) ([1ae50c6](https://github.com/openfoodfacts/smooth-app/commit/1ae50c625fac129a4ae36580529ec1b78e6194b0))
* image edit and not logged-in user ([#3689](https://github.com/openfoodfacts/smooth-app/issues/3689)) ([1c1acd8](https://github.com/openfoodfacts/smooth-app/commit/1c1acd871a88ebb2efc9fe893025d6912ba8c6b5))
* move usermanagementProvider after if check! ([#3698](https://github.com/openfoodfacts/smooth-app/issues/3698)) ([7143c3f](https://github.com/openfoodfacts/smooth-app/commit/7143c3ff349108774b48f036ed6d658caeeb1917))
* revamp the signup prompt ([#3709](https://github.com/openfoodfacts/smooth-app/issues/3709)) ([070b258](https://github.com/openfoodfacts/smooth-app/commit/070b25830cce69d4fbbf5396a1d5f4bde8b9dc12))
* search should be scan ([#3695](https://github.com/openfoodfacts/smooth-app/issues/3695)) ([eb8da25](https://github.com/openfoodfacts/smooth-app/commit/eb8da25acb6de2fc192cd83b3890a914f665c157))
* using OpenFoodAPIConfiguration uuid ([#3675](https://github.com/openfoodfacts/smooth-app/issues/3675)) ([675911f](https://github.com/openfoodfacts/smooth-app/commit/675911f2130fd51bb5a8b5f757bbb6c84c98ea4b))
* Webview ([#3688](https://github.com/openfoodfacts/smooth-app/issues/3688)) ([6588b0b](https://github.com/openfoodfacts/smooth-app/commit/6588b0b2236c57412af90af4ce7eaee69d180d29))

## [4.4.0](https://github.com/openfoodfacts/smooth-app/compare/v4.3.0...v4.4.0) (2023-01-29)


### 🚀 Features

* 2424 - new "select existing images" button ([#3641](https://github.com/openfoodfacts/smooth-app/issues/3641)) ([7121b0e](https://github.com/openfoodfacts/smooth-app/commit/7121b0e78e8edce5c27f056e30f42a44a47e7a53))
* 2427 - added "unselect image" button ([#3618](https://github.com/openfoodfacts/smooth-app/issues/3618)) ([153c53a](https://github.com/openfoodfacts/smooth-app/commit/153c53a4a58a9fde81c74a6fcb95895145890f43))
* 3621 - changed icon for null "is packaging complete?" bool ([#3625](https://github.com/openfoodfacts/smooth-app/issues/3625)) ([b5d13e7](https://github.com/openfoodfacts/smooth-app/commit/b5d13e7ee0b2ba3c559efbcc5f958a53e083f6f6))
* 3623 - changed icon for "packaging components" ([#3624](https://github.com/openfoodfacts/smooth-app/issues/3624)) ([8065f63](https://github.com/openfoodfacts/smooth-app/commit/8065f630190e57ef4dcbc304ce89a4a0e037801e))


### 🐛 Bug Fixes

* 3445 - correct check in nutriments are populated ([#3613](https://github.com/openfoodfacts/smooth-app/issues/3613)) ([a26982f](https://github.com/openfoodfacts/smooth-app/commit/a26982f75de25aa5e758e33144bbc46da2618c57))
* 3606 - much faster "confirm image upload" action ([#3611](https://github.com/openfoodfacts/smooth-app/issues/3611)) ([2ef0a5e](https://github.com/openfoodfacts/smooth-app/commit/2ef0a5ec88a3e9ce7831b6d2b07bbca298ac7403))
* 3620 - bigger touch area for crop, and touchable border ([#3632](https://github.com/openfoodfacts/smooth-app/issues/3632)) ([eca055d](https://github.com/openfoodfacts/smooth-app/commit/eca055d13133893ab31586aaecbf7361c58849e4))
* alternate color between packaging components ([#3619](https://github.com/openfoodfacts/smooth-app/issues/3619)) ([68f7d86](https://github.com/openfoodfacts/smooth-app/commit/68f7d864aa81d3494ce2948f78c66f87e174ce20))
* Email permission on android ([#3649](https://github.com/openfoodfacts/smooth-app/issues/3649)) ([79c6ad7](https://github.com/openfoodfacts/smooth-app/commit/79c6ad7f0174c8f1e2d1345e06efd31e3005033f))


### 🛠 Miscellaneous

* **deps:** bump crowdin/github-action from 1.5.3 to 1.6.0 ([#3643](https://github.com/openfoodfacts/smooth-app/issues/3643)) ([1dbf3b5](https://github.com/openfoodfacts/smooth-app/commit/1dbf3b5ea0a48dd51ef3ff4311f6733163e5e15c))
* New Crowdin translations ([#3609](https://github.com/openfoodfacts/smooth-app/issues/3609)) ([9c2e384](https://github.com/openfoodfacts/smooth-app/commit/9c2e384e38785e76c3fc26eca4ae0d67aea1a7a6))
* New Crowdin translations ([#3614](https://github.com/openfoodfacts/smooth-app/issues/3614)) ([20c6e66](https://github.com/openfoodfacts/smooth-app/commit/20c6e667934628f500203066fd81e7e91423e8c9))
* New Crowdin translations ([#3628](https://github.com/openfoodfacts/smooth-app/issues/3628)) ([2703069](https://github.com/openfoodfacts/smooth-app/commit/2703069a1ab8da63b33e71168db5752c70636a4c))
* New Crowdin translations ([#3636](https://github.com/openfoodfacts/smooth-app/issues/3636)) ([6c84bdd](https://github.com/openfoodfacts/smooth-app/commit/6c84bddf348c145f25eb5da7d944abfc6bd27594))
* New Crowdin translations ([#3646](https://github.com/openfoodfacts/smooth-app/issues/3646)) ([236296f](https://github.com/openfoodfacts/smooth-app/commit/236296f5e8b84abcd17866e5108ea61dcbf65e1c))
* New Crowdin translations ([#3650](https://github.com/openfoodfacts/smooth-app/issues/3650)) ([4fe6b50](https://github.com/openfoodfacts/smooth-app/commit/4fe6b5043fb8ed5e71e32c694223d55c7774c3b5))

## [4.3.0](https://github.com/openfoodfacts/smooth-app/compare/v4.2.1...v4.3.0) (2023-01-21)


### 👷 Refactoring

* Simpler project structure ([#3555](https://github.com/openfoodfacts/smooth-app/issues/3555)) ([199e27e](https://github.com/openfoodfacts/smooth-app/commit/199e27e47ec3f31746f1ce5e6bfd60bf969c2836))


### 🤖 Automation

* autolabel background tasks changes ([a997e58](https://github.com/openfoodfacts/smooth-app/commit/a997e58ba3d6910fea560be7212706ee9f36817e))
* autolabel packaging edition ([3e9031c](https://github.com/openfoodfacts/smooth-app/commit/3e9031c0553c33169e65e93c94a03fcaf7c3f0d9))
* Fix postsubmit & iOS release ([#3558](https://github.com/openfoodfacts/smooth-app/issues/3558)) ([380d808](https://github.com/openfoodfacts/smooth-app/commit/380d808b987ab46d3e0442538372321c364ac87b))
* labeler addition for packaging ([0c075c6](https://github.com/openfoodfacts/smooth-app/commit/0c075c67cc913916537a453c7fc174bae72cb23c))


### 🛠 Miscellaneous

* **deps:** bump actions/setup-java from 3.6.0 to 3.9.0 ([#3441](https://github.com/openfoodfacts/smooth-app/issues/3441)) ([8bbc3fe](https://github.com/openfoodfacts/smooth-app/commit/8bbc3fe46e842043c08e678692f0e939bc85786a))
* **deps:** bump crowdin/github-action from 1.5.2 to 1.5.3 ([#3589](https://github.com/openfoodfacts/smooth-app/issues/3589)) ([1e784f7](https://github.com/openfoodfacts/smooth-app/commit/1e784f7f3811882be953728aa20ad594231459a2))
* **deps:** bump fastlane-plugin-flutter_version ([#3583](https://github.com/openfoodfacts/smooth-app/issues/3583)) ([c0cda23](https://github.com/openfoodfacts/smooth-app/commit/c0cda23d4022260fb8dac6cb6f40ef81cda50553))
* **deps:** bump fastlane-plugin-flutter_version ([#3584](https://github.com/openfoodfacts/smooth-app/issues/3584)) ([ed1cecd](https://github.com/openfoodfacts/smooth-app/commit/ed1cecd1b9c94eafbef4a673f5d4a2dcd88ede42))
* New Crowdin translations ([#3545](https://github.com/openfoodfacts/smooth-app/issues/3545)) ([c81d4ba](https://github.com/openfoodfacts/smooth-app/commit/c81d4baac1a9c48113cb8160401a7e17a400ec7d))
* New Crowdin translations ([#3553](https://github.com/openfoodfacts/smooth-app/issues/3553)) ([8c2dbc0](https://github.com/openfoodfacts/smooth-app/commit/8c2dbc06b8629009017b0c1ff2dafbb4b148b033))
* New Crowdin translations ([#3572](https://github.com/openfoodfacts/smooth-app/issues/3572)) ([66cdbf2](https://github.com/openfoodfacts/smooth-app/commit/66cdbf22e13cbc54d9bb1e4373392447e55d78c0))
* New Crowdin translations ([#3586](https://github.com/openfoodfacts/smooth-app/issues/3586)) ([8b10ca8](https://github.com/openfoodfacts/smooth-app/commit/8b10ca86724516a15ba46a7c945c2caf4db25439))
* New Crowdin translations ([#3596](https://github.com/openfoodfacts/smooth-app/issues/3596)) ([02cf179](https://github.com/openfoodfacts/smooth-app/commit/02cf1795701c09f96fadb4426278934cc9e8c5f7))
* New Crowdin translations ([#3598](https://github.com/openfoodfacts/smooth-app/issues/3598)) ([2f4d770](https://github.com/openfoodfacts/smooth-app/commit/2f4d770cafc591b57b509aabf8099c0b75201142))
* New Crowdin translations ([#3604](https://github.com/openfoodfacts/smooth-app/issues/3604)) ([ec6c28e](https://github.com/openfoodfacts/smooth-app/commit/ec6c28e768ae55c8df5ab49c445e42d80e919b39))


### 🚀 Features

* 3526 - add OTHER picture from product gallery ([#3544](https://github.com/openfoodfacts/smooth-app/issues/3544)) ([46056bc](https://github.com/openfoodfacts/smooth-app/commit/46056bcc5153b5806b4638b55a5c8fc47b5b1bbd))
* 3526 - added "add extra photo" button for both edit packaging pages ([#3560](https://github.com/openfoodfacts/smooth-app/issues/3560)) ([9f93cee](https://github.com/openfoodfacts/smooth-app/commit/9f93cee027acd256929dc0f230258709358f2523))
* 3565 - badge on bottom bar about background tasks and access to list ([#3567](https://github.com/openfoodfacts/smooth-app/issues/3567)) ([e5e6eab](https://github.com/openfoodfacts/smooth-app/commit/e5e6eab0871592e44310d07522491f554caa11be))
* 3577 - "clear" button for packaging component text fields ([#3605](https://github.com/openfoodfacts/smooth-app/issues/3605)) ([25f7e71](https://github.com/openfoodfacts/smooth-app/commit/25f7e717676d7c9151e16c36eb1da28da8c3e6f6))
* 3594 - expand/collapse for packagings components ([#3597](https://github.com/openfoodfacts/smooth-app/issues/3597)) ([05fd0cc](https://github.com/openfoodfacts/smooth-app/commit/05fd0cc01c0388422c25cb0451aba1cf887929a4))
* add trobleshooting section ([#3587](https://github.com/openfoodfacts/smooth-app/issues/3587)) ([9622b7d](https://github.com/openfoodfacts/smooth-app/commit/9622b7d9e4d01245d0b45d0a25a828f0b0a99886))
* added feedback form links ([#3487](https://github.com/openfoodfacts/smooth-app/issues/3487)) ([c607be9](https://github.com/openfoodfacts/smooth-app/commit/c607be95b0edbd17d16e36a1202343e43856dab1))
* make "start scanning" a button ([21dfb29](https://github.com/openfoodfacts/smooth-app/commit/21dfb297ffd0ac85510ca6258a14e79647877004))


### 🐛 Bug Fixes

* 3447 fab appearing in start scanning page ([#3550](https://github.com/openfoodfacts/smooth-app/issues/3550)) ([3291201](https://github.com/openfoodfacts/smooth-app/commit/3291201b69ad475ecb62603c3488aaf61e6ae196))
* 3494 pop dialog navigator properly ([#3528](https://github.com/openfoodfacts/smooth-app/issues/3528)) ([a5949dc](https://github.com/openfoodfacts/smooth-app/commit/a5949dcee44550e572340ad24d2c94128a50b9aa))
* 3529 - fixed the too strong link between product data and edit pages ([#3561](https://github.com/openfoodfacts/smooth-app/issues/3561)) ([0af3c68](https://github.com/openfoodfacts/smooth-app/commit/0af3c6803eebb1c0440beaf80b8aecda75e32292))
* 3533 - added a "stamp" to background tasks, to identify similar tasks ([#3548](https://github.com/openfoodfacts/smooth-app/issues/3548)) ([8835f86](https://github.com/openfoodfacts/smooth-app/commit/8835f864ecedb07db57fb4273e8709d7f5256ae3))
* 3534 - upgraded off-dart for user-agent fix ([#3559](https://github.com/openfoodfacts/smooth-app/issues/3559)) ([e67c257](https://github.com/openfoodfacts/smooth-app/commit/e67c2574430a649e87099fcc887e935ab26ee617))
* 3535 - crop tools are no longer on top of the image ([#3543](https://github.com/openfoodfacts/smooth-app/issues/3543)) ([f0ccf1d](https://github.com/openfoodfacts/smooth-app/commit/f0ccf1dec0e71c66e96de7d5778cd4d9be804199))
* 3535 - padding added to crop tool ([#3551](https://github.com/openfoodfacts/smooth-app/issues/3551)) ([3d142f4](https://github.com/openfoodfacts/smooth-app/commit/3d142f4bbec43deba031440d8bcf20c08d0b0562))
* 3570 - background task order is now respected ([#3591](https://github.com/openfoodfacts/smooth-app/issues/3591)) ([5b326cc](https://github.com/openfoodfacts/smooth-app/commit/5b326cc34c9955977622682b3ffd8f877ce4a6b8))
* 3581 - descriptions and hints for all packaging components ([#3588](https://github.com/openfoodfacts/smooth-app/issues/3588)) ([9c73b0e](https://github.com/openfoodfacts/smooth-app/commit/9c73b0ee0553e15463ee049dec3cfb6e51f7bc99))
* 3590 - if the image was already uploaded we select it ([#3592](https://github.com/openfoodfacts/smooth-app/issues/3592)) ([03164a8](https://github.com/openfoodfacts/smooth-app/commit/03164a8acecb8e7923a151da4e1f3e6bed37f99d))
* 3602 - pending background task back to dev mode; better wording ([#3603](https://github.com/openfoodfacts/smooth-app/issues/3603)) ([4ff4953](https://github.com/openfoodfacts/smooth-app/commit/4ff4953e0cd3aba6e4a7150c4d10f32efd6d9d43))
* issue website link overflow ([#3607](https://github.com/openfoodfacts/smooth-app/issues/3607)) ([db3aaa3](https://github.com/openfoodfacts/smooth-app/commit/db3aaa39bea0867b8ae9fc35411b864136729bf8))
* String of only whitespaces considered as name ([#3593](https://github.com/openfoodfacts/smooth-app/issues/3593)) ([7031c05](https://github.com/openfoodfacts/smooth-app/commit/7031c054da99346b7c55f61025695c243dfbb0ed))
* update French translation ([92ae0db](https://github.com/openfoodfacts/smooth-app/commit/92ae0db2eb48579c7073948ab68ef2effb1631be))

## [4.2.1](https://github.com/openfoodfacts/smooth-app/compare/v4.2.0...v4.2.1) (2023-01-06)


### 🛠 Miscellaneous

* New Crowdin translations ([#3531](https://github.com/openfoodfacts/smooth-app/issues/3531)) ([984fa73](https://github.com/openfoodfacts/smooth-app/commit/984fa7343526e6fc87f4ad7f5af5557cd1720f7e))


### 🤖 Automation

* fix failing CI ([62f7769](https://github.com/openfoodfacts/smooth-app/commit/62f7769a36e87cc62979dc01ddd408ea0877d6db))


### 🐛 Bug Fixes

* [#3536](https://github.com/openfoodfacts/smooth-app/issues/3536) don't force entry into edit screen on card tap ([#3540](https://github.com/openfoodfacts/smooth-app/issues/3540)) ([f39de2a](https://github.com/openfoodfacts/smooth-app/commit/f39de2aac37c60a133ec8d098e0e06f01c41ddac))
* 3533 - using a not temporary directory for images to be uploaded ([#3539](https://github.com/openfoodfacts/smooth-app/issues/3539)) ([1190474](https://github.com/openfoodfacts/smooth-app/commit/1190474c9b28a995047c12e2465de75c19d02019))

## [4.2.0](https://github.com/openfoodfacts/smooth-app/compare/v4.1.0...v4.2.0) (2023-01-05)


### 📖 Documentation

* figma link in README ([#3406](https://github.com/openfoodfacts/smooth-app/issues/3406)) ([100ef0c](https://github.com/openfoodfacts/smooth-app/commit/100ef0ce3225c4d9b3afe135c2df36e080f013ef))
* finish refactoring README ([#3407](https://github.com/openfoodfacts/smooth-app/issues/3407)) ([b4c391f](https://github.com/openfoodfacts/smooth-app/commit/b4c391fac407980385e1f33b335677b9f1bfc691))
* update iOS release and re-add code documentation ([#3384](https://github.com/openfoodfacts/smooth-app/issues/3384)) ([64ebf44](https://github.com/openfoodfacts/smooth-app/commit/64ebf44feef9861fc8fd19e235d3ea6ad838c0ea))


### 🤖 Automation

* add issues to packaging GitHub Project ([#3476](https://github.com/openfoodfacts/smooth-app/issues/3476)) ([83fee90](https://github.com/openfoodfacts/smooth-app/commit/83fee900a44eb2ae829d03bdbd0dd019178f7341))
* dependabot everywhere ([9ab9f0a](https://github.com/openfoodfacts/smooth-app/commit/9ab9f0a8baea4afca86a81cb3a8670cb1fe6f878))
* fix: release please ([#3421](https://github.com/openfoodfacts/smooth-app/issues/3421)) ([bc9eb99](https://github.com/openfoodfacts/smooth-app/commit/bc9eb9953cee456140ada5bd1f95669588726ed0))
* product scan carousel labeler fix ([#3432](https://github.com/openfoodfacts/smooth-app/issues/3432)) ([c5f69f4](https://github.com/openfoodfacts/smooth-app/commit/c5f69f41721cb274fcb8bd80db267c0b369668af))
* Show flavour in about this app and sentry ([#3429](https://github.com/openfoodfacts/smooth-app/issues/3429)) ([a35b7db](https://github.com/openfoodfacts/smooth-app/commit/a35b7db371a824cff573a792a1ebecda21b50b3b))
* Upgrade ruby + bundler ([#3485](https://github.com/openfoodfacts/smooth-app/issues/3485)) ([fb1ae97](https://github.com/openfoodfacts/smooth-app/commit/fb1ae97585a358c8add232ddc061ab4523cd9fa1))


### 👷 Refactoring

* integrating off-dart 1.30.1 ([#3471](https://github.com/openfoodfacts/smooth-app/issues/3471)) ([390f859](https://github.com/openfoodfacts/smooth-app/commit/390f859782d542a2c8d0ad4079731fcd643be5f5))
* upgrade to off-dart 2.0.0 ([#3495](https://github.com/openfoodfacts/smooth-app/issues/3495)) ([7e861f5](https://github.com/openfoodfacts/smooth-app/commit/7e861f569ebe91d5580b794566c25b81e0a0e513))


### 🚀 Features

* 3332 - refactored the new crop page UI and added a camera ([#3402](https://github.com/openfoodfacts/smooth-app/issues/3402)) ([d3aea55](https://github.com/openfoodfacts/smooth-app/commit/d3aea55ce281da32fde8e83cd2236e098ed7e64b))
* 3418 - 7 new KP action handled ([#3510](https://github.com/openfoodfacts/smooth-app/issues/3510)) ([6321df0](https://github.com/openfoodfacts/smooth-app/commit/6321df0ce92f1a5512f1988b81c6465e3be427f4))
* 3430 - new packagings edit page based on api v3 ([#3475](https://github.com/openfoodfacts/smooth-app/issues/3475)) ([09a982a](https://github.com/openfoodfacts/smooth-app/commit/09a982a1f17798577e96fbbb7ead8e1e79ea6a10))
* 3493 - structured packagings +quantity +weight and localized ([#3500](https://github.com/openfoodfacts/smooth-app/issues/3500)) ([9631da6](https://github.com/openfoodfacts/smooth-app/commit/9631da6426d0d5dbd2d9fc1893e6393e5c37dd31))
* 3505 - packagingsComplete toggle and packagings edit bug fixes ([#3513](https://github.com/openfoodfacts/smooth-app/issues/3513)) ([994078b](https://github.com/openfoodfacts/smooth-app/commit/994078bef15b79eccdea5854631321f858132bc9))
* 3507 - added mandatory icons and optional hints to packagings ([#3514](https://github.com/openfoodfacts/smooth-app/issues/3514)) ([3cf4534](https://github.com/openfoodfacts/smooth-app/commit/3cf45349605972bae9bcb5f026f3c7f765c3ffbf))
* 3507 - full-line text fields ([#3515](https://github.com/openfoodfacts/smooth-app/issues/3515)) ([01348a3](https://github.com/openfoodfacts/smooth-app/commit/01348a3cd59343c97fdb1871a97e5fafe8343396))
* Add all scanned products to list ([#3401](https://github.com/openfoodfacts/smooth-app/issues/3401)) ([1cce8cc](https://github.com/openfoodfacts/smooth-app/commit/1cce8cce073642e11451709a714d1b9aa274a74f))
* Added compare floating button ([#3497](https://github.com/openfoodfacts/smooth-app/issues/3497)) ([8ea6ff3](https://github.com/openfoodfacts/smooth-app/commit/8ea6ff347a57628bbe1f6bb0c2edb7471874ed02))
* improved app rating flow ([#3439](https://github.com/openfoodfacts/smooth-app/issues/3439)) ([9c9b93b](https://github.com/openfoodfacts/smooth-app/commit/9c9b93bfdb830b96d9a2ccceb1ee06ea5349b92d))
* web account deletion ([#3416](https://github.com/openfoodfacts/smooth-app/issues/3416)) ([61d9f39](https://github.com/openfoodfacts/smooth-app/commit/61d9f39ae0dc2bf8cf972d68ae025ecaf0019cc3))


### 🛠 Miscellaneous

* Add dev mode setting to add cards to the scanner ([#3400](https://github.com/openfoodfacts/smooth-app/issues/3400)) ([4a3b1a9](https://github.com/openfoodfacts/smooth-app/commit/4a3b1a90b4f50e0bf0b8bf34a9db331ccd5d843a))
* **deps:** bump actions/setup-java from 3.6.0 to 3.7.0 ([#3396](https://github.com/openfoodfacts/smooth-app/issues/3396)) ([89e0292](https://github.com/openfoodfacts/smooth-app/commit/89e029298e48ef98e6fc895db990976bf448f601))
* **deps:** bump crowdin/github-action from 1.5.1 to 1.5.2 ([#3437](https://github.com/openfoodfacts/smooth-app/issues/3437)) ([d0bbf63](https://github.com/openfoodfacts/smooth-app/commit/d0bbf6363fad4c90bb5631a1254f557ddc92810d))
* **deps:** bump toshimaru/auto-author-assign from 1.6.1 to 1.6.2 ([#3508](https://github.com/openfoodfacts/smooth-app/issues/3508)) ([bd3f7b8](https://github.com/openfoodfacts/smooth-app/commit/bd3f7b8ee50e29f8a223fa40d1ef6c1238ef6ac4))
* Dev mode cleanup ([#3452](https://github.com/openfoodfacts/smooth-app/issues/3452)) ([48745c8](https://github.com/openfoodfacts/smooth-app/commit/48745c8afda178a901c243eba57cce04aa191157))
* New Crowdin translations ([#3379](https://github.com/openfoodfacts/smooth-app/issues/3379)) ([80b7d33](https://github.com/openfoodfacts/smooth-app/commit/80b7d33e1fe7427a526cf11bcb39a5db484d5807))
* New Crowdin translations ([#3408](https://github.com/openfoodfacts/smooth-app/issues/3408)) ([282884a](https://github.com/openfoodfacts/smooth-app/commit/282884a6a6d1707c950ff4e1ee4210e4588620dc))
* New Crowdin translations ([#3425](https://github.com/openfoodfacts/smooth-app/issues/3425)) ([fbab382](https://github.com/openfoodfacts/smooth-app/commit/fbab382c5e1ac25453741b69419006a602a80d30))
* New Crowdin translations ([#3428](https://github.com/openfoodfacts/smooth-app/issues/3428)) ([3aace41](https://github.com/openfoodfacts/smooth-app/commit/3aace41a01b61bbe09632f2bb93e4b0c012bc78a))
* New Crowdin translations ([#3433](https://github.com/openfoodfacts/smooth-app/issues/3433)) ([69f902e](https://github.com/openfoodfacts/smooth-app/commit/69f902e3f15b63fd95abcb8100297f95030806bc))
* New Crowdin translations ([#3434](https://github.com/openfoodfacts/smooth-app/issues/3434)) ([623bdf6](https://github.com/openfoodfacts/smooth-app/commit/623bdf6d8fa74f4050e9da377ed41415b7ae7fd3))
* New Crowdin translations ([#3438](https://github.com/openfoodfacts/smooth-app/issues/3438)) ([a0b2e46](https://github.com/openfoodfacts/smooth-app/commit/a0b2e4626223ce2011aaa5af3821feb316857e0e))
* New Crowdin translations ([#3440](https://github.com/openfoodfacts/smooth-app/issues/3440)) ([d7b65ec](https://github.com/openfoodfacts/smooth-app/commit/d7b65ecf0f92d0193c4afaee13a51830129787ae))
* New Crowdin translations ([#3442](https://github.com/openfoodfacts/smooth-app/issues/3442)) ([7b79612](https://github.com/openfoodfacts/smooth-app/commit/7b796125997283151cd8082c9f24842aca6ab05d))
* New Crowdin translations ([#3443](https://github.com/openfoodfacts/smooth-app/issues/3443)) ([7b2930f](https://github.com/openfoodfacts/smooth-app/commit/7b2930fe321ae680ab728354962a2f341a2826cc))
* New Crowdin translations ([#3444](https://github.com/openfoodfacts/smooth-app/issues/3444)) ([c7034d7](https://github.com/openfoodfacts/smooth-app/commit/c7034d713908b842d47ffdbbd21778b5e516b106))
* New Crowdin translations ([#3463](https://github.com/openfoodfacts/smooth-app/issues/3463)) ([cdac439](https://github.com/openfoodfacts/smooth-app/commit/cdac439af4b64bfb6f5811295bc12b4d18aa5b17))
* New Crowdin translations ([#3463](https://github.com/openfoodfacts/smooth-app/issues/3463)) ([22dbc4c](https://github.com/openfoodfacts/smooth-app/commit/22dbc4c17bddc965f04dadb9ac128d529e4ec6d6))
* New Crowdin translations ([#3467](https://github.com/openfoodfacts/smooth-app/issues/3467)) ([aafd4a1](https://github.com/openfoodfacts/smooth-app/commit/aafd4a11cfd733e4bc42498117263efbacbc0c5f))
* New Crowdin translations ([#3468](https://github.com/openfoodfacts/smooth-app/issues/3468)) ([9631bf6](https://github.com/openfoodfacts/smooth-app/commit/9631bf6d3604047690ce4a796641cf650e00b644))
* New Crowdin translations ([#3472](https://github.com/openfoodfacts/smooth-app/issues/3472)) ([2ffe6f8](https://github.com/openfoodfacts/smooth-app/commit/2ffe6f8c31e6a004c565f6f7d3d76f929faa65b5))
* New Crowdin translations ([#3492](https://github.com/openfoodfacts/smooth-app/issues/3492)) ([36dfa32](https://github.com/openfoodfacts/smooth-app/commit/36dfa322b6b2bba955a3f4b693bbeb2dcb659109))
* New Crowdin translations ([#3501](https://github.com/openfoodfacts/smooth-app/issues/3501)) ([d6933ce](https://github.com/openfoodfacts/smooth-app/commit/d6933cec4c98cec18ad504831f6db699c7fd073c))
* New Crowdin translations ([#3518](https://github.com/openfoodfacts/smooth-app/issues/3518)) ([fb4980d](https://github.com/openfoodfacts/smooth-app/commit/fb4980dcca01c2e31ad342faa3a5d75acccd0864))
* New Crowdin translations to review and merge ([#3511](https://github.com/openfoodfacts/smooth-app/issues/3511)) ([d54c0e8](https://github.com/openfoodfacts/smooth-app/commit/d54c0e8326ec72c72b52927208f3b3b259cb8f81))
* Update assets ([#3382](https://github.com/openfoodfacts/smooth-app/issues/3382)) ([cf3ce7f](https://github.com/openfoodfacts/smooth-app/commit/cf3ce7fed17819b304b2f9e75ff6d42e4fd3ba04))


### 🐛 Bug Fixes

* 3387 - energy and energyKJ confusion fix ([#3399](https://github.com/openfoodfacts/smooth-app/issues/3399)) ([eb2a6aa](https://github.com/openfoodfacts/smooth-app/commit/eb2a6aa6da637ff42e6d22ee615c146c8657e7fa))
* 3393 [Image cropper] The AppBar title is weirdly centered ([#3405](https://github.com/openfoodfacts/smooth-app/issues/3405)) ([0c247f4](https://github.com/openfoodfacts/smooth-app/commit/0c247f452f8e2c6729f860c6d7bfa4fc1f4cce50))
* 3394 The cross to close product wrong alignment ([#3409](https://github.com/openfoodfacts/smooth-app/issues/3409)) ([98b5fab](https://github.com/openfoodfacts/smooth-app/commit/98b5fab8bc7c4f84d98ae4878fef7a08798423cd))
* 3417 The tagline blinks in the app language, then goes back to English ([#3426](https://github.com/openfoodfacts/smooth-app/issues/3426)) ([1301896](https://github.com/openfoodfacts/smooth-app/commit/1301896fbaad2157d7fd84419e96f4ddd8df5f17))
* 3490 - check the Status of picture uploads ([#3517](https://github.com/openfoodfacts/smooth-app/issues/3517)) ([01b4fbf](https://github.com/openfoodfacts/smooth-app/commit/01b4fbf25b18c6101f1f9c2208165be25b29e670))
* 3490 - now accepting not cropped new pictures ([#3524](https://github.com/openfoodfacts/smooth-app/issues/3524)) ([fac9afe](https://github.com/openfoodfacts/smooth-app/commit/fac9afe7154776c17c4bbb63eaffe4d583e56ed7))
* 3490 - verbose debug when cropping and saving a pic ([#3519](https://github.com/openfoodfacts/smooth-app/issues/3519)) ([bdca5d4](https://github.com/openfoodfacts/smooth-app/commit/bdca5d4cf45858d4b800c37d69f31e65569816bd))
* 3504 - different colors for dark/light in structured packagings page ([#3509](https://github.com/openfoodfacts/smooth-app/issues/3509)) ([aa20516](https://github.com/openfoodfacts/smooth-app/commit/aa205169787ddce3f1434c55f1e54ffe23df7a9e))
* 3516 - standardized the "do you want to save" dialog? ([#3520](https://github.com/openfoodfacts/smooth-app/issues/3520)) ([d61ca4b](https://github.com/openfoodfacts/smooth-app/commit/d61ca4b646acd461403f8701afa2d7711ae041be))
* Edit page not accessible on hebrew ([#3453](https://github.com/openfoodfacts/smooth-app/issues/3453)) ([5f824c6](https://github.com/openfoodfacts/smooth-app/commit/5f824c6127b2e288ca13cf833b980a55a23cc724))
* fix-release-please ([#3525](https://github.com/openfoodfacts/smooth-app/issues/3525)) ([4c806f0](https://github.com/openfoodfacts/smooth-app/commit/4c806f0fe408c5c0b08bf3d3d97cb67ea0518a59))
* fixing a few strings ([#3502](https://github.com/openfoodfacts/smooth-app/issues/3502)) ([c6a471d](https://github.com/openfoodfacts/smooth-app/commit/c6a471d3f9ac0b6e7be31eaccd88bb43a6777b59))
* French translations hotfix ([f528b31](https://github.com/openfoodfacts/smooth-app/commit/f528b3154092fa9f471bff4a924fe7e2462c7f87))
* java-360 after dependabot upgrade ([#3413](https://github.com/openfoodfacts/smooth-app/issues/3413)) ([7f0b0d3](https://github.com/openfoodfacts/smooth-app/commit/7f0b0d3d0eb9ce7b9351ab25a26be5f28da911bd))
* Language code usage ([#3450](https://github.com/openfoodfacts/smooth-app/issues/3450)) ([d6dc91d](https://github.com/openfoodfacts/smooth-app/commit/d6dc91d0b71f0e3da3d78143cb6f4fee9aa025c8))
* New product added to history ([#3446](https://github.com/openfoodfacts/smooth-app/issues/3446)) ([07d1f87](https://github.com/openfoodfacts/smooth-app/commit/07d1f87fd0ab3fc203a8da5adece7d63bc071544))
* Prevent edit of perfect product on onboarding ([#3489](https://github.com/openfoodfacts/smooth-app/issues/3489)) ([6d05366](https://github.com/openfoodfacts/smooth-app/commit/6d053667a0189b76a82a91cb8f3987694e5e1cb8))
* Provider used after beeing disposed in multi edit page ([#3454](https://github.com/openfoodfacts/smooth-app/issues/3454)) ([9989120](https://github.com/openfoodfacts/smooth-app/commit/9989120597591701d202dd89c72d87157fd19e92))
* Save userId insted of user email ([#3499](https://github.com/openfoodfacts/smooth-app/issues/3499)) ([b60ce32](https://github.com/openfoodfacts/smooth-app/commit/b60ce3253748e85a61a24aee141641cae8ffe1f6))
* wording fixes ([#3512](https://github.com/openfoodfacts/smooth-app/issues/3512)) ([9f00072](https://github.com/openfoodfacts/smooth-app/commit/9f000726f9e48d3a42775ab1c2680883fe13a802))

## [4.1.0](https://github.com/openfoodfacts/smooth-app/compare/v4.0.0...v4.1.0) (2022-11-26)


### 🤖 Automation

* Upload ml kit apk to github release ([#3330](https://github.com/openfoodfacts/smooth-app/issues/3330)) ([b0b52c5](https://github.com/openfoodfacts/smooth-app/commit/b0b52c5fdc210a761454cc1eee87c0d53578c210))


### 🐛 Bug Fixes

* [#3018](https://github.com/openfoodfacts/smooth-app/issues/3018) - minor step for background tasks ([#3302](https://github.com/openfoodfacts/smooth-app/issues/3302)) ([316272e](https://github.com/openfoodfacts/smooth-app/commit/316272e2f7431d97e4ca343bdac4ef03954b1b43))
* 2255 - safer setState call after async code ([#3345](https://github.com/openfoodfacts/smooth-app/issues/3345)) ([dd65222](https://github.com/openfoodfacts/smooth-app/commit/dd65222664f3306e2126bfd633ed0536d9552d48))
* 3018 - immediate local and server refresh for details (temporary) ([#3308](https://github.com/openfoodfacts/smooth-app/issues/3308)) ([4553468](https://github.com/openfoodfacts/smooth-app/commit/4553468989e1d365730bc23456795d34cff33f4c))
* 3018 - instant upload of images ([#3329](https://github.com/openfoodfacts/smooth-app/issues/3329)) ([fba2851](https://github.com/openfoodfacts/smooth-app/commit/fba2851809d1b295386f6aa16568b594e4dda0f6))
* 3018 - now there's only one place where we upload pictures from ([#3323](https://github.com/openfoodfacts/smooth-app/issues/3323)) ([3d944bb](https://github.com/openfoodfacts/smooth-app/commit/3d944bbed1fccd0254e148cd2ef22526372fd8b8))
* 3249 - refresh of product after each Robotoff answer ([#3336](https://github.com/openfoodfacts/smooth-app/issues/3336)) ([cead249](https://github.com/openfoodfacts/smooth-app/commit/cead249fd520bc6dc74d134afe4106c0b0aadf3d))
* 3291 Question "Continue" button doesn't work ([#3314](https://github.com/openfoodfacts/smooth-app/issues/3314)) ([8614a3f](https://github.com/openfoodfacts/smooth-app/commit/8614a3fed058333d5852496e7f770a9a51bdbbcf))
* account removal reason issue [#2585](https://github.com/openfoodfacts/smooth-app/issues/2585) ([#3258](https://github.com/openfoodfacts/smooth-app/issues/3258)) ([7e4822e](https://github.com/openfoodfacts/smooth-app/commit/7e4822e19101441c31042530e9a4a36d7fa9487d))
* fast scroll in back to top ([#3344](https://github.com/openfoodfacts/smooth-app/issues/3344)) ([f718ffc](https://github.com/openfoodfacts/smooth-app/commit/f718ffcdfa5020f3ece8cc6803191132ca4d76c9))
* rewording-account-deletion ([#3324](https://github.com/openfoodfacts/smooth-app/issues/3324)) ([8b7df79](https://github.com/openfoodfacts/smooth-app/commit/8b7df79dba53c3fc3c63fbd37f6e090f5e86366b))


### 🛠 Miscellaneous

* **deps:** bump actions/dependency-review-action from 2 to 3 ([#3313](https://github.com/openfoodfacts/smooth-app/issues/3313)) ([636c459](https://github.com/openfoodfacts/smooth-app/commit/636c459eead2f808e7eefc2e14dde5e65289a3b9))
* **deps:** bump crowdin/github-action from 1.5.0 to 1.5.1 ([#3327](https://github.com/openfoodfacts/smooth-app/issues/3327)) ([e4df98c](https://github.com/openfoodfacts/smooth-app/commit/e4df98c0d0d38617381dadce74c0e3e1f6c4435d))
* New Crowdin translations ([#3304](https://github.com/openfoodfacts/smooth-app/issues/3304)) ([97d43d2](https://github.com/openfoodfacts/smooth-app/commit/97d43d26c136c0c0fc2a8b84c1ccec6ddb5ded0f))
* New Crowdin translations ([#3315](https://github.com/openfoodfacts/smooth-app/issues/3315)) ([4dadf3f](https://github.com/openfoodfacts/smooth-app/commit/4dadf3f1b854afeda46412a8e13f6516a9d01001))
* New Crowdin translations ([#3320](https://github.com/openfoodfacts/smooth-app/issues/3320)) ([9a42ff9](https://github.com/openfoodfacts/smooth-app/commit/9a42ff9eb6abf03ef73a7b19d13d0246915f0603))
* New Crowdin translations ([#3335](https://github.com/openfoodfacts/smooth-app/issues/3335)) ([efe5cef](https://github.com/openfoodfacts/smooth-app/commit/efe5cef1bf9b6886229b9e26d85ca5ab23200e1e))
* New Crowdin translations ([#3343](https://github.com/openfoodfacts/smooth-app/issues/3343)) ([f5ce272](https://github.com/openfoodfacts/smooth-app/commit/f5ce272cab985afc00c33dbaf1abe7224a8b144b))
* Update assets ([#3342](https://github.com/openfoodfacts/smooth-app/issues/3342)) ([b13794e](https://github.com/openfoodfacts/smooth-app/commit/b13794efa1b33f5935add36b53577d494d151764))


### 🚀 Features

* 3263 - new BackgroundTaskManager that always works ([#3339](https://github.com/openfoodfacts/smooth-app/issues/3339)) ([5304614](https://github.com/openfoodfacts/smooth-app/commit/5304614c993514f5d11f2d7fe02e286574891e78))
* In app review ([#3333](https://github.com/openfoodfacts/smooth-app/issues/3333)) ([80fde53](https://github.com/openfoodfacts/smooth-app/commit/80fde5335b2652cc187c460c428377d76f21f4dd))

## [4.0.0](https://github.com/openfoodfacts/smooth-app/compare/v3.23.0...v4.0.0) (2022-11-10)


### ⚠ BREAKING CHANGES

* hunger games (#3102)

### 📖 Documentation

* Make the guide how to run the app more visible ([#3180](https://github.com/openfoodfacts/smooth-app/issues/3180)) ([1a891e0](https://github.com/openfoodfacts/smooth-app/commit/1a891e09aac6ebc0c486ff69a005cbde4a2ead0c))


### 🚀 Features

* [#3065](https://github.com/openfoodfacts/smooth-app/issues/3065) - using Robotoff question imageUrl if available ([#3178](https://github.com/openfoodfacts/smooth-app/issues/3178)) ([086ff45](https://github.com/openfoodfacts/smooth-app/commit/086ff45017e7fd7670b11c5a2fd6f179ee01d0b1))
* [#3237](https://github.com/openfoodfacts/smooth-app/issues/3237) - improved gallery/camera choice ([#3239](https://github.com/openfoodfacts/smooth-app/issues/3239)) ([cd288cd](https://github.com/openfoodfacts/smooth-app/commit/cd288cdf805b234919bc40eba442bfbd68ab88f1))
* adding contribution count ([#3267](https://github.com/openfoodfacts/smooth-app/issues/3267)) ([52f04ee](https://github.com/openfoodfacts/smooth-app/commit/52f04ee4af6145381f03fb9f6e8365b7d2a6cce4))
* Desktop support for dev (only tested on macOS) ([#3251](https://github.com/openfoodfacts/smooth-app/issues/3251)) ([32784c6](https://github.com/openfoodfacts/smooth-app/commit/32784c61855e0821536537134f1338d7e0dde07f))
* Downgrade to Flutter 3.0 ([#3244](https://github.com/openfoodfacts/smooth-app/issues/3244)) ([c52073d](https://github.com/openfoodfacts/smooth-app/commit/c52073d2c769056cde7c8df9ccc249cfaca61ddc))
* hunger games ([#3102](https://github.com/openfoodfacts/smooth-app/issues/3102)) ([b2885af](https://github.com/openfoodfacts/smooth-app/commit/b2885af8fd1fe57a896bd7da4994f889e114577b))
* MLKit as a dependency ([#3193](https://github.com/openfoodfacts/smooth-app/issues/3193)) ([c27767d](https://github.com/openfoodfacts/smooth-app/commit/c27767df4e06a3216d591c22f7d28e613fe0902d))
* Zxing implementation ([#3252](https://github.com/openfoodfacts/smooth-app/issues/3252)) ([c72242a](https://github.com/openfoodfacts/smooth-app/commit/c72242aa6efbae2e41698ffb255ab8b0c37e8eea))


### 🤖 Automation

* add a list of current tests ([#3223](https://github.com/openfoodfacts/smooth-app/issues/3223)) ([26293c3](https://github.com/openfoodfacts/smooth-app/commit/26293c3505f9607942345a45e25a613c770630e2))
* add support to label goldens ([#3235](https://github.com/openfoodfacts/smooth-app/issues/3235)) ([44350b5](https://github.com/openfoodfacts/smooth-app/commit/44350b57b2ca2f82eacf79bc0613667a3000e1fb))
* allow to run script ([#3222](https://github.com/openfoodfacts/smooth-app/issues/3222)) ([db245c1](https://github.com/openfoodfacts/smooth-app/commit/db245c12501fc5a4307efb53c2c63abad38cdce1))
* fix hunger games labelling ([fe2d8db](https://github.com/openfoodfacts/smooth-app/commit/fe2d8dbbaade380b723a2ab8e86836652213caba))
* fix: iOS release itc_provider ([#3284](https://github.com/openfoodfacts/smooth-app/issues/3284)) ([051de66](https://github.com/openfoodfacts/smooth-app/commit/051de66d1245b3cb7e13a8199c671f7f81b40001))
* fix: unexpected token ([#3165](https://github.com/openfoodfacts/smooth-app/issues/3165)) ([adb7716](https://github.com/openfoodfacts/smooth-app/commit/adb771650b977e6841d6a42f26eba4d4a8d6f6f8))
* Github upload fix ([#3154](https://github.com/openfoodfacts/smooth-app/issues/3154)) ([0d106bd](https://github.com/openfoodfacts/smooth-app/commit/0d106bd6ffe119de4346ba53f48bb6114afd6c22))
* labeler for flavors and zxing ([#3253](https://github.com/openfoodfacts/smooth-app/issues/3253)) ([f739340](https://github.com/openfoodfacts/smooth-app/commit/f73934051f33110d5aaf31a355bedb5b048718d7))
* test labeling for forks ([fb9dc87](https://github.com/openfoodfacts/smooth-app/commit/fb9dc8783ed2ab6e24ceac3786ee01d11eac4a73))
* update the PR template with semantic prefixes ([#3183](https://github.com/openfoodfacts/smooth-app/issues/3183)) ([d5338cf](https://github.com/openfoodfacts/smooth-app/commit/d5338cf179fd9ae0fe01e04b9579ab1ffeb21d12))


### 🛠 Miscellaneous

* add golden tests and files for dialogs ([#3190](https://github.com/openfoodfacts/smooth-app/issues/3190)) ([bc8a6fe](https://github.com/openfoodfacts/smooth-app/commit/bc8a6fe7d944e4ef1599abc7e9a464f64b41aa75))
* add launch.json for vscode ([#3166](https://github.com/openfoodfacts/smooth-app/issues/3166)) ([3b2a12f](https://github.com/openfoodfacts/smooth-app/commit/3b2a12f98df170e2eac9215a8e6f129978343c95))
* Bump flutter_isolate dependency ([#3215](https://github.com/openfoodfacts/smooth-app/issues/3215)) possible scanner fix ([d09fbf7](https://github.com/openfoodfacts/smooth-app/commit/d09fbf7a342c20247752fa6abae66627bd26b1d0))
* **deps:** bump actions/setup-java from 3.5.1 to 3.6.0 ([#3175](https://github.com/openfoodfacts/smooth-app/issues/3175)) ([192a6d9](https://github.com/openfoodfacts/smooth-app/commit/192a6d981cdf1c870cd1252c059b10473e767340))
* **deps:** bump crowdin/github-action from 1.4.14 to 1.4.15 ([#3169](https://github.com/openfoodfacts/smooth-app/issues/3169)) ([b2aacd7](https://github.com/openfoodfacts/smooth-app/commit/b2aacd77b6139ade72a50fc526d10927a0c02cd7))
* **deps:** bump crowdin/github-action from 1.4.15 to 1.4.16 ([#3184](https://github.com/openfoodfacts/smooth-app/issues/3184)) ([1a8f53a](https://github.com/openfoodfacts/smooth-app/commit/1a8f53a07d847227cf950411934f26cf4ae0dec5))
* **deps:** bump crowdin/github-action from 1.4.16 to 1.5.0 ([#3256](https://github.com/openfoodfacts/smooth-app/issues/3256)) ([dadac4c](https://github.com/openfoodfacts/smooth-app/commit/dadac4cbb1eaf7fceb385790a057353091ad70ca))
* Matomo refactor ([#3273](https://github.com/openfoodfacts/smooth-app/issues/3273)) ([1996907](https://github.com/openfoodfacts/smooth-app/commit/1996907f7497df9a3105a9d238a66c8e4f4b80f9))
* migrate to OFF SDK 1.26.0 ([#3153](https://github.com/openfoodfacts/smooth-app/issues/3153)) ([cd8aaaf](https://github.com/openfoodfacts/smooth-app/commit/cd8aaafc82c8bce35a4fe79052d4be934282b9a6))
* New Crowdin translations ([#3147](https://github.com/openfoodfacts/smooth-app/issues/3147)) ([670da44](https://github.com/openfoodfacts/smooth-app/commit/670da44a7df8e093318e4c378a703d1959fae4d1))
* New Crowdin translations ([#3167](https://github.com/openfoodfacts/smooth-app/issues/3167)) ([24514c3](https://github.com/openfoodfacts/smooth-app/commit/24514c38fb73cd9ab6de800617abdf1f04be0d6a))
* New Crowdin translations ([#3173](https://github.com/openfoodfacts/smooth-app/issues/3173)) ([5f41dc3](https://github.com/openfoodfacts/smooth-app/commit/5f41dc39ca173aa0250c8079df0da7156dfca4b4))
* New Crowdin translations ([#3186](https://github.com/openfoodfacts/smooth-app/issues/3186)) ([d3383e5](https://github.com/openfoodfacts/smooth-app/commit/d3383e544888e764e35e2b7e164c6c7527b1081a))
* New Crowdin translations ([#3198](https://github.com/openfoodfacts/smooth-app/issues/3198)) ([b205606](https://github.com/openfoodfacts/smooth-app/commit/b2056066a1be3702fa4b281bb24c5b4b0a6b4c1e))
* New Crowdin translations ([#3213](https://github.com/openfoodfacts/smooth-app/issues/3213)) ([a3066e7](https://github.com/openfoodfacts/smooth-app/commit/a3066e7057a305be6fa46c4baae7c13f30e3ebd4))
* New Crowdin translations ([#3218](https://github.com/openfoodfacts/smooth-app/issues/3218)) ([510104d](https://github.com/openfoodfacts/smooth-app/commit/510104db7692a46b684594e97ec05a7e44e94078))
* New Crowdin translations ([#3228](https://github.com/openfoodfacts/smooth-app/issues/3228)) ([d7fa70d](https://github.com/openfoodfacts/smooth-app/commit/d7fa70dbea2ef970c0f08201665c8f00d05b395a))
* New Crowdin translations ([#3242](https://github.com/openfoodfacts/smooth-app/issues/3242)) ([4b945eb](https://github.com/openfoodfacts/smooth-app/commit/4b945ebd523b8dceac657581909304612f73e91c))
* New Crowdin translations ([#3254](https://github.com/openfoodfacts/smooth-app/issues/3254)) ([134ab47](https://github.com/openfoodfacts/smooth-app/commit/134ab474acb3b7edf81a501a5f1267bf1204ab23))
* New Crowdin translations ([#3257](https://github.com/openfoodfacts/smooth-app/issues/3257)) ([86be3ac](https://github.com/openfoodfacts/smooth-app/commit/86be3ac6c609d203ca684bc73472f956c7de0c8b))
* New Crowdin translations ([#3269](https://github.com/openfoodfacts/smooth-app/issues/3269)) ([b29c075](https://github.com/openfoodfacts/smooth-app/commit/b29c075e3368d4afe306c3d64b38f5e5e1c95c79))
* New Crowdin translations ([#3293](https://github.com/openfoodfacts/smooth-app/issues/3293)) ([f433d4e](https://github.com/openfoodfacts/smooth-app/commit/f433d4ee1f2b4ed716a4a28dc71b5ff4251cd2a3))
* Update assets ([#3185](https://github.com/openfoodfacts/smooth-app/issues/3185)) ([f8444b7](https://github.com/openfoodfacts/smooth-app/commit/f8444b78a8955dd05806b6ed4be413106744f34f))
* user authentication page testing ([#3233](https://github.com/openfoodfacts/smooth-app/issues/3233)) ([45aa97f](https://github.com/openfoodfacts/smooth-app/commit/45aa97f671a2f5a73c0e7ab7df97a395926ef91c))


### 🐛 Bug Fixes

* "Terms of use" not clickable on the Sign up form ([#3205](https://github.com/openfoodfacts/smooth-app/issues/3205)) ([78740d3](https://github.com/openfoodfacts/smooth-app/commit/78740d3e5d067cd2115295afefe4746dd8cef61a))
* [#3018](https://github.com/openfoodfacts/smooth-app/issues/3018) - after review ([#3232](https://github.com/openfoodfacts/smooth-app/issues/3232)) ([14cfed4](https://github.com/openfoodfacts/smooth-app/commit/14cfed46ecb05fe111cd766f824ebf948c7373a6))
* [#3018](https://github.com/openfoodfacts/smooth-app/issues/3018) - new "interesting barcode" and "latest download" features ([#3227](https://github.com/openfoodfacts/smooth-app/issues/3227)) ([24c1579](https://github.com/openfoodfacts/smooth-app/commit/24c15790386a71172df7adf8405f1274af8ee7b5))
* [#3018](https://github.com/openfoodfacts/smooth-app/issues/3018) - UpToDateProductProvider now field of LocalDatabase ([#3220](https://github.com/openfoodfacts/smooth-app/issues/3220)) ([222eb6e](https://github.com/openfoodfacts/smooth-app/commit/222eb6e69e734531f1aaf8e353442b7ae777679b))
* [#3046](https://github.com/openfoodfacts/smooth-app/issues/3046) - refactored NutritionPage around Nutrient ([#3194](https://github.com/openfoodfacts/smooth-app/issues/3194)) ([c608459](https://github.com/openfoodfacts/smooth-app/commit/c608459c7daed865e540c694044f18a83323ed72))
* [#3188](https://github.com/openfoodfacts/smooth-app/issues/3188) - colored button for "ignore" in hunger games ([#3195](https://github.com/openfoodfacts/smooth-app/issues/3195)) ([bf30f3e](https://github.com/openfoodfacts/smooth-app/commit/bf30f3e422b9b374f29b7e8289b51445f76247d4))
* [#3238](https://github.com/openfoodfacts/smooth-app/issues/3238) - removed "other" pictures in gallery (keep just the main 4) ([#3241](https://github.com/openfoodfacts/smooth-app/issues/3241)) ([f65c169](https://github.com/openfoodfacts/smooth-app/commit/f65c169c1a1221bd5812cb6d6cd12d135363ef6d))
* [#3260](https://github.com/openfoodfacts/smooth-app/issues/3260) ([#3261](https://github.com/openfoodfacts/smooth-app/issues/3261)) ([c80f0c2](https://github.com/openfoodfacts/smooth-app/commit/c80f0c20cb2198c7b11ab63397442fb7bd2cc4e0))
* [#3266](https://github.com/openfoodfacts/smooth-app/issues/3266) - centered world map ([#3268](https://github.com/openfoodfacts/smooth-app/issues/3268)) ([12a47b7](https://github.com/openfoodfacts/smooth-app/commit/12a47b74ff44223caff4382c78e7653666d2f797))
* add ITMS fix ([df5c18f](https://github.com/openfoodfacts/smooth-app/commit/df5c18f326244b08ef610c84011e9a337c18476a))
* added auto complete text field for origins  [#3209](https://github.com/openfoodfacts/smooth-app/issues/3209) ([#3230](https://github.com/openfoodfacts/smooth-app/issues/3230)) ([a3608be](https://github.com/openfoodfacts/smooth-app/commit/a3608bef9fc1953eb3ee19685fa3b2a14efd45b0))
* appbar now differentiable issue [#2635](https://github.com/openfoodfacts/smooth-app/issues/2635) ([#3172](https://github.com/openfoodfacts/smooth-app/issues/3172)) ([76cf380](https://github.com/openfoodfacts/smooth-app/commit/76cf380bf11eb270bb7efde8d896dd47bf4c64f0))
* backbutton now visible ([#3170](https://github.com/openfoodfacts/smooth-app/issues/3170)) ([d43c02b](https://github.com/openfoodfacts/smooth-app/commit/d43c02bb9820aad350b38dc9ccdb87295b4646da))
* bottom overflow rendering issue ([#3221](https://github.com/openfoodfacts/smooth-app/issues/3221)) ([e06fdf1](https://github.com/openfoodfacts/smooth-app/commit/e06fdf1214a229952bf01a1d270427f878003bd2))
* bottom padding on login & signup ([#3206](https://github.com/openfoodfacts/smooth-app/issues/3206)) ([e230641](https://github.com/openfoodfacts/smooth-app/commit/e230641f94b46d7216ebcafe7a64e0f511004fbd))
* Darkmode back button ([#3264](https://github.com/openfoodfacts/smooth-app/issues/3264)) ([b807c20](https://github.com/openfoodfacts/smooth-app/commit/b807c20b28c0a1d6590e69129afb664aa1a30853))
* duplicate entries in search query ([#3289](https://github.com/openfoodfacts/smooth-app/issues/3289)) ([768a04a](https://github.com/openfoodfacts/smooth-app/commit/768a04a8ac5e7b206146da3db17dd216bbc025d8))
* empty product addition ([#3265](https://github.com/openfoodfacts/smooth-app/issues/3265)) ([bf27a72](https://github.com/openfoodfacts/smooth-app/commit/bf27a72567e2d1e23f8a07a50a508459ef9f76b3))
* Ensure the auto-suggestion popup is never below the keyboard ([#3282](https://github.com/openfoodfacts/smooth-app/issues/3282)) ([10c3247](https://github.com/openfoodfacts/smooth-app/commit/10c3247a751b8bf724c42da02444715e0feb274b))
* Finish button replaced with FAB ([#3219](https://github.com/openfoodfacts/smooth-app/issues/3219)) ([796257f](https://github.com/openfoodfacts/smooth-app/commit/796257f4779a948df7287693b45c56bdd7fc2e4a))
* Handle the case where the camera controller is disposed, while calling resumePreview() ([#3200](https://github.com/openfoodfacts/smooth-app/issues/3200)) ([3087460](https://github.com/openfoodfacts/smooth-app/commit/3087460d84ab4aa9da041d939902f244bb4eb364))
* Improve weird wordings ([#3277](https://github.com/openfoodfacts/smooth-app/issues/3277)) ([3119fb2](https://github.com/openfoodfacts/smooth-app/commit/3119fb23325f218ab42bf46a5133516d42399253))
* iOS camera permission not working ([#3191](https://github.com/openfoodfacts/smooth-app/issues/3191)) ([6c5be7e](https://github.com/openfoodfacts/smooth-app/commit/6c5be7e416a15e29cc2426d669286e0cae722691))
* Non clickable tag line ([#3300](https://github.com/openfoodfacts/smooth-app/issues/3300)) ([6200325](https://github.com/openfoodfacts/smooth-app/commit/6200325eceeccd8ec7bb7afcea1ab702c6d917eb))
* pull to refresh in product query page ([#3276](https://github.com/openfoodfacts/smooth-app/issues/3276)) ([f12a470](https://github.com/openfoodfacts/smooth-app/commit/f12a470c91c1df4cf68bef4290612e476f8d5cf0))
* secondary button now differentiable issue [#2988](https://github.com/openfoodfacts/smooth-app/issues/2988) ([#3171](https://github.com/openfoodfacts/smooth-app/issues/3171)) ([cfb5137](https://github.com/openfoodfacts/smooth-app/commit/cfb5137cf9519e1cdeadd8d19af43c634c94cd87))
* SignUp Issue ([#3288](https://github.com/openfoodfacts/smooth-app/issues/3288)) ([115c791](https://github.com/openfoodfacts/smooth-app/commit/115c79141062405d687d3bb9a4902ec86b0d390f))
* Signup: the password confirmation should show a submit button on the keyboard ([#3201](https://github.com/openfoodfacts/smooth-app/issues/3201)) ([1693e40](https://github.com/openfoodfacts/smooth-app/commit/1693e409063422055cf3da37b3ac01ffcc7f7fa5))
* unable to load 'sample_product_data.json' ([#3199](https://github.com/openfoodfacts/smooth-app/issues/3199)) ([451f9b1](https://github.com/openfoodfacts/smooth-app/commit/451f9b1bf362742c492745b1e755c82e6a8c49fa))

## [3.23.0](https://github.com/openfoodfacts/smooth-app/compare/v3.22.0...v3.23.0) (2022-10-14)


### 🚀 Features

* Improvement for adding a product to lists ([#3126](https://github.com/openfoodfacts/smooth-app/issues/3126)) ([1700322](https://github.com/openfoodfacts/smooth-app/commit/1700322bba446272b7e1b3f96a5f553e24499468))
* Nutrition page improvements ([#3121](https://github.com/openfoodfacts/smooth-app/issues/3121)) ([33d5b3c](https://github.com/openfoodfacts/smooth-app/commit/33d5b3c646cb2488018ead72a4d3b930257402f4))
* Product edition - animation for the AppBar title ([#3120](https://github.com/openfoodfacts/smooth-app/issues/3120)) ([6058346](https://github.com/openfoodfacts/smooth-app/commit/60583463fe354aff02db070fbcc99e7a8d6cf2b0))


### 🐛 Bug Fixes

* building for realz ([3fa0c1e](https://github.com/openfoodfacts/smooth-app/commit/3fa0c1ebb357df07835ba8452298a67bae102e65))
* Change iOS bundle id ([#3148](https://github.com/openfoodfacts/smooth-app/issues/3148)) ([72599fb](https://github.com/openfoodfacts/smooth-app/commit/72599fbaa2648a3e7c9a5b2d5ea0468233c65f39))
* Fix folders in GitHub Actions ([#3144](https://github.com/openfoodfacts/smooth-app/issues/3144)) ([c149915](https://github.com/openfoodfacts/smooth-app/commit/c14991556140fbba3501300c1fa20ba50f3aced8))
* Fix postsubmit action ([#3141](https://github.com/openfoodfacts/smooth-app/issues/3141)) ([50163e4](https://github.com/openfoodfacts/smooth-app/commit/50163e47085fd301de00bebe617718027738e5ad))
* Migration to Flutter 3.3.x ([#3151](https://github.com/openfoodfacts/smooth-app/issues/3151)) ([2929176](https://github.com/openfoodfacts/smooth-app/commit/2929176c33ebf0081ff1a67090ca0f748d3682cc))


### 🤖 Automation

* Update assets ([#3146](https://github.com/openfoodfacts/smooth-app/issues/3146)) ([95f3660](https://github.com/openfoodfacts/smooth-app/commit/95f36606f724b16b934601de7f51a6f39e7e9824))


### 🛠 Miscellaneous

* **deps:** bump maierj/fastlane-action from 2.2.1 to 2.3.0 ([#3145](https://github.com/openfoodfacts/smooth-app/issues/3145)) ([3dd9d2f](https://github.com/openfoodfacts/smooth-app/commit/3dd9d2f791db2f000f45fd3beac32f6a03e32f20))
* **deps:** bump path from 1.8.0 to 1.8.2 in /packages/smooth_app ([#3152](https://github.com/openfoodfacts/smooth-app/issues/3152)) ([be5725f](https://github.com/openfoodfacts/smooth-app/commit/be5725f5e12d66675ebb93ba081092c14b33ceb7))

## [3.22.0](https://github.com/openfoodfacts/smooth-app/compare/v3.21.0...v3.22.0) (2022-10-13)


### 🐛 Bug Fixes

* Pull to refresh exception ([#3124](https://github.com/openfoodfacts/smooth-app/issues/3124)) ([012a67f](https://github.com/openfoodfacts/smooth-app/commit/012a67f9239310570c8d5312daf4fdfe160a912d))
* Template card size ([#3113](https://github.com/openfoodfacts/smooth-app/issues/3113)) ([3ccf20d](https://github.com/openfoodfacts/smooth-app/commit/3ccf20db0d50a2d9732724b3c7966788152e13f6))


### 🚀 Features

* Products list improvements ([#3122](https://github.com/openfoodfacts/smooth-app/issues/3122)) ([dca2f30](https://github.com/openfoodfacts/smooth-app/commit/dca2f3090a3b3bed014e00fbfd485a08c4dcc3bd))


### 🛠 Miscellaneous

* **deps:** bump amannn/action-semantic-pull-request from 4 to 5 ([#3127](https://github.com/openfoodfacts/smooth-app/issues/3127)) ([61a649e](https://github.com/openfoodfacts/smooth-app/commit/61a649e7981fc057529f7a0088090d01935e3555))
* New Crowdin translations ([#3117](https://github.com/openfoodfacts/smooth-app/issues/3117)) ([8a61468](https://github.com/openfoodfacts/smooth-app/commit/8a61468b9a6bab040cd839b105700dba44f8b17c))
* New Crowdin translations ([#3128](https://github.com/openfoodfacts/smooth-app/issues/3128)) ([4244426](https://github.com/openfoodfacts/smooth-app/commit/4244426d5a2b24ee8e6393b80f6eac28c6b4fde6))
* New Crowdin translations ([#3134](https://github.com/openfoodfacts/smooth-app/issues/3134)) ([d49c2bc](https://github.com/openfoodfacts/smooth-app/commit/d49c2bc203c09024d1983a8092cb7fedca4e726a))


### 🤖 Automation

* fix: dont release on forks ([#3138](https://github.com/openfoodfacts/smooth-app/issues/3138)) ([7411da5](https://github.com/openfoodfacts/smooth-app/commit/7411da5a3876ef5d095972b109e7a4ca512a00dc))
* fix: GitHub actions input env ([#3140](https://github.com/openfoodfacts/smooth-app/issues/3140)) ([7a3eb41](https://github.com/openfoodfacts/smooth-app/commit/7a3eb41b27d74bf740f2ca0bda4be8e80ecf620b))


### 👷 Refactoring

* Make smooth_app a module (also called step 1) ([#3101](https://github.com/openfoodfacts/smooth-app/issues/3101)) ([e3564e5](https://github.com/openfoodfacts/smooth-app/commit/e3564e53a40d2a052dedca98c1b4a984f3bc0550))
* ProductImageData to contain all image links ([#3088](https://github.com/openfoodfacts/smooth-app/issues/3088)) ([41bbf32](https://github.com/openfoodfacts/smooth-app/commit/41bbf32c6679779ce4644f58b9cf7e3277ba478c))

## [3.21.0](https://github.com/openfoodfacts/smooth-app/compare/v3.20.0...v3.21.0) (2022-10-05)


### 🚀 Features

* Add checkmarks on 'add new product' screen ([#3080](https://github.com/openfoodfacts/smooth-app/issues/3080)) ([8b08a85](https://github.com/openfoodfacts/smooth-app/commit/8b08a857c335e52b700f81a9a0e61cd085887191))
* Remove 'empty list' from product query page ([#3081](https://github.com/openfoodfacts/smooth-app/issues/3081)) ([dde3f44](https://github.com/openfoodfacts/smooth-app/commit/dde3f44a2dff671f800c2ee79a059cee2415e000))


### 🤖 Automation

* Auto perfect product update ([#3050](https://github.com/openfoodfacts/smooth-app/issues/3050)) ([a122473](https://github.com/openfoodfacts/smooth-app/commit/a12247354edfe2fb01a56ba15709b9b8a000f9b3))
* Create internal release on every commit ([#2983](https://github.com/openfoodfacts/smooth-app/issues/2983)) ([1a0776a](https://github.com/openfoodfacts/smooth-app/commit/1a0776a2a529dc497f4c1abbb0ffb4f078ce5f97))
* fix: Internal release not working ([#3071](https://github.com/openfoodfacts/smooth-app/issues/3071)) ([b9d5843](https://github.com/openfoodfacts/smooth-app/commit/b9d5843baa903fba418ee9fa8057b4ced261f8c1))
* fix: removed values from traceName ([#3092](https://github.com/openfoodfacts/smooth-app/issues/3092)) ([5bb3ab0](https://github.com/openfoodfacts/smooth-app/commit/5bb3ab03ff88a32c63a44e9dc160782454ae6e1c))
* icons for release please ([#3062](https://github.com/openfoodfacts/smooth-app/issues/3062)) ([ebb6b33](https://github.com/openfoodfacts/smooth-app/commit/ebb6b3359651c360a815c8fce2dc361b05afc9af))
* Make the tagging future-proof ([#3087](https://github.com/openfoodfacts/smooth-app/issues/3087)) ([45a7f32](https://github.com/openfoodfacts/smooth-app/commit/45a7f32887770f36da38d760b188161a098477d8))
* try fixing internal release ([70afce7](https://github.com/openfoodfacts/smooth-app/commit/70afce7c6de95e82fb3ffd12f6e8fbb34be3a0f4))


### 🛠 Miscellaneous

* **deps:** bump actions/checkout from 2 to 3 ([#3078](https://github.com/openfoodfacts/smooth-app/issues/3078)) ([e96e7e4](https://github.com/openfoodfacts/smooth-app/commit/e96e7e4f2612604baa11b08b1ba328f4369948f7))
* **deps:** bump actions/setup-java from 3.5.0 to 3.5.1 ([#3072](https://github.com/openfoodfacts/smooth-app/issues/3072)) ([76da083](https://github.com/openfoodfacts/smooth-app/commit/76da083d314e32feed1f255827a7b6db9ffc7fa4))
* **deps:** bump crowdin/github-action from 1.4.13 to 1.4.14 ([#3061](https://github.com/openfoodfacts/smooth-app/issues/3061)) ([e427d9d](https://github.com/openfoodfacts/smooth-app/commit/e427d9d9d4f78d590ae7131b6d3dfb4f01190a52))
* **deps:** bump fastlane in /packages/smooth_app/android ([#3055](https://github.com/openfoodfacts/smooth-app/issues/3055)) ([708badb](https://github.com/openfoodfacts/smooth-app/commit/708badb004eddd58f50e4dfcfa7875081dc86566))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#3056](https://github.com/openfoodfacts/smooth-app/issues/3056)) ([27f05e3](https://github.com/openfoodfacts/smooth-app/commit/27f05e33f5a405dadb99423efb51dda2bf66d46e))
* New Crowdin translations ([#3036](https://github.com/openfoodfacts/smooth-app/issues/3036)) ([2e55736](https://github.com/openfoodfacts/smooth-app/commit/2e55736c8eb4a310b42c473b833fd281e2d4c33d))
* New Crowdin translations ([#3067](https://github.com/openfoodfacts/smooth-app/issues/3067)) ([6baef2b](https://github.com/openfoodfacts/smooth-app/commit/6baef2bdc2014231e57094d23f461e54c9c3c95e))
* New Crowdin translations ([#3073](https://github.com/openfoodfacts/smooth-app/issues/3073)) ([a02243e](https://github.com/openfoodfacts/smooth-app/commit/a02243e457c21dc40132d3769267f57906589e79))
* New Crowdin translations ([#3079](https://github.com/openfoodfacts/smooth-app/issues/3079)) ([3974b75](https://github.com/openfoodfacts/smooth-app/commit/3974b750a7df1d8bf176007728e605000efd3671))
* New Crowdin translations ([#3090](https://github.com/openfoodfacts/smooth-app/issues/3090)) ([65d4122](https://github.com/openfoodfacts/smooth-app/commit/65d41220a1c5bc06a827317115c2f4066faf6a3d))
* New Crowdin translations ([#3095](https://github.com/openfoodfacts/smooth-app/issues/3095)) ([aa753ca](https://github.com/openfoodfacts/smooth-app/commit/aa753ca13c369ec98a8d41de967e87a62e41098e))
* Update assets ([#3057](https://github.com/openfoodfacts/smooth-app/issues/3057)) ([a3d9e0b](https://github.com/openfoodfacts/smooth-app/commit/a3d9e0b7241479a2f73de151db32fb3a58c22c86))


### 🐛 Bug Fixes

* [#1239](https://github.com/openfoodfacts/smooth-app/issues/1239) Create a test for registration and login ([#3069](https://github.com/openfoodfacts/smooth-app/issues/3069)) ([6644d59](https://github.com/openfoodfacts/smooth-app/commit/6644d59185a0a2ac8acf0c5f368386669eac79ae))
* Add a nudge in home for people still using org.openfoodfact.app fixes [#2979](https://github.com/openfoodfacts/smooth-app/issues/2979) ([#3030](https://github.com/openfoodfacts/smooth-app/issues/3030)) ([74cb804](https://github.com/openfoodfacts/smooth-app/commit/74cb8047fd68c7c71f22bdad1981fc116899fc00))
* Better product_query_page (Search) ([#3093](https://github.com/openfoodfacts/smooth-app/issues/3093)) ([bbf7ffc](https://github.com/openfoodfacts/smooth-app/commit/bbf7ffc04f74e48d78675e2f8404c5289b825338))
* Check if user credential still holds ([#3077](https://github.com/openfoodfacts/smooth-app/issues/3077)) ([0400c18](https://github.com/openfoodfacts/smooth-app/commit/0400c188743e898e25d163e536f6f87dbbdd62ad))
* harmonize search modals ([#3085](https://github.com/openfoodfacts/smooth-app/issues/3085)) ([f277e3e](https://github.com/openfoodfacts/smooth-app/commit/f277e3e855bb4d2c02d8f62a2bc92dafe32ac49a))
* Sentry stopping build ([#3070](https://github.com/openfoodfacts/smooth-app/issues/3070)) ([602b659](https://github.com/openfoodfacts/smooth-app/commit/602b659f86bcc78fe7281423774d000b9b2a0325))
* Tagline always showing deprecated warning ([#3091](https://github.com/openfoodfacts/smooth-app/issues/3091)) ([b8e1f82](https://github.com/openfoodfacts/smooth-app/commit/b8e1f8260a66e7a26a18798a8cfc27c8d80f4259))

## [3.20.0](https://github.com/openfoodfacts/smooth-app/compare/v3.19.0...v3.20.0) (2022-09-20)


### Features

* add paginated top issue parser ([#3041](https://github.com/openfoodfacts/smooth-app/issues/3041)) ([455b304](https://github.com/openfoodfacts/smooth-app/commit/455b3048302da4f29fb0f45e9e483034048f749e))


### Bug Fixes

* [#3038](https://github.com/openfoodfacts/smooth-app/issues/3038) - applied (colored) style for CupertinoPicker ([#3039](https://github.com/openfoodfacts/smooth-app/issues/3039)) ([a47041f](https://github.com/openfoodfacts/smooth-app/commit/a47041f5513b8223af5af4a82ad8ad7ff5447832))
* typo in app_fr.arb ([1865609](https://github.com/openfoodfacts/smooth-app/commit/1865609759f9b51b3f5261db7b72b40c4756f312))
* Upgrade matomo version (+ needed other deps) ([#3034](https://github.com/openfoodfacts/smooth-app/issues/3034)) ([359b362](https://github.com/openfoodfacts/smooth-app/commit/359b3626121db5b3fa8341c43ad8aa5200c159b0))


### Miscellaneous

* New Crowdin translations to review and merge ([#3033](https://github.com/openfoodfacts/smooth-app/issues/3033)) ([420d77b](https://github.com/openfoodfacts/smooth-app/commit/420d77bfcb11b44bf959089bc6aab3792080526b))


### Automation

* update PR labeler ([#2794](https://github.com/openfoodfacts/smooth-app/issues/2794)) ([a6cf19d](https://github.com/openfoodfacts/smooth-app/commit/a6cf19dd01435fd4cedd6cb552555e30ac2e99e8))


### Documentation

* mark portion calculator as done ([d24d991](https://github.com/openfoodfacts/smooth-app/commit/d24d991fdcc80e226ab014a611b0713de6e3149b))

## [3.19.0](https://github.com/openfoodfacts/smooth-app/compare/v3.18.0...v3.19.0) (2022-09-17)


### Features

* [#2354](https://github.com/openfoodfacts/smooth-app/issues/2354) - "portion calculator" added to detailed nutrient page ([#3027](https://github.com/openfoodfacts/smooth-app/issues/3027)) ([3b223ff](https://github.com/openfoodfacts/smooth-app/commit/3b223ffade8bb89737374e35267bc2cfd841060b))

## [3.18.0](https://github.com/openfoodfacts/smooth-app/compare/v3.17.0...v3.18.0) (2022-09-17)


### Features

* [#3013](https://github.com/openfoodfacts/smooth-app/issues/3013) - asset file utz-certified.90x90.svg ([#3015](https://github.com/openfoodfacts/smooth-app/issues/3015)) ([6a11349](https://github.com/openfoodfacts/smooth-app/commit/6a1134908e302f48c97cd2d763f3139647a2e9a8))
* Allow to change the camera mode without restarting ([#3008](https://github.com/openfoodfacts/smooth-app/issues/3008)) ([acb5fac](https://github.com/openfoodfacts/smooth-app/commit/acb5fac58111b1f26b08be3b5ed6514fa5577e9e))


### Bug Fixes

* fixes 1286 ([#3025](https://github.com/openfoodfacts/smooth-app/issues/3025)) ([e60f6b8](https://github.com/openfoodfacts/smooth-app/commit/e60f6b8f776fc816bcc3cd6f9ef41d50ddaf000a))
* Goldens update darkmode status ([#3016](https://github.com/openfoodfacts/smooth-app/issues/3016)) ([1d5abac](https://github.com/openfoodfacts/smooth-app/commit/1d5abac606497f2ffad87f1d420142ee76fa9552))
* handling of back tap in select products list screen ([#3019](https://github.com/openfoodfacts/smooth-app/issues/3019)) ([c459397](https://github.com/openfoodfacts/smooth-app/commit/c459397185b8785f707114cf522c8bb96856496b))
* Image extraction screen ([#3026](https://github.com/openfoodfacts/smooth-app/issues/3026)) ([f893237](https://github.com/openfoodfacts/smooth-app/commit/f8932379db4ee10e0618ff109274a9261cd2156f))
* refresh images from gallery screen ([#3023](https://github.com/openfoodfacts/smooth-app/issues/3023)) ([58dbd43](https://github.com/openfoodfacts/smooth-app/commit/58dbd439e58761968750474191ee924d8a4ec8ba))


### Refactoring

* backgroundTasks - around the new "upload" method ([#3028](https://github.com/openfoodfacts/smooth-app/issues/3028)) ([2ca03cd](https://github.com/openfoodfacts/smooth-app/commit/2ca03cd5dac0f3c9ce1179c3ea8b6722652626fd))
* Removed unnecessary assets ([#3010](https://github.com/openfoodfacts/smooth-app/issues/3010)) ([6ba475b](https://github.com/openfoodfacts/smooth-app/commit/6ba475b0349543f2952983fb692d082febbbc8e3))


### Miscellaneous

* **deps:** bump crowdin/github-action from 1.4.12 to 1.4.13 ([#3014](https://github.com/openfoodfacts/smooth-app/issues/3014)) ([eb66aad](https://github.com/openfoodfacts/smooth-app/commit/eb66aad274dda48e197514d8fe58a5f3863754f5))
* **deps:** bump fastlane in /packages/smooth_app/android ([#3021](https://github.com/openfoodfacts/smooth-app/issues/3021)) ([8e98ecd](https://github.com/openfoodfacts/smooth-app/commit/8e98ecd8109ff66c3131e87f08ae30d1da36122b))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#3020](https://github.com/openfoodfacts/smooth-app/issues/3020)) ([a6714e8](https://github.com/openfoodfacts/smooth-app/commit/a6714e886a2c5541555ace047ca402416959754a))
* New Crowdin translations ([#3000](https://github.com/openfoodfacts/smooth-app/issues/3000)) ([d61596e](https://github.com/openfoodfacts/smooth-app/commit/d61596ea990014d2e8c9cd260c585cd994af602d))
* New Crowdin translations ([#3007](https://github.com/openfoodfacts/smooth-app/issues/3007)) ([706247f](https://github.com/openfoodfacts/smooth-app/commit/706247f0d20edee8c96b8a12aff6efa40d59fc36))
* New Crowdin translations ([#3012](https://github.com/openfoodfacts/smooth-app/issues/3012)) ([c62b3f9](https://github.com/openfoodfacts/smooth-app/commit/c62b3f9eae65fc5393e759b79febd6859d863f52))
* New Crowdin translations ([#3029](https://github.com/openfoodfacts/smooth-app/issues/3029)) ([f8c6635](https://github.com/openfoodfacts/smooth-app/commit/f8c6635c55a6a62dd4f6fb4e9792961bf125e99d))

## [3.17.0](https://github.com/openfoodfacts/smooth-app/compare/v3.16.0...v3.17.0) (2022-09-11)


### Features

* menu to manage offline data ([#2971](https://github.com/openfoodfacts/smooth-app/issues/2971)) ([d2f8077](https://github.com/openfoodfacts/smooth-app/commit/d2f8077812ad3f7bfd2ec9a12e15274c3b7a41c0))


### Refactoring

* background tasks with classes ([#2994](https://github.com/openfoodfacts/smooth-app/issues/2994)) ([68b6939](https://github.com/openfoodfacts/smooth-app/commit/68b693990254cd2413ad78aff9b9270c7739171d))


### Miscellaneous

* **deps:** bump actions/setup-java from 3.4.1 to 3.5.0 ([#2980](https://github.com/openfoodfacts/smooth-app/issues/2980)) ([dc901aa](https://github.com/openfoodfacts/smooth-app/commit/dc901aa581a3aa1a64a8c4bf9d0530f8d0fc9891))
* New Crowdin translations ([#2996](https://github.com/openfoodfacts/smooth-app/issues/2996)) ([7f20d39](https://github.com/openfoodfacts/smooth-app/commit/7f20d39b2dd144431a65d80290cb7abacff83870))

## [3.16.0](https://github.com/openfoodfacts/smooth-app/compare/v3.15.0...v3.16.0) (2022-09-10)


### Features

* Helper for haptic feedback + improved delete product button ([#2957](https://github.com/openfoodfacts/smooth-app/issues/2957)) ([1073972](https://github.com/openfoodfacts/smooth-app/commit/10739723cedf55775e846b05d65db455d89d1d13))


### Bug Fixes

* miniature of ingredients blocks the text ([#2964](https://github.com/openfoodfacts/smooth-app/issues/2964)) ([c30e109](https://github.com/openfoodfacts/smooth-app/commit/c30e109372440ed9ef695525f061efb5f5951465))


### Miscellaneous

* New Crowdin translations ([#2981](https://github.com/openfoodfacts/smooth-app/issues/2981)) ([8f1cd29](https://github.com/openfoodfacts/smooth-app/commit/8f1cd2972f7cd6b3da651042ec673e4fa439ae47))
* New Crowdin translations ([#2990](https://github.com/openfoodfacts/smooth-app/issues/2990)) ([16b0434](https://github.com/openfoodfacts/smooth-app/commit/16b0434a823cb5999bc4b28ad0678497f22c7c58))

## [3.15.0](https://github.com/openfoodfacts/smooth-app/compare/v3.14.0...v3.15.0) (2022-09-07)


### Features

* Finalizer for MLKitScanDecoder ([#2937](https://github.com/openfoodfacts/smooth-app/issues/2937)) ([aefd743](https://github.com/openfoodfacts/smooth-app/commit/aefd7437196026c2a424a6da3b7c84f0cf14704e))

## [3.14.0](https://github.com/openfoodfacts/smooth-app/compare/v3.13.1...v3.14.0) (2022-09-07)


### Features

* Alternative mode for camera (Android only feature) ([#2953](https://github.com/openfoodfacts/smooth-app/issues/2953)) ([15e1f57](https://github.com/openfoodfacts/smooth-app/commit/15e1f57f4f174c30e802a3af40c52f809b075a70))
* Common layout for welcome / product not found / error cards ([#2955](https://github.com/openfoodfacts/smooth-app/issues/2955)) ([77569bf](https://github.com/openfoodfacts/smooth-app/commit/77569bfb13f952b38830dc196c912251bc3c4e6a))


### Bug Fixes

* [#1538](https://github.com/openfoodfacts/smooth-app/issues/1538) - new crop tool (cf. dev mode) ([#2872](https://github.com/openfoodfacts/smooth-app/issues/2872)) ([535cddc](https://github.com/openfoodfacts/smooth-app/commit/535cddc2a9982d89d3ebcca9dfbba814931d860b))
* [#2833](https://github.com/openfoodfacts/smooth-app/issues/2833) - KP page refreshed by product (refactoring was needed) ([#2861](https://github.com/openfoodfacts/smooth-app/issues/2861)) ([e57cc0f](https://github.com/openfoodfacts/smooth-app/commit/e57cc0f042b6eaee8641e6425520dccf7a648d1c))


### Miscellaneous

* add flutter extension to devcontainer.json ([#2939](https://github.com/openfoodfacts/smooth-app/issues/2939)) ([b102b42](https://github.com/openfoodfacts/smooth-app/commit/b102b42fc2647b07ff3155a990ab5dc3011e1f2f))
* New Crowdin translations ([#2952](https://github.com/openfoodfacts/smooth-app/issues/2952)) ([3222912](https://github.com/openfoodfacts/smooth-app/commit/3222912b160788061cadbab83683b14b6002159d))
* New Crowdin translations ([#2966](https://github.com/openfoodfacts/smooth-app/issues/2966)) ([337fad6](https://github.com/openfoodfacts/smooth-app/commit/337fad6e0bbf45d0a676eedd49f0ea9f56d2e1b2))

## [3.13.1](https://github.com/openfoodfacts/smooth-app/compare/v3.13.0...v3.13.1) (2022-09-06)


### Bug Fixes

* [#2863](https://github.com/openfoodfacts/smooth-app/issues/2863) - onboarding black tooltip now bottom positioned ([#2889](https://github.com/openfoodfacts/smooth-app/issues/2889)) ([b163db9](https://github.com/openfoodfacts/smooth-app/commit/b163db93974e9b8847c309e798d0c086bf0610d7))
* Conflicting task names for ingredients and packaging ([#2950](https://github.com/openfoodfacts/smooth-app/issues/2950)) ([5f575a3](https://github.com/openfoodfacts/smooth-app/commit/5f575a3d6602e96e7a43745d185f1e26479b4b60))


### Documentation

* expand thanks ([ebf7ec1](https://github.com/openfoodfacts/smooth-app/commit/ebf7ec15ad7b4ec7225b2a98abed08085cac3a3d))
* extend thanks ([acc32c0](https://github.com/openfoodfacts/smooth-app/commit/acc32c023be3d110a923b7c29ea42af9967487f7))

## [3.13.0](https://github.com/openfoodfacts/smooth-app/compare/v3.12.0...v3.13.0) (2022-09-06)


### Features

* Instant refresh views ([#2901](https://github.com/openfoodfacts/smooth-app/issues/2901)) ([0d2be11](https://github.com/openfoodfacts/smooth-app/commit/0d2be113fc3fd79a1f16db72437843d702c6d2ab))


### Bug Fixes

* fixed package versions ([#2936](https://github.com/openfoodfacts/smooth-app/issues/2936)) ([d7ed371](https://github.com/openfoodfacts/smooth-app/commit/d7ed37133e4fc31f7ee588c4912c2e225fb93871))

## [3.12.0](https://github.com/openfoodfacts/smooth-app/compare/v3.11.0...v3.12.0) (2022-09-06)


### Features

* Improve the Feature request template ([#2931](https://github.com/openfoodfacts/smooth-app/issues/2931)) ([47bbf89](https://github.com/openfoodfacts/smooth-app/commit/47bbf89a421718f4dcf1c6e2e04ab0198d9b0514))


### Bug Fixes

* [#2846](https://github.com/openfoodfacts/smooth-app/issues/2846) horizontal layout buttons ([#2899](https://github.com/openfoodfacts/smooth-app/issues/2899)) ([91aa457](https://github.com/openfoodfacts/smooth-app/commit/91aa45782793d9e1f78c5201053c599d08314260))
* back to flutter 3.0.5 ([#2923](https://github.com/openfoodfacts/smooth-app/issues/2923)) ([513af0e](https://github.com/openfoodfacts/smooth-app/commit/513af0e22df0939ba4a59994c1b26f84447af9e4))
* Dark status bar for onboarding ([#2864](https://github.com/openfoodfacts/smooth-app/issues/2864)) ([e8c97e4](https://github.com/openfoodfacts/smooth-app/commit/e8c97e479b408e745a7e8e26eb3cc38a9a637881))
* Improve the issue template for better issues ([#2930](https://github.com/openfoodfacts/smooth-app/issues/2930)) ([90f9d9e](https://github.com/openfoodfacts/smooth-app/commit/90f9d9edc772f0369403c298fb8bc925876f31fd))
* improve the PR template ([#2933](https://github.com/openfoodfacts/smooth-app/issues/2933)) ([23b1dd4](https://github.com/openfoodfacts/smooth-app/commit/23b1dd4a4ff56108fbc07e71c7382e1d05d04853))
* remove the epic horse ([b42ddb7](https://github.com/openfoodfacts/smooth-app/commit/b42ddb7d160661af5ba5823fdbf3d2065dcec10a))


### Miscellaneous

* New Crowdin translations ([#2920](https://github.com/openfoodfacts/smooth-app/issues/2920)) ([a5f5343](https://github.com/openfoodfacts/smooth-app/commit/a5f53430a5164ba198b6269867a20d1a1db8fdd2))

## [3.11.0](https://github.com/openfoodfacts/smooth-app/compare/v3.10.3...v3.11.0) (2022-09-04)


### Features

* Add a gallery of the images selected and uploaded for a product ([#2801](https://github.com/openfoodfacts/smooth-app/issues/2801)) ([c706839](https://github.com/openfoodfacts/smooth-app/commit/c70683939db4324f3299f0c91e103e3eb7368584))


### Miscellaneous

* **deps:** bump flutter_launcher_icons in /packages/smooth_app ([#2873](https://github.com/openfoodfacts/smooth-app/issues/2873)) ([242ec9d](https://github.com/openfoodfacts/smooth-app/commit/242ec9d91868a1c0e46f2991f58b1c2ce6366951))
* New Crowdin translations ([#2914](https://github.com/openfoodfacts/smooth-app/issues/2914)) ([d1b9020](https://github.com/openfoodfacts/smooth-app/commit/d1b902084b538407575e616169d5bd66d1770982))

## [3.10.3](https://github.com/openfoodfacts/smooth-app/compare/v3.10.2...v3.10.3) (2022-09-03)


### Bug Fixes

* Revert MLKit library to 0.3.0 ([#2907](https://github.com/openfoodfacts/smooth-app/issues/2907)) ([c35b0a2](https://github.com/openfoodfacts/smooth-app/commit/c35b0a2768975330277edbd6b59b8ca66de25d03))


### Miscellaneous

* **deps:** bump path from 1.8.0 to 1.8.2 in /packages/smooth_app ([#2894](https://github.com/openfoodfacts/smooth-app/issues/2894)) ([2fdeda4](https://github.com/openfoodfacts/smooth-app/commit/2fdeda41e1922611df89e76bcd200a8bc39b4f58))
* New Crowdin translations ([#2908](https://github.com/openfoodfacts/smooth-app/issues/2908)) ([eff3886](https://github.com/openfoodfacts/smooth-app/commit/eff388657828f7895364de6f55a3fa0ac3b04009))

## [3.10.2](https://github.com/openfoodfacts/smooth-app/compare/v3.10.1...v3.10.2) (2022-09-02)


### Miscellaneous

* New Crowdin translations ([#2900](https://github.com/openfoodfacts/smooth-app/issues/2900)) ([0167d9d](https://github.com/openfoodfacts/smooth-app/commit/0167d9dccc6bc20a5a6ba0e297ec08f0c6b17f7c))

## [3.10.1](https://github.com/openfoodfacts/smooth-app/compare/v3.10.0...v3.10.1) (2022-09-01)


### Bug Fixes

* Fixes for Flutter version 3.3 ([#2884](https://github.com/openfoodfacts/smooth-app/issues/2884)) ([254a9b7](https://github.com/openfoodfacts/smooth-app/commit/254a9b725eb1ad5df4ddbc147b6d5a8c5f8cc587))


### Automation

* fix PR ([#2888](https://github.com/openfoodfacts/smooth-app/issues/2888)) ([bfeedeb](https://github.com/openfoodfacts/smooth-app/commit/bfeedeb699b56195f317ef90e440dd391a1762cd))


### Miscellaneous

* **deps:** bump google_mlkit_barcode_scanning in /packages/smooth_app ([#2881](https://github.com/openfoodfacts/smooth-app/issues/2881)) ([46c4f36](https://github.com/openfoodfacts/smooth-app/commit/46c4f36342ca6090f2e63bbf7076b2b1f5d0d794))

## [3.10.0](https://github.com/openfoodfacts/smooth-app/compare/v3.9.0...v3.10.0) (2022-09-01)


### Features

* Bring back the quick setting tile on Android ([#2870](https://github.com/openfoodfacts/smooth-app/issues/2870)) ([0c7e236](https://github.com/openfoodfacts/smooth-app/commit/0c7e236a381a3237d0d524077b4779846dd93e1f))


### Bug Fixes

* Background image upload ([#2433](https://github.com/openfoodfacts/smooth-app/issues/2433)) ([cf4fa6a](https://github.com/openfoodfacts/smooth-app/commit/cf4fa6aebe30a769a57ce2c71bc23d4473a7a8e4))


### Automation

* disabling run for dependabot PRs ([4296daf](https://github.com/openfoodfacts/smooth-app/commit/4296dafb0a9748bbed640dddf19d6eb4667dcb89))


### Miscellaneous

* **deps:** bump barcode_widget in /packages/smooth_app ([#2875](https://github.com/openfoodfacts/smooth-app/issues/2875)) ([2fa796e](https://github.com/openfoodfacts/smooth-app/commit/2fa796e868554117510dea6c3fef9e5b8a8eb742))
* **deps:** bump flutter_svg in /packages/smooth_app ([#2874](https://github.com/openfoodfacts/smooth-app/issues/2874)) ([c1e3651](https://github.com/openfoodfacts/smooth-app/commit/c1e36513ad3aa3db054b14b39e3ac9d80646bb96))
* **deps:** bump sentry_flutter in /packages/smooth_app ([#2877](https://github.com/openfoodfacts/smooth-app/issues/2877)) ([94d85c9](https://github.com/openfoodfacts/smooth-app/commit/94d85c98ab254dd546033d0afd8e57ebcf3aae03))
* New Crowdin translations ([#2878](https://github.com/openfoodfacts/smooth-app/issues/2878)) ([2b969e9](https://github.com/openfoodfacts/smooth-app/commit/2b969e921a79ba0924894749e9b101ba2ba0d3b3))
* New Crowdin translations ([#2886](https://github.com/openfoodfacts/smooth-app/issues/2886)) ([fc9711b](https://github.com/openfoodfacts/smooth-app/commit/fc9711bd9ca41d8486e6c35ba8b5354d1671c4ad))

## [3.9.0](https://github.com/openfoodfacts/smooth-app/compare/v3.8.1...v3.9.0) (2022-08-30)


### Features

* [#2852](https://github.com/openfoodfacts/smooth-app/issues/2852) - Matomo message when barcode is not found ([#2854](https://github.com/openfoodfacts/smooth-app/issues/2854)) ([3dca648](https://github.com/openfoodfacts/smooth-app/commit/3dca6488006f9dc043a600522ef16c2fcd5b50e6))
* Add to list horizontal buttons ([#2871](https://github.com/openfoodfacts/smooth-app/issues/2871)) ([1f72ce6](https://github.com/openfoodfacts/smooth-app/commit/1f72ce62ce23316dbd9caedc643416eb2eee55a8))


### Bug Fixes

* [#1538](https://github.com/openfoodfacts/smooth-app/issues/1538) - refactoring of image cropper ([#2858](https://github.com/openfoodfacts/smooth-app/issues/2858)) ([394cf4c](https://github.com/openfoodfacts/smooth-app/commit/394cf4cf1831c2009f18bed0ae172767a419b7e3))
* [#2841](https://github.com/openfoodfacts/smooth-app/issues/2841) - from "AddNewProductPage", no need to be logged in to add data ([#2844](https://github.com/openfoodfacts/smooth-app/issues/2844)) ([474b3d8](https://github.com/openfoodfacts/smooth-app/commit/474b3d8eb67c3b71dd138e169c895b1f41e0e568))
* improve ios launch screen on notch devices ([#2810](https://github.com/openfoodfacts/smooth-app/issues/2810)) ([903d3fc](https://github.com/openfoodfacts/smooth-app/commit/903d3fce18c4a32cdfdbf4c4a70c50d2097fa794))
* Placeholder image in case of image not loading ([#2857](https://github.com/openfoodfacts/smooth-app/issues/2857)) ([4187014](https://github.com/openfoodfacts/smooth-app/commit/418701472bb5c2dbd2a09b76f9fb5374d4ed6928))


### Automation

* fix: Running workflows on pr's from forks ([#2847](https://github.com/openfoodfacts/smooth-app/issues/2847)) ([36443f7](https://github.com/openfoodfacts/smooth-app/commit/36443f7a905f98b76a4f9f26bce138883c2c455a))


### Miscellaneous

* New Crowdin translations ([#2850](https://github.com/openfoodfacts/smooth-app/issues/2850)) ([7526a4c](https://github.com/openfoodfacts/smooth-app/commit/7526a4c78cb44f9981b7ab34a4ac04472aa12652))
* New Crowdin translations to review and merge ([#2838](https://github.com/openfoodfacts/smooth-app/issues/2838)) ([98576d6](https://github.com/openfoodfacts/smooth-app/commit/98576d63d55aafcad86cc264e1bd1e5fc84fb683))
* New Crowdin translations to review and merge ([#2842](https://github.com/openfoodfacts/smooth-app/issues/2842)) ([45764d9](https://github.com/openfoodfacts/smooth-app/commit/45764d910fa761f8ff6b7e95cd5a55d5dd799b56))
* New Crowdin translations to review and merge ([#2848](https://github.com/openfoodfacts/smooth-app/issues/2848)) ([85f491b](https://github.com/openfoodfacts/smooth-app/commit/85f491b4e7af4a9d44383760db2ee39ed291db70))

## [3.8.1](https://github.com/openfoodfacts/smooth-app/compare/v3.8.0...v3.8.1) (2022-08-25)


### Miscellaneous

* New Crowdin translations ([#2743](https://github.com/openfoodfacts/smooth-app/issues/2743)) ([43ab9cf](https://github.com/openfoodfacts/smooth-app/commit/43ab9cf3c0d962f7e67771062d19a1573697cdc3))

## [3.8.0](https://github.com/openfoodfacts/smooth-app/compare/v3.7.4...v3.8.0) (2022-08-24)


### Features

* Improvements for the decoding process (1/3) ([#2835](https://github.com/openfoodfacts/smooth-app/issues/2835)) ([9598b25](https://github.com/openfoodfacts/smooth-app/commit/9598b254f3b04f5a4e91c8428abed1be34eef575))


### Bug Fixes

* Splash on Android 24 ([#2832](https://github.com/openfoodfacts/smooth-app/issues/2832)) ([ab068ed](https://github.com/openfoodfacts/smooth-app/commit/ab068edd412711e3655dd7191d79d4f067e53d8a))


### Automation

* Finalize new pipline ([#2824](https://github.com/openfoodfacts/smooth-app/issues/2824)) ([cbe7677](https://github.com/openfoodfacts/smooth-app/commit/cbe7677c52e924da3faaef39e38b22daf5468086))


### Miscellaneous

* **deps:** bump fastlane in /packages/smooth_app/android ([#2828](https://github.com/openfoodfacts/smooth-app/issues/2828)) ([6f1823e](https://github.com/openfoodfacts/smooth-app/commit/6f1823e96b798bbd0acfb1e66e84d431723c2d2a))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#2827](https://github.com/openfoodfacts/smooth-app/issues/2827)) ([a73fa69](https://github.com/openfoodfacts/smooth-app/commit/a73fa69aca78b02259e53f9db6f50b8407bbd36b))


### Documentation

* Start cleaning the roadmap ([#2815](https://github.com/openfoodfacts/smooth-app/issues/2815)) ([d506209](https://github.com/openfoodfacts/smooth-app/commit/d5062099110dde7428d218d3cde44c6d2037771e))

## [3.7.4](https://github.com/openfoodfacts/smooth-app/compare/v3.7.3...v3.7.4) (2022-08-21)


### Automation

* Fix use inputs not env ([#2822](https://github.com/openfoodfacts/smooth-app/issues/2822)) ([47df2b5](https://github.com/openfoodfacts/smooth-app/commit/47df2b59f69a634a109d3c0ee7c1ab7d2e1ddcf7))

## [3.7.3](https://github.com/openfoodfacts/smooth-app/compare/v3.7.2...v3.7.3) (2022-08-21)


### Automation

* Fix secret naming ([#2820](https://github.com/openfoodfacts/smooth-app/issues/2820)) ([28d41e6](https://github.com/openfoodfacts/smooth-app/commit/28d41e6e307336ef6e7ed7792c9007947090670e))

## [3.7.2](https://github.com/openfoodfacts/smooth-app/compare/v3.7.1...v3.7.2) (2022-08-21)


### Automation

* Fix wrong env name ([#2818](https://github.com/openfoodfacts/smooth-app/issues/2818)) ([5399834](https://github.com/openfoodfacts/smooth-app/commit/5399834a1cecdd5a76cca08c0dde08ff567ca394))

## [3.7.1](https://github.com/openfoodfacts/smooth-app/compare/v3.7.0...v3.7.1) (2022-08-21)


### Automation

* Fix not outputting values from release-please ([#2816](https://github.com/openfoodfacts/smooth-app/issues/2816)) ([903f78e](https://github.com/openfoodfacts/smooth-app/commit/903f78ec01711e5f6ce399d87f057ccc313da603))

## [3.7.0](https://github.com/openfoodfacts/smooth-app/compare/v3.6.0...v3.7.0) (2022-08-20)


### Features

* [#2174](https://github.com/openfoodfacts/smooth-app/issues/2174) - doomscrolling instead of "download more" button ([#2770](https://github.com/openfoodfacts/smooth-app/issues/2770)) ([c821f6d](https://github.com/openfoodfacts/smooth-app/commit/c821f6d2fecb4ce7c529f7ff9931707aded60ba3))
* [#2785](https://github.com/openfoodfacts/smooth-app/issues/2785) - async access to dao product list ([#2788](https://github.com/openfoodfacts/smooth-app/issues/2788)) ([d922511](https://github.com/openfoodfacts/smooth-app/commit/d922511a32903332eb07e0a3b23f371155ebda17))
* Edit product page UI improvements ([#2754](https://github.com/openfoodfacts/smooth-app/issues/2754)) ([8ed337b](https://github.com/openfoodfacts/smooth-app/commit/8ed337bfdeffa81d78363cc9b8d63e0daffdfc13))
* Horizontal buttons for Dialogs ([#2626](https://github.com/openfoodfacts/smooth-app/issues/2626)) ([ddb8bea](https://github.com/openfoodfacts/smooth-app/commit/ddb8bea405ea6401600bc437baed9921d56f8059))
* Show osm attribution + removed matomo_tracker fork ([#2740](https://github.com/openfoodfacts/smooth-app/issues/2740)) ([f6f8511](https://github.com/openfoodfacts/smooth-app/commit/f6f851179cb8d59519d68679f2b75189be8153a6))
* Sign up form: try to highlight the issue ([#2535](https://github.com/openfoodfacts/smooth-app/issues/2535)) ([d08b1bd](https://github.com/openfoodfacts/smooth-app/commit/d08b1bd3772838fee3747d7f174a9396100358bd))
* use modals for navigating to editing screens ([#2797](https://github.com/openfoodfacts/smooth-app/issues/2797)) ([3431933](https://github.com/openfoodfacts/smooth-app/commit/3431933907228745316f418b4a5964e22a9ded94))


### Bug Fixes

* [#2553](https://github.com/openfoodfacts/smooth-app/issues/2553) - upgrade to off-dart 1.24.0 + categories not completed ([#2795](https://github.com/openfoodfacts/smooth-app/issues/2795)) ([133071d](https://github.com/openfoodfacts/smooth-app/commit/133071dea9c2ab398f51ae23e38e2c36a39a5d4d))
* [#2729](https://github.com/openfoodfacts/smooth-app/issues/2729) - product query page - simplified top messages and buttons ([#2736](https://github.com/openfoodfacts/smooth-app/issues/2736)) ([dee9be3](https://github.com/openfoodfacts/smooth-app/commit/dee9be35a3efde29302de2c1cecb0bea98f5b8ed))
* [#2730](https://github.com/openfoodfacts/smooth-app/issues/2730) - removed $ in "contact" translations ([#2734](https://github.com/openfoodfacts/smooth-app/issues/2734)) ([462e73f](https://github.com/openfoodfacts/smooth-app/commit/462e73ff3f0df72b40d50911cf9b4ad00a704e22))
* [#2773](https://github.com/openfoodfacts/smooth-app/issues/2773) - appropriate "clear?" and "delete?" messages for user lists ([#2778](https://github.com/openfoodfacts/smooth-app/issues/2778)) ([3deb4cb](https://github.com/openfoodfacts/smooth-app/commit/3deb4cbeb535c10446b36af3215725acc40e507b))
* [#2774](https://github.com/openfoodfacts/smooth-app/issues/2774) - moved items in EditProductPage ([#2779](https://github.com/openfoodfacts/smooth-app/issues/2779)) ([9e11f50](https://github.com/openfoodfacts/smooth-app/commit/9e11f50dbe2fb91104d6e18ca2e298b2c622ebd7))
* [#2776](https://github.com/openfoodfacts/smooth-app/issues/2776) - more standard user preferences app bar ([#2780](https://github.com/openfoodfacts/smooth-app/issues/2780)) ([4abe9fe](https://github.com/openfoodfacts/smooth-app/commit/4abe9fe832f43a38beaa02df29c3c91cc4278cc0))
* back button invisible for some preferences ([#2760](https://github.com/openfoodfacts/smooth-app/issues/2760)) ([e58db02](https://github.com/openfoodfacts/smooth-app/commit/e58db0284619bdf6126e568d1ac26f0fb1a5def4))
* Offline product knowledge panel issue ([#2693](https://github.com/openfoodfacts/smooth-app/issues/2693)) ([4052a84](https://github.com/openfoodfacts/smooth-app/commit/4052a848d178164962f302c8ff76c0aabd6c2435))
* screenshot - different Key for different screens ([#2798](https://github.com/openfoodfacts/smooth-app/issues/2798)) ([e798376](https://github.com/openfoodfacts/smooth-app/commit/e798376f1c2d4aa44c62ac3830ccc334c89699dd))
* support back swipe on iOS product page ([#2792](https://github.com/openfoodfacts/smooth-app/issues/2792)) ([f2bb63f](https://github.com/openfoodfacts/smooth-app/commit/f2bb63f1381d9f7b3cb1796462b41e40261261ae))
* text alignment in attribute chips ([#2786](https://github.com/openfoodfacts/smooth-app/issues/2786)) ([c5e5ef8](https://github.com/openfoodfacts/smooth-app/commit/c5e5ef8866d79bd8d25fb6743484a12d01a3f87d))
* unsupported-locale-update ([#2766](https://github.com/openfoodfacts/smooth-app/issues/2766)) ([6fe4f22](https://github.com/openfoodfacts/smooth-app/commit/6fe4f22ed981610ce3fd489316e5a93fb4688b1d))


### Miscellaneous

* **deps:** bump crowdin/github-action from 1.4.10 to 1.4.11 ([#2733](https://github.com/openfoodfacts/smooth-app/issues/2733)) ([22cea90](https://github.com/openfoodfacts/smooth-app/commit/22cea90c7997b6e3ce12eca19276291614a66f0e))
* **deps:** bump crowdin/github-action from 1.4.11 to 1.4.12 ([#2789](https://github.com/openfoodfacts/smooth-app/issues/2789)) ([c52327e](https://github.com/openfoodfacts/smooth-app/commit/c52327e4dbcbf4a127b8c459086951e902f56c61))
* **deps:** bump fastlane in /packages/smooth_app/android ([#2782](https://github.com/openfoodfacts/smooth-app/issues/2782)) ([9502be8](https://github.com/openfoodfacts/smooth-app/commit/9502be83ceffa27afb3598f6d3a28b23bae70876))
* **deps:** bump fastlane in /packages/smooth_app/ios ([#2783](https://github.com/openfoodfacts/smooth-app/issues/2783)) ([7da8530](https://github.com/openfoodfacts/smooth-app/commit/7da85303a3c4f42a50532d0b92a6462429452c16))
* New Crowdin translations to review and merge ([#2677](https://github.com/openfoodfacts/smooth-app/issues/2677)) ([08f6e48](https://github.com/openfoodfacts/smooth-app/commit/08f6e487860c14d5b28efb81f0ae81a5a4c285c3))
* productQueryPage - refactored without ScaffoldMessenger ([#2769](https://github.com/openfoodfacts/smooth-app/issues/2769)) ([04d311e](https://github.com/openfoodfacts/smooth-app/commit/04d311e04da1cc3cc7044a5f153be238c429eb39))


### Documentation

* add Weekly meeting ([#2803](https://github.com/openfoodfacts/smooth-app/issues/2803)) ([eb32eaf](https://github.com/openfoodfacts/smooth-app/commit/eb32eaf4957859f1b0ff33865ad66d71f898459f))
* document the forks we depend on ([#2717](https://github.com/openfoodfacts/smooth-app/issues/2717)) ([f6d7e08](https://github.com/openfoodfacts/smooth-app/commit/f6d7e081f88dc2403ec8f1e46208b6beb8d09cb8))


### Refactoring

* [#920](https://github.com/openfoodfacts/smooth-app/issues/920) - when relevant, switched to `Navigator.push<void>` ([#2799](https://github.com/openfoodfacts/smooth-app/issues/2799)) ([18ce300](https://github.com/openfoodfacts/smooth-app/commit/18ce3004e868e3cd14ba6799afdb555972c2daff))


### Automation

* extra security ([#2791](https://github.com/openfoodfacts/smooth-app/issues/2791)) ([6ee068c](https://github.com/openfoodfacts/smooth-app/commit/6ee068c80ede5691627476191ecb9124673c1861))
* extra security, prevent the intruction of vulnerable deps ([6ee068c](https://github.com/openfoodfacts/smooth-app/commit/6ee068c80ede5691627476191ecb9124673c1861))
* Final release fix ([aa35277](https://github.com/openfoodfacts/smooth-app/commit/aa352779c1b8b756054752aed9ad96819831ca4b))
* Major release update ([#2777](https://github.com/openfoodfacts/smooth-app/issues/2777)) ([c4ccd79](https://github.com/openfoodfacts/smooth-app/commit/c4ccd79b5f74aab5251e9ce08f9bceea34fae326))
* Major release update fix ([#2811](https://github.com/openfoodfacts/smooth-app/issues/2811)) ([bbe5635](https://github.com/openfoodfacts/smooth-app/commit/bbe56359f5df1aed4a0b273c378e2c17087bcf47))

## [3.6.0](https://github.com/openfoodfacts/smooth-app/compare/v3.5.1...v3.6.0) (2022-08-04)


### Features

* [#1343](https://github.com/openfoodfacts/smooth-app/issues/1343) - "world" queries and faster cached result display ([#2718](https://github.com/openfoodfacts/smooth-app/issues/2718)) ([8599d10](https://github.com/openfoodfacts/smooth-app/commit/8599d10f94779957ae372dd8d086864155f015fb))
* [#2396](https://github.com/openfoodfacts/smooth-app/issues/2396) - better memory management - load products only when needed ([#2609](https://github.com/openfoodfacts/smooth-app/issues/2609)) ([115722b](https://github.com/openfoodfacts/smooth-app/commit/115722b6136ab4218b3ddfae1a6e666c65325525))
* [#2503](https://github.com/openfoodfacts/smooth-app/issues/2503) - language selector now in "App Settings" (for all users) ([#2658](https://github.com/openfoodfacts/smooth-app/issues/2658)) ([0c5fab5](https://github.com/openfoodfacts/smooth-app/commit/0c5fab5c8d21a833d77d49fc6371a15c48c20c46))
* [#2647](https://github.com/openfoodfacts/smooth-app/issues/2647) - added a refresh gesture to edit product page ([#2649](https://github.com/openfoodfacts/smooth-app/issues/2649)) ([e163167](https://github.com/openfoodfacts/smooth-app/commit/e1631679bd3cb6b17f12f13114f5fdb9da2957d7))
* [#2653](https://github.com/openfoodfacts/smooth-app/issues/2653) - added asset haute-valeur-environnementale.90x90.svg ([#2654](https://github.com/openfoodfacts/smooth-app/issues/2654)) ([96f7b86](https://github.com/openfoodfacts/smooth-app/commit/96f7b8618ae12e12f7a010891ba76d6cf8672712))
* [#2671](https://github.com/openfoodfacts/smooth-app/issues/2671) - product lists - downloads products when not in local database ([#2673](https://github.com/openfoodfacts/smooth-app/issues/2673)) ([b08dc60](https://github.com/openfoodfacts/smooth-app/commit/b08dc608fe9aea6f53b2d6258644e2cec26c4f72))
* [#2705](https://github.com/openfoodfacts/smooth-app/issues/2705) - barcode copy from product edit page ([#2709](https://github.com/openfoodfacts/smooth-app/issues/2709)) ([a713ccd](https://github.com/openfoodfacts/smooth-app/commit/a713ccdda0b729abb4ae1eb1a9d581d3163cc665))
* added feat in dev mode to preload 1k products ([#2661](https://github.com/openfoodfacts/smooth-app/issues/2661)) ([37e5b75](https://github.com/openfoodfacts/smooth-app/commit/37e5b75f64e59d96fa47f9495d464c9f1eae7c5a))
* make text fields design use less space ([#2725](https://github.com/openfoodfacts/smooth-app/issues/2725)) ([bff9e92](https://github.com/openfoodfacts/smooth-app/commit/bff9e92e040438121683ecf7f439aa891817546c))


### Bug Fixes

* [#2291](https://github.com/openfoodfacts/smooth-app/issues/2291) - removed flawed specific font (back to default fonts) ([#2657](https://github.com/openfoodfacts/smooth-app/issues/2657)) ([180c817](https://github.com/openfoodfacts/smooth-app/commit/180c8175622766276cf1ea41c7a1899769f85868))
* [#2682](https://github.com/openfoodfacts/smooth-app/issues/2682) - no more trying to display null panels ([#2684](https://github.com/openfoodfacts/smooth-app/issues/2684)) ([00a717e](https://github.com/openfoodfacts/smooth-app/commit/00a717ee4b59b3e2319f6f11a6893cb53d364d19))
* [#2706](https://github.com/openfoodfacts/smooth-app/issues/2706) - now we display the "LOGIN!" button only if not logged in ([#2714](https://github.com/openfoodfacts/smooth-app/issues/2714)) ([a845721](https://github.com/openfoodfacts/smooth-app/commit/a845721b0206d1b2f1f5bd25249f11115dcb1aef))
* added loading indicator while sign-in in process ([#2727](https://github.com/openfoodfacts/smooth-app/issues/2727)) ([5af58b9](https://github.com/openfoodfacts/smooth-app/commit/5af58b9396c93e1c6caafa6eef84337fa2f3aed8))
* AutocompleteWidget: Scrollbar + dividers + correct width ([#2704](https://github.com/openfoodfacts/smooth-app/issues/2704)) ([1618781](https://github.com/openfoodfacts/smooth-app/commit/1618781d6e74c8d296d659aa1bfe82b20e63a7e1))
* in dark mode, the barcode should be white ([#2702](https://github.com/openfoodfacts/smooth-app/issues/2702)) ([c58ab1b](https://github.com/openfoodfacts/smooth-app/commit/c58ab1b68427a00f988feb4e2e5776dfbecdcd9e))
* in gallery view the dots are not synchronize with the position of the photo, when the screen is launched ([#2700](https://github.com/openfoodfacts/smooth-app/issues/2700)) ([8bd4e9f](https://github.com/openfoodfacts/smooth-app/commit/8bd4e9ff4dfca10afc42d7976a3828616f6bc95f))
* localized title for email ([#2691](https://github.com/openfoodfacts/smooth-app/issues/2691)) ([aa294b4](https://github.com/openfoodfacts/smooth-app/commit/aa294b4e6ed20a373c3831e014fac285a73f7f1a))
* Login button whole width centre ([#2668](https://github.com/openfoodfacts/smooth-app/issues/2668)) ([9acaddf](https://github.com/openfoodfacts/smooth-app/commit/9acaddf1cfe89a2d29b262b89fdf233b26a23d3d))
* new svg asset ([#2688](https://github.com/openfoodfacts/smooth-app/issues/2688)) ([7f12148](https://github.com/openfoodfacts/smooth-app/commit/7f121482d6140e6cb902db0c935b22604a738cd2))
* Padding in language section ([#2690](https://github.com/openfoodfacts/smooth-app/issues/2690)) ([9057659](https://github.com/openfoodfacts/smooth-app/commit/905765919fc81efa6b97729284a8bf70ce60d02c))
* Rounded the load more products in search button [#1900](https://github.com/openfoodfacts/smooth-app/issues/1900) ([#2663](https://github.com/openfoodfacts/smooth-app/issues/2663)) ([dd9c9c6](https://github.com/openfoodfacts/smooth-app/commit/dd9c9c6d6fda874963cfbd1392a7bee2e016f2cb))
* svg asset ([#2710](https://github.com/openfoodfacts/smooth-app/issues/2710)) ([89ffd1e](https://github.com/openfoodfacts/smooth-app/commit/89ffd1ef9386227ab3380a6474ec433538567f06))
* svg asset nature et progres + bleu blanc coeur ([#2722](https://github.com/openfoodfacts/smooth-app/issues/2722)) ([ef639b3](https://github.com/openfoodfacts/smooth-app/commit/ef639b325c820c4a01f3c20bbde707adec8a3377))
* svgAsset - additional svg assets ([#2686](https://github.com/openfoodfacts/smooth-app/issues/2686)) ([6a0ef19](https://github.com/openfoodfacts/smooth-app/commit/6a0ef198ec7e426399fd5585b8b2a426d6df9fd6))
* The virtual keyboard is sometimes visible after clicking on the Search field on the homepage ([#2712](https://github.com/openfoodfacts/smooth-app/issues/2712)) ([16ca53b](https://github.com/openfoodfacts/smooth-app/commit/16ca53bd030e3558a090994c9bb6455f30c36d74))
* use smoothcard in edit_product_page ([#2723](https://github.com/openfoodfacts/smooth-app/issues/2723)) ([af1a45f](https://github.com/openfoodfacts/smooth-app/commit/af1a45f973987905e2cc8a380d4694979b2ce9c0))

## [3.5.1](https://github.com/openfoodfacts/smooth-app/compare/3.4.6...v3.5.1) (2022-07-23)


### Features

* [#2337](https://github.com/openfoodfacts/smooth-app/issues/2337) - additional "power user" product edit page ([#2617](https://github.com/openfoodfacts/smooth-app/issues/2617)) ([d5017b4](https://github.com/openfoodfacts/smooth-app/commit/d5017b4f94db1cac53694eb45dfc9e6839043d7a))
* [#2364](https://github.com/openfoodfacts/smooth-app/issues/2364) - new preferences toggles for ingredients / nutrition expand mode ([#2634](https://github.com/openfoodfacts/smooth-app/issues/2634)) ([cc7c062](https://github.com/openfoodfacts/smooth-app/commit/cc7c062e555a63739708df5bd337316b5b10df42))
* [#2396](https://github.com/openfoodfacts/smooth-app/issues/2396) - preparatory step with simple refactoring ([#2593](https://github.com/openfoodfacts/smooth-app/issues/2593)) ([27681d1](https://github.com/openfoodfacts/smooth-app/commit/27681d101e6f6ebdc82a016aa5d032a0f74662a4))
* [#2475](https://github.com/openfoodfacts/smooth-app/issues/2475) - "contribute" now links to "in app" to-be-completed page ([#2623](https://github.com/openfoodfacts/smooth-app/issues/2623)) ([9b52190](https://github.com/openfoodfacts/smooth-app/commit/9b52190d3065758ab50b7f50ae12ec8f433318a4))
* [#2501](https://github.com/openfoodfacts/smooth-app/issues/2501) - added "origins" in edit product page ([#2571](https://github.com/openfoodfacts/smooth-app/issues/2571)) ([2b60cb5](https://github.com/openfoodfacts/smooth-app/commit/2b60cb5fd05639b100f844e7424cba6bb7113140))
* [#2513](https://github.com/openfoodfacts/smooth-app/issues/2513) - product page - moved higher the action bar ([#2615](https://github.com/openfoodfacts/smooth-app/issues/2615)) ([5816934](https://github.com/openfoodfacts/smooth-app/commit/581693420dc0ad8e9a0e584e88e401e4666b5bb8))
* [#2563](https://github.com/openfoodfacts/smooth-app/issues/2563) - edit product page - added top barcode display and leading/trailing icons ([#2567](https://github.com/openfoodfacts/smooth-app/issues/2567)) ([b16d6d6](https://github.com/openfoodfacts/smooth-app/commit/b16d6d67cbee1b27396e9d7edce99b186f78a5ae))
* [#2572](https://github.com/openfoodfacts/smooth-app/issues/2572) - added icons for ingredients and nutrition in edit product page ([#2577](https://github.com/openfoodfacts/smooth-app/issues/2577)) ([168d468](https://github.com/openfoodfacts/smooth-app/commit/168d4688f4859a498843067475d7b34cd86902c2))
* [#2573](https://github.com/openfoodfacts/smooth-app/issues/2573) - KP cells are expanded on detail pages ([#2581](https://github.com/openfoodfacts/smooth-app/issues/2581)) ([1eb6712](https://github.com/openfoodfacts/smooth-app/commit/1eb6712ffb0820c677ad503c3e62c56b3a49bcec))
* [#2574](https://github.com/openfoodfacts/smooth-app/issues/2574) - added explanations for origins, categories and packaging ([#2580](https://github.com/openfoodfacts/smooth-app/issues/2580)) ([bbcfd87](https://github.com/openfoodfacts/smooth-app/commit/bbcfd87f2620cf6d52ee0437bcdc2844173d4271))
* Language filter ([#2539](https://github.com/openfoodfacts/smooth-app/issues/2539)) ([d856b35](https://github.com/openfoodfacts/smooth-app/commit/d856b350356c10a941954125cee21d3e079c4198))
* Remove a maximum of hardcoded sizes and move Padding to Directional ones ([#2534](https://github.com/openfoodfacts/smooth-app/issues/2534)) ([9ebe5c8](https://github.com/openfoodfacts/smooth-app/commit/9ebe5c849c9967289e861c57ad9f7c45b58ad788))
* Smooth Dialog with an axis for buttons ([#2587](https://github.com/openfoodfacts/smooth-app/issues/2587)) ([4255a5f](https://github.com/openfoodfacts/smooth-app/commit/4255a5faef1f611adfc299c56b0b033f096d9e38))


### Bug Fixes

* [#2009](https://github.com/openfoodfacts/smooth-app/issues/2009) - product page will always pull down - and refresh ([#2618](https://github.com/openfoodfacts/smooth-app/issues/2618)) ([ca960ed](https://github.com/openfoodfacts/smooth-app/commit/ca960ed4d98d95a5971c69723dfc0bd8c900cf79))
* [#2530](https://github.com/openfoodfacts/smooth-app/issues/2530) - replaced the score colors with a score emoji ([#2569](https://github.com/openfoodfacts/smooth-app/issues/2569)) ([a1e096c](https://github.com/openfoodfacts/smooth-app/commit/a1e096c044e8eaf3bd189d34b97ff20ed24c717f))
* [#2561](https://github.com/openfoodfacts/smooth-app/issues/2561) - fixed value+unit management in nutrient page ([#2568](https://github.com/openfoodfacts/smooth-app/issues/2568)) ([750f429](https://github.com/openfoodfacts/smooth-app/commit/750f429d2679e02e5525eab1aed2f9d31bba217f))
* [#2575](https://github.com/openfoodfacts/smooth-app/issues/2575) - fixed brightness check for app icon ([#2579](https://github.com/openfoodfacts/smooth-app/issues/2579)) ([8446b30](https://github.com/openfoodfacts/smooth-app/commit/8446b3082a391b29843a72a2c742152835038952))
* better place holder when no internet connection ([#2560](https://github.com/openfoodfacts/smooth-app/issues/2560)) ([e4ea159](https://github.com/openfoodfacts/smooth-app/commit/e4ea159685342a92dc148793dbadf9a46d662647))
* double-response mechanism in the scan screen ([#2632](https://github.com/openfoodfacts/smooth-app/issues/2632)) ([68d7c54](https://github.com/openfoodfacts/smooth-app/commit/68d7c5484d267cfd53849b8e9cdf96b3c4855ff8))
* ean - now we display ean8 (and not just ean13) ([#2596](https://github.com/openfoodfacts/smooth-app/issues/2596)) ([390ea3c](https://github.com/openfoodfacts/smooth-app/commit/390ea3cc4d144b814d78c1d3927dc9577464ea32))
* Ensure all text inputs have coherent cursors + heights ([#2578](https://github.com/openfoodfacts/smooth-app/issues/2578)) ([6ad23ae](https://github.com/openfoodfacts/smooth-app/commit/6ad23aefb277061f8c7706a2afb1ec5b25bf0918))

## [0.1.0](https://www.github.com/openfoodfacts/smooth-app/compare/v0.0.2...v0.1.0) (2021-11-27)


### Features

* [#657](https://www.github.com/openfoodfacts/smooth-app/issues/657) - nutriscore+ecoscore, then mandatory attributes, then groups and important attributes ([#658](https://www.github.com/openfoodfacts/smooth-app/issues/658)) ([09a21c3](https://www.github.com/openfoodfacts/smooth-app/commit/09a21c3b050180a32e361cf7583bb97ec2f45a7b))
* [#657](https://www.github.com/openfoodfacts/smooth-app/issues/657) (2) - same behavior for label attribute when mandatory or not ([#665](https://www.github.com/openfoodfacts/smooth-app/issues/665)) ([2f6a38d](https://www.github.com/openfoodfacts/smooth-app/commit/2f6a38d8236c65e8ad015f3a87287e32435c49e5))
* [#671](https://www.github.com/openfoodfacts/smooth-app/issues/671) - github magic trick ([da31f5c](https://www.github.com/openfoodfacts/smooth-app/commit/da31f5c74c07a5ff867cdfc6a9cc6931f803ab2b))
* [#671](https://www.github.com/openfoodfacts/smooth-app/issues/671) - removed the "very important" attribute importance ([814cb23](https://www.github.com/openfoodfacts/smooth-app/commit/814cb236ff3b000b7bbecdc3f1aa119a6aaf5b12))
* [#671](https://www.github.com/openfoodfacts/smooth-app/issues/671) - removed the "very important" attribute importance ([#672](https://www.github.com/openfoodfacts/smooth-app/issues/672)) ([69bdefb](https://www.github.com/openfoodfacts/smooth-app/commit/69bdefbaab9b9379c16ef94ec038d51df70f27d5))
* [#678](https://www.github.com/openfoodfacts/smooth-app/issues/678) - added bottom navigation bar to product page ([#679](https://www.github.com/openfoodfacts/smooth-app/issues/679)) ([212dd31](https://www.github.com/openfoodfacts/smooth-app/commit/212dd31d9171af22a412287091a920db2bba271a))
* [#682](https://www.github.com/openfoodfacts/smooth-app/issues/682) - add a "Clear all" menu item in the product history page ([#683](https://www.github.com/openfoodfacts/smooth-app/issues/683)) ([b672d2a](https://www.github.com/openfoodfacts/smooth-app/commit/b672d2a1108cb1966c21498df7b3c61475825e40))


### Bug Fixes

* [#684](https://www.github.com/openfoodfacts/smooth-app/issues/684) - writing in white when in dark mode for score card ([#688](https://www.github.com/openfoodfacts/smooth-app/issues/688)) ([aec0df6](https://www.github.com/openfoodfacts/smooth-app/commit/aec0df6ba979b2b81f3ae697d91b3a690a7bd6ad))
* [#687](https://www.github.com/openfoodfacts/smooth-app/issues/687) - safer product list load ([#689](https://www.github.com/openfoodfacts/smooth-app/issues/689)) ([3ebed5c](https://www.github.com/openfoodfacts/smooth-app/commit/3ebed5c49c4d2638bd94b680713490c07646454b))
* [#687](https://www.github.com/openfoodfacts/smooth-app/issues/687) (2) - product lists loaded from db now only display actual products ([#696](https://www.github.com/openfoodfacts/smooth-app/issues/696)) ([a1012c1](https://www.github.com/openfoodfacts/smooth-app/commit/a1012c190b705f31a00bf69d3fc9a03e02a2b690))
* [#691](https://www.github.com/openfoodfacts/smooth-app/issues/691) - regenerated golden screenshots for profile with bottom bar ([#692](https://www.github.com/openfoodfacts/smooth-app/issues/692)) ([85970d9](https://www.github.com/openfoodfacts/smooth-app/commit/85970d92ae8b4c7d2d457c2566eec97996d4a90c))
* contributors dialog ([#641](https://www.github.com/openfoodfacts/smooth-app/issues/641)) ([b7b7983](https://www.github.com/openfoodfacts/smooth-app/commit/b7b798342559abfaab6824227fd1aea586023b9c))
* deprecated share package + analyzer warnings ([#656](https://www.github.com/openfoodfacts/smooth-app/issues/656)) ([61576de](https://www.github.com/openfoodfacts/smooth-app/commit/61576ded7128aa34b8ac5283532cced4872c8226))
* null crash in new product page with knowledge panels builder ([#675](https://www.github.com/openfoodfacts/smooth-app/issues/675)) ([76222ac](https://www.github.com/openfoodfacts/smooth-app/commit/76222ac7c106873ef233b42c82b823172305837a))
