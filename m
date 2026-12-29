Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577886;
	b=hghrxYPA1Q0Tojn7R+sVlq3lIovXG9qgv4M4jFsrm/mcvCLY+zdH36bMxLE5+lSWi0Z5
	 OSAzWluLIKCK+rdRFjqgIWFmCjXvHbxUQcSaaTAUF/EvRZ0Dub1R/VL0KmDX3OBfAd5c0
	 9DCOBDk/JAtsFP/RyoeSwcsE2P6EearlM0zN6sKC5Blkk6RQIvHZfuEythTZdy5+4Mqfe
	 xU8XkqOG/vRvDuV8jFKOAnxx8of9Lm48+jfTT14ffctzRliZSPHsH6C1MQP69HLrKbBf7
	 5PVMr1q/8T4BC+Irj3OzyNWdSu+Q4bl4YIqdLpWa5NSf1+B8Ev7OOl1r74qzeg9o9HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zWVctLU99ZqqphWvRDp4vcbVeS0nYEZ9ci52ukzMgi0=;
	b=btZ+4NPMzuV+Xn1EUfV4yjoygVH26nNGMySPoydltEJ29Wgq2OfUWo+7c65YFCU+00yo
	 es9qm4mvmDBeKxJuufG/1Jf235WvK+USHb4vfhlxOaWRyZnvs56gpL0RvfciH+zJRXFwB
	 KOYPRqaTOXUIhr+MHJGmwQgBquMam46eJsOBrG47p3jPDTTcJ1ixccniucTDNMRXF4LY9
	 Yd0MmfBL2YxKzfEnya7Soeydo5mdb6jnVaWy1vRdXgM8X/GwNH8MGHPEwceLs44ez2uxn
	 duVH14y2i8krmQl32+mXOq4dTXImARxy1z5PEPQ3BVEtF8K3+hqif7Fhk2/MbeJmVbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibkZQyVI;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D3A606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 20:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibkZQyVI
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8323bf3fso5270875e9.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 12:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577884; x=1799182684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zWVctLU99ZqqphWvRDp4vcbVeS0nYEZ9ci52ukzMgi0=;
        b=ibkZQyVIi2G6JbFDz0uiUb8dtddO7AJsvCm820pei47I9F8XOoUlRTcjFkhiVv+pia
         ynjrwMuv2wAV+qYjhwhznfb7mI3wiDljACz+5/GtdlrJw2fqnfS6IVbbWJZMxP5KMhJJ
         Ia4piaEBgl8oHAs3sPrbN5Y1ba9atc0mXVOmY/vw+Vscv5tEUTdq19odhJWrASvtvieR
         blM8ChD4ujcotNvlP2c2Y/++7/AsUfQB2Pz7QVxLhgD7ZoJP4yhMFGC/sLHX8YItvTbG
         vWe1w2fuP9bS4Z7E5XGAAXTrZ4HNXPIElXbaBVDsV+UTSzZjRV0ceOpNVQG+u1Z2y4ew
         5KMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577884; x=1799182684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWVctLU99ZqqphWvRDp4vcbVeS0nYEZ9ci52ukzMgi0=;
        b=JscubFf5/WcMnjZdTl70CcKWEiDLHcpapR8cqfqlSxwk68VtUl8XZi+vn4qnukGTdW
         QN5MoU8rX4BmQeZ8wXcqLDscoAlvQ98z/B3OtooeGWORpcaXubKACeSvPIrrHhsrgSmc
         JxqwtwT0bheqX9Woq58n0ApLuUj3Nn1zV6dE0MKrbtiOmm8b/i3ggYgxPGqRgcMRYg/w
         SwlI7x2XgnYJArcFPxotw7XGC8T44t6gpZv/xejtXfJGDUkRFtrFPn0BgcmCGyafwKKR
         L0XKPY/T6yFEAWBB1bue6rIXW+l2gSHiML+tN7NN0AveOL5Yan5+7ztY/XGXY3BAd7f1
         ftZg==
X-Gm-Message-State: AB4q+uFx0DV9bAqB5GOqh5pSb6wCwB4UoqoeXZScaLCmf6MCv4v0N65g
	t1uunTiLwvt4Y7uuOgGAGyrFy/o6B3i8UOnqlLFELYgico4uv7JUIqggrQA1BU1r
X-Gm-Gg: AZFdTZd+pUasegmQ31VP/HyUDd3E+bWmj72oa6a7mNM/Fz4/vQ2uQ49SeFV7tjgm92b
	ddG8Q6rGMfou3ITHDLVPx/4guU+rYD3E8WjpMf2YqD2z2USlLij6MwpG2ZwvBq6bB+eUzWv5/hm
	jNZj7nLrUOq+j2Lzqzv/rOJ2UGI/z9GcmZgz/XiEP6GOdyjT3zt14JL/Dce6jSLB9NZBdexwmCy
	6d7gFqh77zRYBnGlZW0lcQFwKAZ/i7mxOul9V1vCaIGrFointh2eE+aG+bIGX5E60PAxQ9V8EPu
	/vrSTj+zcIfiiQwkT5albi2eCx1BOit7y9lGbGIM71gb0+wrbpg+wtvmjNoHCW1OtUzQyFKCfXA
	3RUjr51hgOasfsGrVxenZprVRfUqPAKSEdgqS+FG+hkfdfCM/DQxz/hPkJ2GUufhsCmKIhlfMAj
	dVZOWgdJPsb7DjIBTV0yL6hJjoz+2LRFo5A4jfGBJDjCZ0+sYJOqXWiX4ZEbdoBjnNyb4s9R4bl
	oXfIRsd/X1WU0jueJyjKa52sFp1XX7+FtDUU+eXQq/OyfBFS4H6OpnRQrMex8UUR6IIS/ztiGOy
	Trhx54e5vp7t4SRnNM2b7HBaDIcUxPYxVZinQF5X71r+6CnMl1R8vAMgPPq/Ycf4B0y/OqKPhCB
	H2V1UTbnyF2MLl5jgzua2
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdcf88f4ccmr379666685e9.1.1798577884195;
        Tue, 29 Dec 2026 12:58:04 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm764391165e9.15.2026.12.29.12.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:58:03 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v8 0/6] Bluetooth: PA: Periodic advertising sockets
