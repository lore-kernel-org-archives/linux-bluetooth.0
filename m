Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051469;
	b=oYAMMo3TZ0+IAgxT6qgx2cmM9dz6zTTL523JDTZduE9lIkExdamdvuGrVZQDl89oNlCN
	 QekhKDdX9jZt6RHP3gfZpT9LHN9uM5uMfn02wanIDg8Hc09qgJd+/9f5Y3ejwGJnRIlDB
	 Z5dMa2qmO8ZOyHYivVs4OVToXTx98/hat3f0ZX8+6vPW/UEUKI9zk4cBUdV+jjlika+eW
	 XXqroyyUD/HlWQK7Gkbbvzpm4fL7257AhbLn3AE4sjnyGtc+3MWoe0F2TC50ng+8sC1rY
	 WCFbq4ePU9xvVXV9VVIONjED9zwXPJlw9mABlB/tZBpllckrp6Ero2oNQqVJj1YLtdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051469;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-MIME-Autoconverted;
	bh=cPLOci5qaSfDD886UR1D+KVi6smLBabkRfVABVPpMd8=;
	b=l8Zz2tmlTvZky+m1uO5xgNHteQamfSiIn/5q/Xsn6FeDnzZRoMWYyRajSRHAlJFuEpxg
	 CHDk8PHEDburiJxzC35YDn5GrrUrGAmrplvt7IFTSJGSfu/2Y5N25ROWM42XbiEEAl5om
	 06iqACLgmZVZpTy8gpQLZaKALkNWVNRoWHHi9UBHOKgollh+XFvswUIpRK5q/GTYU+JFI
	 xar/BQjKKfTamWEBrmxiNZziCs5yLtF8fMMiIjAFqH0eDp7QNDSktzGV0A7xQzE3MP0Cz
	 DQEJd6yVcPHd2FAEt7+HPIQYsRFejVSqVHL+ZQaLkvaHqNSE9INQW6I7yhLt2RCeqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=or1k.net;
	spf=pass smtp.mailfrom=or1k.net;
	dkim=pass header.d=or1k.net header.i=@or1k.net header.a=rsa-sha256 header.s=purelymail3 header.b=SVRYDWME;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=dkytrjbI;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C77606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 18:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=or1k.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=or1k.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=or1k.net header.i=@or1k.net header.a=rsa-sha256 header.s=purelymail3 header.b=SVRYDWME;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=dkytrjbI
DKIM-Signature: a=rsa-sha256; b=SVRYDWMEJX1lg0s6vcBlGU3EmzO9m67igpvlvizQqjtt8CgfaCbkM4wrhZsPPbuNL/WWAQpYjaWlqDrmYpKZgO+LJCMXSJeX66toDKATgj1ta9HXqbEYylM81eME6NZjOsZFckTXirQTilv4ioEpvAIH4UmH/sQr/xf3iR78GCtLgeD0VzDIYxs/nMPBwMJl9eTqTY75IFnNa/qG2Y3pF/UcrcnXSY4AJjHXov+Y/EzAt1UeLHkJdRUsUhUYR08F2m4butOpUu+U58GY+N7QvsnJEnHk9F32HORX84xhwsx4BlQICrqdh0666tbjpGV500seftCmNVIJkbD4CDu2Zw==; s=purelymail3; d=or1k.net; v=1; bh=cPLOci5qaSfDD886UR1D+KVi6smLBabkRfVABVPpMd8=; h=Received:Message-ID:Date:To:From:Subject;
DKIM-Signature: a=rsa-sha256; b=dkytrjbI7N725E6PoNQJu83qkeD3qLT9H7nDkXJZ9aCPd81hj42Lq5TNL3ycS+APrHsUpmYIwGONo9Kplg5yfOab/pGDDDyHQWlq41DErAfc8uLXSkvC0xQHA8lmNNtemOMnCTqHhqfUYikOZTPTdejiPVchs0Gz9uBZa1QEPkyU+1hfsKqqBn8v4SERtqieI1pjV6bAr5QmwsLbTLlya2Ubg6u1tXmrtngBKhlUDeg4x0bd2mbFHiMli1aJJBy3bOgw3jQcjcCcN5CDxUD8TMWbTMdjoKX5XLwG0o1I1bC2DbdjZUGJ67t4qGSaVSct7GKM7Aq0ZaFLepdrLX94/Q==; s=purelymail3; d=purelymail.com; v=1; bh=cPLOci5qaSfDD886UR1D+KVi6smLBabkRfVABVPpMd8=; h=Feedback-ID:Received:Message-ID:Date:To:From:Subject;
Feedback-ID: 1092293:45777:null:purelymail
X-Pm-Original-To: linux-bluetooth@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 896325447;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 23 Dec 2026 18:44:21 +0000 (UTC)
Message-ID: <06f5755b-b77a-4a61-92e7-68c52ec8bce3@or1k.net>
Date: Wed, 23 Dec 2026 20:44:19 +0200
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Sean Wang <sean.wang@mediatek.com>
From: or1k <admin@or1k.net>
Subject: btusb: MT7925 (0e8d:e025) ACL throughput degrades until reconnect,
 gone with enable_autosuspend=0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail

