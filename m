Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191932;
	b=4yaacnEbx4n/TCYXgOLqF5WH7ztmu27jHRC8S3UbyW/9XnRyxK1vV03OacC0aerhXZf6
	 h/YUg1J0LeSzDLDLrJSHhdxm8MQ9iYS2vwI2YFR83BNfnZ49AHEaTyGTrClhGZnaSLjoa
	 78FF61tOL9luWj3WSaPpBY8uWMu/4/EEcSjE2DKZQNLNnwa0sYcNOlgXGzNk2VQ0zJps/
	 sUggElkq80nZuv1SaL1sD5RoUxbXyDz4HfhMV6fj/mEmzqmAv7a47YgtmbulSG8Siy+9H
	 az8AHCcM6xTnjnxbYONCn4XfI7dI6K1Vb+wbnFTh/rDVEU1neXVusmTAui3vN3no4uw==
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
	bh=j1+7GFgAupz4T22o0SDNn3KeN9+cdaGLmIF/e08QFq4=;
	b=DuL8ZAvIEo5uTypS2pRiI9IqaZfHkX1yRNRrHSOyZj3+UK2PHPKRwAVjJE4jg709PJIc
	 8LoqaLH42IccOrumRKhNFaMhNwZGj1QUxAgbOZYa0kSl4N1jQ+zUpwwqjhUB3wnVucv+i
	 Zr8KBZTeFH93CvCsNJzu6DIklVTjIDgcCrccEmMiqZBSDDFsC0iHtpmeqOG7tUndsWMxS
	 xAeIKwe+ueYtTt/rdWlGuNjQkdKbRsSUc3gG9KrG4zLZOau01FMzHKz0zGoHShp3zfsOp
	 IKhVU9cq4dzDBX+QabP5NMzWdIlRc63Swyr11MOR5YRuQzjJULRA38Rq0m5X9bS+8uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddtMg5V0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C10606A329
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 19:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddtMg5V0
Received: by smtp.kernel.org (Postfix) with ESMTPS id 690191F01562
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 19:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797191931;
	bh=j1+7GFgAupz4T22o0SDNn3KeN9+cdaGLmIF/e08QFq4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=ddtMg5V0mMysTh3eFST200dPGk/gvC4lBfUIm7G5vKpGkhfVRJOHyOxFNpW8roKr8
	 7eTvlCXH8TTF6CV3kgn85nTBh4mNZPJ0sX1yVAJHhGWFfp8kcE4IWaiPYjgOdpwAcb
	 fdRi//FNwKN35+MBfL3P9glV+GO+Awy32DjCU7Hy/up6L5Nrl+bLmidtbVI1WbCnww
	 hJlWfkSgxUjV3am26uzFM2gAUb61Y8oObAm6mxlm97Xf19kfTyCAW+K8r2VSfssE3M
	 AWy/v7LdE2YeD/Sq0Rf4Z7EksZKik8Tfriwf3UrTQkgGY8tf+SiWXHbvhWkhRR44Vz
	 2ZYs1lhm1ItBg==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 6661A240040C; Sun, 13 Dec 2026 19:58:51 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222359] Bluetooth: MGMT Set Public Address in the post-setup
 auto-off window succeeds but leaves the controller hidden with HCI_CONFIG set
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
Message-ID: <bug-222359-62941-6CafXkAy21@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222359-62941@https.bugzilla.kernel.org/>
References: <bug-222359-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222359

zylstra (bugzilla@accelocom.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
           See Also|                            |https://bugzilla.kernel.org
                   |                            |/show_bug.cgi?id=3D222423

--- Comment #1 from zylstra (bugzilla@accelocom.com) ---
Related: bug 222423. On MediaTek btusb the custom address is also lost at e=
very
later power-on, because the firmware reload resets it and set_bdaddr() isn't
called again.

Two patches have been posted for this bug (222359), neither merged as far a=
s I
can see:
- Dan Klishch, RFC, 2026-04-30: "Bluetooth: fix Set Public Address on
controller in HCI_AUTO_OFF grace period"
  https://patchew.org/linux/20260430045522.7881-1-danilklishch@gmail.com/
- Andrei-Alexandru Bleortu, 2026-10-12: "Bluetooth: hci_core: program a pub=
lic
address set during auto off"
  https://github.com/bluez/bluetooth-next/pull/898

--=20
You are receiving this mail because:
You are the assignee for the bug.=
