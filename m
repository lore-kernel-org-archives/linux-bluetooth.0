Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523472;
	b=DyzdWyXkYrpcIhKeuDm42z7SFENQSpWzdsWg9uptOivG81qwsK7eMA5B4CiXw4iIrOWF
	 isxrUdb73LxwTVDZ0+xACqdpIvc9KYRa70FB2Pee/xSJcnwCx6IWrVyK/rzsUBYpF/rvX
	 +RH+aKLULQZNO0g29jtEuivaoyEWRsvbzjlWIlVM8BQAB+kYzP0NN0Oob1r2cTRhmNglg
	 11Jjank9WQmqIVL+z5HAFBhurI5zjPN06et4xI8zuN0SYS0gbQma88m5UTT/Nk3/u/r65
	 TJStDBOek7LewW1MWNwAlR3/thbSViNb6AXjuRGNaFMe1YqobYrvmSpgzMeT4Q5nfsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vMyJJmsO9oHuGpdMVGqPDl0wAj3aTL1VY0+X4U2Qje8=;
	b=KFBq8MmxhIWnNgPWNomm93nzk9vgjOuyUbHtu2mP0VUud7NzWMMnvTi5QhDE1dOYr8LF
	 tiZSxKcye74I3KOSPFuWhnpEoAsYK5TTDjNKDBMrN/cs7dJ1ym8u3TLlTUOB+YCn8BovF
	 9IyjLYMVl4E075GEy2EJ/OqljuACdE2Yh3lkGfqZSnQa+cNkhmot2PdKg/6ogsbm58rP3
	 WT9FpP3N9+LQrlYOnmRVVDkwL9391rMKhS1VbqOOT2vZY0HA7VXvabG4b+wp0gKg6UzgA
	 PUUNIInxNDid7gR1eNtvbe3ov3CbZD+TvOZjU/g9kgfcQtDSTNuwss6cm2dSueIYMcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DtW7qWi;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40546606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 05:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40546606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DtW7qWi
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f16c7562e9so82321f8f.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 21:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523470; x=1799128270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMyJJmsO9oHuGpdMVGqPDl0wAj3aTL1VY0+X4U2Qje8=;
        b=0DtW7qWiDuHVAokdnkPD8cabiwI0OaETTtTa0Mgr/ERU3TArDNHBf2rKNc2pNZZ1Dt
         UNMEi7V+MYtlyXeNWQO8sxOhpj6wXqNxOgJOlQSVcugAwY3M7KAoKZHpAuDKI2IjwsOG
         5IMLxcniXeiF3GA38R5w7ldNV50llOU+yVm+e/g6V1qY4kWSM2NkDQiRXqjcOyS1XVEY
         qHSqD3pqurQO+jyTbpZHWZq1n6UIqLgCbFIDw0VG7nddUy92PEmHcoMHHU7rsYlWQLqO
         rIkhbK43Ci5O0yDHc0A1yfMLLdVf2Vc6RAFqz5vIWwpFyND/KFwYCXlt4XZFKJjLUKs6
         Mcyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523470; x=1799128270;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vMyJJmsO9oHuGpdMVGqPDl0wAj3aTL1VY0+X4U2Qje8=;
        b=KuQ02r1uSSHR06mBYDlaxF7l3w824aZBeYJ4j5oiwf4+eUgaeOChYxXx8l4prbl5Sk
         OA1+I4KPzWr8HbR9hWOlgi/WC1ngtWBejg85L/37bN2y4rdo3lVk/3ecMz4fvjCZOe3d
         XT+tF4X4xxEeZAZx2+Yp1wlu05BhMgaAXk2Nk964EJECBX2rVicKBk7YJE1+9L61ASSB
         RHiqOyz5qxHbkzOhrNKts7iXboJL6F/fBkrB2q2wrySExL/CJEEbln2XMLwYLONhbOc6
         +WMtV4dLwysR4j6yj1cSt7a/7t1RimTEusZ5WcpdSBM+PeWw4PXjBf7DLyn91C7K3yvp
         Datw==
