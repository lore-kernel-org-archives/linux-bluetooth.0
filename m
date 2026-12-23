Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022267;
	b=ta4zl1KO8s66g6t6bF0aaFimWvm5Jp9k76TvMTPCDsy2sIISQPdu/omTnJp73lPi3Lub
	 ZwePF5q+xmq54ohyIAGJn+4G+zjaboERvfWkzA0IfUsvFdg9u4bf14Q530Ee0EuUTyvys
	 cg9CnHr7iJRlZSzxBrtqAI2DZ4PZRUqFCKE0W87yPj3iVMEWsM+8EPkE36WZZyFe/2T5y
	 O3kKUhGc7/wqKzNYep5JiaF1TK3v0UmwFTLW8hJH5u87U6fdLfY2xuzCh1vGrdEFykC2w
	 TZURCwllOQetWSSk3q2jNbRsFUGKQeV/6H5PwRogmKBiWOBZxfem3xQRhcToyeyZjuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022267;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=dTJIR0Kspt4PvoRKCD/3wipc0T/a2mlbfduyW2s7O0w=;
	b=cwOUQ94ebBq3PdRiL7zfx5CF5E3IuxLXiwjsuFvyIBUBu0DxWBtAwxt7JNHxP3NVXV1R
	 hu0kGDGbd1JtSGNgzDXWEaL6NCrskQTz+j50V5xCcZ4ZWudgKY9/+amq8CSZZHZVkX6aD
	 DyAhGF3OTLKUq4Ktpv0nAQmom3BcjN/7Y7MJQ+D0KKbKfDyNYYUfAdv2XFZAYb8HKUzZk
	 fGIn5K1+WZJGMQusK4JnbiIbdzsiMWsBWMfa4CRx1HHeGxMzyyd5ju2AqFrV2ZDzITiwI
	 a7hhYJ0lS0J0n5swgeO+P0NyPf+PQJXHBN789R5CR6hfN6cFdVQxjFnqvUSK0SBZz4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dh/6qvX3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A70C606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 10:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dh/6qvX3
Received: by smtp.kernel.org (Postfix) with ESMTPS id 296051F000D9
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 10:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022267;
	bh=dTJIR0Kspt4PvoRKCD/3wipc0T/a2mlbfduyW2s7O0w=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=dh/6qvX34X+04VFujKVTWE0yZ3pMCkOKasBVEgWJZ8Y9rvj5yqYntInE1e5owspEy
	 0EjK0MzoinML6/qMGGildQ1eIORLRuhdtcFoHiJxKtEdAnfKSySQSqaLYg6hFj9em1
	 6TgYxuZlzZ+2NzIHnpPbV86mVFrKxTEYr2IDNbD47uG93g+LGprI6swWQ/uXUHEqxs
	 /30bCYAVPOMtfi+yKwT7Rg+f4RCwTOJpdo+rzh3U23aHDkRMBNeV2bMKhghiUTpTXh
	 8xMsRPfbjsAB1w5eQZD6gCP7+L9vGSx/5+OvTEr+zb/yEeyg2ZDmjbl1OTHpNst991
	 plKYXnhQmTg4w==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 186ED240069E; Wed, 23 Dec 2026 10:37:47 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222383] Bluetooth: btrtl: RTL8852AU (0bda:385a) disconnects HFP
 headset after 30s with LMP Response Timeout (0x22)
Date: Wed, 23 Dec 2026 10:37:46 +0000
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
Message-ID: <bug-222383-62941-sRK9TQEWBD@https.bugzilla.kernel.org/>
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

--- Comment #3 from Tuna Mert (tunamert@mail.com) ---
SOLVED / ROOT CAUSE CONFIRMED:

Extracting the signed Realtek RTL8852A Windows firmware
(rtl8852a_mp_chip_bt40_fw_asic_rom_patch_new.dat, fw version 0xdfb7e373, to=
tal
sz 54763) from HP's official Windows Bluetooth driver package (sp142110.exe,
driver 1.9.1046.3002) and loading it in place of linux-firmware-realtek's
rtl8852au_fw.bin (fw version 0x244f91b6, total sz 63299) completely resolves
the 30-second 0x22 LMP Response Timeout disconnect on the built-in 0bda:385a
controller. Both A2DP audio and HFP microphone work indefinitely.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
