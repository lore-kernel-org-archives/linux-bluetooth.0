Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029629;
	b=ZnekOs3zW/CBPzZ6CHnMls2+Euh5VhAV3PTRPHAKxOyPrGsCytJGRo88UQEs1Ww7WK+/
	 tdogP36aqMUv1HeUV2NJlYj9XUucKw2q/JN+XKat3oxxSult/D14o/ppBPUCm5rksKM6h
	 SpX1fjzmqriGP8HrDIVdW7AVZ/gKOriUiJHPZKQDRRtKSNpacQC1qtOdgY7Ovpf1nJTfd
	 2LscOtM9YK4rYGX3uiZxNRWQAfnN/m96/1tfLs/oLu0DFN2nC/zVVfPEIuqxiDZkxz1g/
	 P5KRwf9Tu2DsoyDMrqu+72Gg0mUEVmIZK0osp7+/0dlO7PQBqpCSAs/6biKsOsgWgJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w2qh4mZ1oWodVp55i+aO2yPagwTu1bcd3McsjB6oc08=;
	b=e+eaT/Cu2meWK7D0oQfA++sv2ubItpTzsNRCt3Y2kpHxFP0XndFeQKknqyC3cu1kMlv7
	 1sLHOQDoNYz7yLMPIrZKRhPnQWH1sheGgUU/Rcnp4U+GH6uQZd0W1G8S1ruQLRa+Hf0tV
	 43JQVFhGHMcUU1u19iYXOpCUV+OxRxNDN1MBJ7prwwphx/RKyBF+XUXVJB6jISxNN3XUz
	 lYlOfcfNiw1RwaGDCUqJwpyArc8pd6NgB0UpHWghghp281JIXSUzS0NRHbbMfsxLjG1Jv
	 8TxppocdE3wBoxvP1us82sXI4O8RGZZkt/bWfA5An8Cr9KHv2BB3Gqhi0MVzSqEXRvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ch4/ikY7";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21771606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21771606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ch4/ikY7
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1378581f6so102893f8f.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 04:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029627; x=1798634427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w2qh4mZ1oWodVp55i+aO2yPagwTu1bcd3McsjB6oc08=;
        b=ch4/ikY7eVDMbvFr0l6a5qHzdMgJfnosSA82+BPtZOEVCgTLXHrEm7H+gxrAJZT7FD
         DmxbBB9h65lm0UN7zrGH/9C94TR3huS0N6w83eaUjcednjKxyia0bmBNRMQ3dmoKLSef
         junirf6sPUAbCBzWthrZzFyUsD2kyGG6tziYrxqsd8vK8GLbHbvCiDI4yAWF+GpnRc4d
         SMUAZti61YinX+aCLUb+noJ5DkRyxXyRVpv0jN/qxfHUqth7Zx0ToC4A14Fo+CiH5e0A
         Sb3Kc3vlSG3K02T4ABdzH/9q9be5WvWObAc2u4E0nBDBSgJ0axdXL/e2HlZE9QZ44oYn
         i+YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029627; x=1798634427;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w2qh4mZ1oWodVp55i+aO2yPagwTu1bcd3McsjB6oc08=;
        b=Gfo5/vFA/8u5qa/TCHzsz4ysKgsdZTYAUTSOHp1hP0WIMduyKqQcjVoDLpiYwBhQn7
         x24P1cokv6pDtV2DqQuLkJI9MF1F9FeoTQk9gnsFziFliDICxmz3kzxIDqLvActUU4sF
         DYI4NM+QraDkDz7lYPss6UG+8qv16Ablq4axcMs9WJqG7HWUHzNISkarOiC68MZt5A7D
         vZss6Wjycq+uv9Pvolp/ytqIwhBk8WduvhAJ1aaloZuvMEfJabpiif8xpJKqCacxMzM4
         aXqYZvi45xjgG0FV+W5OtZzZQgP+wUFbU/sZ5t/HmuB9SwiSZaKjhydwNiO5g8oy45PE
         7Y5w==
X-Gm-Message-State: AB4q+uHx/55ViU/Dv2F1GiHpxPTEcRTw7QZDp//YE9DzL0Mm4cHr0Nva
	cTHvwNu9c1KRS+iICbTgszeTLO7gMgSZZE9T8oB8fnVCv+OxRfpnlyDjqfLm250P
X-Gm-Gg: AZFdTZfJxNWrmemlK1VumiNQAybSo6CpullLY7OXpGWDYTO+fdf2YA5Aknzz6Z5pEVi
	aMyhdwNe19dDUlvzBGSZOYPZe51HF/z95icre1Q609B78tQ019TmY+gMfLeNvNEfROtx5J/nZm/
	XV5CjuSpGMWPjUbO5F4IIsTUIYsPyys5RLCg8Zv4SwNp66MpMGV24Ve94ZRtPh4czoPyJ50vKBm
	3WvjCf9Lo9nn4ableFN6bnAfib2utYrMOs2+EuAGiln21P8aR8Cvy1QfhtnwkOKGK+GenL0f1uh
	jQ+379IbNcCmCnA7xXNDflfuqQQ1m13DTJeF6UBAiWKdbKWtgzou76n27Rs9eR3KdGFJBeaqmTM
	oKf2NpyGWzDn2Mi5kSYJPG33+zOcd4Bc35a3wz7O3hCijaBflNqL7jm6fBXIjxkuYY/r01qXUmu
	wPxDhw4gwFfBd9eFOapDl3BXJ+YBAkXRe/r3B0o3FaVstjudPMNrpSEVSSVTE0ZPItP9qExUDss
	+7DZm7NviMuu87/gkjvsoa03wdulEwUf01TrKDy2HzYxD+Csak6075xbFBI3yDYfefG4aLj+/Z7
	jNjIpTc/Yi6CmAmFklEHDev2ys3pUaIZtloRDyj7YsCA+2Bs0RpQM9lFjPPrEraJIethlpkMUxa
	PZ+Pejy574+HIk/Lj7u0I
