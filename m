Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429506;
	b=DDStWPIBWKWemxzZ1Du3Zy25Mm58/PNJWteKfKhlUYlZii8MJyYoj2d9W1YqU7kPpPuv
	 COfpz+YD6pzS3HNpcIMRiDjLdb5e8+Bu/Pxld1Y/93VUzqsoq0nnLYC14jkXmrQMUINos
	 vrMpR23zvCxNZOe36a/X0AxHuBCDqRK26R6FftgP9TcXg0aUPc5D3CGjtf/rilhTKFLJj
	 wvSRsBA6hbtOMvAcv18Np4KUF2vGYITwzsPcFjlJ9toxtyhNt2BFZQCnosorEj9TJV3d+
	 vU7DUdKUeKZQwJwaEZHiBKDSL83apU5Cj3+Zdz+JsfRru3i0A48io3YtCffPwodKfOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
	b=pE3jca3DiBEMDnBpQzrpqXTQdJ3091Hrb50tWsf0bmmPqz+m3RfwQyBkCvdmKQoV7cp2
	 eM/vrobwjY5Y1TcNmTZb+sK96mJQVaGxhsgzilqgxwBTezztU/DoIrTF2W4JJywgW2bY3
	 16t/kUnTNg7tnxOklEyjxbVCtZCrm9RB9RTZNETdzriQ/pZgaexsGnIlNjbVyxYIlC5xc
	 yMzD19Hiouca64GAdmTa3pctHT8RlOzZapbDeAgXmt9TGH/ByIDhoNoRnLf+VV8ohVnKJ
	 +uwhn8nf6UE2KeNhTdfMMr6g527xep+zwaYzEFXlW5PNBpmWhq7cCPLMSYazQvPH2iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvZxWaF0;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4A4606A327
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B4A4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvZxWaF0
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387609bc451so27906eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429505; x=1798034305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
        b=qvZxWaF0gqlvnLAMV69lqGBxP2LsUIBaDjAZDeqYoi+GqPE9mW2qWqJsHpLLx6CioK
         awsoEZnTLt40hjp6MkdXPyyQZBODHscDs3YY76y+aJ6pvifrwtv2pJibYBvZBoTcsOH4
         Lr70wRdrx7/6LR49IiOVqOuoxOOwfD++SwfmiRCBLCn43MlkLU0w3dneQJbi6WtVEkrO
         EVuciFB+Y+4mCMcGjzQroLd53qQwi+Q6i4s8sQCcibX6Xnv3+PK3b6ddPD/Xmt+TDOle
         I/RFh6oVo53vEmsQcB9sTO18bCi4zEjrJZEKpRxP1PHj0DDkRsYnMu7VjyfX3+P4t3/w
         Vgkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429505; x=1798034305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
        b=C267tHj4yOUGqBP5EJbHVZEZlpDQWCFKzwq5dqv2/TEUiz3DuHOE/nDCExbX7lAcXM
         cM5AUHJfQ7DmGGL+kcTzZbBgmTfFUlNEvB1qDndwzAWHmdDEppkEdTiKMTJKgeKkrq/V
         YgBineeeXjqRDvnGBmq/mMj2mchITOvBa0MmwOO4q4q4FuUM+4gb1foIhUJLHOATSTgu
         akpE2Ay2zgHxAeUy2etnQndVqTq1zsQAeifSi3m5uqGPP9FBcbfvCIiwWxKTOsC7bl7z
         DHV2dKQGvvLZk7Pwt8AXulItTAFKKSPJwaWOzHn6GnN0NxK0+56erWorrUqRVA4ZINtB
         zMXA==
X-Forwarded-Encrypted: i=1; AL+hErEIoupMG/cfkQ7cahiPBibso/AaK0RQA9hU/oQHRCz03Fm8X61kUakASJ6E+2boPFEXfhbCBYvvLSXZRNemFg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3FdEE6swVEwsJWQdLQt7w012Nu4+I12tDX+A3HKUjZy967spg
	ty9IBMf4nXDhc4cdRWIiMSLZQQPXzo8Pbd3keO8UEc6krZxIn4aYBvxX
