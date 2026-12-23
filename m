Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798069755;
	b=w75j/l5fH2yGGtFEEWgulwEyg5Rt+t34bCp318h406rItgei4SPxRUBheqF2eYMhR6bL
	 jOnIMkrRsP1sUyUykpy9978o1LIVKr/2AB6P2JmQBuFjjnvGiHq8veex7ZZXAY65jW/nT
	 ALqZ3NyYDtrFrQul5PLTBZLcj+wLnwVDZajDszW+vAoQwKzn9xBxuCjUC3jvufKtl0ZlC
	 nAtfwv/2bs6Kql3Pxl/vhPqtETdb+frpZQ1PH+ekOxe6vGOn4Z3H/vbann1uWEQraHvJB
	 hBGbpUmJzlo+hMhsm4qZh+GxYG9wS+G/OfXluXO9mjoMeGcdD/52fitf8Fit27KdfGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798069755;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=BWQQXMOsljZpGlp1B0eEqa8CQbhEpzQ4LsDP2+UL8+4=;
	b=qsQYfylvdVsW7CKOul8CZaxX9CbItcUpgsdqj3YkF/3DOWEJmKQoJflYAcELJg7PAmqM
	 zjLtCq6/Zo8HcALXtXI5BkOkhUx4dP4dP+BUsgDiKqJYswGhAlVxczT6S/x9ksqb2TUcI
	 Bf1I0M/eeq4TBhlwFZNYcihNfJwTsWBNHgP94T66UQyN9BZzypDL7d2QhhpLBEhf2z2Tz
	 zOM8pvpdm1T6nUBfnaUXT/tiWjVrZFIRAAG3LmtFOJ86KPh3lbRKmk81fNEhFC9D+ouZs
	 ENHTfBE43FgnAlLSf7ZUQXcorxeL5dMAET3m2Na6XAlIkNtahNyuEFCpNpEKn3LZGcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKGpMWsK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9FA606A339;
	Wed, 23 Dec 2026 23:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKGpMWsK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798069754;
	b=TzDYNcG2Iyytcuc+sjlfyR718RzeY1UrowJvp2B0OxOk1ZwjuKLFS/KW9S0evWZlOcJ0
	 suzPc+1tnpn9LcOoArrBv9m/AN8ZmI7lImzk8GSvHksqKrHHp/3LmHbz/dutDjJ4wRFRY
	 s/yQtGKxeIIObqlSTbeIw9ik9ligUmi/eKEqXaVYuO1WUIxqQbrzk5lBRlpCLQr4QJ/3z
	 o8HuqR6b4lXa8kNNvZHO9txXX/suUYdGbeOSLiRFzRdrvQWrDrS+HXjYUZ6QInSmR4vB3
	 7lFUt5FW0x7GR2rKK3PIydDExZehxd1l3KucgJwKtsUdLlnsZWNpjTFohUXTnRCPHtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069754;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BWQQXMOsljZpGlp1B0eEqa8CQbhEpzQ4LsDP2+UL8+4=;
	b=XAthwPPr3hl3Zgphxkwsg1SxChvL1bPWIW4PuEPV2y411os+01l7gIU9PR1C8s3hJu1/
	 VG7oIwepMiEdod0m36LJVdb6F6BKlcRyo7rsXJnARGcYSYmFLwNgeHLsJX78tyJ/yXTzd
	 oRvNM1j+26M7riMFcVz1MKZNhkzFOPDCW3kNArLLbVweE3zrXvfexrJbc6SjUm1I0n5rd
	 ZOHZNS4xjViA8U7e1d1E9rNN+aRwzD/KhcgK+fWKB9sIO+4ycJc4GuzQL8/TmT13vs1x1
	 +fJoE9fwzxF6Z8oDrtTKFSKl3PVAxnR5zOtm64Pb7QVgddrx7PZrwIQFcBMvwxBcKOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA35E1F000D9;
	Wed, 23 Dec 2026 23:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798069754;
	bh=BWQQXMOsljZpGlp1B0eEqa8CQbhEpzQ4LsDP2+UL8+4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=EKGpMWsKRSpDSfPctmYK5IcNoLY3H+nh5q6uewSv+8SPFbjVQ0Wq8orOmERibFZay
	 6w7N8ahuryCGx1q14X5rHpJJW/H+XamlPu4c+QG93miRk38pSXnb0N/AMCsPwktqQj
	 AbrxxsKaJ1B6MS0PEg83qQGoAxcpyklcC+KXrxxJEijB7Kp+vemnM7ZCaUVP8jPBbL
	 i2KdNqdLUTADGeQovOdWsy00MNqOs6cK8cXaQeaZAHMOQ9CP7nBZ+vy9R/GiUJsJCV
	 TK9mel37OvXl40zIdf7SMUKilPRi0p8zTPrEuIXn0pkyPVXMOyeppHexs5vmUdJ/Y1
	 mG9QYGbzgZyvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68F5957227;
	Wed, 23 Dec 2026 23:49:13 +0000 (UTC)
