Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389160;
	b=aP7WMkkCZI85y1e9Co2FoLO/+Sv2UPPUcegsr5JDiaRrzJwQKh3Gb8O/pNea7zV1Wn/k
	 gC3uSA0lYNtEvfuCOqxYFN42ei6DQCyDsQofs9A9kcxSU1VNKOqY7EcBBGQVNy5TDFKKX
	 p+ivH7gYNnXFeFhg5FDFQywskIT/qmT57XpCkcfps/ns6GDAjoPYGmsigtRtT/gF6+KU3
	 CZX8tjGeCEVQIXqmklJ0lNI+MUOQwKr5HRLDDHza43DeMf08mQ0utoQNje6OwkOd/RTDV
	 ZT7NLt/KmaSiP1YBAgHzxrzbZNEtfryzFqzL64Xosjdk66satJelLD6W8WIOH+yrP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389160;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=XEQCJ1+zRetHoVQFyc47DZj3fOQZF+6c1sRGZ9LX/A8=;
	b=xJ5HQhGq1tqOyX6n/QwoZNqre5MYNwUoHKp4l0ItWh4tUdy4Bzao+l5XfAPd+ENbdNb5
	 zbOItPPMnS4FmOWKt1yEe/3rYJOPiHBPwJbQGJtIJrrxfP6oGX6qUyl8XrtgrDYSRmfG4
	 rJKT3ZKBVhavB+zdga97Hbh8n8+anEtsUvX9x2nOiVkl6uIE4wu5+Z4DFQq0wA2ZwYQxR
	 VJI/jep5mSF5PR5IAa9b5d7ILDmWz1+iGHalhUdGqHKoodSSO9mLWPe701AwSGBRm53sz
	 c0LHxT6WvGi0YIsmfOc1p1jo7TKLMd+8YFL/6lGJ6mqUi+zHGxxo/slOVn+Skz5G5SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGg9Z4LJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1311C606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 12:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGg9Z4LJ
Received: by smtp.kernel.org (Postfix) with ESMTPS id 7D7C91F00A08
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 12:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389159;
	bh=XEQCJ1+zRetHoVQFyc47DZj3fOQZF+6c1sRGZ9LX/A8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=RGg9Z4LJfB+T6l4wP+f02OxLT5RDHgwYKAv1oL3ErQeTZ7zczqXxtQs7azMi3yzHN
	 zIjRm0MAIs7Dlb3jL05myqiY2sfLpCtGdpO6qS+K7ioo3m4k+aAV6lMGpTok8a1bLT
	 1YWZmkkBDuxccOoLo7ZG5CnlM7ZdHUkDuAtP7XF1FoB4wbRHYCTdFxDGWPnOmidMP4
	 FqOLvIid+r2kRwDqnNXpYB+XOypgovh/RNsp9zG2aXkTzV2rsQkaAt7oHXgLOYKoR3
	 kVXqIKl7lHM/8LVBuZWtLu96Rcs+STVbePLHnQRz29/d6BTSCYR5QacAP5pEEskyQ2
	 vq5VAJCLPe44g==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 7365A240040C; Fri,  4 Dec 2026 12:59:19 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222383] Bluetooth: btrtl: RTL8852AU (0bda:385a) disconnects HFP
 headset after 30s with LMP Response Timeout (0x22)
Date: Fri, 04 Dec 2026 12:59:19 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: tunamert@mail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222383-62941-q4MUHMCmUL@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222383-62941@https.bugzilla.kernel.org/>
References: <bug-222383-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222383

--- Comment #1 from Tuna Mert (tunamert@mail.com) ---
Additional clarifications and corroborating report:

1. Firmware package version:
   linux-firmware 1:20261019-1 / linux-firmware-realtek 1:20261019-1

2. Driver vs. firmware isolation:
   Note that the working comparison adapter (TP-Link UB500, 2357:0604) is a=
lso
a Realtek chipset (RTL8761B) driven by the same kernel btrtl module. This r=
ules
out a generic issue in the kernel's btrtl driver code and isolates the fault
specifically to the RTL8852A controller/firmware.

3. Corroborating report on another distro & subsystem ID:
   A Fedora 44 (kernel 7.1.13) user with the Lenovo subsystem variant of the
same Realtek RTL8852AE combo card (0bda:4852) and an Anker Soundcore Life Q=
30
reported the exact same ~30s disconnect with HCI Reason 0x22 (LMP Response
Timeout):
=20=20
https://discussion.fedoraproject.org/t/soundcore-life-q30-bluetooth-headpho=
nes-disconnect-after-34s/201492

4. Minor wording clarifications on the initial report:
   - Counting back the standard 30s LMP response timeout from Disconnect
Complete (0x22) places the unanswered LMP transaction at ~115 ms after HFP =
SLC
completion (AT+IPHONEACCEV); HCI traces do not show over-the-air LMP PDUs
directly or which side initiated the unanswered request.
   - Profile isolation was verified both via BlueZ (DisableProfile =3D hfp)=
 and
WirePlumber (bluez5.roles =3D [ a2dp_sink a2dp_source ]).

--=20
You are receiving this mail because:
You are the assignee for the bug.=