Date: Tue, 29 Dec 2026 21:57:47 +0100
Message-ID: <20261229205753.1380167-1-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Luiz,

this is v8 of the socket for periodic advertising [1], with the
new finding of Sashiko on v7. BTPROTO_PA, advertiser side only, plain
periodic advertising and Periodic Advertising with Responses (PAwR).
A socket is one train:

  bind()        controller and advertising SID
  setsockopt()  BT_PA_PARAMS, BT_PA_ADV_DATA
  connect()     to BDADDR_ANY: start the train
  sendmsg()     periodic advertising data, or with PAwR subevent data
  recvmsg()     with PAwR: subevent data requests, response reports
  close()       end the train

One train per controller, and nothing else advertises while it runs.
Suspend, power off, Set Low Energy off and a reset or the close of the
controller end it with an error on the socket.

Changes since v7:
 - The error of an ended train is set before the state of the socket:
   poll() could tell the end of the train while SO_ERROR was still 0.

Known limits, the first three as before this series:
 - If the disable of a pause is cancelled or times out, but the
   controller has run it, the sets stay disabled.
 - Set Advertising off which runs during a pause is undone at the
   resume: connect() fails with -EBUSY until it is sent again.
 - Advertising can stay paused, and connect() fails with -EBUSY then:
   after a discovery with privacy which ends by its timeout (the set of
   a running train stays disabled, unless an inquiry follows the scan),
   and after a reset or the close of the controller during such a pause.
 - After a power off between suspend and resume the controller still
   counts as suspended: connect() fails with -EBUSY until the next
   resume.
 - A train which the controller refuses to end, or whose end is
   cancelled, stays, without its socket, until the next suspend, power
   off, reset, Set Low Energy off or close of the controller; its set
   stays disabled after a pause.
 - With privacy on a controller without LL privacy, the set of a train
   keeps its address past the timeout, as an advertising instance does.
 - connect() does not look for periodic advertising which a closed BIG
   has left enabled on set 0x00: HCI_LE_PER_ADV is not cleared when the
   controller is reset or closed, so a check would refuse a train
   without a reason.
 - The SoftDevice Controller of Nordic refuses LE Set Address
   Resolution Enable during periodic advertising, which Core 6.3
   permits (Vol 4, Part E, 7.8.44): Start Discovery fails with Busy
   while a train runs, unless address resolution is off.

Set Advertising with a static address fails on set 0x00 without this
series as well; the fix is a patch of its own [2]. So is the fix for Set
Advertising which does not come back after a power off or a reset [3].

Tested with pa-tester, which I will send for BlueZ once the socket is
applied (until then two Read Exp Feature cases of mgmt-tester fail, as
the list has one more UUID), with the other testers, and on an nRF52840
with one and two advertising sets against an ESP32-C6.

[1] https://lore.kernel.org/linux-bluetooth/20261229103112.1236630-1-rolandschober1968@gmail.com/
[2] https://lore.kernel.org/linux-bluetooth/20261228081652.294075-1-rolandschober1968@gmail.com/
[3] https://lore.kernel.org/linux-bluetooth/20261228075744.257774-1-rolandschober1968@gmail.com/

Thanks,
Roland

Roland Schober (6):
  Bluetooth: hci: Add Periodic Advertising with Responses definitions
  Bluetooth: PA: Add periodic advertising sockets
  Bluetooth: Keep other advertising off the train of a PA socket
  Bluetooth: PA: Set the periodic advertising data with sendmsg()
  Bluetooth: PA: Add Periodic Advertising with Responses
  Bluetooth: MGMT: Add the PA socket experimental feature

 include/net/bluetooth/bluetooth.h |   80 +-
 include/net/bluetooth/hci.h       |   60 ++
 include/net/bluetooth/hci_core.h  |   14 +
 include/net/bluetooth/hci_sync.h  |    6 +
 include/net/bluetooth/pa.h        |   79 ++
 net/bluetooth/Makefile            |    2 +-
 net/bluetooth/af_bluetooth.c      |    4 +
 net/bluetooth/hci_conn.c          |    7 +
 net/bluetooth/hci_event.c         |   84 +-
 net/bluetooth/hci_sync.c          |  202 ++++-
 net/bluetooth/mgmt.c              |  176 +++-
 net/bluetooth/pa.c                | 1282 +++++++++++++++++++++++++++++
 12 files changed, 1979 insertions(+), 17 deletions(-)
 create mode 100644 include/net/bluetooth/pa.h
 create mode 100644 net/bluetooth/pa.c


base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.47.3