From: Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] arm64: dts: broadcom: bcm2712: rpi-5: Pass the
 Wi-Fi and Bluetooth addresses
Date: Wed, 23 Dec 2026 15:49:05 -0800
Message-Id: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0Jm7Zi2xoKuuIdhQdsBxshPOogaw
 t0FPIDLl7zvfTMIRSaBazJDpImF+24Fc0jAN2VXE3JYGYwyVhutMQ58xhdXjG7EMoRIIqhsIKu
 y1AVfwTodIlX83rO34sfydHfy49bajIZl7ONn/5305v25mDQqtCd/MZRm2rksr9uSH0fft1Asy
 /IFQMI2bsoAAAA=
X-Change-ID: 20261211-rpi5-wifi-bt-address-06de6087bdcf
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798069753; l=5983;
 i=wmartindale@gmail.com; s=20261211; h=from:subject:message-id;
 bh=7E6yIMamt0nJOt//Dd3vTeUzuXx/l5tPYKper3k/vdM=;
 b=o6fYWyF+1qO/ZY3dILlr4wbCgRCkHJAPqLaRkpCEgPIpHGxWodgcW9kmP94DfnF58TIqtDJ1D
 bGefjfCjAJfAqlapWFiDNWJDwlFR53HCvfu8QgkiRESvrx9ARn5BjlN
X-Developer-Key: i=wmartindale@gmail.com; a=ed25519;
 pk=9AYVTFwIAYubaIQFzHClG/JF10FmJwR8KY7CJ9qkaFs=
X-Endpoint-Received: by B4 Relay for wmartindale@gmail.com/20261211 with
 auth_id=1846
X-Original-From: Will Martindale <wmartindale@gmail.com>
Reply-To: wmartindale@gmail.com

The Raspberry Pi bootloader passes the board's Wi-Fi and Bluetooth
addresses to the kernel in the local-mac-address and local-bd-address
properties of the nodes that the wifi0 and bluetooth aliases point to.
It fills in a property that is already there and does not create one.
The Raspberry Pi 5 device tree has neither the aliases nor the
properties, so every board has the same Wi-Fi address
(b8:27:eb:74:f2:6c, from the NVRAM file in linux-firmware) and the same
Bluetooth address (43:45:C0:00:1F:AC, the BCM4345C0 default).

Patch 1 is the Wi-Fi half. It stands on its own.

