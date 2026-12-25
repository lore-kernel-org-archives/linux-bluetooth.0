Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193085;
	b=Iysw4nKWZEokT4CKqTxsoCsu22aZRMgeWPc5pIPZaxvLS7N7bleY5OI/aDbf3y8cS18R
	 A/8b3p/kBSRrDSGWHasULIYPdSoTvsJthfk0Uv4/aJGeSShnoU8SrTZIusZHm+7DwVMEJ
	 duxMoYOlz2oHTS9ztIv5F/kDd7elJBuRZLkUbcie5wOGoEf5IRnwzxOSD0/zHkqYdqHOJ
	 E6C4eEsZO2BPXUg+y6JZ+SAuCGq5MunfXfo541XwxrgeqnL2OdHzxWTt+EEwRdNVcya3e
	 ZYJDDH8tE5fkyjyvfptPJy5cLuRpp7Z+sH5F7ZbHF5hKqggA3mMi9KaoKgqaPTCFS/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193085;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=fyp58xMFZ0Lmr0Q24j38enISNVmwWv8S7OIgwTIp3WU=;
	b=t6CURGWKrJb16u1kRq/X3xO3MFb7P/u97HmvbPlHFtdR0HbIOlr3AoWK8aePT4hGJ1gp
	 gynvoP8OG0uiG9msVRcHol2XBWpX1e07aeDvzAJkOnz++dp6Vi+CDyjScoRSg6tJ1yD7w
	 ZJ30q+ZAAbf3+jUVdc+b714dFd+hPeS1co0vdfq3anHhBNb3/5MFfbFEAmzKg6btdlKXs
	 aejfkqZIFZ/kAewZi4YcS+cpCb89gZMqvBl/T2vHvbUkmNhPVdgvLTjIvyvCFP9JLdtI3
	 9iE7jQTmhKrSK8OSJP2GEv2z8TNPMalEXPWya66Ytg1A6HvxDcrXkZAqJ1Hv6kP/7KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7YbDuDm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E7D606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 10:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7YbDuDm
Received: by smtp.kernel.org (Postfix) with ESMTPS id EF2AB1F000D9
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 10:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798193085;
	bh=fyp58xMFZ0Lmr0Q24j38enISNVmwWv8S7OIgwTIp3WU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=C7YbDuDmKBzj9KYJEq3+YLnfeu2nVA2jzBP0My8AYsIsBduWKTQ7rFEFQf7JxSyPy
	 z1YtVzQENgGIm/rN/I4bc1PyFKVfWoiz4HHPdBncfAuaw44fACTfI52RkC1BT1Hodr
	 SFeIwbprN0/os7RjOsoA4sAnr2jqPWAnI4v2AYeH9jgWk225JN64MNlcyjK31qx5OP
	 9CMRXYBQ3E6Y4eX8tKmJ7kiYVVEkcIcRl4T45cJKuU5y3aMOltMOL+OUGTA3BabVDx
	 3TVp6MLGltMkpCNZeqY3k80Jn55KU7iUXU/ZRdPbI4iJaQcObWFPvwYJ+cUs5Apxs+
	 bcgFcQqsgOXEg==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id EB88A240069E; Fri, 25 Dec 2026 10:04:44 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222482] MediaTek MT7922 (0489:e0d8) fails BR/EDR inquiry &
 paging on clone DualShock 4
Date: Fri, 25 Dec 2026 10:04:44 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: ihalim.me@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cf_kernel_version
Message-ID: <bug-222482-62941-4ZR53l17eI@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222482-62941@https.bugzilla.kernel.org/>
References: <bug-222482-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222482

Imrane (ihalim.me@gmail.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
     Kernel Version|                            |7.3.9-300.fc45.x86_64

--=20
You are receiving this mail because:
You are the assignee for the bug.=
