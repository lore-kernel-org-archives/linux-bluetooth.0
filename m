Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297266;
	b=H7fQGVD+1BoqE6bqSYLherULcj2a9YIZG1okstCOsB0k+zL+kWzSlDhmv59JvaxKgH4b
	 aWJK4deOGTRYX7KNAO/S1xqwQd52so+8vl4an8NP+u9o+u2puSgcYtbBxufSaNGPf/mdc
	 zqP3tVJ29RaNIB8Qwb8ImcW2DYEPprXgC59PbalcndOpDSRvGH2RI/MLPx4qzZFGeQdQr
	 4ifwSqlJLip5i1uW5Vvg7ERb5Dn8uAPYIP/DD42cONKD3FXjEybmADnkSgtMS3qQzpUhq
	 Fsqs41NpGr2xKUPwjDYpQcvVXAiCKxIT/9P6RLwbhm1RLHgZgQ1VlqhLdfwrGKKRFmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297266;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=NxIJHPRVr59HyWQTzbXHuyASg9EVFZvkdHpYhzzoDiU=;
	b=ukdep7HNVmaMz2Zr3GhGWA7CIfWsu5WSo+RPQJxHz6ZHpTYB02/PgC52fY48ud0KM/yU
	 mEIOuzyNXvA9kax9lWZiPXiQIc65PIR5g4FPkzY/Co1ZmOMuWmYJWn8iuFKvehAq4tMN+
	 vpzEOCdozSTD+4FUMuaCz78nDWhVSgT1TjRqcLzYCn4pkJKa6rIIniedbkVMEAOD1DE3C
	 /qSL1qHj/y/aExyhH18CkjxKeY7lJO5K0QkmE36Ev4DMmgdvp00lxTNVB0r/6mxMEjG6r
	 gIrGeDYPKYXRD91aygH5t0S+LGBIgiadlXFIsiARFtnNTKfFb98A+3io7HH0f72+EuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkI+fZTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F980606A339
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 15:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkI+fZTk
Received: by smtp.kernel.org (Postfix) with ESMTPS id 9D3E01F000E8
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 15:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798297265;
	bh=NxIJHPRVr59HyWQTzbXHuyASg9EVFZvkdHpYhzzoDiU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=UkI+fZTkkeiqa+P7UNOOcj5tE6GpIMNTk3rjIVaJxf9r0R/lxS3GxFjtRNETztHa7
	 0sXiKHTKHHKdKrNLVbUWAy4TEtYHb23/Ty7U3a0EVsBkPzoeAMTp19ISnos2khj3Pt
	 cVM5gqV398k59NBQ1pZ+Dg1mdvZPOD3GiXd48LSTHRbDmwMqBmU7jWsGAGRIpoxW4M
	 GiemX9bl+qqrOF4AqF+StzhuyVLLnbMfZ0sYIp0VxADmHlVuGVYQTPT1AWPzwlXjNP
	 nwIjs5nnijAax61aWxUGfZVP58gTn1MGruDId99VzrZJnw8TOaW3bsFZ/4WL03bbOj
	 3ksdFfDoyj1Ig==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 94C06240069F; Sat, 26 Dec 2026 15:01:05 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 221754] RTL8852BE Bluetooth (0bda:b853) fails to init: Opcode
 0xfcf0 failed: -16, hci0 never registers with mgmt (BD Address
 00:00:00:00:00:00)
Date: Sat, 26 Dec 2026 15:01:05 +0000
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
Message-ID: <bug-221754-62941-LV0EOeLGnj@https.bugzilla.kernel.org/>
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

--- Comment #17 from Martino P. (martino.papero@lcb.to.it) ---
Small update: the firmware fix is now included in the upstream linux-firmwa=
re
20261224 release.

Commit:
https://gitlab.com/kernel-firmware/linux-firmware/-/commit/2f74cccbce855de8=
67b985cb4add48390570ab9d

The updated realtek-firmware package (20261224-1.fc44) is already available=
 in
Fedora 44 updates-testing.

Thanks to everyone involved in fixing this issue!
Happy holidays.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
