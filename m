Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766429;
	b=4fUtmeCtG014o9TfckA1P5XuK/8AHv6SVLX6CS/63OVD02d0vSHk0jA0lfQm/ZR0HV1O
	 5D5ImQfGrnp8ru+aID1sTsy3cieClus4PLjuN7muRGT9rNk00lCi2Wtuu6LfZULgXSYhu
	 WikDZCqxd2WxKnARbbPjLvojV5MK+vG8XeAlKFDOziJipcX0/j08BBKypjlxCw48u0plv
	 4xaYygMJyvNoIPn8MVY9H34OdToD2mmxJYDaJnN8F9BJXkj5+NocMY7EsIQKc4094NM4w
	 lDztuqP02koowAyEui/uLFUlncnBVlkuEPeN+v1HP9m+TK3Z/lugmQ2sF+fU8HsRHzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766429;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=BHiBYbu6dHcPgZLiGW0cglolQuacrJzj6124uQS2mvk=;
	b=0HVjSTIanIyLwiH/MWaLqADn7CUPqDZpHoCtMQ4qgWhtxv1/GlhVBl+ogmZrs7n7pFtC
	 Rz383quyB1ZnrRw4jLFW/ZPn1+lNegKcWFJ20qK1MufomYTKXkMOy/yOGGmJSM60fuUAb
	 v+KykE2he2M7vgOBkYe1O7YKUPSB2c/4xWfRr8pJjIUTa2DQ8b6p/EWpoo3t2rhgOFfgq
	 Gwgi3y/zxmwT6wmA5SVTQqOoeq0PWWjbvJN4itJwUg6gGj2E+GSFVsTT8QxnLh2uoZyTa
	 NKGhUSoCBkoYzNYTmp5ECDrpSNYb78/60iYOYPEi8u0UWwbNCogFGw5MMHCT3iQ+xHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgGsEjeX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1F6606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 11:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgGsEjeX
Received: by smtp.kernel.org (Postfix) with ESMTPS id E96851F000DC
	for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 11:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766428;
	bh=BHiBYbu6dHcPgZLiGW0cglolQuacrJzj6124uQS2mvk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=MgGsEjeXa2P1d66Ve8T+VvnN3YcBo0bIZWtGY7z/IHoDe8v3JdWyy8bq7zvk4mQ9K
	 PMtfQLOJsMfvGbhe88Q1VsyzywAz88c3yKmd9lHvB/U3bzWJKuIzqFUiYxeyUVg7dJ
	 40E43cKloBFK6xMNsMjvGrAvaAKDn2bOPcU7WpKfxfkutvSvYFDwMjv4DC7fV++ogU
	 KhWk4/eSmGAdt05c6IFVrd4PdOoUVXeCpMM3VXMGJ28OBtQgJZaN/PAoWhctKOElI6
	 +StrHij/xjSSbEeIOLLCd+itwN3Uze0AoL37Tk0wf5FmuvW3zWUwHQsz1mHvCXT2Zr
	 7AFamPsyBm/6g==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id DFE8424006A1; Sun, 20 Dec 2026 11:33:48 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 221754] RTL8852BE Bluetooth (0bda:b853) fails to init: Opcode
 0xfcf0 failed: -16, hci0 never registers with mgmt (BD Address
 00:00:00:00:00:00)
Date: Sun, 20 Dec 2026 11:33:48 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: blocking
X-Bugzilla-Who: virtualfoxyloon@gmail.com
X-Bugzilla-Status: REOPENED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-221754-62941-IUoOj2nUQD@https.bugzilla.kernel.org/>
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

--- Comment #16 from FoxyLoon (virtualfoxyloon@gmail.com) ---
Thanks for the clarification, Martinho P.

I was actually mistaken about whether the patch had already been released or
not.=20

So, I=E2=80=99ll wait a little longer and check back when it comes out. I d=
on=E2=80=99t feel
like testing it right now XD.

Take care, and Merry Christmas.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
