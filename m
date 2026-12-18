Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616169;
	b=ZF50h+93j5EfDgMrr+Mmtq0PBxX4FNf/onOPLQgFiwKUB4O2p++fy3NrFcf9VUoTVh1N
	 EimtWZFjLjsPWXisy/t4p1b2KXffKy5jj9smb06njoPZ7vNJ66QcilLtXByGOqOT6VBAt
	 XRiOJOLBA1FEoYTdt1x4jup8WuOnCd1QbrgUBdg16El0FFd+JpsIZLMwtuw+vpr3oWGAS
	 vbseY1M/HPAEZhvzOwRe7jGel6NL1lyMLiAClTKwOc+hFqkF+sJl80IwCYfI3QAdie4YZ
	 8PkNLbnwNmjWfvvmJ6fh4ppJqBmbWXC47dnGDelC/qYzsqk3E77sTjjfy2ywgak5pzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616169;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=IuT9W7thNIOnolXY/FguRT/guExnurTT157filfFDUI=;
	b=CmoZqug+skpiiqKLWAW7o9lLFXnK1kDLXZkfNrDqshu+k/H+IA3pTn1Emrjt7gtC6bio
	 QOwj3KcSJDh4TTeUqk+0vgpubtn5SW6++4FzL27KeRZmCbcpeF2gCYGFe7US5fLwCWt2I
	 zMHsRdYc6B6uA/fbM/C708cuDm/0JLE+DlbudYRj4c6ukg9UmzXld2I85CgDabGmEZ44x
	 Ydbt+KWSfJQEw6qIaPiTijKEK4KU42t4CRdZNf65/GWq8PvY4Pax4kEWkE/cLzXUNzOdH
	 c7mxOWmhdo3v+6TC23qv1l0BLxfkt2eHcsS/lYKHX4AHWPYpzSRhiRGWMkElAZevFiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dn1UyN60;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BB5606A684
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 17:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dn1UyN60
Received: by smtp.kernel.org (Postfix) with ESMTPS id BE7B61F000DC
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 17:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616168;
	bh=IuT9W7thNIOnolXY/FguRT/guExnurTT157filfFDUI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Dn1UyN60ELi386KYSouINrWkM1mszMytFfTuCxUENWlIuvehGtm8ZKpWtWEFLXoE3
	 TowY/NuC1Navoa6n4iKQ+fQnWNWhLCSgroZ/qZIlDvM1tKiKJaP4QfAM4PRU1c1v4z
	 Eo2aomMImSuybZE0AWEO5IyijD+bE4B2LWLdajHd2f+AigP8bhy7uFvPyZh8Bo6FxC
	 Pa1oCBWZ4Uld8yYqjj9qM5iipcmTqJs9PyAa1RwwfMsQpF68LtAco/RxvOkaIfCC84
	 odaQvj0uPeiiyieq0MiLyrHpJvcX+sx14EzgpZrNg/Nq02Llf66xgTKZ5bQ3dqiK9p
	 6Gizch5teofvA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id B240D240069F; Fri, 18 Dec 2026 17:49:28 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 221754] RTL8852BE Bluetooth (0bda:b853) fails to init: Opcode
 0xfcf0 failed: -16, hci0 never registers with mgmt (BD Address
 00:00:00:00:00:00)
Date: Fri, 18 Dec 2026 17:49:28 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: blocking
X-Bugzilla-Who: martino.papero@lcb.to.it
X-Bugzilla-Status: REOPENED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-221754-62941-oD7n4PFJPQ@https.bugzilla.kernel.org/>
In-Reply-To: <bug-221754-62941@https.bugzilla.kernel.org/>
References: <bug-221754-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D221754

--- Comment #15 from Martino P. (martino.papero@lcb.to.it) ---
Thanks for testing, FoxyLoon. I checked the upstream Git history: the RTL88=
52BD
firmware update is not included in the 20261124 release.

The 20261124 tag points to commit c46910a4. The firmware update commit 2f74=
cccb
has that tagged commit as its parent, so it was added immediately after the
release snapshot. Both were committed on November 24, which makes the timing
easy to misinterpret.

I have now tested the updated upstream firmware on my Lenovo IdeaPad Slim 3
15IWC11, with Bluetooth device 0bda:b853 and rom_version=3D3, running Fedor=
a 45
and kernel 7.3.9-300.fc45.x86_64.
For the test, I temporarily loaded the unmodified Fedora btrtl module and u=
sed
rtl8852bu_fw.bin from commit 2f74cccb. The controller initialized successfu=
lly:

Bluetooth: hci0: RTL: rom_version status=3D0 version=3D3
Bluetooth: hci0: RTL: loading rtl_bt/rtl8852bu_fw.bin
Bluetooth: hci0: RTL: cfg_sz 6, total sz 66190
Bluetooth: hci0: RTL: fw version 0x42b4f109

The controller appeared in btmgmt, and I connected and used a Bluetooth mou=
se.
This confirms that the updated official firmware works with the stock drive=
r on
my machine.

The updated firmware is currently on upstream=E2=80=99s main branch. As of =
December 18,
20261124 is still the latest tagged release. We can't say when the next rel=
ease
will be, but my guess is that we will see it soon given that there has been=
 at
least one tag per month.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
