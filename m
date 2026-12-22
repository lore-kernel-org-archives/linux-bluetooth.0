Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797931790;
	b=u+9lJDDLyrKeqcWkB4SQnPn4isRO7Ggrp4IGf5vNoOcTNTEkHcBqrHiuAy5NCiocJjYv
	 6ZLjIz1TvIU4EPJykvlMARcAchrgzOpC8hhsRt2BgBtXNknN+yOkhcOrCddLsgtUqNEd8
	 H/qbCjRhv1tv4Lir1tPcw9HpjognaL+zGI7CukMZpeUx6XWpck/3l/XMD39qOY+ilvxHp
	 2VlRtFJeZZVYYoal/dqmy7nys209rMtZXAOc9PBDph+hzh+vVNX/jJAcI9GSIFjYtAPWJ
	 0QtTe3qW9Zl6hoep3XhFelsE5HkZsWYi+m/Drcj7y1cgrESmUSHulK0ddx4SER5iHXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931790;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=pe0cG0mGusSZmb3C2Uvw8defoScpDwRUP06Uff/Zu6s=;
	b=fAPJ7j98tpnc9VTri0R/w9nbdnkFXjIzd72p+q+Sckogfh34sjomtIrDr/0OIozcIp1H
	 4MkN1T0lHCnW96+bNvlaGxeMimuQ28Vh99hnJH1SaBtaslX5JfospKllSqdg3W3XjnBfh
	 1puCHM6VNKA7c+Wpe4lNOMyifinpjhwxIX0X4TFVmqiVJOvE+Ed2Ow+QmAwvZ25jydK94
	 W6RTt4O1ZrEf0dx6bBnIEX9Kloy0g+FTewNJLQ5bnEq4ZtDRx+WYe6qmHeXBYERVJcTbS
	 75kit/5gkoDCsUO7E/plo8D0Sd/CLxQ3bMTTzfRRx9pYoYXRffGdp4EVLvzeY86A48g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIC2No0z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5864B606A31A;
	Tue, 22 Dec 2026 09:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIC2No0z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797931789;
	b=Q8lrVsRbNOrzBQrpVMgEA4P3mA7TVo2UJ4yDq5rEQT13VkIwsvylzt5Aehh0laBc9ash
	 2inGZepRPATsBpHnHHQRSY6ytnO1lbvjPL3s201Y1vIiVhiXrQ8af5xxVtALW/sUQMKpP
	 4G8+mW/vz4NwnqtZ3aeRlo/h4W3udc14yWn/RSaWB3+Rk/DEG7iZgfvHv+rHypXzh8FkN
	 Xz9129JPTxZzax/fXA3y+UGaeAZAuYd9obLg1HkJiXHVgdLfqmSwfmaro2par7L2+4+vv
	 9ZhvBexPGMbs9AKsPeVyK+SL0CxS2DurUKdYbkMBSASSupc2PjiTIM6zop5WT6bdORg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797931789;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pe0cG0mGusSZmb3C2Uvw8defoScpDwRUP06Uff/Zu6s=;
	b=0jFUBzzK+OPxP7eDGQ4CFHXlRHVyXyOQwx9aa0823UIAD4/PVP4p/KPZ1qyDToH2ZwuI
	 KTxFVCmOcs/jiqJnsHT+fvyRBUXeTfkyijqiJkG0ScCrm8BmqxncfPGiheYHtUnfT2AqA
	 JRR2ZbuM+dEi5ea9RN6y1xdzep0sMRCBBUGPlEWR8tcSEmvAANaTu8spiQDqki+ATrnO2
	 oZvgqU5wuzMgqjrwilBg+dQPB4NNXef7f6AnKG7dLF4roTT+BSQYTn6ryyneOPaOzA2hd
	 U4B26i6X7l/Tyeg1QOdw5I9E3O/QE4OlRyYLQ+efmz1VwXkhUWy9M0P5R/MjD7peLXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4DDFD1F000D9;
	Tue, 22 Dec 2026 09:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931789;
	bh=pe0cG0mGusSZmb3C2Uvw8defoScpDwRUP06Uff/Zu6s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=GIC2No0z0lpU3I1MZTalPMXJRbKN7Ca1DJHYANomYtTcAPKb6MwbZOIIPDGoVdzzb
	 OIo4CBQIuy9Jz4mIknoY37zPdkWMpfKGc9Ap6txyzVDY2Toei/fy7r7dBrskj0jPAL
	 gpx5vQOxy6BFI8D4CrOvomomIfBvssTiqj2mmuzByQS3QLFYZytmTYQagqAHSepS5H
	 3sS2diMgCtxgVLFZNqroU9XPAPwNd2t5OzqByrxlhs8VkzK9tsLBv8F+Xc9/iP8E1h
	 maTSWl4o2zoQlhuYo4IM07/JiaQ+iHfChqLoofEBIOkQimgZRPF8dqvknQGE5+oOiP
	 ykVj/6Ww7HSJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9CE5B5670C;
	Tue, 22 Dec 2026 09:29:48 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH 0/2] Bluetooth: btrtl: Add RTL8822ES (UART) support
