Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620877;
	b=g5VHzfdFFYGSixaA7+/zxzVugVDVl8nkZJdXqNTiZHMgN1GiN8XiZuEhQdI7IMWjHJmh
	 mXioPDLTYiKWtY7kUP32rBwbw5uc+Sza/nDyoBt9pE8/bcwozNh3KAY2vWs5E+etleuyz
	 4IGADR+aXCQprBbTwgbGP4yCR4Y2hbw1/yQqiFwO/uYnnoOz9W98SJPSOizFgC3IDHDZk
	 clSCNSrAbLxYg8u6TypCmYMaETj0nDjNAweYgI+k0tgFxReqXMPXSIxQ0jTEfaVyNVa5v
	 tjciPK3BWlgVuydXISYAoBT2vNB1XhcNkuGwglvDswqCYsATI2IDreUuIOUyJVhqERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kRH1WX/9uMxKWE2J21OQs1aWFdzp/CNqbz3J14PjxFc=;
	b=HRqyEAIObrgRSX7gBIEq9MTVNOxeiY1ZQYttPSdBvxTRsKXlgfUF3OQSObyocC//nQRC
	 bOgnuzqnWvOoFBKbNr5oM1f6nSiymtjmNhGD+Bc5yXvXuhtagrn2GahfOP0ezP0Ty5Vkj
	 ZHSOQBvotDUBgexF6pxJFO3hQnYO6h114qMMwv5AKJuXmS938J8IF92BmcDV9Bg/0hiFu
	 YtS+y86ImHJnbqFwjcEbaQA8IjmX8Bxv9fqPjHEjS4Pggkgjk07OgYgAP1qH9goqOU7td
	 Cn+GNWBFfCotUwKXCn2rEem+5XKGWYGmqZVLkS1WiUOOh2eFlyQfWho6Qt+aGEsZ5jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIR0vqn9;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C348606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 08:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C348606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIR0vqn9
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf39370c4cso1987705e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 00:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620876; x=1799225676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kRH1WX/9uMxKWE2J21OQs1aWFdzp/CNqbz3J14PjxFc=;
        b=jIR0vqn9VjM8T2NzwDLfijrVBMuoz4/ld7mb44aR8nWLSfFj2IJM/qhNZsS+xOyYkz
         d4+bIrzBMq7LDj6Jgs95BcqbQ8YGVWP0+QAnpbrRMQ7/KZKDqZA8DczFLM34dpyPTx2F
         7bexEWs9HlZ1U54RPawK6FTkroVBHYUJwIjM4J3KGANU2GoRfgaAO7oqjK4GeCJcakIU
         uwj9819S0oB2x1kxjdL4RrqUTEhTPN0N45hGut0IAT95aHpkQoOPZCrHsNm5qBjurqVs
         LkBYaODLGdieDgtJ9FGGxERKNYhF5qOe+98uHafVePS8bS52wnhOI/l9dzOAnnDFARQa
         jZxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620876; x=1799225676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRH1WX/9uMxKWE2J21OQs1aWFdzp/CNqbz3J14PjxFc=;
        b=ntajdTzyfAw/M8MV/n/Hc0pF+vAX+GMIaNEvg8IGfBb7lCqUb1stFgJoaemB9rbYyg
         bHku1dh4YMKKeEXkD2mLVm+ORphnpfDK+jb51ZXWlKjPvi6oixlL5TdhQucF/+zVy9j9
         mtEi+bmpaWDo+62MBMN0QxCIpD1dqzIFHg3KNfd7WAnNzZ3QSx6QBGcJc6Qp2UpiXalB
         5S5UTUl8hl3kaUcMIi6AZq+yB91n9EO0Zft3lI0i2ZGKQkJWh+U0ZZ3/fwbKrSWGroaY
         pFoDw7eJB07w0upjHZXurNQk9ShmG6mGq3pics5oYwHGu5k4tu+YZpSc64bZuF8qLp8L
         MRsQ==
X-Gm-Message-State: AB4q+uGKCunYTNoHW9DyUsh20lzsmSIaoTD6r+dmacsy9I77LebimJrJ
	nOWzRr8hJJYARCvkO3sOjw63Yfw7V4Ij1ROOOcNOoUt9jTERecU67DZntoyJag==
X-Gm-Gg: AZFdTZe9UI58TiR6aOJpkhEyvMxxbTNQWs71LtJTQkSobZ96IOS/QSeAygQkR8RemEm
	bJoqQcfT90gCljZXvx/xhFy41ltz2e+ziKYULw8kGbV8IcQA1jHvHtaXeh7TQNebZIz2amdYYYe
	N2wI2AAgl6AVvDc3z07Vsp1LSTNvS0ifsBOtbrsuQvhIOFGe/P+caEoV1/Sy38o2Wpfa31W1b+u
	d5G6AQDH64uUwd8GyuorPAoaCXPd8vOAdXc7FbiTwW7BQd0/EYqMxVinpm7wmwNCzsm+UREMCUO
	Kx0T4qy5aFjsDt4sm+zsZtqb9QKHJFGNilZaAKZKAbNvkNIjFcwz8WkWUBbI22DLQlS16Cmbqrh
	PKJQeCTtwE/NdTlRPqUvYlzZrooZkpgF2Pe5z7SDjAke/Q/4XiY6rbaBfhmcdVuVeiyrAx980sA
	Er64JDAxWWLF4rjVvBkJ/bawpANNseZyMA0Yx6x/2Z2iTx3g20OcPRR9JC4Zqh+6z4ZbhuxmuPr
	HUxZWyXxBtkEEe/O3vdmXeG9ZiQ4e+uENml041MptP9fHrDlzoClvcAxdFQrNFnPaREi/rMdkpO
	z2tC8x7p2dXfuHxArScG58E1VoVoHmhZA3sFKAP7lxy2yLT+19bPVqW9of4luGIYhECUTgcyhHR
	FeMonoyXaEoF4pawll5rb
X-Received: by 2002:a5d:5d0d:0:b0:4f1:4171:251 with SMTP id ffacd0b85a97d-4f141710428mr35217889f8f.6.1798620875492;
        Wed, 30 Dec 2026 00:54:35 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm52831309f8f.13.2026.12.30.00.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:54:34 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v9 0/6] Bluetooth: PA: Periodic advertising sockets
Date: Wed, 30 Dec 2026 09:54:16 +0100
Message-ID: <20261230085422.1462650-1-rolandschober1968@gmail.com>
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

this is v9 of the socket for periodic advertising [1], with the
new finding of Sashiko on v8. BTPROTO_PA, advertiser side only, plain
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

Changes since v8:
 - An LE connection attempt as peripheral which is queued behind the
   start of a train is refused: the timeout of its directed advertising
   disabled the set of the train.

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

[1] https://lore.kernel.org/linux-bluetooth/20261229205753.1380167-1-rolandschober1968@gmail.com/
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
 net/bluetooth/hci_sync.c          |  213 ++++-
 net/bluetooth/mgmt.c              |  176 +++-
 net/bluetooth/pa.c                | 1282 +++++++++++++++++++++++++++++
 12 files changed, 1986 insertions(+), 21 deletions(-)
 create mode 100644 include/net/bluetooth/pa.h
 create mode 100644 net/bluetooth/pa.c


base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.47.3

