Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217864;
	b=GdMpqNpNir8G+lBMXOXvm7nUaGO5ZMCX75huqsM8Ga3+6Do83e7tHAB2QLKMRIUWffH1
	 Kx0RXgz7w/zXlCzK11je1xJyCrmtgVbRbXglujR9bdMGwcX0acVrK/hRVZdugaGlI+hg5
	 hj5HMefIfc9EzZYV+YGOZ1PAtvdbR1iZ7hdIUG0x0ejg3r3xabBVOgRP2ivyHZr+jhvJ4
	 rSP6KTN0axLqKY4BiHnxipU2/76aJu2zvRicVA0ziPi+EOtR4PrXchDwl+DF8dF5Pj/iq
	 seoHz9pzphP906fgcBJWUwWYKByuBB9svF5O6+JZEU4X7tVZzQeFPQeEf5Mq3xnl8Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217864;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=cpQimTSA5dvlfRvFn2SiPGvDdAXGXVdgkLgMVQlyd94=;
	b=YQuWvouD/Yu6MJNVW3Mix+q0JWPt2ozLf90zZjxij4Mp5I8jyf2LARS/mUGsLULMYP8Y
	 LZr9V35EypfFn5gaqlVPY3fMhcGugMGt83LdSXupPOIsbhiFPGyyTRcpGu6dRx2Raw9vd
	 tr9qssqKcrBohYeRFTi3MRu24gjfcicDxTk52XkHEtPRqDwTwjEI0YYBBngTVxyz8GPbI
	 khTkh6f7Yk3PIGbWIuN4ReKZB0m0kvNYK6Pe+Ijc0L5krMPeuZUe8xt9SXRnGxPoNlQab
	 1jzmZ4DzTEbaXrCMmhE5YiWUwteUKcAr/ujNhAFG8CiOcz9+7KmHs5NDP52JjOwPmCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfCUEuBg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56731606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfCUEuBg
Received: by smtp.kernel.org (Postfix) with ESMTPS id ECE891F01563
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217864;
	bh=cpQimTSA5dvlfRvFn2SiPGvDdAXGXVdgkLgMVQlyd94=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=AfCUEuBgeRWqbK5gW0lKiI5IZz3di+cs6IHOZCIzCvdHUpMKeUNBIKihY8nmyXldO
	 zyTrN1STURW/EL30cpthdJfKsqWjJxO7qEzy4C60Faxl6ygtuk+7PPNVJRebKy/zdU
	 W4+ca1abrv6Q+Kv/Npc3ZmDbKSHpY91k6KpDryquppLXG+S7lE2IZR3S5gYJCIunO/
	 W9qMYVEiZ9DND4ZBjIJq5+BC8JH/W4D8LnrhDSBGJvXauzTEMWnNNRbuHCtJ6cJCcY
	 uBiFKixhL6vEOyXyw1qtH1eSeFY8SIDsUBtDzCYuaElEqNPhqWx1EBcCzdL8afhuaG
	 OC/PkgY2CYEcw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id EA3C7240040D; Mon, 14 Dec 2026 03:11:03 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222204] Intel AX210 (8087:0032): A2DP audio stalls because the
 controller stops reporting HCI Number Of Completed Packets, while the ACL
 link stays up
Date: Mon, 14 Dec 2026 03:11:03 +0000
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
Message-ID: <bug-222204-62941-40TXEd9i55@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222204-62941@https.bugzilla.kernel.org/>
References: <bug-222204-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222204

phn0xjzfz@mozmail.com changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |phn0xjzfz@mozmail.com

--- Comment #1 from phn0xjzfz@mozmail.com ---
This looks like the same thing as bug 220344 on the AX211. Comment #10 there
has a btsnoop analysis: in dual mode the controller gives the radio to an LE
background task every 5.12 s for 140-280 ms, and with only 3 ACL buffers the
A2DP stream stalls.

I had the same symptom on an AX211 (completions stop, link stays up, nothin=
g in
the kernel log, only wireplumber's "Missing completion reports" warning).
Setting ControllerMode =3D bredr in /etc/bluetooth/main.conf and restarting
bluetooth stopped it completely for me. It might be worth trying on the AX2=
10
to confirm it's the same cause.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
