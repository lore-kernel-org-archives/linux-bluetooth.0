Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290883;
	b=ywpUxnJJmb8GjJD+8ZjiAVC9CufkeNTtvUdyK0hq0eX9t+LhRpoKymMSLfFD6kqZYjfw
	 FEzmkU/s83OOcvCrPJYuvMOzo0jtWDXs8NP1nTjW/LZ7JewMNGoh7RLhEj9E0fMVAR8Hn
	 l2PhbE9Oljs0RLfdkScOZbxlTIbQKr/tKvN0aUWW6j60c5cAr9uizsZKQd/U1/M3sNywK
	 GIcj0etJcRL81pMifPNhin8hTLX7sS3yCRskHVEzNoIBqA2bLXz3wFqLnX8PjANZhbFdm
	 y2KbGj4NYaiPoMFQnMD7CUcvDXb9dzTYqumk1ABNRQZBsPxdNiakiL0hzqxQjkoL0uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290883;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=Y3BS0WdFsFvnspjWDVfZdHoGIkJd2xSIP7zNdNnQ4h8=;
	b=4gzMlDpvvPd8aY7eodwpx//2ECbjFFVJp1WZUrcpoaoJK/urtavKe8DsKxy9ghHSUos7
	 YWOtxWe37WPrYENDi+VPVybsUSV7v0dYPLZgpRzlNMdS02OSuyERzAC1KV5VsCesxbiMe
	 hItx3l0VLWwFyHrZS/UWhCmR/yxhhHQRNVSFKwDZUY8+fTSXL4O/oWR9Hpnlz4I053PG+
	 H8IzveC+oD5DMJrcGL6t7gnOPKE190jY0Tqdc/7tGD+gFGRM16H/Bz42JtByLKUnSMuki
	 2OVchDIOYioJL0RYw7d3UvD/ieyo7090aV/8fWJnAIIvxuaZkOEEQYVYKKrg1/Pyfgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKYcQGJh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685F4606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 09:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKYcQGJh
Received: by smtp.kernel.org (Postfix) with ESMTPS id 3F85D1F00896
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 09:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290883;
	bh=Y3BS0WdFsFvnspjWDVfZdHoGIkJd2xSIP7zNdNnQ4h8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=HKYcQGJhVW5cmifaphHvJFn5fBXrd4iCP9nU87z7U6r+gy30pEXxh8SaGoRYGTlCJ
	 WABkjQVfJ4KmgjxTaHT6+h4nqwgYapyopVoQbW8GQbALYHQWRFh0nPNDx+0pBxyxCG
	 QkcE+zFSBB+aWCwCsi+IBFleWK1hIVXiL08McCKOFrjQEUtZf9vlR6d5PzpL8H1Jao
	 RABBvzkKfsz6OcoVXupVviFfBzWfwDWZrTXzjXydn1o6jf2v67cAq/0CK34mT/A+8b
	 P1eisRPOxNcqal4PDTvxvgTur5FVtJM4HGoOVIoLywJprWOtTSMucHqUEECvy2rlA0
	 0DZ2ARxPBh9ig==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 3B226240040E; Thu,  3 Dec 2026 09:41:23 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 221722] Blanket HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for
 all MediaTek chips breaks HFP mSBC microphone on MT7925 (0489:e111)
Date: Thu, 03 Dec 2026 09:41:23 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: jochen.schuettler@neuland-bfi.de
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-221722-62941-Z7DhE4ybCP@https.bugzilla.kernel.org/>
In-Reply-To: <bug-221722-62941@https.bugzilla.kernel.org/>
References: <bug-221722-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D221722

Jochen (jochen.schuettler@neuland-bfi.de) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |jochen.schuettler@neuland-b
                   |                            |fi.de

--- Comment #3 from Jochen (jochen.schuettler@neuland-bfi.de) ---
Another MT7925 USB ID with the quirk active: 0e8d:0717 (Framework Laptop 13,
AMD Ryzen AI 300 Series).

Versions: kernel 7.3.6-300.fc45 (Fedora 45), linux-firmware 20261124, BT
firmware build 20261016233221, BlueZ 5.88, PipeWire 1.6.12, WirePlumber 0.5=
.19.
Headset: Fairphone Fairbuds (BR/EDR, HFP CVSD + mSBC).

dmesg at boot:
  hci0: HCI Enhanced Setup Synchronous Connection command is advertised, but
not supported.

Like comment 2, I can't confirm that the quirk alone breaks mSBC on this
firmware. In a btmon-captured session after a fresh reconnect, the legacy S=
etup
Synchronous Connection (0x0428) gives "Synchronous Connect Complete: Succes=
s,
Handle 3584, eSCO, Air mode Transparent". 99.4% of the 7989 RX packets are
valid H2-framed mSBC, and the speech is intelligible. About 0.5% of RX pack=
ets
are all-zero payloads (33 runs, the longest 75 ms). CVSD on the same link l=
oses
almost nothing (2 of 59968 packets over 180 s).

mSBC does fail intermittently, though: in other sessions (real calls) the
kernel logs "SCO packet for unknown connection handle 3584" and WirePlumber
reports a transport failure. This is the same failure as the linux-bluetooth
report "MT7925 (0e8d:0717): HFP microphone unusable =E2=80=94 firmware deli=
vers
zero-filled (e)SCO frames on sentinel handle 0x0E00" (patchwork series
1151119), where I posted the details. Since 3584 is the handle the controll=
er
itself assigns in Synchronous Connect Complete, this looks more like a
host/controller handle-tracking problem than a codec configuration problem.

Workaround: WirePlumber bluez5.enable-msbc =3D false (forces CVSD).

btmon captures available; happy to test patches.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
