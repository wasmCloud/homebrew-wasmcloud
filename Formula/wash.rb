# typed: false
# frozen_string_literal: true

class Wash < Formula
  desc "WAsmcloud SHell - a comprehensive command-line tool for wasmCloud development"
  homepage "https://wasmcloud.com/"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.14.0/wash-x86_64-apple-darwin"
      sha256 "ee49760b6891cab90aa03b55a2f1be99722f2b42ff6b06c4d93ade6cf9babd82"

      define_method(:install) do
        bin.install "wash-x86_64-apple-darwin" => "wash"
      end
    end
    on_arm do
      url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.14.0/wash-aarch64-apple-darwin"
      sha256 "39550f85b24093a1d921e9acd2a636211be63804589b8ce8211ec6fcd443971d"

      define_method(:install) do
        bin.install "wash-aarch64-apple-darwin" => "wash"
      end
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.14.0/wash-x86_64-unknown-linux-gnu"
        sha256 "6b59bc85f92ad82a81390323042b20b6a3c09f8d8ded50c13da1c535d76f12b9"

        define_method(:install) do
          bin.install "wash-x86_64-unknown-linux-gnu" => "wash"
        end
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wasmCloud/wasmCloud/releases/download/v2.14.0/wash-aarch64-unknown-linux-gnu"
        sha256 "f3cf52e575e1d66d52467a02935a1ed22d8c6d0a83d0ddad8e940bbf0fa98d15"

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
