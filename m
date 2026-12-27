Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397793;
	b=NjVwh9LwQXsRE+QvtjWCs4YWfJi4bxWHBODKEqS5aXc37rJhS0apgSjMml7aTXC+pTd0
	 CmUDJLnqfe0Sjs/QBkoyb1LklKa7SQOJd9A1cIQBMa91UMUvhtrRd24DJty3Rdk/IdQ/A
	 zsrWHVa4lU7sJSrT3hPm3VW0ybiSYO1UUTm4pjyDDwBwxR2pS4BhMZrFaxFlZgiDhjl4H
	 MYdMXTB74oHev2UBsRAXpV27qFX0U78tBvkF8whGHD1j/r9YQCJB9i31GZ3MbRPqJOQH1
	 4uXgmm+EGbP+M2BsBM4va1SGmLRMCSaQn6VZU8WIgAN3OCcr859NhcMENWbAz4hoc7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=r4Q6htv3UqpkXEJy0g4WJ+NrvXkpk9esOm9NLeCCO4k=;
	b=QnOuUGU74KOriQdJa9dxLeAHrNXrAm7n1WwlimK+fapTNWJGGMzfWC+IP1T80gpDq2ni
	 UeFbki9p/QzhVAlU5v5+imBfYzv4BYYZRHq66Yo2W801jaMLZVtcYmhXpbK60yGdTa/FO
	 txtRT2n/tMTme8CR0jPXmK0XTxn68hfFG8dP7e56nxJpSUJF4gUjd6AexWY9SXBWnrSQi
	 q/2tKHChTlxx47QRKuDsh2JOfw6KtWTEZ5lBn2soOxD23xdkMnldoTCbtDiUE8h5ZyhWJ
	 l48+j8W22pYsFMC1YZ6d+lsVnNGwr2/Xg6DwYDcJvENaC6zd0UVmBCXWbaRyoA1uRrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lptf51Vf;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77DC606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lptf51Vf
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f1579078b9so1571110f8f.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 10:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798397791; x=1799002591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r4Q6htv3UqpkXEJy0g4WJ+NrvXkpk9esOm9NLeCCO4k=;
        b=lptf51VfYTSrpk8605jqlADtmW3hPXu2lWyQG61xUsqVpM0riXUktBeqof8w8MKWD3
         AuVrCgH093/CexkM6sO76IVjqkwtlWCa9SRZrx9NKT4c/UeutIlrIZ4sorLzTRUtIpdq
         Jj/YPE1lfiQiZBA0qQH28si3Vdrm1LEJ29EWX0QHTR9lXm2xrcyGJa1dPYDoafcOJS4M
         kINKGFu94Tht2FMnZE7bcpsQF2rmd6ZSH9MN/K9gszgeRi5XjWvoL6PAOQ2kFhK6f5R+
         MfC8z6TpAgohuQmcfYe0kYx4vo8Q8BqWN7ydTWJtiAFH0ukbAKOgx2qBy57Sd78GjB0L
         ydFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397791; x=1799002591;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r4Q6htv3UqpkXEJy0g4WJ+NrvXkpk9esOm9NLeCCO4k=;
        b=IWHjSYr7kneRhrUMYmB/TPI0lGqFI1s4O9utVK5z13ewe2AuqdbeufzyA3gr+HNs1+
         q4bCY8Dx0z3/paeJ1FD/m4B9nu4l7Fgs68HZMIdJvNU267ra0u4/D2p9va41Xh8CceAk
         RsAWqi1d1TIZK5oQ4EBPE5PX5Hr5dxOFP4vKjg6cJZOmwu5vtbYhV4R+hkKQq8oYNUPZ
         t1qFS5KbDBQw5bhqiGbhbchCYGb2SXo+TJKSP6OtXvHN3v6nbDI5xyYedX4p3VeICR2f
         jhJzF0779O0LfEVWpTjrXPgrwgZTch/Bv+NFDn6kkL8CooanKP8RlY6X6bWL1nrLG9X/
         jpLA==
X-Gm-Message-State: AB4q+uFcu1sVfs4DClIKwhYprtUueJOyafAzksZsBBu84nwOPbTqd9Et
	WV0C6JjQQeYnanb2tWK8zMrJZWYY5QOoIw2oQ4+MsDZunJsHPHEw6OBA4N0Dam5M
