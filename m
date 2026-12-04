Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389295;
	b=fMUy2SDVx8n5vQHRp1iJ1Ffh27agTBkw1TDjhgce6vicU1Dc/8l0lznt+iLLQ2Mq46e4
	 VI3V1vn5r+iGWi33Ma1wcPlQdfwcNDPMBx7voAeDT/4PKxqBbrwyTqTZukskPNWYBFsbU
	 ZSaOKnYrZP80ouECB24iADny361mm3NAoztR2v6oIgvvyNCFeYX+VJ3eWG/SxaJ+Fc7l1
	 /Pgbnu3YsqKB3BmZj0h1OBi09wD66wU+M7tlCrhUfAkEtz5ixVmoTN4P+ys3MuGC5xer1
	 mc4T/rNZC5aOxrC5DDxPmyMuoRNM//HdX5Df++7jaAhk1Yolh/fsgb3hW6ARnXRnx+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389295;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=K1FJDQeamD34v34/q5i0BotCeBg2FF8krGjIUljxBfk=;
	b=0EY07xkCvLT/3FcNSfJoPNHWQBNEuHxRp3UYOnjF6ZJqGpsClOmYoWZfcO0A9zrkZL9u
	 w1qGWFgNXaRgDf4kNGcfCqXfY7ZRLXpTjfXglQq57hW1PmKRsX0cyq1bd0pbrgcJkZdb5
	 hqu4Twy2qwA1DBHKtDIrk0YXdpmg0vtgh7L6NGubXN88gm6FHJmmNxVLffbbHUFNZaHyt
	 tAuyOXek26Da5BJzwZkLF0dV06hnHMNjijL9AT2vobnB5mTXILS9phFXs4BIZA/UslsDz
	 2d1UT7qDfH9VhQPqt+1p5wMtFIbeB9U2aYkw1DVKWpfeWCMOXqNTzWdnfQkx+1XLJjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXnJzGwq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB6A606A32C
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 13:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXnJzGwq
Received: by smtp.kernel.org (Postfix) with ESMTPS id 57EEF1F00897
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 13:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389294;
	bh=K1FJDQeamD34v34/q5i0BotCeBg2FF8krGjIUljxBfk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=fXnJzGwqsgzQBOv4ttmoBZv2yfiGvfyV3WPGgV/RAdQ7vBPSuKe9TAylsjigrijqU
	 Q8SEfcQeutjZY7sc5MS9Zc3l0sptdYwEMpBnZabDkrdCdYx/IB2Z5g2T8ZX2aiB5q6
	 XomkGm9aV8L7M3jol1H0/bFxhL/rtMeY16trKjJUBAjEUYMWieXZrKiiLYB9n8Prpr
	 fwB1AgIEPucdsjtbJGIePi4z4JNbIMtOSAP+Y9JcdBw9v/Y31A/OowLK+5atyDYBpg
	 wiDTVQODYR5NcqeT9zNm7jL7f1DOhTgt6BkKzLpiWq1pwPnVg7jYOEOVa4kXUIDudC
	 1SPfDRVnl/e2g==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 5491D240040C; Fri,  4 Dec 2026 13:01:34 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222383] Bluetooth: btrtl: RTL8852AU (0bda:385a) disconnects HFP
 headset after 30s with LMP Response Timeout (0x22)
Date: Fri, 04 Dec 2026 13:01:34 +0000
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
X-Bugzilla-Changed-Fields: cf_kernel_version
Message-ID: <bug-222383-62941-pJj45WADx5@https.bugzilla.kernel.org/>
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

Tuna Mert (tunamert@mail.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
     Kernel Version|                            |7.3.7-2-cachyos

--=20
You are receiving this mail because:
You are the assignee for the bug.=
