Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048861;
	b=YZdepV976p6sL0WMCAUSyQYCx+GKqHeNedklYK2w9TvAslXGtJb+7sSy3YUF+9SWHbDg
	 jbTAevMiLfnjvErdD9Au7pg5p+Te1e4UvImwloQdUGC+XyMRKicRt26Do0jkZBOPAOoGk
	 aANwueU5NNwFqik9EMRQlE8IZqC8d85m4SO/zocUfXtYNbUPuYXszfsGgeZLzkAnX6ce/
	 fYOl1wycguaRAN2mrT8vv8wOOpLcIyidxZV4ZpM7IIUR/IkZ3unBpMuc5sg7EekFkmqF4
	 92jbXuUlqrNkYX97ly4abZle+daIOMEo0LRWJENxGncjpzrU/aZS8UaUwJOgOy9OZeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=g24fmlxIYChCiS9qUvNkZKBvGuFbsH5gCAjmV4I++4w=;
	b=kcEDKYhBEyqWwZBSnUiKFhyfNS7OpotKl5EyRBJykNiGUNop6TCNUM+p08DZ3AcnVpag
	 4gGOlUmW/QRRg35HGj4JeDktKF7QHMC7clG8WgmGTlLGviNVfddk9XtnUI4lKHHsPBzMZ
	 l316iSGaKhAsMVfwDjCPDWHBA9kqLEjQUcUOuNy8diIlq32W/e/ckVnvG4yfnIXZtqcEQ
	 ppDIwgn41qFF79dR0ElBG/ynHMO6x7mTEBnBdXjnB5wjEK1fxtgEZft4fm9H4gqckISzA
	 I2s0aPJdgSNsvvtj4uaY814B15I0676JR+Ss8+aXV6+ubt163tFkJ3PXBsY58s7BILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=attekmi.com;
	spf=pass smtp.mailfrom=attekmi.com;
	dkim=pass header.d=attekmi.com header.i=@attekmi.com header.a=rsa-sha256 header.s=google header.b=pw4Xa4Fe;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EFA606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 18:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=attekmi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=attekmi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=attekmi.com header.i=@attekmi.com header.a=rsa-sha256 header.s=google header.b=pw4Xa4Fe
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso15377615e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 10:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=attekmi.com; s=google; t=1798048859; x=1798653659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g24fmlxIYChCiS9qUvNkZKBvGuFbsH5gCAjmV4I++4w=;
        b=pw4Xa4Feqya/SSI2SsI4OOrP14x2QpD+eO6xZsyHHPTx78Q8HhuBVPDI0eKS1wyA3D
         7dg9Sbz8Ih2AcgtrfTxY+NuonIx0wGMtiJiEDHISrYgJ+tqraLIRKhfbr/eFgJhCjxPJ
         03GE7pYweJgHKq8iIJIWdR7iMCGIm3P5Cr4JOY27v+tB8nTfYuaICYqArdyKNxMHdk39
         KdXzGi2CtiMMUXDUXcdPX/gSfhx7HQwWiNeQVHvg/Rb6eNi2mC5dFMeXDW+Y/QnabdyX
         jwUjqDtZ7KInV58Q+fKkkEBpaeQPuR3HgpL8Qklagb8/RZh45B5U1EfNIqh667+M9UKB
         h+4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048859; x=1798653659;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g24fmlxIYChCiS9qUvNkZKBvGuFbsH5gCAjmV4I++4w=;
        b=ASTtLoSGmqLUN7qRRkU+PVAFfLcqIH1DePIDMQV/Q2BIDQCmwZ8T4fzYAncxsb+Q2O
         dMkUsoj2bYDLBJ9sNHuR2XeoXeLQQG3l9GS2qUdTryoRzy/Ci1NdtvMSy8OKXv/7bcod
         neawafuvphwubtJyvhJQBP2kP5es6JFPisZCagLdnUZEdU6zej1pFMQCcYj3MicGiZxq
         Bq9RR4hnB4RXhQ5qkzs/gnqlpsswtnJA5EVHKY1S12lpDKudD46z9XbSbL/TLlC17CTg
         HG8RXgYtfzjRRpAqDZLni+we39T55V5L0xnrPUCSVccwstzdk/soTsp0Bbv9mi6k1DWH
         sfLw==
X-Gm-Message-State: AB4q+uG/BH5dXkK2AufMRRl2T8zccz37YLQutHsY8E12sQA40g2U2vrt
	D1cszb34iYsJycR0fXTUH0n7J2jZ5vGmp0zslmCUjChhWKVtBc/yDxRbfDc4nNvXYkHVskamWBQ
	tdPNosjQ=
