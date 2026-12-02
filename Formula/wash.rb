# typed: false
# frozen_string_literal: true

class Wash < Formula
  desc "WAsmcloud SHell - a comprehensive command-line tool for wasmCloud development"
  homepage "https://wasmcloud.com/"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.13.0/wash-x86_64-apple-darwin"
      sha256 "e8577497f2eb0c8e0e33a65874796e039cde2f71350970f024d770bc55bfa289"

      define_method(:install) do
        bin.install "wash-x86_64-apple-darwin" => "wash"
      end
    end
    on_arm do
      url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.13.0/wash-aarch64-apple-darwin"
      sha256 "878a201ba37d029ae8cf23eef811a453094ccc5d70af78c0fe152eaa2fa8f6fc"

      define_method(:install) do
        bin.install "wash-aarch64-apple-darwin" => "wash"
      end
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.13.0/wash-x86_64-unknown-linux-gnu"
        sha256 "f83132263130414704595cc9885c434a99aa8918fb0ba7fb1d101dbb28c4b97b"

        define_method(:install) do
          bin.install "wash-x86_64-unknown-linux-gnu" => "wash"
        end
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.13.0/wash-aarch64-unknown-linux-gnu"
        sha256 "1a38f15b916010f8cc3f37f132b42d97b725a6951362354eafec662e1747f5be"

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