Date: Tue, 22 Dec 2026 09:29:42 +0000
Message-Id: <20261222-rtl8822es-bt-v1-0-106cae069e73@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAZDKmsC/yWNwQrCMBBEf6Xs2YVkLVr9FfGQ3aw2IlGyUQql/
 25jj2+YeTODaUlqcO5mKPpNll55Bb/rQMaQ74oprgzk6OCJCEt9DgORGnJFF6Oc1O+dcA/r5F3
 0lqa/7nLd2D78UKnN0RocTJFLyDK2yISQe8w6Vdwu/BGW5QeTSl7TlwAAAA==
X-Change-ID: 20261222-rtl8822es-bt-0ddc9e130cb4
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Vasily Khoruzhick <anarsoul@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Max Chou <max.chou@realtek.com>, 
 Hilda Wu <hildawu@realtek.com>, linux-bluetooth@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797931788; l=1946;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=qb7HkkuCB2Ko07ngqHUL2Fl2BFzLC5Lnywje5Xy6oaM=;
 b=8+T3kTDk+Mbu8bnbjG4yAVTzC+eJ+8O1CJmrjlsgT9QjuK6UAXYIE6P/GRlMA5YDSY2cWIkOR
 ZKP9A/o1PpfAPHoj2TJfJo3GMbaIBt9acG3LE3p3+DfSVAK4c+EQ1dT
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com

The Realtek RTL8822ES combines an SDIO Wi-Fi function with a Bluetooth
function on a UART, like the RTL8822CS. On the UART bus btrtl detects
it but has no IC table entry for it, so setup sends the drop firmware
command, resets the controller and loops.

Patch 1 documents realtek,rtl8822es-bt with realtek,rtl8822cs-bt as the
fallback, as for the RTL8852BS. hci_h5 already matches the fallback.
Patch 2 adds the UART entry, project ID 33 and wideband speech.

The firmware is not in linux-firmware yet. The driver expects
rtl_bt/rtl8822es_fw.bin and rtl_bt/rtl8822es_config.bin. For testing
I used the files from the board's Android vendor partition, which
report project ID 33 and firmware version 0x311fe5e7.

Max, Hilda: could Realtek submit the RTL8822ES UART firmware to
linux-firmware, or let me know if these files should not be used with
this entry?

Testing: Booted next-20261217 with the SC2 series and these patches on
a Jio JMSC200A (Amlogic S905X4) with the RTL8822ES on UART E, using
hci_uart with H5 and Realtek support. btrtl loaded the firmware and
configuration, the controller powered up and a 30 s scan found 8
devices. No HCI command timeouts. The board device tree change that
enables UART E will be part of the SC2 device tree series.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
review, builds, hardware tests and drafting the submission.

---
Mayank Raut (2):
      dt-bindings: net: bluetooth: realtek: Add RTL8822ES
      Bluetooth: btrtl: Add support for RTL8822E with UART interface

 .../bindings/net/bluetooth/realtek,bluetooth.yaml          |  9 ++++++---
 drivers/bluetooth/btrtl.c                                  | 14 ++++++++++++++
 2 files changed, 20 insertions(+), 3 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261222-rtl8822es-bt-0ddc9e130cb4

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


