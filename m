Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217789;
	b=i2Ihn/Bn0YjRA68MCcKUQSiFVclJ9vPFsywaWZKvflQdoMulb8QQCjg59ASak3JPF3VP
	 mjY4vXMrGdqZQjH24T+cTAKjeZ7k85ybMkzSYR7y1dVLLnJWGRdigMGYneDohU+7tGhEO
	 YvEYWXuxRQohgklnDgfjPVqov7IojC1QNJgScyOygQMO1bkzYX18GlIvtbwVUL3ZMzhBi
	 iL0aKXhMwVEcSVw6xsjYAId/KUpBQq3fq9F4wFKiPkUwKTjsVP+Agzaj7A00oqsoZI0OY
	 Thw5vFiIRUaFdhsmyo9n5vfeghB59Tmfz9FZ7jMI1ccBgewaWJ78yyzuwU1Q0q/t9QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217789;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=w25q0qAU5txaC3kJ1zGCT2S6HXU7xBAMElhP0oeuoTA=;
	b=v666oehQxmr9ut+wU+5K9JM8qQIuvTutLHDPaWlslE3tO1SOcC3q9jfWJ+yZSg/qThnS
	 h7LSzs1524+CwZV1nWsE9W8dppm2DP4fmXK6AgIycSmZqyQR2HBwv52oXX0/i6fTanboZ
	 hzayb4t5L3hWI7BVhrBZG9iIhP6X7vFPl5utk8fNEihMRdpq+GTrR31VnJDvCToY5S1m9
	 ohSsVOvSNlIT9YCofzHklW4celQaHJPT97SGn/PHbD7AE4lFip3BjXpCnaTbGJvUtlfoE
	 uAk5kl9vF1nh9EYcMonkrLQejIz3dtkk/bbfU3FhNZq6wKu6F3I1raFHNbO4Ah+yjWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcX5SA0w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C05606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcX5SA0w
Received: by smtp.kernel.org (Postfix) with ESMTPS id AFFEA1F01568
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217788;
	bh=w25q0qAU5txaC3kJ1zGCT2S6HXU7xBAMElhP0oeuoTA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=kcX5SA0wWFh1iYAZ3JsqDQ4vzknkPWUJo0KpLU2eYOS0uYIGsxxP5FlUBM2Q2rw2f
	 zHePj80+azkNRFWiqrtYF+2pSJ0Q5jdMy4QCIGIR77t4CCNyDv7G6sJiiFZAxMp9/3
	 T7B0gkJ/fisUzMLq2/Sr5dAn7kkMoZu9JIHXl5fjj55KMtoUVpWGTZ/NjUoWyW4bvy
	 PLBsQ6iI+hDg1gxO90nmRW0G05xpLwQPcVxb2eLmn+LpoS2iviPWj7Nh1CT7ab4YbT
	 tt2g3GlHOj6xUKra/qG3IvHgC/XRBZI9JA/EsP66YpPjlZK4ETOtxdtBol/gQPM9Ld
	 ZvmEpCfuECBrw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id ACF82240040C; Mon, 14 Dec 2026 03:09:48 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 220344] Intel AX211 bluetooth randomly disconnects and
 reconnects, started after kernel update
Date: Mon, 14 Dec 2026 03:09:48 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: phn0xjzfz@mozmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-220344-62941-R7KWiJh6YT@https.bugzilla.kernel.org/>
In-Reply-To: <bug-220344-62941@https.bugzilla.kernel.org/>
References: <bug-220344-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D220344

phn0xjzfz@mozmail.com changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |phn0xjzfz@mozmail.com

--- Comment #11 from phn0xjzfz@mozmail.com ---
Another AX211 (8087:0033) data point confirming comment #10.

Setup: LG Gram 16 (16Z90R), Arch-based, kernel 7.3.6, linux-firmware 202611=
24
(ibt-0040-0041.sfi, build 82251), bluez 5.88, pipewire 1.6.12, wireplumber
0.5.19. Headset is a Soundcore Life Q35 on LDAC. Wi-Fi is on 6 GHz.

Symptom: short stutters at random intervals (sometimes hours apart, sometim=
es a
few in a row) and the occasional full A2DP drop. At each drop wireplumber l=
ogs
"Missing completion reports for packet (0 suppressed): Bluetooth adapter
firmware bug?" 8 times, then "Failure in Bluetooth audio transport". No
"Hardware error 0x0c" and nothing else in the kernel log. The adapter isn't
runtime-suspending during playback (power/runtime_suspended_time stays flat=
).

Before: 2 drops in the first 85 minutes after boot, plus stutters.
After setting ControllerMode =3D bredr in /etc/bluetooth/main.conf and rest=
arting
bluetooth: no stutters and zero completion warnings over about 11 hours of =
use
across two boots.

The same AX211 in my desktop had it much worse (drops every 2-3 minutes). T=
here
I worked around it with a USB Realtek RTL8761BU adapter. Windows on that
desktop never had the problem with the AX211.

The cost of the workaround is losing LE entirely, so BLE-only devices (my
Logitech keyboard) can't connect over Bluetooth. A fix in the firmware or a
btintel quirk would be much better than turning LE off.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
