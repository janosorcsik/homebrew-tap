cask "flux-markdown" do
  version "1.48.816"
  sha256 "1176e634598e7c9dd563b6c0454a43b2e00e0dcba915b6dc47680c7c419b0e44"

  url "https://github.com/xykong/flux-markdown/releases/download/v#{version}/FluxMarkdown.dmg"
  name "FluxMarkdown"
  desc "Markdown previews in Finder QuickLook with diagrams and math"
  homepage "https://github.com/xykong/flux-markdown"

  depends_on macos: :big_sur

  app "FluxMarkdown.app"

  zap trash: [
    "~/Library/Application Scripts/com.xykong.Markdown.QuickLook",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.xykong.markdown.sfl*",
    "~/Library/Application Support/FluxMarkdown",
    "~/Library/Caches/com.xykong.Markdown",
    "~/Library/Containers/com.xykong.Markdown.QuickLook",
    "~/Library/HTTPStorages/com.xykong.Markdown",
    "~/Library/Preferences/com.xykong.Markdown.plist",
    "~/Library/WebKit/com.xykong.Markdown",
  ]
end