X-Gm-Gg: AZFdTZdoxX9rbzQK+ZRPsxQjZyDDD1FsxdsAdoImfkBhIFSm3m2qBpG9XbvCUdUfM59
	4821golpDjs0oV1EsdFRdKpB0U6UUxakPA04845AkjCauXNAyyp66yAGuUBEannAkHsr9N1Khv8
	Ri7vb+9dWd1DNjFgImKu/VRAp+0E8Nu0pZy24paLG93jKGx5UOnokHYaxRMyPfXJuIgYPNDLUmE
	Md0uIbj55U/nc6aaRiYQdrH2V4OyUNUyxUlOh0GLWtSjvKoVgrODxDatdA/KRaN9EEpG5mTaxKf
	6/qkp6AhENULd8NRAqpheo9n6GdVordnCisGomFdghUNq5Alhy9xe9LIwnunSJcrCMuZuEXE7O2
	SVt0NqwqPGqVCvLtdsI8f0rvRtMK/pWeft0DKTY6R784lxUZtoKKqAIhiuWwR5xzqu1p8djE36p
	L9vAXzPGwM7Mhqi0gDyv9Y/GKh62nGo+w9ZyFquI2kTvcI41Nfh4Gpn2+GkqG89qNJaXT+61x2u
	sDZRU+dRnUdH5xaqksViOqQKAAtxLToVgD35AD0L7qJDHu6yiWecPOy+lDXIIPDAoToFvlfjhYO
	TPOx0i1W/elx6tHSujwwePmmatmiJHZ1BvJXE0keVcAYsCb4TdrOb5YachIsx2rnMIyvNRn13nU
	AfW2nbmx1e26KuRb79NeA8DRn
X-Received: by 2002:a05:6000:1845:b0:4f1:6272:44cc with SMTP id ffacd0b85a97d-4f162724512mr7734638f8f.7.1798397790800;
        Sun, 27 Dec 2026 10:56:30 -0800 (PST)
Received: from [192.168.1.28] ([93.66.167.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm57565196f8f.56.2026.12.27.10.56.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 10:56:30 -0800 (PST)
Message-ID: <e8e75902-4d31-454f-af1e-c1527af565ea@gmail.com>
Date: Sun, 27 Dec 2026 19:56:29 +0100
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Content-Language: en-US
To: hildawu@realtek.com
Cc: linux-bluetooth@vger.kernel.org
From: Lorenzo Cozzaglio <lorenzocozzaglio.10@gmail.com>
Subject: RTL8852BT (13d3:3619): A2DP stalls with firmware 0x06EBC65F, works
 with 0x1881BA06
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Hilda,

On my laptop's RTL8852BT, Bluetooth audio stops during A2DP playback
with firmware 0x06EBC65F, the current version in linux-firmware. After
replacing only that file with 0x1881BA06, I could not reproduce it.

Symptoms with 0x06EBC65F
------------------------
Audio goes silent while the headphones still show as connected, or the
link drops. It usually happens within 20 minutes, sometimes within one
or two. Reconnecting restores audio until the next stall.

One stall:

   23:08:55 bluetoothd: avdtp.c:cancel_request() Suspend: Connection 
timed out (110)
   23:09:05 bluetoothd: avdtp.c:cancel_request() Suspend: Connection 
timed out (110)
   23:09:07 bluetoothd: avdtp.c:cancel_request() Abort: Connection timed 
out (110)
   23:09:07 kernel: Bluetooth: hci1: link tx timeout
   23:09:07 kernel: Bluetooth: hci1: killing stalled connection 
xx:xx:xx:xx:xx:xx

An earlier one:

   22:55:35 wireplumber: spa.bluez5.sink.media: Missing completion reports
            for packet (0 suppressed): Bluetooth adapter firmware bug?
   22:55:35 bluetoothd: avdtp.c:handle_unanswered_req() No reply to 
Close request

Some drops log neither the tx timeout nor the missing completions.

Firmware comparison
-------------------
Same laptop, headphones, kernel, Wi-Fi firmware and rtl8852btu_config.bin:

   0x06EBC65F (linux-firmware 634af751): repeated stalls in one evening
   0x1881BA06 (linux-firmware 0c86915f): no stalls in about 72 minutes of
       monitored playback over two boots, including about 8 GB of Wi-Fi
       downloads during playback

I have not yet gone back to 0x06EBC65F to confirm that the stalls
return, and I have not tested 0x3BACADBA or 0x488CDB55.

What I checked with 0x06EBC65F
------------------------------
- Codec: it happens with AAC and with an out-of-tree Samsung SSC codec
   plugin for PipeWire. It also happened before I installed that plugin.
- USB autosuspend: it still happens with autosuspend disabled for the
   adapter.
- Other devices: it still happens with Bluetooth off on my phone.
- Wi-Fi: connected on 5 GHz (5180 MHz). Audio also cut out during Wi-Fi
   scans, but one drop came more than 8 minutes after the last scan.

System
------
   Laptop:         ASUS Vivobook S16 M3607GA
   Bluetooth:      RTL8852BT, USB 13d3:3619
                   hci_ver=0c hci_rev=0087 lmp_ver=0c lmp_subver=8852
   Wi-Fi:          PCI 10ec:b520, rtw89_8852bte, firmware 0.29.122.3
   Headphones:     Samsung Galaxy Buds3 Pro
   Distribution:   NixOS 26.11
   Kernel:         7.4.0
   BlueZ:          5.87
   PipeWire:       1.6.12

Another user reports similar dropouts on an RTL8852BE-VT with the same
0x06EBC65F firmware, on kernel 7.3.6:
https://github.com/omacom/omarchy/issues/17551

Is this a known issue in the newer firmware? I can test other firmware
versions or collect a btmon trace if that would help.

Thanks,
Lorenzo Cozzaglio

