Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250557;
	b=G60Wnu+DOeGQScvO9/QxK7XfNNYmUy+32X3CNLukeBWf+ser0aunG0grdD7l3NAW5Qp8
	 fZlfFwwXEzLtEq7CXyv/AVV2tE+uXwqM+8YXpwzv36wG3ckb+zCo8ed6sV47upwtw/xN9
	 XB05tM7qw2eVBhs5L5cZBZz8bxdtMq+WFnKZ9DqaMc9qztpCOg2HdBorz5NxsWCsvftt2
	 3UcoxNVzy+z4FVVHLbY/Iu6pq22g4/iTFrbd8Bo9fxVApzZ/GUvzthTgD5mm/AL7EpmyO
	 QhmI8G72p1t05UA/dTxYvqSIrot2L8OuBDh5bpr6VXRQ06TQIE8yhupvbQSbQidDj/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250557;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=/vnfIcWGYPrAppRvbVKOlPld0mledGwK92t46zODW6s=;
	b=XYBHyVwZgugWBnf3rFTAZiKsium9goSuLWJG06kGoqXCf/cOEt8tcNRIiYQP3zcjw7GR
	 arKAKjLCNXwjDfwYcRws43XowccihiHYV2eixtwRr4T8tM2nELgVXeiV35d6mqjxwwGyI
	 UoXBdWQPGHyiVVsymzdWQcbJh8HcyR2xA2uj73s4cxRTZrV90HPTf1LuaFMQsRCy6STUc
	 wkqOgMoyyKVmQPTa7Ig+MpP7KWQ3asAdmWK/zEPZpBV5mVjnAUfLnBH0W43gnkXy1/BpH
	 8WrQltv8wpRyq57gUN+HXbG3dVfW7FQT5TPqXGcS7ruRSAQ5i4cr4Z2YhhKOt6ezz3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuLVSnpa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8CE606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 12:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuLVSnpa
Received: by smtp.kernel.org (Postfix) with ESMTPS id B34631F01566
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 12:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250556;
	bh=/vnfIcWGYPrAppRvbVKOlPld0mledGwK92t46zODW6s=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=GuLVSnpajeeIneqGEzEc0y9VaQzoah136hORs7TQ0089HrkATsYw0l3pE0RextvID
	 UwhiA5RkW25oNrzm2iOA17Ro9k4NWL68BMDDNu3CTtglv+AHBW5NDBkAzC+5GJZsEN
	 wTBeR5u/1cUQ8dQDfnvAb6G9Y3RfWmNMxLHPLyOJ1lPkdsf2ntHn/0mqefY39ushpj
	 xCCZQk/qLU3/EkIXOK4a2S3mVpFW8G5Va7rArW+Jdrl9glaoZvl0/5DGuGsVmrE8Ah
	 +TEEElx9D5kMaHUskrE0VObvLvqSpnTMZkl0mCOIYasZcSUpFf04eJOzOeELapurU0
	 9s5PZMCzYHYVg==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id B0116240040D; Mon, 14 Dec 2026 12:15:56 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 221754] RTL8852BE Bluetooth (0bda:b853) fails to init: Opcode
 0xfcf0 failed: -16, hci0 never registers with mgmt (BD Address
 00:00:00:00:00:00)
Date: Mon, 14 Dec 2026 12:15:56 +0000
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
Message-ID: <bug-221754-62941-u4fs9hM5nh@https.bugzilla.kernel.org/>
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

--- Comment #13 from Martino P. (martino.papero@lcb.to.it) ---
Update regarding comment #11: it appears that official RTL8852BD firmware is
now available in linux-firmware upstream.

Realtek has submitted the following firmware update, which is now present in
the main branch of linux-firmware:

```
2f74cccbce855de867b985cb4add48390570ab9d
rtl_bt: Update RTL8852B/BD BT USB FW to 0x42B4_F01B/0x42B4_F109
```

https://gitlab.com/kernel-firmware/linux-firmware/-/commit/2f74cccbce855de8=
67b985cb4add48390570ab9d

The commit explicitly mentions RTL8852BD support, with firmware version
0x42B4_F109.

I inspected the updated rtl_bt/rtl8852bu_fw.bin and compared it with the
firmware currently shipped on my Fedora 45 installation
(realtek-firmware-20261124-1.fc45).

The installed firmware contains the following patch subsections:

```
ECO 1: 67133 bytes
ECO 2: 62533 bytes
```

The updated upstream firmware contains:

```
ECO 1: 67065 bytes
ECO 2: 62533 bytes
ECO 4: 66184 bytes
```

Importantly, the updated firmware still uses the RTBTCore (v2) container
format, which is already supported by the existing upstream btrtl driver.

As explained in comment #11, our controllers report rom_version=3D3, and the
existing v2 parser selects eco =3D=3D rom_version + 1, i.e. ECO 4. The abse=
nce of
this subsection was the reason for the -ENODATA failure on my system.

This suggests that the updated official firmware alone may be sufficient to
resolve the initialization issue, without requiring a patched kernel module,
DKMS, firmware extracted from Windows drivers, or the pending firmware form=
at
v3 support.

For reference, the updated firmware is available here:

https://gitlab.com/kernel-firmware/linux-firmware/-/blob/main/rtl_bt/rtl885=
2bu_fw.bin

Regarding the firmware format v3 patch series mentioned in comments #8 and =
#11,
development has also continued and has reached v13 as of December 9:

https://lore.kernel.org/linux-bluetooth/20261209094715.3018258-1-hildawu@re=
altek.com/

I have not yet tested the new official firmware on actual hardware, because=
 I
don't have that laptop with me at the time. The above findings are based on
static inspection of the firmware container and the existing driver's selec=
tion
logic.

I plan to test it on my Lenovo IdeaPad Slim 3 15IWC11 (0bda:b853,
rom_version=3D3) with the stock Fedora kernel and unmodified Bluetooth modu=
les
over the next few days, and will report back here.

In the meantime, anyone affected by this issue is welcome to test the updat=
ed
firmware independently and report the findings. Please make sure that any
previously installed workaround or firmware override is accounted for when
testing, so that results can be attributed to the official firmware.

Hopefully this will finally allow us to resolve this issue using fully upst=
ream
components.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
