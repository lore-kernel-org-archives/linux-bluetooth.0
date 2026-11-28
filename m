Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795865630;
	b=ZTZ04zjDSXrlVRsXAPoFmp/rcD0PiCu0jnfa96AMSdeMRSJqPsjXZsw/cMVtPVwwj/pX
	 B/IBN1I/a06QLTVEqra6OIdtUos02A+MZY4WifbPWCpzawCCdBOSJg1A0r0irizYVdphN
	 5DqbUtJhJXfc3KIqbqaKPIDXujjsiKi5OuEbZWa0/+bVL1rkXPEavtxwOlB+6ka+dciJE
	 q4M5f265W8YW59Pe3UV3Bs8LBb87fqYg7c8H9AKxAnk916gXKYKm6flupNa11qlrGps94
	 N4z+DezFCL4pzg7KHpAD9b/6IW2e/B70VD9XbuSiJQVLvsGQrEdMt7H7C63HnjZlKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795865630;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=sBV4Vk1lPXNgLe1/7Z941J/k0CRR4MSViVYWQsGJgWM=;
	b=y+UxRWahVqASwuMmHCQLCB3Bw6Ygawj9s5Nd+WfxhddDHhLhyxFnDtKLuH1kaCM6yqeM
	 aBQ7TQySIxDddjmrgm2+TZuTFXayOEHymL4jCk6iwk3PCkGm5uKlXo4yaowZUjouiMJAA
	 r8Pw+1tJWdUXrogQ8i3NIfqbSwdnlk5h/KCUgo6WoGcJIubYrbaCK00qO9hd2uLjNIX8K
	 DBooAKDaLzJh7N4GwQjuv0/Iad6t67Tzd2Yu6fzupw5kAMGP8nibKVe9RiDboC3eXT6Op
	 8/YVrjz+Rf26v3yDWcTngeaaoS1YqTpJqHV/jTw4ZiO4wAayerSp4rrNlibRCOiXn6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1zC+9PK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A11606A31C
	for <linux-bluetooth@vger.kernel.org>; Sat, 28 Nov 2026 11:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1zC+9PK
Received: by smtp.kernel.org (Postfix) with ESMTPS id 31E2F1F00897
	for <linux-bluetooth@vger.kernel.org>; Sat, 28 Nov 2026 11:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795865629;
	bh=sBV4Vk1lPXNgLe1/7Z941J/k0CRR4MSViVYWQsGJgWM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Z1zC+9PKLNG7DMEmzK+uuG1KgihSV/EJTJRJhcHofGCXU+6WjWHtEHCVPo0vXh+Kt
	 Vgo+MTG/vxxjNMLkDH7H4Kl+M+ZUUymrMgktaztOV4QDCF4664839Ig4YAaHF16FRz
	 KC3BJhuKG9SYz+VHcw0598NM3jF3/3/xNOO1G57DhQEpqhCnI5JmRfoLgaQ9KaEXoT
	 pXS4TNQimkb4pzFipq1h+0mo2yVG6fyfYmmXIBSpD/5BmAL2/kvBesTsk9S2Gq0tg4
	 zh9saq/von/2uFPXD0tzrOInCpYujOl/1/J20/OpsgD+NzSbD6YWbDs88cJfltDlS2
	 1xab2OCZ6bIpA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 26A2F240040F; Sat, 28 Nov 2026 11:33:49 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 221481] btintel_pcie: suspend fails with -EBUSY on Intel Lunar
 Lake (s2idle)
Date: Sat, 28 Nov 2026 11:33:48 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: blocking
X-Bugzilla-Who: cpblpublic+bugzillakernel@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-221481-62941-pdz0DpIBkA@https.bugzilla.kernel.org/>
In-Reply-To: <bug-221481-62941@https.bugzilla.kernel.org/>
References: <bug-221481-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D221481

Cee Bee Lee (cpblpublic+bugzillakernel@gmail.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |cpblpublic+bugzillakernel@g
                   |                            |mail.com

--- Comment #3 from Cee Bee Lee (cpblpublic+bugzillakernel@gmail.com) ---
Same failure on a Lenovo ThinkPad T14s Gen 6 (21QYS2L600), BIOS N4IET30W
(1.16), Ubuntu 26.04.
Bluetooth 8086:a876 at 0000:00:14.7, firmware intel/ibt-0190-0291-pci.sfi
(Firmware Version
107-8.26, build 113003), linux-firmware 20260319. Still present on Ubuntu
7.0.0-43-generic
(based on 7.0.14). Ubuntu tracks it as
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2172416

Two observations that may help:

1. The controller fails while the laptop is awake, not only at suspend. Each
episode starts with
   "Bluetooth: hci0: Failed to get mac access: (-62)" during normal use; af=
ter
that every HCI
   command times out ("Timeout (500 ms) on tx completion", "Opcode 0x202d
failed: -62",
   "Unable to disable Address Resolution: -62"), BlueZ refuses scans with
   org.bluez.Error.InProgress, and every later suspend attempt fails with
   btintel_pcie_suspend returns -16 after "Timeout (200 ms) on alive interr=
upt
for D2 entry"
   three times. The controller stays in this state until the module is relo=
aded
or the
   machine reboots. In my logs the failed suspends follow from this earlier
hang.
   In at least two episodes the hang came during a long-running Bluetooth LE
connection,
   shortly after "ACL packet for unknown connection handle 2048" messages.

2. On the regression question (comment 1): counts per boot from my journal,=
 all
with the
   same BIOS and Bluetooth firmware, Ubuntu kernel package versions:

   kernel        "Failed to get mac access"   failed suspends
   7.0.0-34      0                            0
   7.0.0-38      31 (three boots)             332
   7.0.0-42      16                           572
   7.0.0-43      8                            1187

   The Launchpad reporter found the same boundary (no failures on Ubuntu
7.0.0-22, -27, -31;
   failures from 7.0.0-38), so the change that introduced it is probably in=
 the
Ubuntu
   7.0.0-31 to 7.0.0-38 range, which includes several btintel/btintel_pcie
changes.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