X-Received: by 2002:a5d:5d0d:0:b0:4f1:4171:251 with SMTP id ffacd0b85a97d-4f141710428mr3793352f8f.6.1798029627227;
        Wed, 23 Dec 2026 04:40:27 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:c900:ec0f:ed9a:49d5:69e7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm5732930f8f.0.2026.12.23.04.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:40:26 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v2 0/6] Bluetooth: PA: Periodic advertising sockets
Date: Wed, 23 Dec 2026 13:40:14 +0100
Message-ID: <20261223124020.355308-1-rolandschober1968@gmail.com>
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

this is v2 of the socket for periodic advertising [1], with the
findings of Sashiko on v1. BTPROTO_PA, advertiser side only, plain
periodic advertising and Periodic Advertising with Responses (PAwR).
A socket is one train:

  bind()        controller and advertising SID
  setsockopt()  BT_PA_PARAMS, BT_PA_ADV_DATA
  connect()     to BDADDR_ANY: start the train
  sendmsg()     periodic advertising data, or with PAwR subevent data
  recvmsg()     with PAwR: subevent data requests, response reports
  close()       end the train

One train per controller, and nothing else advertises while it runs.
Suspend, power off, Set Low Energy off and the close of the controller
end it with an error on the socket.

 1    The fix sent on 27 November [2].
 2    The HCI definitions of PAwR.
 3    The socket: start and end of a train.
 4    The exclusion of other advertising while a train runs.
 5    sendmsg() for the periodic advertising data.
 6    PAwR.

Changes since v1:
 - The train has no PA_LINK anymore, and patch 3 of v1, a PA_LINK
   without ISO buffers, is gone. Through the connection the end of a
   train was queued, and ran after the controller was suspended or
   closed. Suspend, power off, Set Low Energy off and the close of the
   controller now end the train themselves, before they go on.
 - The advertising set of the train is added when the start runs,
   after what was queued before connect(). A queued mesh transmission
   keeps a train off as well.
 - The stack does not restart advertising next to a train after a
   disconnection, a scan or Set Connectable, and a disconnection does
   not make another instance the current one. A set which cannot be
   resumed ends the train.
 - sendmsg() queues one message of a socket at a time and reads the
   number of subevents once. Without subevents, recvmsg() fails with
   -EOPNOTSUPP instead of blocking.
 - struct bt_pa_params has a reserved octet instead of padding. The
   fields of the subevents are 0 without subevents.
 - On a controller with one advertising set, the start writes the data
   of the set even if the socket has none.
 - Patch 1 disables periodic advertising before the set, and for any
   number of sets.
 - Set Experimental Feature reports a failed registration.

Tested with pa-tester, a BlueZ tester which I will send once the
socket is applied; until then, two Read Exp Feature cases of
mgmt-tester fail, as the list has one more UUID. Also tested with the
other testers, with a simulated Nordic controller, and with an
nRF52840 as the controller and an ESP32-C6 as the PAwR responder.

[1] https://lore.kernel.org/linux-bluetooth/20261222140718.653612-1-rolandschober1968@gmail.com/
[2] https://lore.kernel.org/linux-bluetooth/20261127213437.121157-1-rolandschober1968@gmail.com/

Thanks,
Roland

Roland Schober (6):
  Bluetooth: hci_sync: Disable PA before removing an advertising set
  Bluetooth: hci: Add Periodic Advertising with Responses definitions
  Bluetooth: PA: Add periodic advertising sockets
  Bluetooth: Keep other advertising off the train of a PA socket
  Bluetooth: PA: Set the periodic advertising data with sendmsg()
  Bluetooth: PA: Add Periodic Advertising with Responses

 include/net/bluetooth/bluetooth.h |  37 +-
 include/net/bluetooth/hci.h       |  59 ++
 include/net/bluetooth/hci_core.h  |  13 +
 include/net/bluetooth/hci_sync.h  |   6 +
 include/net/bluetooth/pa.h        |  59 ++
 net/bluetooth/Makefile            |   2 +-
 net/bluetooth/af_bluetooth.c      |   4 +
 net/bluetooth/hci_conn.c          |   7 +
 net/bluetooth/hci_event.c         |  68 ++-
 net/bluetooth/hci_sync.c          | 144 ++++-
 net/bluetooth/mgmt.c              | 107 +++-
 net/bluetooth/pa.c                | 939 ++++++++++++++++++++++++++++++
 12 files changed, 1427 insertions(+), 18 deletions(-)
 create mode 100644 include/net/bluetooth/pa.h
 create mode 100644 net/bluetooth/pa.c

-- 
2.47.3

