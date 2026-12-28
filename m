Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460619;
	b=2sOM/CKp64PxUTUcuo1nyJ64T486PNuk6hV20L02v89A9L4Ac/cUJKdeuatJ5HhGQ3pb
	 k8aXoGQhhdGbrMuj9rMhgzIe/xhCtOkrxKqK0g60WPOPdWqgBVKhJgknOL8b223hRooTH
	 4Fl+jdih9hs6xWVXHVxujSZCEySXOa1phULGOdA2D+Y45b5S35Ea6FM3rHuPQAqPk5R92
	 ayu2F9hbI4pqx8qc8t/GuPL+lfKkN/UmSqGn7YmwuNp6JHqhIvcsh9HyqrUa86OT5gw3g
	 urzXxMC22X7twcwB+XeraySdsDey5EMq0Ldd+ZkmxWAcxz3kb/Ji5GfjchgSvNIAnnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ymTSIFZsLRrExwNq7eHQ6zGnyae6+wZaHSNhX0lizFk=;
	b=VtUHfmQ2QQaeVUx3wDVgkUT6I5/8nJHvVhPg1Wp2+4XADg0LXXcuCBRz6+TfpInU10R9
	 v/CtQpyfNqNQpGdd6904thBM2UlP3Tp1mulUSLIaIOE5hBE4Xe2abQvtyUi7//mCY4SrZ
	 ztfmJ+FFqq3/WzXTJQHjvcBPTMwfqYe8qm0clR0X3IsT/xuxYS/lWJ1BDIXt3NAjt+mdQ
	 GP3YvPDQu2XGMcZhkgG3T8ZHCwCj1i6x44jQdaaGotTe2rjV/WODzLWhKitnJGZlYjwPd
	 6U80EXPyUW4L/NDGWxyLvll41w8GPF5/71SbmLQyqwrRrmTloDYj2cxGFtC6M/mdyxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrnGZcC5;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0739606A683
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 12:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0739606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrnGZcC5
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso2851115e9.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 04:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460617; x=1799065417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ymTSIFZsLRrExwNq7eHQ6zGnyae6+wZaHSNhX0lizFk=;
        b=nrnGZcC5y79l3wbGt23TkWT4NcqgYr0wHxQijgMLIZP1uS9RfH637DfVgR7b2eXjFz
         yRP8rlqt11+JoD6odFLhW/kAegcZ55ea31v6rznrq6ospFpsbHf3Y5XsgQpwO6nKKYH6
         E0lbaXLVN6KnBT6B+d+NtUiHCrnyFB3OjDSqizqZud2WH6deieviqVLjooUA+03uxVn8
         Eojo5IyevhuEyupvhuNwPB3o3OcFlGvTlWtyO1DAh2/3n4DQSa+p0NPsbczguW9SAmWi
         V6k8Gq1QrGN5zmiI7FFP2iASKeAG99k7yyVqRzo37VwlBGLa/DdESTxrfonTh5MKVDUB
         uDJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460617; x=1799065417;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymTSIFZsLRrExwNq7eHQ6zGnyae6+wZaHSNhX0lizFk=;
        b=W9e7vXnEBMCy/8HemtkTDJEzh9v8mCH61tkFeVkcxM8gG6jPKIA4u/gpkA8WykG5zb
         zYQv08DqlWtA+PIba0webUdHBt+8dgaDFWkMtwuqZPAVQfcVsgOW59pA9btBuKyNC6CK
         2+7wZssmtIVY8Zogz+3+O4ADafiz2+dT1B1tzBS8c1kJmiUt8dh9FMxFg+vYs06Ov0Q7
         kKP1FjzQym+Q7QVXJKJhVYVl7JfMVO9L+etRDNfpEDh56tt9o9uwlZFojpIiiOmt9teu
         sOvJ8+81yVDYz06NKfHTOaoY0Ql04188i3+8TY1zALOAZzi1XXv3KiaWZq6VdVWE0Yzh
         plmw==
X-Gm-Message-State: AB4q+uGnpKihr1mUKm5ZPNR2jl6YLtLhS6M6ll5U43XMZrg3o4Vfqreh
	DvDuobLMwZQ2rGm7o5cJbUm0M5zceH8menxztgW0fn7lxe77FIqt1uyiA3RS9A==
