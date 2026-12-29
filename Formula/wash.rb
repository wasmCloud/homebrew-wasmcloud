# typed: false
# frozen_string_literal: true

class Wash < Formula
  desc "WAsmcloud SHell - a comprehensive command-line tool for wasmCloud development"
  homepage "https://wasmcloud.com/"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.15.0/wash-x86_64-apple-darwin"
      sha256 "36370f50582b3aa71936f192b8fa8b2d31be8a6835480638407043fd67e48807"

      define_method(:install) do
        bin.install "wash-x86_64-apple-darwin" => "wash"
      end
    end
    on_arm do
      url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.15.0/wash-aarch64-apple-darwin"
      sha256 "e97c3ed791d5e82be9afc49d512c7f76bf3cec149d7c7d8e605d6b981d208d7d"

      define_method(:install) do
        bin.install "wash-aarch64-apple-darwin" => "wash"
      end
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.15.0/wash-x86_64-unknown-linux-gnu"
        sha256 "2781cf16983910e102e45444abd0c1c0745f254b556a436f46dd8a1e9c3869cd"

        define_method(:install) do
          bin.install "wash-x86_64-unknown-linux-gnu" => "wash"
        end
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.15.0/wash-aarch64-unknown-linux-gnu"
        sha256 "8bae2c6755c70639708c44f1fedaa52d1692c9fd74096c56d3f103803c6ea8e0"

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
