Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265865;
	b=dwTKdtdLi7KJlkvAAEqXCP4jAmzFBL2cGThPkaP0lHZhc1lbJNSvOzPfB2fQD/rNWZ8i
	 KHf9Krxt7qQYHlSm1W7cvKyl57frY/v7mOwPUwUp1OH1RCxtGd2sh60MOKFYx1t6w4GGO
	 b2iJj/t0NRXCniMXcbSOR3UnFJ6hYOAU5/5rwQgy80prHe1W13wKmKW34a1UGv+2Jnr3F
	 zy1R43/WcPiqeSrijKnJxsxsCoIyAO9tm53LVcjlrw0dD19IN+bt8Z01KEpIbMRhScvdj
	 w+igI0Mhu4CeE+TUP2OZKVHlaRReNV1t901icIgWiyy4CRFn79ir9S9ZsTOwiWWKyqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265865;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=d5ZxPczm/TE1cDBhZTRC2UbWcAwlzyFujOuGy1B8LyE=;
	b=HB4vwyIcZZM0Ogm3NlRjVjeqjv+Il45juDlA7vVoMdJIGZtNqf/ZBJyb/kAaM7ZMLwzm
	 HCZmXHmUGGnfE/K/972Ecn+/mUQYZk0I4kJw81RYzKRWvmd+P1u5/vJIPFzFmXbmpszRW
	 jblf390vqwl+wX23GyjqXQBOpjDex0mPx/VYxImycNbwTiJGQa164mfHCds27iqnP7Dns
	 WMJpyCmIjWmc0ltK7KRZpdVNnek8cL8pVibAgYcfW8m86XpPhM2GTMpOAz/Rrc/nAa5Du
	 iMORjz8S/3/5gMfdWqH3uvVt49Y0hDp2Cpmhooa4SL/GHKpVDhIH1ad0+e28GxZd0fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdeXBO6c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7CA606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 06:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdeXBO6c
Received: by smtp.kernel.org (Postfix) with ESMTPS id 109431F000D9
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 06:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798265865;
	bh=d5ZxPczm/TE1cDBhZTRC2UbWcAwlzyFujOuGy1B8LyE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=CdeXBO6cAM06JTm71Khk9zcMavZCCJ+27AR+LM6bV9hhsG+sphEJhAKl6UcQeV8FT
	 1oTAsmJ9eWBP4Wcoq+/UMC9SOMykzceUbFkFPwS+Wky7j6f+B7mOAQl9eLI7paVBvx
	 SDoGc+yqo4L7VSA1WJUT9O9Zy4yOFXI3kgUSYi4VcNPIWA8kkEyh5pPp/MU70SQfjo
	 xvGXLV8CRD7CHp9ay0jSgiUDPRvtEfRI9dNam2TbjZF2it6SsGgXT93zksc93vLF3y
	 QG6p6qyyEXMSm21emS5XviY+B2Pn7RCEU+5SlUMfUk223cix+JE+PZiQbpwmZiH0Ke
	 GTOwkuKwWxx7A==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 0C81E240069E; Sat, 26 Dec 2026 06:17:45 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222151] MT7925 (0489:e111): BT firmware 20260813113236
 (linux-firmware 50e034a2) intermittently fails WMT init, possibly drops HFP
 calls; 20260605184935 does not
Date: Sat, 26 Dec 2026 06:17:44 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: high
X-Bugzilla-Who: thomas.czank@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222151-62941-yJztYiVZAS@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222151-62941@https.bugzilla.kernel.org/>
References: <bug-222151-62941@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222151

--- Comment #2 from thomas.czank@gmail.com ---
Adding a data point for a newer firmware build: 20261126113256 fails WMT in=
it
deterministically on another MT7925 machine, while 20261016233221 works.

Hardware / software
- Arch Linux, kernel 7.3.11-arch1-2
- MT7925 Wi-Fi PCIe 14c3:7925 (subsystem AzureWave 1a3b:6000, driver mt7925=
e)
- MT7925 Bluetooth USB 13d3:3602 (IMC Networks Wireless_Device, btusb/btmtk)
- linux-firmware-mediatek 20261224-1 contains BT build 20261126113256
(linux-firmware commit 9a4b898c9fc2, MR !1412)
- linux-firmware-mediatek 20261124-1 contains BT build 20261016233221
(linux-firmware commit 585d96e8)

Bad: BT build 20261126113256 (20261224-1)
Every cold boot fails the same way:

  Bluetooth: hci0: Loading BT firmware:
mediatek/mt7925/BT_RAM_CODE_MT7925_1_1_hdr.bin
  Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build Time:
20261126113256
  Bluetooth: hci0: Execution of wmt command timed out
  Bluetooth: hci0: Failed to send wmt func ctrl (-110)
  Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection command is
advertised, but not supported.

bluetoothctl list then reports 'No default controller available'; hci0 has =
no
address and rfkill does not show it blocked. Wi-Fi on the same card keeps
working.

Hot reload does not recover the chip: after reloading btusb with the old bl=
ob
the controller logged 'Failed to send wmt patch dwnld (-110)', 'Failed to s=
et
up firmware (-110)', then took a USB reset and logged 'Opcode 0x0c03 failed:
-110'. A full reboot was required.

Good: BT build 20261016233221 (20261124-1), same kernel
After downgrading only linux-firmware-mediatek to 20261124-1 and rebooting:

  Bluetooth: hci0: Loading BT firmware:
mediatek/mt7925/BT_RAM_CODE_MT7925_1_1_hdr.bin
  Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build Time:
20261016233221
  Bluetooth: hci0: Device setup in 1814707 usecs

Controller comes up normally and works; bluetoothctl list shows
58:02:05:8F:44:3D.

This looks like the same WMT-init regression class as 20260813 in the initi=
al
report, but with 20261126113256 it failed 100% of boots here (1/1 cold boot;
downgrade test on same kernel succeeded on first boot). Happy to test anoth=
er
build or collect btmon/usbmon traces if useful.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
