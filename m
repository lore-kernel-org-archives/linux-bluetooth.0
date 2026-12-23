Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798069755;
	b=XxqYkrBHzMPJHBdPFfIrejCwj17KADRXIvWTT+kzq5zDPpTEGVCGMNvwQFqPr/TNa+EP
	 D3ix091YedCYX1wAwLv2cSbn1sWLFbpN3RGtq9WB1SxHycxFpJvZxbGvP90DCBT4pM9Tu
	 vNSbf9cjkIhtwBQTKLbijnx2W9oRWHi1YU4g1IBRShn60BpO4wO9LgK+p5rkmdI/F3iKT
	 CToIIHH97RaUa9f+OSz1xzXJ1B+TGY0zNjyA9rVrapiEkS+ov/lfcIxsvh5J3nPoQOrq2
	 GmEakiO4mrwvI01NPhBvIk9Lpf57EbdAfEgReyxD5Kgi4dgHbDkfMRX+twu07NUpUFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798069755;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+HxFALg9B51wD/QiMdJVRTWggwCENHr/vJ7mqz6bAzc=;
	b=qB0gEC58lnnLIjDmaWi8Hn4EUVllFi7ZMzWuRdr/0ieXy1v9pLLA/K1AufQUQObS0i5k
	 zG1Da5MChtpcdnkm71P2WF6jy4KF+xQwf9uTZGVerqd7Hil8KVZOxvBoiYKTdlWgqaorz
	 LrJN5aRMXMZ/UZz0NNwUT47T9pav3iq/stvnuv0rLSjAVcHCSkM2achjbHJGUMZF9Ll+c
	 1CybK9NQJQQDsiIwPyocA2dLaaExnN0x+Pjhq9g57VGNVP0td0viLLY22rEJ8VMQ9fhfY
	 +oNeftXHD99WgBe53DQiYrJtg/2WaHNzdeR6l1um7zkcpy8juTPExzHO+rJ4l8Mlrdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ix+qIwCA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF78606A687;
	Wed, 23 Dec 2026 23:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ix+qIwCA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798069755;
	b=O7hgGKCRl8/FGwL+VQN+Wk1Qo8yzIb0fn9mBOHB68CxzORcg1s8EjL35L8qoUBts36lB
	 jdc6R+8quCUv74BXNOuPd4TFVhPZ0YNd09S0xg/z0rk9UOlgogZ/z+/goj3yOyi4uiIn4
	 lelf84IWQVEV4Gj6IDO3wVtSRtHAOJKrRQb/3QkrVSOWawVe5X7k1KzCF2bkG5abBBpLL
	 jDq12JglIpWvNamtLYSbFOLgom32QGKcH8uq6PbBx1XQ7LTx9UmKId+yExVtuiyAdc4bU
	 WxO9cartvdq1LtgP6n0cUNWW5AZUeM2ggk02W2W8Mt9dwGWEt99hSnFQYa7jSHWrgQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069755;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+HxFALg9B51wD/QiMdJVRTWggwCENHr/vJ7mqz6bAzc=;
	b=mHhqQqv5UOIWraa22Juni6I3TUBhxY0JmVestEI291+Y/6aIN3Ylc0NcJpvO3QBRREhK
	 bEU7j/9sXIjZINVHc4IyHWO/lQTA06JtneZPYjSSMDN6zaoiAU3SK5NYgMT0yyASDCWY4
	 iU1mOWFecU6xpN4V2jLn0FiVEU+qEVAAwrHM0uISHUeTWhm7nczXbgVA+M042KCtl2xCn
	 eIOtiKdhLwsPZxtq7DNdY784LFUszLK6zA1SxExh4QbCECD3mFTBFPWghlZ6R23TOJv8s
	 t9MUYWfApChVtA+3ikXJET016QNFHlrGyGBu1npIJr7a85HmwxBVtMCoyrdQSW2X3bQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 683E61F000DB;
	Wed, 23 Dec 2026 23:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798069755;
	bh=+HxFALg9B51wD/QiMdJVRTWggwCENHr/vJ7mqz6bAzc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ix+qIwCAr2/w3rRCJsMAM7ywZO2KTMK+Mkx/jc4d/7qn2VIJcCq3oXvLOqn6GhAkc
	 GzGLQA0t7zcPL5Ccv6Ra1H8wmDOubg/TmoDkusq4TA9aMJjJm5FKBwECRfLOpDYE3/
	 6H8B9XT3j4P2iNoRxe+h9FC+c8167ROQUljlXnZlXe9nLg+mguz01EbODwVrU0BiY0
	 B9PKqYuQEGTp52ByOzAPzH06AU060aWfqcLoq1KrVMQOwZHkmp00lUI1BDh1FmUJqL
	 pU0tL4tvFAmL1hjJcsPqu/j5kPzwY8g6LEkrEHkN3CUkP+RJ3J7oXn3RDaprx/hNLt
	 elqs1SMW2CG3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EA46757233;
	Wed, 23 Dec 2026 23:49:13 +0000 (UTC)
