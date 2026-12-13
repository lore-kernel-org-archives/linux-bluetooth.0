Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191709;
	b=SwdSz54lc+xe2VHlFuo1n7vr7pwm3STMka1M5W1JxDrEjguUz0WehjrIOb5yPVDkUewU
	 fhAepurl9KlJaMbiVBCw79kgFj0S2FZwtxqg+isGFoDHPkhF4jxG/eGSo1Vi3HxeknIAR
	 Iuws8gFzwzoPhFD4QKwOHk72XWoFElbWxtzM2Xv5TpciXZzhruqfnjGyCS4giZG5HSIB1
	 fdQdHGZrdY6HAaqwWvVBIKeNIU9z2/zKyOH78uOMbQqtvkXLdAiPoEv+6COiVTPIP5ebw
	 11XFDRH7Q3mjIlii0iwWx64Drx9JO0vH9ea8GxN8c6a/I6ztcstv4kfef8mnkXLy33w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191709;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=u53fLf9/LiQX2fN3u0wys0epzbNDvI4aO01xvSzGUGA=;
	b=gJI5yZIWucFhwuw4XGf9lBGmMrIGy1wbzWMqC4kOs+h+uE0Zv9BC+bgfnpd4JvbqxzmG
	 bWsl50zIREKooRIrt+t+P/v8vD16qx/rd2i8PJ5rlN1j3ESL4rfrM+H2zt8/L16jmJBfe
	 i7bxFeDX9QBEboNH4drR+uQ04tZSADeVJMqHKBtf4iQ5IMnCPobGkRYIXhRj0yXy+mZ08
	 4xYbY8HYUKOtUSo4aRjFDtzKu50qDnhzZ/UBfqtUDaLvc1TDR74br5v6/ID6YHTCxzIYR
	 CTsvNicp9EOf+bHb+KYBwkm5ofLMhS5jNHvRFG+aqvxdilqoDI10mbjtF3BtE4uSeaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqOuVxFs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB397606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 19:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqOuVxFs
Received: by smtp.kernel.org (Postfix) with ESMTPS id 5D2CF1F00936
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 19:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797191709;
	bh=u53fLf9/LiQX2fN3u0wys0epzbNDvI4aO01xvSzGUGA=;
	h=From:To:Subject:Date;
	b=dqOuVxFsHZUxyAPccJgfXL0Gf2Dx2fZ4XY3mDkGUsXiJHykwKfFYcxFbWPJIVFY3I
	 5VL1b5V91gAHoydA+hH+Wb5pAUK+pv7q2solWNiH4p1wMEkR7nFDehk/2u2dM9J6PL
	 T9evwfSeqmV/JwizGFq052E9Giy7LAGScaNq/0LW/LbYm2Y3CkkBNWzBYDvV8XRx0Z
	 ZVK7+ta5FkbOYJJccMZKeotuUYcOyBnB07jiufYOgymZknPPw2JoBxW0l3mspgysXb
	 TEWy5aZxjRGqiagJkSMBtH9KEK5KL94HZh/82EQvoSpoCBvJETMnUdrD9L1OV40T0f
	 PAKJIMmn3p9IA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 59815240040D; Sun, 13 Dec 2026 19:55:09 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222423] New: Bluetooth: address set with "btmgmt public-addr"
 is lost at next power-on (btusb MediaTek MT6639)
Date: Sun, 13 Dec 2026 19:55:09 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: bugzilla@accelocom.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version
 cf_kernel_version rep_platform op_sys bug_status bug_severity priority
 component assigned_to reporter cf_regression
Message-ID: <bug-222423-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222423

            Bug ID: 222423
           Summary: Bluetooth: address set with "btmgmt public-addr" is
                    lost at next power-on (btusb MediaTek MT6639)
           Product: Drivers
           Version: 2.5
    Kernel Version: 7.3.8 (CachyOS 7.3.8-1-cachyos)
          Hardware: All
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Bluetooth
          Assignee: linux-bluetooth@vger.kernel.org
          Reporter: bugzilla@accelocom.com
        Regression: No

Hardware: MediaTek MT6639 Bluetooth (MT7927 card, USB 0e8d:6639), btusb +
btmtk.
Kernel 7.3.8 (CachyOS). The code involved is the same in mainline.

The two addresses (they differ only in the first byte):
  BUILT-IN =3D 44:46:48:85:DC:BD   (the chip's own address)
  CUSTOM   =3D 46:46:48:85:DC:BD   (set with btmgmt public-addr)

What happens:
1. Set the custom address:
     btmgmt power off
     btmgmt public-addr 46:46:48:85:DC:BD
   Result: the controller uses CUSTOM. This works.

2. Switch Bluetooth off and on:
     btmgmt power off
     btmgmt power on
   The desktop Bluetooth switch, rfkill and restarting bluetoothd do the sa=
me.
   Result: the controller is back on BUILT-IN, with no message.

3. Try to set the custom address again:
     btmgmt power off
     btmgmt public-addr 46:46:48:85:DC:BD
   Result: nothing happens. The controller stays on BUILT-IN until btusb
   is reloaded.

The cause is, as far as I can tell:
- btmtk reloads the firmware on every power-on ("Loading BT firmware" each
  time). That puts the chip back on BUILT-IN.
- hci_dev_open_sync() calls hdev->set_bdaddr() only while HCI_CONFIG is set,
  which is only on the power-on that Set Public Address itself triggers.
  Later power-ons never re-send CUSTOM.
- set_public_address() in mgmt.c ignores a request for the address already
  stored in hdev->public_addr, so step 3 can't fix it.

Expected: once a custom address is set, the kernel sends it to the chip
after every firmware load.

Related:
- Bug 222359 (Set Public Address in the post-setup auto-off window).
- The 2021 patch that added MediaTek set_bdaddr already noted that the
  address reverts after a power cycle or reset.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
