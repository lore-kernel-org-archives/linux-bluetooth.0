Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191932;
	b=Asae0WzyaD0LYvBHCQ+HBjus9h6ZUMFKXhLgi2EBDXWr5rnQdPDoSzSAyI9TNzT9PzeE
	 86d66ZKfGXcy5eZZGj4LIBHQXuQL3S9SY9lmoGaAAX54JxoDiipCKv5Mg/qyyJOEhA5Ls
	 RM1el7delx/gI8kho37nsx5JaDELu3fwvjrhkZ2cdaslcZzu3LiDZ8M/g2PMZwbKLCIwJ
	 ce3Fxf90cA0Ox+D4b4A+GoVBdAKO0rihkbYpD5rWyfPu9fiGEPj+M3Le0qXG9fmWkI9wZ
	 D2O0GbJ+KH5K4oqwPTvaJCldmr+YoRRSOoV04+aQMgNw9rpdsKl3T99/zrePo790R5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191932;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=4SPdirl3rD+dssAZXGU0zpihXh1SxeuG3IJQVFWKAt8=;
	b=DSTZFT6mUIxU7wK1FQVL6xzjww17yglLOCO2VtdwiMFEG2+8cXgFGo+UW4i/jtONPlCm
	 HfWfjPtV6VKiJ3EzDWEXh1iEJ5/vsWtHdMncyxGkHeDMlPDU05Zj/BeHeyqW9zTiK143D
	 88IftEA2mOLzJ6QLaYBQymWv6GAK8C8mmuG2o03RMDlmpJ0fmSPjmP+Q1ID+uIlqfnUL3
	 wNWN+VK9MFKhRxKTxmAf8JCoSl9xX7GkOXIjAFwz/0z148S5opXsfYXc/Z8dA8GJyTrYP
	 4ns1GvgLDlI8IdKBxhbewRTREd3b3ejdY3cNFjZOmoH6wEe6BdFvSE1VHme/wqunisQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hN6A0RBg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CBB606A32C
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 19:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hN6A0RBg
Received: by smtp.kernel.org (Postfix) with ESMTPS id 7B67E1F01563
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 19:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797191931;
	bh=4SPdirl3rD+dssAZXGU0zpihXh1SxeuG3IJQVFWKAt8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=hN6A0RBgJUu1hrDXIgs3dW+cUuCOxb0bftbzoUO5BEKhrqTmlxcyAl6rseeF/2QqC
	 GZbgHKscHoUQqtiVy1IydPw4VAOLoDa7pN7k4bYgWruMGEqr8W7K7BTG9ccOKFYDIK
	 97xnEyC+8DHkqFR0XYw7Q5mkD+rVnYqlnZlJfp2YPNczl9dyOmmwIGmitlUFZeuz7S
	 D9+QC2m6dwFY27IQkc1X46IiGM2hZoVnJTiencUWJCuC8HeeoP+Je6OnQhscMPd3I1
	 M4/QyyEWBcfzt16zBfoCbyzRPz4hI45Y0erCQFCible/RkcJ+8reG+Vy/c0KGu3NNG
	 z8JRqkklswggw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 78FD3240040D; Sun, 13 Dec 2026 19:58:51 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222423] Bluetooth: address set with "btmgmt public-addr" is
 lost at next power-on (btusb MediaTek MT6639)
Date: Sun, 13 Dec 2026 19:58:51 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: bugzilla@accelocom.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: see_also
Message-ID: <bug-222423-62941-CkoNHg87vR@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222423-62941@https.bugzilla.kernel.org/>
References: <bug-222423-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222423

zylstra (bugzilla@accelocom.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
           See Also|                            |https://bugzilla.kernel.org
                   |                            |/show_bug.cgi?id=3D222359

--=20
You are receiving this mail because:
You are the assignee for the bug.=
