Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273670;
	b=QCG8JbtSlNMbARfokXql3eBSxgp4zo2llJw05soqPCqw1TyQETdWkHRW/G6dq6Luxe5S
	 qtwA6OBkCy+APrEaght5lHhJSAKv3gG3ZgdvGLuXizZ5As2D4lWZdiyCx7gf5q5cGrdoz
	 I4ONhU0MyWmAieFsWwWMehxt34KIfXMOM9qu4RRrXdNvJ6LCb0QN4YEPDnVfvflhQrNx6
	 NZ7djPe+aO4TgDXrl6NO7rk6ca2HluitdgSzwoEdJEsDD2k4Oe6fqb/xzG2f2iJuFXZft
	 /lhhtBjOKiNZ6THs3EEBBTyYwNgtar6zF5uEUqtg5YhoDLcN1yO3CPbvbKWqinqX/Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273670;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=BpYoa/IteIkeXE2bNy4OMpXqlj/q+8ukzrDV0+LcCSA=;
	b=C8WNJP22P+/hpf5JtIkSClMHOhfGj6M1HuBwnC12WtsDBT/K/fP0hNQkt2Us7pOoDf3G
	 tnxc6KV/jIkvUesI5tkefqhdOunkP4Jrlo4/gxVV+Y76dajzosbBNTyDWnMh8jzcL1I33
	 QHtqAbGqXNkGuHgo313zm+5ajeV9NiGIacWWDqkcJqPoeomE/hYeyFAdGhKbzv8kO5S1H
	 lBWP9dEdzdhtu9bkGRSIZPuTHdQ8iz6/XmJnm4Ms/ONfL34khKVcYIZm9x5kOKD/i6xGt
	 bfjj7gG6hZW8AGTNjJ1qyCJEpOHsWNoZ3hX1jPxZTkRbW+W7PIWMRMsNQFH88tt2Qag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwjOuq+t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B333606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 18:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwjOuq+t
Received: by smtp.kernel.org (Postfix) with ESMTPS id C9A131F01564
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 18:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273669;
	bh=BpYoa/IteIkeXE2bNy4OMpXqlj/q+8ukzrDV0+LcCSA=;
	h=From:To:Subject:Date;
	b=cwjOuq+tL7rB0rG3vvT8Hyi1x79YDGLxBJEAoB8AIDvebZMu3GCJaGU2umLVtuYNr
	 OYYJ4UHWlbRehmSlJREouG+sKaS2vPUpuChBP43VMhaDaHrTzJoSH19Yi3Jjsm8Eqq
	 DiA/ub7/eCHPg8CG4SzD8N9EX5ZV89cF+Nw75rY1avrPOSIOuk7oIxp8XvtC1uEshL
	 UI6CUXJBSbSeDLFY/oyhrS+WiRmpgL0ehQSDWt9bW6oJivEr6juSm/SbgnwUEAmAPL
	 htvcKYxu8JwjHnm21kTEsUKfUgM+MQ17bLLoPto7iaDoyQuYr7p81rk6pZXtupVoex
	 uxANBXVjjHG7g==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id C6DFB240040C; Mon, 14 Dec 2026 18:41:09 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222428] New: hci_qca (QCA2066): LE Audio ISO stream stops
 returning Number of Completed Packets and hangs controller
Date: Mon, 14 Dec 2026 18:41:09 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: unsaved4197+ri7rf7no@proton.me
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression attachments.created
Message-ID: <bug-222428-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222428

            Bug ID: 222428
           Summary: hci_qca (QCA2066): LE Audio ISO stream stops returning
                    Number of Completed Packets and hangs controller
           Product: Drivers
           Version: 2.5
          Hardware: AMD
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Bluetooth
          Assignee: linux-bluetooth@vger.kernel.org
          Reporter: unsaved4197+ri7rf7no@proton.me
        Regression: No

Created attachment 311751
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311751&action=3Dedit
Archive of trimmed btmon capture, matching journal log, previous journal log

While playing Bluetooth LE Audio on a Steam Deck OLED (Qualcomm QCA2066) wi=
th
Sony WH-1000XM6 headphones, audio stops after a while and the Bluetooth
controller hangs. WirePlumber logs missing packet completion reports,
subsequent HCI commands time out with -110 (including HCI_Reset and SoC
memdump), and restarting bluetooth.service does not recover it. Only a full
power-off/restart brings Bluetooth back. Reproduced 5 times across separate
boots.

- Hardware: Valve Steam Deck OLED (Qualcomm QCA2066)
- Firmware: qca/hpbtfw21.tlv, qca/hpnv21g.309 (linux-firmware-atheros
20261124-1)
- Kernel: 7.3.8-1-cachyos-deckify-lto (CachyOS)
- Stack: bluez 5.88, pipewire 1.6.12, wireplumber 0.5.21
- Headphone: Sony WH-1000XM6 (Playback only)
- /etc/bluetooth/main.conf:
    ControllerMode =3D le
    Experimental =3D true
    KernelExperimental =3D 6fbaf188-05e0-496a-9885-d6ddfdb4e03e

Reproduce:
1. Modify /etc/bluetooth/main.conf as above.
2. Connect Sony WH-1000XM6 over LE Audio.
3. Play audio, after an amount of time (usually less than 90 minutes), the
bluetooth controller stalls and stops responding.

Attachments:
- btmon-qca2066-iso-trimmed.btsnoop: btmon capture (middle routine ISO fram=
es
trimmed to fit the 5 MB limit; full CIS setup, all control/ACL traffic, and=
 the
final ~2 minutes through the stall at 01:03:50.570 are intact).
- bt-qca2066-journal.log: matching journal log from the same boot.
- bt-qca2066-previous.log: journal log from a previous boot showing the
follow-on HCI command timeouts and failed SoC memdump.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
