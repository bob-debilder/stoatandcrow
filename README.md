# Stoat & Crow Brewing Co.

Quarto source for the planned public site at https://stoatandcrow.com.

The first publication is the unchanged 64-page compact gallery edition of the **Brewer’s Handbook**, Revision 0.5 (16 December 2026). All formulations are experimental and untested. PDF SHA-256: `63157a01feb3848748902dfea121034fa7c23aa9638b8cff85db809f5d58e1ec`.

## Local preview

```sh
quarto render
quarto preview
```

The site uses two QMD pages, local artwork extracted from the original cover, and the original PDF. The GitHub Actions workflow renders and deploys the website, without R or Python execution.

## Initial publication

Use the included `publish-first.sh` on the owner's Mac, after unzipping this directory. It creates a separate public `bob-debilder/stoatandcrow` repository only if it does not already exist, commits the source, enables Pages with GitHub Actions, pushes, and starts publication. It does not alter DNS.

Once the Pages build succeeds, confirm the site's custom domain in Settings → Pages. Verify ownership of the domain before modifying DNS. Because Cloudflare currently hosts the DNS, make the web records DNS-only (grey cloud) while GitHub validates the domain and provisions HTTPS. Do not change email or other unrelated DNS records. [GitHub custom domain guide](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site).

The canonical website and HTTPS should be verified before sharing a public link.
