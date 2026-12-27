Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798387739;
	b=pwTq68XdxwG+iQEkMQxDBYYLD1pafsx5cqTmkmUnttVUslBwhw372eHXFdeifKVz+kqD
	 Znl8HL0MmaRXgl9O0lZTBLm0guuON3FcrFUKDQo2hOmS6F4bt79Pgdt9b9XSiHHJf9HIP
	 JRuesFZ4/bMVm5PIOUlqPYWetR0WPWGKdOEO+Ag+Gun89xyf+jgQz6LawbpEaPGsiwcxd
	 +xmbxewWEa/GC0eaA1nc2lyIYVzSHmVsF8XEAkQtsHmGd96oyjCydiiGrFpxYips6ZIUr
	 otP4g+w9Gxy6bEJmj7PLXkYVa/3X1FW9NGR56cQp6ModPLwLGtaFhkSwoHfRG9XZ8tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387739;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=cFLF1FI9LbErRCfxsfSCPX4LO0YUIER7oQF8gE+8s68=;
	b=GvzZq/JwGUv7DxZQhmEm4aF6/YOZ8mTfS73AYCZz6zq/ZV9gz8WMzzpEJLwzaqRLvJjO
	 31JKoUn68LWQmhdkkru3Y992xQxM3NQwqWGl7hLmavhccHegrS9lDzkwUz7zFO2jnLFiX
	 /ZrLW78vaOrM4KgU1V36jUIruQ8gXbW5i9kwxjWWFaoqwZYgMmNNEl2OIsvoD5QUoRlD0
	 rifHhBFhbb1KfLPjbc5u03wNV6/NY9wEqE+X+8amkjqf9s8D4599Xcb+OQLH4ElkzcNtN
	 NCZn2pUQLHdaLHWfAGDmwhVtO/5ljvSRmmiSFwlwPYAZHGDeGFiqrH1dtLcGi/nPdGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeWxGoue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7BF606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 16:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeWxGoue
Received: by smtp.kernel.org (Postfix) with ESMTPS id 5A0441F000D9
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 16:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798387739;
	bh=cFLF1FI9LbErRCfxsfSCPX4LO0YUIER7oQF8gE+8s68=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=WeWxGoueN/WzHlbWGHf49YCgh4Wg+kaDKoyRP1RdG+yv5zj66rxYZ01GfdESUpw5q
	 TbnlC83NnFQcGhh5HCsLIlqdTLqVHZ21lNU/ncrZAXSpCTC4OuwaJvdrwAYYJ69GXX
	 J1K4KnEPubU2MtKU9wE/SH5j0mzdMj2kHo+5pMdoKuC4sVkuKoV/W9LZyGuuvkH/bl
	 VHS4vclcvNxn+jrn9rIa1lLDJkOq8PugRuTBbwfqHJeQZrw15oeHd1w6WSKIp2f1cH
	 PtpmeiM13W1NqWy7C8ESbDlNG4biExqtWwMadpTleMafCwusVoPGtivE8uZOuJwI8d
	 hYyVPBroJy0RQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 56464240069E; Sun, 27 Dec 2026 16:08:59 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 200009] PS3 gamepad clone (Gasia Co.,Ltd PS(R) Gamepad) not
 pairing
Date: Sun, 27 Dec 2026 16:08:54 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: jussi.rasku@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P1
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-200009-62941-zZCCUVJDqg@https.bugzilla.kernel.org/>
In-Reply-To: <bug-200009-62941@https.bugzilla.kernel.org/>
References: <bug-200009-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D200009

Jussi Rasku (jussi.rasku@gmail.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |jussi.rasku@gmail.com

--- Comment #11 from Jussi Rasku (jussi.rasku@gmail.com) ---
I can confirm the analysis of Marcelo on another clone gamepad, identified =
on
my system as: "SZMY-POWER CO.,LTD. PLAYSTATION(R)3 Controller" (054c:0268).=
 I'm
running Debian 13, kernel 6.12.122, BlueZ 5.82, UserspaceHID=3Dfalse, CSR a=
dapter
0a12:0001 (probably a clone too TBH).

The problem was that with some tinkering the pad connects and hid-sony crea=
tes
the input device, but no input reports arrive. Different messages on differ=
ent
channels led to dead ends and to one breakthrough:

    - Control channel, 53 f4 42 03 00 00 (set operational): pad answers with
handshake 00 (success), but no input.

    - Control channel, 52 01 ... (LED report, as hid-sony sends it): handsh=
ake
00, no input.

    - Interrupt channel, a2 01 ... (LED report): input reports starts comin=
g at
once.

I.e., after that message (interrupt channel, a2 01, sent after the usual f4
one), all buttons, sticks and analog triggers work through the unmodified
hid-sony driver.

This matters for the RetroPie patch linked in comment 10. It falls back to
hid_hw_output_report() only if hid_hw_raw_request() returns an error. This
clone acknowledges the raw request, so from reading the patch I would not
expect the fallback to trigger.

The existing SHANWAN_GAMEPAD quirk already sends the report on the interrupt
channel, but it matches on two exact device names. Over Bluetooth this clone
uses the name "PLAYSTATION(R)3 Controller", the same as my genuine pads, so=
 a
name match cannot tell them apart. Marcelo also points out in comment 8 that
the change made the lights blink on an original DualShock, so using it for
every pad may not be a good idea.

There was also a second problem on the BlueZ side: the clone reports Blueto=
oth
class 0x540 (keyboard) where my genuine pads report 0x508. Once that class =
is
stored and bluetoothd restarts, BlueZ requires authentication and asks for a
PIN, so the pad no longer connects.

I used an userspace workaround for both, with the exact bytes and details:
https://github.com/yorak/szmy-ps3-bluetooth-linux

Finally, an AI acknowledgement: this was thanks to the tenacity of Claude C=
ode
and Opus, which did most of the debugging with me. I had to do some digging=
 and
prodding, but Opus did the tinkering. I've used up the hours I had for this
kind of tinkering, but I'm leaving this info here in the hope that it is us=
eful
to someone, or, to be more realistic, to someone's agents.

BR,
Jussi

--=20
You are receiving this mail because:
You are the assignee for the bug.=
