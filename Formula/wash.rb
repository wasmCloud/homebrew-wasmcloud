# typed: false
# frozen_string_literal: true

class Wash < Formula
  desc "WAsmcloud SHell - a comprehensive command-line tool for wasmCloud development"
  homepage "https://wasmcloud.com/"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.14.1/wash-x86_64-apple-darwin"
      sha256 "9f21c2005de457781acc35a5c43c7ac4139fb3e82d3a7aff4e77a20f52fa5a9a"

      define_method(:install) do
        bin.install "wash-x86_64-apple-darwin" => "wash"
      end
    end
    on_arm do
      url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.14.1/wash-aarch64-apple-darwin"
      sha256 "236744818e18b246df9bcc731d53b55f5e9a24c848fce4b3ed38e9e992928303"

      define_method(:install) do
        bin.install "wash-aarch64-apple-darwin" => "wash"
      end
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.14.1/wash-x86_64-unknown-linux-gnu"
        sha256 "328e17d84b9a22ec917e4b9c32bd207a5ca0d763340f55fc1bcfb3477925c05b"

        define_method(:install) do
          bin.install "wash-x86_64-unknown-linux-gnu" => "wash"
        end
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.14.1/wash-aarch64-unknown-linux-gnu"
        sha256 "554b7852cd7fed121a8dd8d834e52609a9fc709436c3020242c9ce0d28bd805e"

        define_method(:install) do
          bin.install "wash-aarch64-unknown-linux-gnu" => "wash"
        end
      end
    end
  end

  test do
    system "#{bin}/wash", "-V"
  end
end
