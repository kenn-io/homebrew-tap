# frozen_string_literal: true

require "minitest/autorun"
require_relative "../scripts/ghosthub_cask"

class GhosthubCaskTest < Minitest::Test
  VALID_SHA = "1306e0ad875cf62e334f1ffafcd04cb6794193c6d83cb78567514dbb1754949c"
  VALID_URL = "https://github.com/kenn-io/ghosthub/releases/download/v0.6.0/Ghosthub_0.6.0_macos_arm64.dmg"
  CASK = <<~RUBY
    cask "ghosthub" do
      version "0.6.0"
      sha256 "#{VALID_SHA}"
    end
  RUBY

  def current_release
    GhosthubCask.parse_current_cask(CASK)
  end

  def load_changed_metadata(changes)
    metadata = JSON.parse(GhosthubCask.dump_metadata(current_release))
    GhosthubCask.load_metadata(JSON.generate(metadata.merge(changes)))
  end

  def assert_release_error(message)
    error = assert_raises(GhosthubCask::ReleaseError) { yield }
    assert_includes error.message, message
  end

  def test_reads_the_release_that_the_cask_installs
    release = current_release

    assert_equal "0.6.0", release.version
    assert_equal "v0.6.0", release.tag_name
    assert_equal "Ghosthub_0.6.0_macos_arm64.dmg", release.filename
    assert_equal VALID_URL, release.url
    assert_equal VALID_SHA, release.sha256
  end

  def test_metadata_round_trip
    assert_equal current_release, GhosthubCask.load_metadata(GhosthubCask.dump_metadata(current_release))
  end

  def test_metadata_requires_a_valid_version_and_digest
    assert_release_error("X.Y.Z") { load_changed_metadata("version" => "0.6") }
    assert_release_error("SHA-256") { load_changed_metadata("sha256" => "not-a-digest") }
  end

  def test_metadata_requires_the_canonical_asset_url
    [
      "https://example.com/Ghosthub.dmg",
      "#{VALID_URL}?download=1",
      VALID_URL.sub("v0.6.0", "v0.5.0"),
    ].each do |url|
      assert_release_error("URL") { load_changed_metadata("url" => url) }
    end
  end

  def test_current_cask_requires_single_version_and_sha256_stanzas
    assert_release_error("version stanza") do
      GhosthubCask.parse_current_cask(CASK.sub("version \"0.6.0\"", "version \"0.6.0\"\n  version \"0.7.0\""))
    end
    assert_release_error("sha256 stanza") do
      GhosthubCask.parse_current_cask(CASK.sub("sha256 \"#{VALID_SHA}\"", "sha256 \"#{VALID_SHA}\"\n  sha256 \"#{VALID_SHA}\""))
    end
  end
end
