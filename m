Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025548;
	b=A0u/HBd5ZTWrEadcRcfCxL+PfLTfMrUWubD4lNTLfs7NIhO2ZQssuPCHWN/CbASRCwAx
	 AxMo52PURZtuu3u3916Jjf/ZJ3iUDE/T+Ymu6P4EK1HaWUQw+DLHMqc07bWywQX4xfMrt
	 2iHlOv6q+pC5OAufYLelMgzWvnaCDWHQtyOCCucNxYLaF5sz1yFJAN46DVUwC23Qnidd6
	 zmZlJRRHPw4stGGt2tc12FyrLMA6Du01MOG3bb50ybZGgNpyYWk71vFBTrjW/Q7PyA66H
	 UMjWQLzwIEtNFNSG9LbMeNr9fzFfHZOU9jLZgfe5V2L+orn3/7ac4tT8qbqyoWS7YxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025548;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=BI07j95owte11bGNKyDmbSHllmC/j9cX1SWFj8XCL/A=;
	b=Ha/qT7XIDAf+liRCQ6KWGQ3g2NhH98/reXZPIBfI8xRSe1jkebDFtFbjdDlQZ2XZ34zq
	 CRNYETcWpgSiZaXy85b1qskztNMmKYZLz4wwiDPPyKLYixzJ+5w11Yf4+YeQvqeUL2Kgk
	 Gv9DFHdNYgeXBCoOBYf5dFZkGMStvLAGu4kAKRmvuanu3yIG5vv47Apd2mJNsSnXt397Q
	 W3fYDtlbF28MC4vrrohQyBDyxt5MQp2d4SVPtUvsVxSrX4FZKBU5F8dfHWgJiAHTtkoli
	 CFSQsbzH6KaoTopXsg4zg23CEDJP0Qp7nNU8yZBKJ0oMC6WeKoMXq/qDs1pNuAC3E9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J55sqhal;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204BE606A325
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 07:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J55sqhal
Received: by smtp.kernel.org (Postfix) with ESMTPS id CA28D1F0092C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 07:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796025547;
	bh=BI07j95owte11bGNKyDmbSHllmC/j9cX1SWFj8XCL/A=;
	h=From:To:Subject:Date;
	b=J55sqhalcPCMArV3QpuI4/wyOEkCm6CUTM94mp2OaZ2x+j4t1+wRbNYSYo6XO41P8
	 FZhbpJ/+9fLY3tHuEEDsIaAoYgbZzFVDi0D7A+MBAUpMhkVBjMDA7tGWipZfGxgMjC
	 VdQJpdjJ4rfExUi5/+S3i9xOmoahYnDkkhgjC4k3a/cDc+JR085ncwXwibLs3RvC2Y
	 ua8qKYrr3yLGw1nBdB+cFCCV+zn+LpH0GH7B8X0ZPuqAH1t97r0oeIe/dhUHdzjliK
	 /dzwKUvSBVbwsN/lCqkr0JpGlHvjXzv9eBxl6YWYgbeRAJHezCiFQzxkOWOkxs6ipK
	 8bu5E+xeBaY1Q==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id C7848240040E; Mon, 30 Nov 2026 07:59:07 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222349] New: tintel: Intel 9560NGW / Killer 1550i (8087:0aaa)
 fails firmware download (-38) on resume and drops off USB bus (-71)
Date: Mon, 30 Nov 2026 07:59:07 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: mr.mjcummins@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version
 cf_kernel_version rep_platform op_sys bug_status bug_severity priority
 component assigned_to reporter cf_regression attachments.created
Message-ID: <bug-222349-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222349

            Bug ID: 222349
           Summary: tintel: Intel 9560NGW / Killer 1550i (8087:0aaa) fails
                    firmware download (-38) on resume and drops off USB
                    bus (-71)
           Product: Drivers
           Version: 2.5
    Kernel Version: 7.3.6-gentoo-dist
          Hardware: All
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Bluetooth
          Assignee: linux-bluetooth@vger.kernel.org
          Reporter: mr.mjcummins@gmail.com
        Regression: No

Created attachment 311633
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311633&action=3Dedit
Diagnostic log: dmesg resume failure (-38/-71), lsusb, emerge --info, and
working baseline

Hardware:
- Laptop: Acer Predator PT515-51 (BIOS V1.13, 03/04/2020)
- CPU: Intel Core i7-8750H
- CNVi Wi-Fi/BT: Intel 9560NGW / Killer Wireless-AC 1550i [8086:a370] (subs=
ys
[1a56:1552])
- Bluetooth USB ID: 8087:0aaa (Intel Corp. Bluetooth 9460/9560 Jefferson Pe=
ak
(JfP), bcdDevice 0.02)

Software:
- Distro: Gentoo Linux (systemd 262.1)
- Kernel: 7.3.6-gentoo-dist
- Firmware: linux-firmware-20261124 (intel/ibt-17-16-1.sfi, Firmware Version
201-12.24)
- BlueZ: 5.88
- Sleep mode: s2idle [deep]

Problem description:
After several successful S3 (deep) suspend/resume cycles (7 clean resumes in
the attached
boot log), Bluetooth fails on resume during Intel firmware download with er=
ror
-38 (-ENOSYS),
times out with -110 (-ETIMEDOUT), disconnects from USB, and loops on invalid
low-speed USB
enumeration with error -71 (-EPROTO) until xHCI abandons port 1-14. Reloadi=
ng
btusb after
the failure does not recover the controller; only a full cold power drain
restores USB
enumeration.

Workaround:
Setting `options btusb enable_autosuspend=3D0` and unloading `btusb` in a
systemd-sleep `pre`
hook with a 2-second delayed `modprobe btusb` on `post` allows clean firmwa=
re
reload and
HID reconnection on resume.

Key dmesg excerpt:
Bluetooth: hci0: Found device firmware: intel/ibt-17-16-1.sfi
Bluetooth: hci0: Boot Address: 0x40800
Bluetooth: hci0: Firmware Version: 201-12.24
Bluetooth: hci0: Failed to send firmware data (-38)
Bluetooth: hci0: Intel reset sent to retry FW download
usb 1-14: USB disconnect, device number 4
Bluetooth: hci0: Reading supported features failed (-110)
Bluetooth: hci0: Error reading debug features
Bluetooth: hci0: HCI LE Coded PHY feature bit is set, but its usage is not
supported.
Bluetooth: hci0: Failed to read MSFT supported features (-110)
usb 1-14: new low-speed USB device number 5 using xhci_hcd
usb 1-14: device descriptor read/64, error -71
usb usb1-port14: unable to enumerate USB device

--=20
You are receiving this mail because:
You are the assignee for the bug.=
