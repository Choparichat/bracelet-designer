// Where the shop's data is saved: straight back into this GitHub repository.
// The shop owner signs in on  <site>#owner  with a GitHub fine-grained token (Contents: Read and write, this repo only).
// The token stays only in that browser; it is never written into the site.
window.SHOP_CONFIG = {
  github: { owner: "Choparichat", repo: "bracelet-designer", branch: "main" }
};
