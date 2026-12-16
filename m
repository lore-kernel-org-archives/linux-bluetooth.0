Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426433;
	b=2yq3kF3BYrskedwOz/aqvFcxitH3tbQs6qWbp+xve8FfMLwEdXWVdypS3UTvKuJQyAJ4
	 9xED4JvZNcE9S/oBLZ3zB/aGurvcdZxXGi8sf9aTK90vhiOg98/zl0nncn6bM9jP0mRsP
	 xgOqHJ4VTphqEiLkPrb/pR89KmfZ11PzbpcrH0SBsZFnQNYKOLXN+7QiCmgN4YWCjfOWW
	 DIEI84Tqp4wpKEGQpTpTzl6+wvcm7LIIrcuDlQb4MKBkeum3Gz/kp43B4CeegzwrGQf0/
	 vp/cnswdqORAQqkgDY2qxUieI18icd68AcYKmlV+bB/VUZkGJq1cjJfbnVPy/M1QREw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426433;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=8G4ZprvRK2w9NcW3ruMfx21M9r/oJqfpObxlKbn7uHQ=;
	b=HOPbgbs22V+nu+O8t1RA1i7/ZQep+0HULuL297Pdqd7ZJTdr/uYWaiQUbdtQSDR60K4m
	 NLYw3bB5XcwgTf41maDTTD7zE+d0fB5fsLGP5JVrVubwWXcpsEYKSC+ReGyCMHB4e/kt5
	 iqJ2nbvapmLg67hrA8bqcO6//IWriXwec9cErBHy1NLPzvxAc7TsGEC8vKUJdUnm8eykH
	 o5JVO2FO/9FbRpSg8qUrlt87yeIdJTB1FXR7tp9n9xo9i+hhYDIIaHomquiVh+f7lhrFv
	 bDMkjREEtviDka5FQYgETqyD07JrZYuIGzO6JoDHybVyxBebr1jUiHwdvO6xfQ4JNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6R2fMs8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F77606A320
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6R2fMs8
Received: by smtp.kernel.org (Postfix) with ESMTPS id A000A1F00936
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426432;
	bh=8G4ZprvRK2w9NcW3ruMfx21M9r/oJqfpObxlKbn7uHQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=l6R2fMs8OXa7fi7QEKW6E7VT5xC20uJZPuOA7ODC8avBfcWU4av7D0/CAFKFHmDiG
	 ystXpq2X30GF2HXoB/gBwZcTAO6hUg0C5sWz3ggcxYdNSS0BWfj+0i0hbw+vLzn07H
	 px133ys1cMu6lNSmQvGgIotdsExt6BEM/rlgJSm1OLgept1oE03RWCm701pSF2zmz6
	 sl4kg/fC6MovSTrsWJknxf4OPfJ4W8q5lzh5C9tf+JMxCnM02W/PKNYGC5CefACqUX
	 3fK28+WlQAHglanGb1awZsuceghk1YhbI6iJXtXjvgqntZN9x1vh6AHTlJM2c9js4Q
	 Rh5m55R9BL0Bw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 95A44240040C; Wed, 16 Dec 2026 13:07:12 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222383] Bluetooth: btrtl: RTL8852AU (0bda:385a) disconnects HFP
 headset after 30s with LMP Response Timeout (0x22)
Date: Wed, 16 Dec 2026 13:07:12 +0000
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
Message-ID: <bug-222383-62941-BIYECPNndY@https.bugzilla.kernel.org/>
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

--- Comment #2 from Tuna Mert (tunamert@mail.com) ---
Update after further isolation tests:

1. Headset hardware verified healthy: The Soundcore Life Q30 stays connected
indefinitely without drops on a phone/non-Linux device.
2. Kernel version ruled out: Reproduced identically on LTS kernel
6.18.67-1-cachyos-lts (as well as 7.3.7-2-cachyos).
3. Secondary adapter & A2DP-only timing: Testing with the TP-Link UB500
(2357:0604, RTL8761B) and with WirePlumber set to bluez5.hfphsp-backend =3D
"none" / bluez5.roles =3D [ a2dp_sink a2dp_source ] also resulted in Discon=
nect
Complete with Reason: LMP Response Timeout (0x22), though after ~118.7s ins=
tead
of 30.0s.
4. BLE coexistence ruled out: Disconnecting/powering off the BLE mouse
(IWM-242S BT1) had no effect.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
