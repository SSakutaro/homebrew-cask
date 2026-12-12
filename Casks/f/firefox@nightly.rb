cask "firefox@nightly" do
  version "164.0a1,2026-12-12-09-16-10"

  language "ca" do
    sha256 "9447e17bf4a9dfe647887f5bf99a44dbf7b4fa26d14fd90e09640fe1f7b3e504"
    "ca"
  end
  language "cs" do
    sha256 "7d442095642c4626c08615623bbba59e5237e6789724718bfeb096a8877beeb2"
    "cs"
  end
  language "de" do
    sha256 "fd70c6fa7608c3fd40740e7775b3a44b970f08f988d6d0cb740d2956a32560f3"
    "de"
  end
  language "en-CA" do
    sha256 "2445d926cd2f0e42389da3fff5f449522656aeb8b4f0c4cdbd505843b609c9df"
    "en-CA"
  end
  language "en-GB" do
    sha256 "399841e985b4bfa6ec443ac4af8c1ef6693acaf98f075cbcf7fcd3db9530c02b"
    "en-GB"
  end
  language "en", default: true do
    sha256 "2e051fb41fd231c1cadbd7eba96877fbdd0bd67cf802b4f167933e0f361663bb"
    "en-US"
  end
  language "es" do
    sha256 "2e630c96b6e4c5ba775758f82af7056ee5f48cd31ca2c2cc2e9f9206ae584b1f"
    "es-ES"
  end
  language "fr" do
    sha256 "17913a4140d43ede9282cf226c0d33c8db5db9ab078842489d5f7fef32522f4e"
    "fr"
  end
  language "it" do
    sha256 "18f53a6b3ece41cd463992c61c4bccbfbb1513ead9cc306f4877916959d2d091"
    "it"
  end
  language "ja" do
    sha256 "cd81894e40518bc4e673328afde68cf8d6c836297109a075b5d3a46ad40ad574"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "60ad3446186f352d23bf3f8529d8478bad6d29dc387c9b7a0cf6c26a9c8f3367"
    "ko"
  end
  language "nl" do
    sha256 "74b468f765f3622bad74111250ae2bc662b278cace28d0eb9e80ccdec40636ce"
    "nl"
  end
  language "pt-BR" do
    sha256 "73e815caac9cbbe5bbe889fb1b55aeb20ff013137ce6521aad479c3ae400a93e"
    "pt-BR"
  end
  language "ru" do
    sha256 "df0251eeabe5dcc71683111e4e1f03db532f9743dbd8874900a8051a1b33b707"
    "ru"
  end
  language "uk" do
    sha256 "d974b638b9ef8d18bedecf211a78614edb8e75b00a3db9f0790ad8896c68cc78"
    "uk"
  end
  language "zh-TW" do
    sha256 "dda2942550de4d7392ae3ea824bbe26eec073449e2bd93ee28e7adff6edd4680"
    "zh-TW"
  end
  language "zh" do
    sha256 "28ca4dc26c16d236e3d0831b062821345382e6f09a93736adcb27501fb224dfd"
    "zh-CN"
  end

  year = version.csv.second.split("-").first
  month = version.csv.second.split("-").second
  locale_suffix = "-l10n" if language != "en-US"
  url "https://ftp.mozilla.org/pub/firefox/nightly/#{year}/#{month}/#{version.csv.second}-mozilla-central#{locale_suffix}/firefox-#{version.csv.first}.#{language}.mac.dmg"
  name "Mozilla Firefox Nightly"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/channel/desktop/#nightly"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    regex(%r{/(\d+(?:[._-]\d+)+)[^/]*/firefox}i)
    strategy :json do |json, regex|
      version = json["FIREFOX_NIGHTLY"]
      next if version.blank?

      content = Homebrew::Livecheck::Strategy.page_content("https://ftp.mozilla.org/pub/firefox/nightly/latest-mozilla-central/firefox-#{version}.en-US.mac.buildhub.json")
      next if content[:content].blank?

      build_json = Homebrew::Livecheck::Strategy::Json.parse_json(content[:content])
      build = build_json.dig("download", "url")&.[](regex, 1)
      next if build.blank?

      "#{version},#{build}"
    end
  end

  auto_updates true
  depends_on :macos

  app "Firefox Nightly.app"

  zap trash: [
        "/Library/Logs/DiagnosticReports/firefox_*",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
        "~/Library/Application Support/CrashReporter/firefox_*",
        "~/Library/Application Support/Firefox",
        "~/Library/Caches/Firefox",
        "~/Library/Caches/Mozilla/updates/Applications/Firefox",
        "~/Library/Caches/org.mozilla.firefox",
        "~/Library/Preferences/org.mozilla.firefox.plist",
        "~/Library/Preferences/org.mozilla.nightly.plist",
        "~/Library/Saved Application State/org.mozilla.firefox.savedState",
        "~/Library/WebKit/org.mozilla.firefox",
      ],
      rmdir: [
        "~/Library/Application Support/Mozilla", #  May also contain non-Firefox data
        "~/Library/Caches/Mozilla",
        "~/Library/Caches/Mozilla/updates",
        "~/Library/Caches/Mozilla/updates/Applications",
      ]
end
