# typed: false
# frozen_string_literal: true

class Wash < Formula
  desc "WAsmcloud SHell - a comprehensive command-line tool for wasmCloud development"
  homepage "https://wasmcloud.com/"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.13.1/wash-x86_64-apple-darwin"
      sha256 "dbd4a160ad94d6d2a6c00859445a33978a48a2804d5ad4b31a91e3da1b5dac1a"

      define_method(:install) do
        bin.install "wash-x86_64-apple-darwin" => "wash"
      end
    end
    on_arm do
      url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.13.1/wash-aarch64-apple-darwin"
      sha256 "df68363a21f12edb0a4d90c5e375468fc46847fcbfaa0669a8ac2b4b1ad43de5"

      define_method(:install) do
        bin.install "wash-aarch64-apple-darwin" => "wash"
      end
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.13.1/wash-x86_64-unknown-linux-gnu"
        sha256 "08d471f93f1d933cceda6c7eb4a55b56cb2f7c7b919bcba338829ce56670ab86"

        define_method(:install) do
          bin.install "wash-x86_64-unknown-linux-gnu" => "wash"
        end
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.13.1/wash-aarch64-unknown-linux-gnu"
        sha256 "30ed22e316246736c7e0666a1e839eca851c38a7a1c5d697a727b882442f858a"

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