X-Gm-Message-State: AB4q+uFq3r5snpUuXyoHwOycmwnMtF91mkHKgKMp6Z617FdYgtAOh+iT
	9KstcJ8CVS1GBhsdJnNaWzUT1gsBEtBMP2zTLtMRNSbdy8quNmzAPQQjeRdeTA==
X-Gm-Gg: AZFdTZdvzBKSUQF4F/eyt3/iy5x6ahR5MwHDva30E6iSgw6ZaSZt6KqHGVzywyaDNu8
	JrLn46k8oVTGDJSQQkyODCi126fRTN09LxA7WCL3g9f/M9EHy7skXYaLjifJ5K6zF/JOG+JNEIT
	UeCWgHuEQUtyxzme7IQo0IPkcMYnp4W0kU8NnYSseIsp6oQPzvDIc4dDdpzGDRiWwC+ug0BJ7jP
	mLQKV5UQD6Q4g38U09DB1piUmQyDvxC2ozzgp1oTd222VEjMU5vEXnJIFGtIff73Dl0a1qw1Lc2
	C/zqVv4aT4jzVgzYnyPsDMmcnhNyxXEMZDuYnt+rlOCRwFpQhaMHVsO+lIa3rOOT9ncX5nbU0mv
	pNEy1/0Xoe9odpn1tFxwmK8tRla6xqcsz8xis1MF3BRpfn5+TB7w6MUQH5oP3soBQJllx858sha
	JbCX5L0NlGNt8zMQzMX1zch1UTCj/hnyQtpL3+PsgrxYVI67uSymSAGxBAc7xGZ7Ln95zfkl2Go
	U1eAGqkkUefa2gu+NNO50kpWxsHcgCAhHMjlIZIWA/fyh4U24fiUVrUBmPZATAdLf/EY35vfc53
	3EfMcoKjeVadmLR1te3++6EKDV2ZFwfy6xVwVYE/tJXjlBvr1ut18T1GWVAPQziWMeNZlRdpt3E
	=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr246231865e9.1.1798523470324;
        Mon, 28 Dec 2026 21:51:10 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm530955335e9.4.2026.12.28.21.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:51:10 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v6 0/6] Bluetooth: PA: Periodic advertising sockets
Date: Tue, 29 Dec 2026 06:50:54 +0100
Message-ID: <20261229055100.922426-1-rolandschober1968@gmail.com>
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

this is v6 of the socket for periodic advertising [1], with the
findings of Sashiko on v5. BTPROTO_PA, advertiser side only, plain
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

Changes since v5:
 - A reset of the controller which is handled while an enable command
   of the train times out left the set marked as enabled: the train
   could not be removed, and the next connect() failed with -EBUSY.
   HCI_LE_PA_TRAIN_LOST is set from the reset until the train is freed.
 - The instance of a train is hidden from MGMT: Read Advertising
   Features does not list it, and no Advertising Removed is sent for
   it.
 - sendmsg() looks at the state of the socket again after its wait.
 - Subevent data without response slots is not refused for its first
   response slot.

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
 - If the controller terminates the advertising set of a train by
   itself, for which the Core gives no reason, the socket is not told.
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

[1] https://lore.kernel.org/linux-bluetooth/20261228122322.541639-1-rolandschober1968@gmail.com/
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

 include/net/bluetooth/bluetooth.h |   68 +-
 include/net/bluetooth/hci.h       |   60 ++
 include/net/bluetooth/hci_core.h  |   14 +
 include/net/bluetooth/hci_sync.h  |    6 +
 include/net/bluetooth/pa.h        |   66 ++
 net/bluetooth/Makefile            |    2 +-
 net/bluetooth/af_bluetooth.c      |    4 +
 net/bluetooth/hci_conn.c          |    7 +
 net/bluetooth/hci_event.c         |   76 +-
 net/bluetooth/hci_sync.c          |  201 ++++-
 net/bluetooth/mgmt.c              |  176 +++-
 net/bluetooth/pa.c                | 1238 +++++++++++++++++++++++++++++
 12 files changed, 1902 insertions(+), 16 deletions(-)
 create mode 100644 include/net/bluetooth/pa.h
 create mode 100644 net/bluetooth/pa.c


base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.47.3