From: Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 15:49:07 -0800
Subject: [PATCH v2 2/2] arm64: dts: broadcom: bcm2712: rpi-5: Make
 Bluetooth address unique
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com>
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Stefan Wahren <wahrenst@gmx.net>, 
 "Ivan T. Ivanov" <iivanov@suse.de>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Stanimir Varbanov <svarbanov@suse.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Phil Elwell <phil@raspberrypi.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-kernel@vger.kernel.org, Luciano Nery <luciano@lucianonery.dev>, 
 Simon Mikuda <simon.mikuda@streamunlimited.com>, 
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, 
 linux-bluetooth@vger.kernel.org, Will Martindale <wmartindale@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798069753; l=1670;
 i=wmartindale@gmail.com; s=20261211; h=from:subject:message-id;
 bh=YhEVSRxSnv93Y2Y/Fiio6XdS78X0PCEGvPYm/x+hvjo=;
 b=97szJvg7lGijPJlypLYLbhad/r1fYM1uTANilZrVPs65RC7w7Ou6HleEOXEBCsO2F/UX/BzIW
 4eoKydAO3FxA1YJv/huGwweMKFF49FaoV02QOwrJZk2juljHXXI3M1B
X-Developer-Key: i=wmartindale@gmail.com; a=ed25519;
 pk=9AYVTFwIAYubaIQFzHClG/JF10FmJwR8KY7CJ9qkaFs=
X-Endpoint-Received: by B4 Relay for wmartindale@gmail.com/20261211 with
 auth_id=1846
X-Original-From: Will Martindale <wmartindale@gmail.com>
Reply-To: wmartindale@gmail.com
Content-Transfer-Encoding: 7bit

From: Will Martindale <wmartindale@gmail.com>

Since commit e0658261d1d2 ("Bluetooth: btbcm: Add default address for
BCM4345C0") the kernel no longer uses the controller's default address,
which is the same on every board, and without an address from the
device tree BlueZ lists no controller on the Raspberry Pi 5.

The bootloader passes the board's own address in local-bd-address, but
only fills in a property that is already there, in the node that the
unnumbered bluetooth alias points to (it does not follow bluetooth0).
The property was in the first posting of this node [1] and was dropped
in review.

Link: https://lore.kernel.org/all/20240731062814.215833-8-iivanov@suse.de/ [1]
Fixes: e0658261d1d2 ("Bluetooth: btbcm: Add default address for BCM4345C0")
Tested-by: Luciano Nery <luciano@lucianonery.dev>
Signed-off-by: Will Martindale <wmartindale@gmail.com>
---
 arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
index 6c5bd1016..aab52d53d 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
@@ -11,6 +11,7 @@ / {
 	model = "Raspberry Pi 5";
 
 	aliases {
+		bluetooth = &bluetooth;
 		serial10 = &uart10;
 		wifi0 = &wifi;
 	};
@@ -240,6 +241,8 @@ &uarta {
 
 	bluetooth: bluetooth {
 		compatible = "brcm,bcm43438-bt";
+		/* BD address will be overwritten by the bootloader */
+		local-bd-address = [00 00 00 00 00 00];
 		max-speed = <3000000>;
 		shutdown-gpios = <&gio 29 GPIO_ACTIVE_HIGH>;
 	};

-- 
2.56.1


