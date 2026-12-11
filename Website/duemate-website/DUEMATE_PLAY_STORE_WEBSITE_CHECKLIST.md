# DueMate Play Store Website Checklist

## Required Google Play items

- [ ] Public HTTPS Privacy Policy URL: `https://[NETLIFY-SITE]/privacy-policy.html`
- [ ] Public HTTPS account-deletion URL: `https://[NETLIFY-SITE]/account-deletion.html`
- [ ] Privacy Policy matches the final release build
- [ ] Account deletion workflow matches the app
- [ ] Developer support email is verified and present in policy/support/deletion pages
- [ ] Data Safety form is completed using `DUEMATE_GOOGLE_PLAY_DATA_SAFETY_MAPPING.md`
- [ ] Final AAB permissions and merged SDKs are audited
- [ ] App's Delete Account behavior is tested on release build
- [ ] Website is reachable worldwide over HTTPS

## Recommended supporting pages

- [ ] Support URL
- [ ] Terms of Service URL
- [ ] Data Safety information URL
- [ ] 404 page
- [ ] Sitemap and robots configuration

## Website verification

- [ ] Replace every `YOUR-SITE.netlify.app` placeholder
- [ ] Replace every support-email placeholder
- [ ] Replace placeholder logo/favicon with approved branded assets
- [ ] Test desktop and mobile layouts
- [ ] Test keyboard navigation and mobile menu
- [ ] Test every internal link
- [ ] Validate HTML and forms
- [ ] Confirm no fake submission success appears
- [ ] Confirm no fake Play Store badge or download link exists

## Critical unresolved items

- Firebase/cloud configuration: NEEDS DEVELOPER CONFIRMATION
- Developer support email: REQUIRED
- Production domain: REQUIRED
- Final AAB third-party SDK and permissions: REQUIRED
- Legal review of Terms and Privacy: RECOMMENDED
