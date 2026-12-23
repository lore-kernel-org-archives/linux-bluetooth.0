Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798069755;
	b=kvKntfwubunq28lRSIwzGyvyifHz5tRc+GkGpvID77TC76IaSDlVxpTvmOCvFqfQiCa+
	 dvUNIuuO8NSliWHTzMe13d5LGNfokRq+VNoTxJQPQako+PdmKW+1Q4eCKWKBoMPSOD+RT
	 vZX1oKkWWKLVaqBkJovAQ0ceOxCUkLelsUYh7yOFV065F05oCsOnAOc8wUTPwbp+zPz8Q
	 WPCpFnc63OevBZVuQbLs6F3LYAN/VZO2dqdteN1lNO7mCYlDzDoe/XE/2EZFG+Te+DA8w
	 bRH2yX7kelV8t2LRV4ja/772D39ElQ/AE9IN2apmDxkdp/PDmEivzQTqMAwl6ASDMXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798069755;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d9BUetVTXBZdl6Fyl3ezXcCPYbG/6TW/oyPZa7W4qeE=;
	b=A/tvWfcwLM7HQisJeYrM/NbEeU26qRsF3mFXBYZm7LYnc4g2uvjpK5zDC2UdSByflHB5
	 FG9Hn57qqBGBdn0dAttFfa7GEWc379QQaAgs6I9itaSfK860xtwOgYmTK6jnKhz8GW11F
	 V35O5JEbLRKJZomn++ZDBW0enNbSkLlw1nc44lD+klyyHGo9nqCQsOf5MItCgGOljp+UV
	 EJjwqYz6QByleP9FXIXSIvmDp9QkQOZL7g6cVkQoO8nKYlr04/rserEFVX1sT6klHhwtb
	 fA85tA6jTTTQ3E5Z2G7ZM3NLIG0uufyTC4nISgr4hoA+nCopJH9giFyFzmjcXpj4s6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnuvftPT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F910606A689;
	Wed, 23 Dec 2026 23:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnuvftPT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798069755;
	b=puVIf5WS6qEyyvW6xR5TnNLnNtG1yvgQyGe/8psNuKiwb+e7GF1EUWybxWXLEcZwEgCH
	 oNOuKidMf7iZOk2WSk2s42GABAjIMuz6jIWNyXsh+6bEI6oKlGT7e0NIVt73JwUSrdNx5
	 l/JL4m3dh01FkuB9CPypljRoEEzk/t0F+YoyamvCKYlGh+CH7NztY8OzTse7TgE9BjHk3
	 KOGdHJBc5avPrIq5GBFmtnwU01/B23itcf/DI0KMO+O+pImx8BIfzwl24C0mgiv3cPtpO
	 udrgzh0MnU7UNtXHxuVB6dIdGZnwvUtNagw+qVLMt1SflFRLJFAbmEPdqPsqUaQ8myA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069755;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d9BUetVTXBZdl6Fyl3ezXcCPYbG/6TW/oyPZa7W4qeE=;
	b=d3zt3V7gOs37w2OzDH6/hCZv/HLb+53LbjomasPVOmRFTHRjIlCrWvSDeyXWJZlYSNmZ
	 uZ+K39oOGeseAPyNIIYgYXcHGQ/6XauWjrt0JhekvSbNiUGTO/amP2usxgFf18fKy5vrf
	 c/QTyNQaRjKq7TiUk2YpRonBG7jO0kGXjGdhFd5T9YiM3v9FBSzIp4prOhLDGBRN2lunT
	 IwGTknWzmEJMB18PHqh2EYOa04atewQfQlWS9mOkFgfvP19Ql0RguLHhjlbRnzxL1Kf+h
	 awipSW9tVjpIKbpALdzPBUxsHRC79dUFWwfq5D0Yjt6nsEMUlHMn45qQkUBu7Y8xHWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2338D1F000DA;
	Wed, 23 Dec 2026 23:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798069755;
	bh=d9BUetVTXBZdl6Fyl3ezXcCPYbG/6TW/oyPZa7W4qeE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fnuvftPTXg7ErBskdBD8+huWTtAocS+ZthDloNlVdq4XnRfXtZTHOSyy1TcLiDqdX
	 SYJOHKTC3iXSq3uV1xxgzlouAz6hVc+pcKzfkF1Xsaoua3Tra6XFlsUPLOzRbqMiMH
	 mIagtIsLPcfDyIHKwe202j049NGhoKsoRe/sfApL/kWX2qSL/KXjHbDZFEMgbJUwgd
	 4cfP87xsTa6woEjsHklXuU2Z4stuPctS7Jt9NAMISzpGiWa+qq4/0g/UpmrageH+eS
	 TTBLEm/N11mMHgpEBeVRK0+Rgwvs5+qicC4K4adDSFOXhIE7hlyzWNxUr3fhuyf8cY
	 Br7UR2c5mpDwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A6E6D57231;
	Wed, 23 Dec 2026 23:49:13 +0000 (UTC)
From: Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 15:49:06 -0800
Subject: [PATCH v2 1/2] arm64: dts: broadcom: bcm2712: rpi-5: Make Wifi MAC
 address unique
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
Message-Id: <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798069753; l=1390;
 i=wmartindale@gmail.com; s=20261211; h=from:subject:message-id;
 bh=003wAhi1K5Pazhsba+NBP/lQvzdQ8DzluwS6J5wwZHA=;
 b=bNEdFVTmZB/R0ZF9r8gtPjLyVA3KZKYX0j973QfMzfH4ytXFyHab7+JjyTslwK/KeoNuXud73
 0SERB5a30oMDNmHw3rZ/ciAkRObsYUgKwiL86n8FMCE494F3KrmEm5e
X-Developer-Key: i=wmartindale@gmail.com; a=ed25519;
 pk=9AYVTFwIAYubaIQFzHClG/JF10FmJwR8KY7CJ9qkaFs=
X-Endpoint-Received: by B4 Relay for wmartindale@gmail.com/20261211 with
 auth_id=1846
X-Original-From: Will Martindale <wmartindale@gmail.com>
Reply-To: wmartindale@gmail.com
Content-Transfer-Encoding: 7bit

From: Will Martindale <wmartindale@gmail.com>

Every Raspberry Pi 5 comes up with the same Wi-Fi MAC address,
b8:27:eb:74:f2:6c, from the NVRAM file in linux-firmware.

The bootloader passes the board's own address in local-mac-address,
but only fills in a property that is already there, in the node that
the wifi0 alias points to. The property was in the first posting of
this node [1] and was dropped in review.

Link: https://lore.kernel.org/all/20240731062814.215833-7-iivanov@suse.de/ [1]
Fixes: 55ec7b1b9726 ("arm64: dts: broadcom: bcm2712: Add second SDHCI controller node")
Tested-by: Luciano Nery <luciano@lucianonery.dev>
Signed-off-by: Will Martindale <wmartindale@gmail.com>
---
 arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
index d81498fd5..6c5bd1016 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
@@ -12,6 +12,7 @@ / {
 
 	aliases {
 		serial10 = &uart10;
+		wifi0 = &wifi;
 	};
 
 	chosen: chosen {
@@ -225,6 +226,8 @@ &sdio2 {
 	wifi: wifi@1 {
 		reg = <1>;
 		compatible = "brcm,bcm4329-fmac";
+		/* MAC address will be overwritten by the bootloader */
+		local-mac-address = [00 00 00 00 00 00];
 	};
 };
 

-- 
2.56.1