X-Gm-Gg: AZFdTZesfzKzXHxePZqHT8Qdan8cj/6N8+z3yEQoGKIZI+8lD8juuEhjoK+qKJKCKm8
	Wkmayw5O0D1+AyYTQDXQx0vwPTg4b63IItiCaLs774rHgIuHpcxc7YFEy9XdP54ZzELH6UfQrxu
	UTABbsuANZZifKsWuXIl5UQnXqc0T6RHdx+Uii1/JlQPls16mNEyEeA71+J3RcnCtZEuaDd0g7U
	YhLh29aYRmxaNS/0Agp3VMF0+avdPM6zRWcju0cDxOhERVBK+brIizsH8LGD+4DDCs8QsuFmqUa
	e58lAzFMNvroTNYLeMaUgtBKZ0fos1oNocWq7qR/pde1KNjGfRqjyFmIOe9iTzBdlPJcFQfiI0R
	NCeqWXH2qE+pjEApGWFRZBDH5h1YMhxYwQEMHY11ymnEGiUuZb8SkNDmpc3UqySNXwHgQcYZDL1
	05YIeg77mWkY4n1Wrmk3mKCcvj9/VqOyg3IYfQdqXDw76Y/GJk5wIhHE7bk46AWPRgGHjYwKlwN
	UDLbvE+2ibUntOjK1/skGS/aPzTt1LKRHR6G+KX2N4D1/gSiJvKl37a1kzn7U3cbOTM185x04cM
	sJt0IV8c+1q7iwWYMH3KERqUQ9IJG2OrBMX6kBF/mhmKchXx1bXHqgnvCpcyr+z5Znr78A9za0g
	mALD0CXmMtPwx5+rEc6rz
X-Received: by 2002:a05:693c:2298:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-38a6578d116mr134459eec.3.1797429504483;
        Wed, 16 Dec 2026 05:58:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 0/4] Add the YourLand CodeBook
Date: Wed, 16 Dec 2026 13:57:53 +0000
Message-ID: <20261216135757.2179563-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The YourLand CodeBook is a 14-inch RK3588 laptop. This series adds the
YourLand vendor prefix, the board's binding, a compatible for the
Bluetooth part of its BCM43752 (AP6275S module) and the board's
devicetree. GEDU Tech, the company behind YourLand, agreed to the prefix
and to the board going upstream; Zhang Yinkui of GEDU Tech is on Cc.

The BCM43752 compatible takes over Hugo Osvaldo Barrera's posting from
June, which wasn't followed up: per Conor's review there, a binding
entry with a fallback compatible and no driver change. Hugo is on Cc.

Tested on the machine with a 7.4-rc6 based kernel, booted with this
devicetree built on for-next: the eDP panel and backlight, HDMI0 (a
monitor's EDID and ELD, page flips, audio), NVMe, eMMC, SPI NOR, Wi-Fi
and Bluetooth (on the fallback compatible), the keyboard, touchpad and
both USB-A ports (USB storage), the USB camera, the GPU (panthor; Mesa
Panfrost GLES 3.1 and PanVK), the NPU (Rocket, Teflon), video decoding
(a conformance vector each for H.264 on Hantro and HEVC on rkvdec), CPU
DVFS, audio playback and recording, the RTC, the lid switch and the
charge LEDs.

Besides the usual Rockchip options, the board needs
CONFIG_DRM_DISPLAY_CONNECTOR (HDMI0's 5 V supply),
CONFIG_SND_SOC_SIMPLE_AMPLIFIER and CONFIG_SND_SOC_ES8326; arm64
defconfig has the first two as modules, not the codec.

Left for a later series: the SC8886 battery charger (waiting for its
binding), the CW2017 fuel gauge, the USB-C PD controller and suspend.

The devicetree was written with the help of an AI coding assistant
(Claude); I reviewed every line and ran the tests above on the hardware.

Weihong Guan (4):
  dt-bindings: vendor-prefixes: Add YourLand
  dt-bindings: arm: rockchip: Add YourLand CodeBook
  Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
  arm64: dts: rockchip: Add YourLand CodeBook

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../net/bluetooth/brcm,bluetooth.yaml         |    1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |    2 +
 arch/arm64/boot/dts/rockchip/Makefile         |    1 +
 .../dts/rockchip/rk3588-yourland-codebook.dts | 1394 +++++++++++++++++
 5 files changed, 1403 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts


base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.47.3