X-Gm-Gg: AZFdTZdAm3UoQ8p7fCgdM6oXAfPd96xnsKXiJ4U6w4DTCO5Q5Fh7kCQWvt6BLMGV9tr
	SgycncMA23pvAbqpddsNCsKbQwTwmB8BmqNUUhb+4wNv+7tlA00FaHrTlZUm5KPy3ZCGb3YtOEu
	7Thjm/flkdSKAe8zan/JtzOf0XeAyxCfEVq6tpEyy5dXSAuGCYOlN60JCEKz0u3ls5B27MWVlM/
	6vFLTIOOeKS0RGp8b87HdQQO1zeBxWFBt+MPQaorKWxBs8gyM+6aAM3LCLSVtm5Ui/yjEAAtsDy
	Jt64g0Qod07yI2yt0O1RnRE8L5d46aWykhVLsS1wPhsj+hsYeZPs7PQXgxivD29jWDQIK02VE0P
	KFI5DYQftjrSr0W2xjCfnORRevB2VscB9VRQFQS3bZJsLQKUm01ostBLat2GFElymCNS/caQtKx
	2pBlMMmG9VgqBjA8i0eU9HFngIJTF/YNHuQ6sqqpK6QYQnzr6bMLgy8Ry0u8f8pdajqtm3DtPsM
	e3DXhRyei20mafK2/pjXKz6awxhxab33u3Mn3kVOMixPQrNPXbhDb/nqGSvE9MLP2MRB4O5pKlM
	IVeMDR1GEtNCEGRjkbtt7d9F8p8udML6hRbwxBZiY2GqRTFNhOjz4UsKOm7d13S6BPMfCE7E0LG
	NXar4eSgtE24EFCDNZszBf4WaTMU6p1nGRviOpTeJeaSPBUhEBBrX
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdcf892644mr108139865e9.10.1798048859012;
        Wed, 23 Dec 2026 10:00:59 -0800 (PST)
Received: from ?IPV6:2a02:2f04:c20a:ac00:194b:f9ca:7931:fa2a? ([2a02:2f04:c20a:ac00:194b:f9ca:7931:fa2a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm126874765e9.4.2026.12.23.10.00.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 10:00:58 -0800 (PST)
Message-ID: <21bfdbf2-c13f-4f23-a26f-d69e5e87c3cc@attekmi.com>
Date: Wed, 23 Dec 2026 20:00:56 +0200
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
From: Oleh Kurudz <oleh.kurudz@attekmi.com>
Subject: btusb: MT7925 (0e8d:e025) ACL throughput degrades until reconnect,
 gone with enable_autosuspend=0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

On a MediaTek MT7925 combo (USB 0e8d:e025) BR/EDR ACL throughput to an
A2DP headset sometimes drops to roughly a quarter of normal and stays
there until the headset reconnects. Audio gets artifacts and dropouts.
Since I disabled USB autosuspend for btusb, it has almost stopped.

Hardware / software
-------------------
   Laptop:     Lenovo ThinkPad L14 Gen 6 (21S9S02H1Y), BIOS R2UET33W (1.33)
   Controller: MT7925, USB 0e8d:e025, btusb + btmtk
               "BT HW ver: 0x7925, SW ver: 0x0000, Build Time: 
20261016233221"
               firmware mediatek/mt7925/BT_RAM_CODE_MT7925_1_1_hdr.bin
               (linux-firmware 20261124)
   Kernel:     7.3.9-300.fc45.x86_64 (also seen on 7.3.4)
   BlueZ:      5.88, PipeWire, A2DP with AAC
   Peer:       "Studio Wireless" headphones, local side is central

Symptom
-------
While streaming, an HCI ACL packet normally completes (Number of Completed
Packets) about 6 ms after it is sent. In the bad state it takes 20-60 ms.
 From a btmon capture of the bad state (15 s, 562 ACL packets, average
dlen 326):

   send -> completed latency: median 25.0 ms, p90 33.7 ms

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
pkt_type=0xee1c both on connect and after this "fix". As far as the host
can see, the packet type never changes, so the command seems to reset
some state inside the controller.

I run a small daemon that watches the HCI monitor channel and sends this
command when the median ACL latency is above 15 ms over 5 s. Its log
gives a fairly objective count of how often the bad state happens.

Autosuspend correlation
-----------------------
By default btusb has enable_autosuspend=Y, and the interface had
power/control=auto with autosuspend_delay_ms=2000. On 2026-12-21 at
about 17:35 (UTC+2) I set enable_autosuspend=0 (modprobe.d) and wrote
"on" to the device's power/control. Nothing else changed.

   2026-11-30 .. 2026-12-21 (autosuspend on):  159 recoveries in ~21 days
                                               (~7.5/day, ~118 connections)
   2026-12-21 .. 2026-12-23 (autosuspend off):   3 recoveries in ~42 hours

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
   or runtime resume while an ACL link is active?
- Would a quirk that disables runtime autosuspend for 0e8d:e025 (or for
   MT7925 in btmtk) be acceptable? Or is a firmware fix expected?

A btmon capture of the bad state (~210 KB) is available on request.

Thanks,
Oleh Kurudz