X-Gm-Gg: AZFdTZcC8WnJZkwkss2hH36oFgraqUWwLlieSzSnWaYM1u/AmGQPl9F+Md4f0x3S9Fq
	/5i5riPlOiV/G+hUFtFuun1h+LvjkkT3rDOo4nFdSrfW5yGKy6Iw9QJIDk+3OLbk2rUadvf8tYV
	Ge4B9UcWcBgF59ry7AxARcPcR3ka4syr71vx9f7hNQbmkrKhVnoM2ctSP+u9nrvH3SnTRezziWa
	Xdxehn/xL5Fh9mnftz1xdrLdRwuuTk3hx1nH4hIeHo94cRZOgVQIubKK83GOwYwEHQSgKXHTagH
	umK2hoHOYsqrFo4DjxmijE+eNPTD6dgMz3SXs9OzTpFYQjcXOAMnfzhr2ebyPAAjbUAMr9ufeH0
	xBYS+bYbgJnmdsHMAy6b9lsrhNhhrrNYOp61VC9WHcwVXJ58qENTDhLe9enmatoKdTaBJgQMqyz
	vQgno6+DehRvQ9gy/maZdoKtunK9Sm8qVQhazmoeyKr6JJEbj+nZXpR64K9g+SZv+ggga+DnUrP
	WXGHhR2DW6d4nuVHQj9tUoMSVVEZMZzpu3kusyXUEvc735AZr+dK74BYAIJVx9kNJaUnX3keEPJ
	h2yhHkZVdEEKjIVehV93Fxso7VhFwEmuybKijQJqsa64GYLA0QBsQQ3KQBKp8I9YR2G9h1kyMyi
	yrcZNi+IUj4QeUvkVs94=
X-Received: by 2002:a05:6000:1447:b0:4f1:5f1d:5611 with SMTP id ffacd0b85a97d-4f16cd7a3c6mr3242130f8f.3.1798460616986;
        Mon, 28 Dec 2026 04:23:36 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b399:800:cc48:2076:d2df:7277])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm32612754f8f.43.2026.12.28.04.23.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:23:36 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v5 0/6] Bluetooth: PA: Periodic advertising sockets
Date: Mon, 28 Dec 2026 13:23:16 +0100
Message-ID: <20261228122322.541639-1-rolandschober1968@gmail.com>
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

this is v5 of the socket for periodic advertising [1], with the
findings of Sashiko on v4. BTPROTO_PA, advertiser side only, plain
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

Changes since v4:
 - Dropped patch 1, which disabled periodic advertising before each
   removal of a set: Remove Advertising ended the train of a running
   BIG with it. The power off with a BIG fails again, as before this
   series; its fix will be a patch of its own.
 - Each reset of the controller ends a train, also from a raw HCI
   socket and at the end of the device under test mode.
 - The start of a train disables all advertising sets first: the
   controller may have one enabled which the stack does not know of.
   Where Set Advertising off has left set 0x00 enabled, connect()
   succeeds now; it could fail with -EBUSY.
 - connect() looks for directed advertising by its connection attempt:
   Set Low Energy off clears HCI_LE_ADV while the attempt goes on, and
   its timeout would disable the set of the train.
 - connect() returns when another thread has read the error of the
   failed start, and recvmsg() which does not wait returns -ENOTCONN
   once the train has ended, not -EAGAIN.
 - Subevent data requests and response reports are queued only for a
   connected socket.
 - With privacy, the set of a train is enabled again after the scan of
   a discovery on LE and BR/EDR which ends by its timeout, if the
   inquiry follows the scan. The set of a train which has no socket
   anymore is not enabled again.
 - A set whose enable command gets no answer counts as advertising, so
   that a discovery pauses it.
 - socket() needs CAP_NET_ADMIN, as connect() does.
 - A signal ends the wait of connect() with -EINTR, also without a
   timeout of the socket: a restarted connect() failed with -EBADFD
   although the train started.
 - Subevent data which the controller refuses is not logged as an
   error anymore.
 - The experimental feature is a patch of its own at the end, so that
   no socket can be created before the checks of patch 3.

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
 - A train which the controller refuses to end stays, without its
   socket, until the next suspend, power off, reset, Set Low Energy
   off or close of the controller; its set stays disabled after a
   pause.
 - If the controller terminates the advertising set of a train by
   itself, for which the Core gives no reason, the socket is not told.
 - With privacy on a controller without LL privacy, the set of a train
   keeps its address past the timeout, as an advertising instance does.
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

[1] https://lore.kernel.org/linux-bluetooth/20261227102623.3485585-1-rolandschober1968@gmail.com/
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

 include/net/bluetooth/bluetooth.h |   63 +-
 include/net/bluetooth/hci.h       |   59 ++
 include/net/bluetooth/hci_core.h  |   14 +
 include/net/bluetooth/hci_sync.h  |    6 +
 include/net/bluetooth/pa.h        |   61 ++
 net/bluetooth/Makefile            |    2 +-
 net/bluetooth/af_bluetooth.c      |    4 +
 net/bluetooth/hci_conn.c          |    7 +
 net/bluetooth/hci_event.c         |   76 +-
 net/bluetooth/hci_sync.c          |  191 ++++-
 net/bluetooth/mgmt.c              |  163 +++-
 net/bluetooth/pa.c                | 1227 +++++++++++++++++++++++++++++
 12 files changed, 1858 insertions(+), 15 deletions(-)
 create mode 100644 include/net/bluetooth/pa.h
 create mode 100644 net/bluetooth/pa.c


base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.47.3