Patch 2 is the Bluetooth half. The two changes it builds on were only
in linux-next when I sent v1 and are now in mainline, after v7.4:

  6154ee87a3e4 ("dt-bindings: bluetooth: brcm: Allow a platform BD
  address") allows local-bd-address in this node.

  e0658261d1d2 ("Bluetooth: btbcm: Add default address for BCM4345C0")
  makes the kernel treat the default address as invalid. Luciano's
  unpatched boot below shows the result on a Raspberry Pi 5: BlueZ
  lists no controller. So patch 2 now has a Fixes tag for that commit,
  and it would be good to have it in v7.5 as well.

e0658261d1d2 names the Raspberry Pi 3B+ and 4 as well. Their device
trees (bcm283x-rpi-wifi-bt.dtsi) have no local-bd-address either. I
have not tested those boards.

Tested by me on a Raspberry Pi 5 Model B Rev 1.0 (8 GB, BCM2712 C1,
bootloader 2025-05-08) with v7.3.6, the DTB loaded by the Raspberry Pi
bootloader and the kernel started through EDK2:

  unpatched:     neither property; Wi-Fi address b8:27:eb:74:f2:6c
  aliases only:  the same, the bootloader creates neither property
  both patches:  the bootloader fills in both properties. The Wi-Fi
                 interface has the address from local-mac-address (the
                 Ethernet address + 1) and connects with it.
                 local-bd-address holds the Ethernet address + 2, least
                 significant byte first.

Tested by Luciano Nery [4] on a Raspberry Pi 5 Model B Rev 1.1 (2 GB,
BCM2712 D0, bootloader 2026-01-21) with next-20261221 and
bcm2712-d-rpi-5-b.dtb, loaded by the Raspberry Pi bootloader without
EDK2:

  unpatched:     Wi-Fi address b8:27:eb:74:f2:6c. The Bluetooth driver
                 reports the default address and BlueZ lists no
                 controller.
  both patches:  the bootloader fills in both properties. Wi-Fi has
                 the board's own address (Ethernet + 1). Bluetooth
                 powers on with the board's own address (Ethernet + 2).
                 No Wi-Fi network was joined and no device was paired.

None of these tests was run with v2 itself. My tests were run before
v1 was posted, with the same changes on v7.3.6, and Luciano tested v1.
v2 changes no property. It adds two comments, and the DTBs it builds
are identical to v1's (compared for bcm2712-rpi-5-b.dtb and
bcm2712-d-rpi-5-b.dtb). Patch 1 was not booted on its own, and I have
not booted linux-next myself.

The bluetooth alias has no number because that is the name the
bootloader follows. With bluetooth0 as the only alias it leaves
local-bd-address all-zero, and it does not find the node without an
alias (bootloader 2026-12-02, details in [5]). Nothing in the kernel
looks this alias up, and bcm2711-rpi.dtsi already has unnumbered
aliases (emmc2bus, blconfig).

dtbs_check (dtschema 2026.12) for bcm2712-rpi-5-b.dtb and
bcm2712-d-rpi-5-b.dtb, run with v1: no warnings on next-20261210 before
the series, after patch 1 or after patch 2, and no new warning on
v7.3.6 after patch 1. I have not run it again on mainline. The series
is based on next-20261211. The file it changes is the same in
next-20261221 and in mainline as of 23 December.

With a wifi0 alias systemd (262 here) names the interface wld0 instead
of wlan0.

Both all-zero properties were in the first posting of these nodes [2]
[3]. A review comment on each asked to drop them, dtbs_check rejected
local-bd-address at the time, and the nodes were merged without them.
The "aliases only" result above shows that the bootloader does not
create them.

This touches the aliases node that "arm64: dts: broadcom: reorganise the
bcm2712 dts" [1] moves to bcm2712-rpi.dtsi. I am happy to rebase onto
that series if it goes in first.

An AI coding assistant (Claude) helped me find the cause and write these
patches. The tests listed as mine were run on my own board.

[1] https://lore.kernel.org/all/20261209153639.727669-1-pbrobinson@gmail.com/
[2] https://lore.kernel.org/all/20240731062814.215833-7-iivanov@suse.de/
[3] https://lore.kernel.org/all/20240731062814.215833-8-iivanov@suse.de/
[4] https://lore.kernel.org/all/1a2a50eafa8.125d72c0832434.2963462842972043228@lucianonery.dev/
[5] https://lore.kernel.org/all/CAEgUAZxb_=ApVcDM_ouUJ=3gPA-4BjV4DaX4RBFrm_o1mH9K0Q@mail.gmail.com/

Signed-off-by: Will Martindale <wmartindale@gmail.com>
---
Changes in v2:
- New subjects for both patches (Stefan)
- Shorter commit messages that give the reason only (Stefan)
- A comment above each all-zero property (Stefan)
- Patch 2: Fixes tag, as e0658261d1d2 is now in mainline
- Tested-by from Luciano on both patches (D0 board, next-20261221)
- Cover letter: Luciano's results, why the bluetooth alias has no
  number, and Cc to the Bluetooth list and the people behind
  e0658261d1d2
- Link to v1: https://patch.msgid.link/20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com

---
Will Martindale (2):
      arm64: dts: broadcom: bcm2712: rpi-5: Make Wifi MAC address unique
      arm64: dts: broadcom: bcm2712: rpi-5: Make Bluetooth address unique

 arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261211-rpi5-wifi-bt-address-06de6087bdcf

Best regards,
--  
Will Martindale <wmartindale@gmail.com>