Hi,

On a MediaTek MT7925 combo (USB 0e8d:e025) BR/EDR ACL throughput to an
A2DP headset sometimes drops to roughly a quarter of normal and stays
there until the headset reconnects. Audio gets artifacts and dropouts.
Since I disabled USB autosuspend for btusb, it has almost stopped.

Hardware / software
-------------------
 =C2=A0 Laptop:=C2=A0 =C2=A0 =C2=A0Lenovo ThinkPad L14 Gen 6 (21S9S02H1Y), =
BIOS R2UET33W (1.33)
 =C2=A0 Controller: MT7925, USB 0e8d:e025, btusb + btmtk
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 "BT HW ver: 0x7925, SW ve=
r: 0x0000, Build Time:=20
20261016233221"
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 firmware mediatek/mt7925/=
BT_RAM_CODE_MT7925_1_1_hdr.bin
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (linux-firmware 20261124)
 =C2=A0 Kernel:=C2=A0 =C2=A0 =C2=A07.3.9-300.fc45.x86_64 (also seen on 7.3.=
4)
 =C2=A0 BlueZ:=C2=A0 =C2=A0 =C2=A0 5.88, PipeWire, A2DP with AAC
 =C2=A0 Peer:=C2=A0 =C2=A0 =C2=A0 =C2=A0"Studio Wireless" headphones, local=
 side is central

Symptom
-------
While streaming, an HCI ACL packet normally completes (Number of Completed
Packets) about 6 ms after it is sent. In the bad state it takes 20-60 ms.
 From a btmon capture of the bad state (15 s, 562 ACL packets, average
dlen 326):

 =C2=A0 send -> completed latency: median 25.0 ms, p90 33.7 ms

That is roughly 100 kbit/s, too little for the stream, so PipeWire lowers
the bitrate and audio breaks up. RSSI, link quality and the AFH map
(76/79) are fine. PipeWire reports no errors. Turning Wi-Fi off does not
help. Exit Sniff Mode returns 0x0c (link already active). Reconnecting
the headset fixes it every time.

Recovery without reconnecting
-----------------------------
Sending HCI_Change_Connection_Packet_Type (0x040f) with packet_type
0xcc18 (all BR/EDR types allowed) on the connection brings latency back
to normal at once. However the Packet Type Changed event reports
pkt_type=3D0xee1c both on connect and after this "fix". As far as the host
can see, the packet type never changes, so the command seems to reset
some state inside the controller.

I run a small daemon that watches the HCI monitor channel and sends this
command when the median ACL latency is above 15 ms over 5 s. Its log
gives a fairly objective count of how often the bad state happens.

Autosuspend correlation
-----------------------
By default btusb has enable_autosuspend=3DY, and the interface had
power/control=3Dauto with autosuspend_delay_ms=3D2000. On 2026-12-21 at
about 17:35 (UTC+2) I set enable_autosuspend=3D0 (modprobe.d) and wrote
"on" to the device's power/control. Nothing else changed.

 =C2=A0 2026-11-30 .. 2026-12-21 (autosuspend on):=C2=A0 159 recoveries in =
~21 days
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 (~7.5/day, ~118 connections)
 =C2=A0 2026-12-21 .. 2026-12-23 (autosuspend off):=C2=A0 =C2=A03 recoverie=
s in ~42 hours

Since then there have been no audible problems. All 3 remaining
recoveries happened within three minutes, on a new connection made about
8 minutes after a system resume from s2idle. Later resumes were not
followed by any. So the controller's suspend/resume path, which system
sleep also goes through, looks like the common factor. With runtime PM,
the device can autosuspend during playback pauses while the ACL link
stays up.

I have not yet run a controlled A/B test (re-enable autosuspend, pause
for longer than 2 s, resume, measure). I can do that, plus get btmon
traces of a good run, a bad run and the recovery, if it helps.

Questions
---------
- Is there a known issue with MT7925 firmware after a USB remote wakeup
 =C2=A0 or runtime resume while an ACL link is active?
- Would a quirk that disables runtime autosuspend for 0e8d:e025 (or for
 =C2=A0 MT7925 in btmtk) be acceptable? Or is a firmware fix expected?

A btmon capture of the bad state (~210 KB) is available on request.

Thanks,
Oleh Kurudz

