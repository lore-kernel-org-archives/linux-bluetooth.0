Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798200948;
	b=w8BJEhwe7me+u1rDJv6GZNx9lBW0S58TmCgH41OzGBS3R40jF7oFHpYy1RYx2ycWA2H+
	 YEipkhiY0hwS+0Y8FNLf3uUTSQ9v5D+v4dK1dsLJhNl53K+RoikgpB98caocvD5sJbdxQ
	 4kF3E5vDx9mraUVQserfgI0UNfwegkqisWBdcuEMKavU99MP67pGS0QQ9u4dXoAdqh4Ln
	 lM/ZRooSIYvYjjbxyo9GsAf8hJQIC9cOpX13DMaZphD9QRcqQvb/z4POzbfKMShIzFXzo
	 z3jn32COSzjPRkjeOp4Uu8PRrCGf4n3qjcnMwKyNSQr8aymY+i1R+m0EluC8CFa3b+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798200948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gpKhOjRPJ4OmKktBW4n4fbgpw8YszOJ662SNcojccMo=;
	b=Tz08ZxRAYtUWtRP/Kmsxc46aqITksk7zCuDXz9vJw5ZlOSyytvp+pZvcz3XWgFOhvSWY
	 VL1NHj46OL1BhGHTwlKSkyYePCIjyW0FiO3tTXoUQExB05vumpAcnkhz8PkWtMBFfq7RA
	 1mNeLjQSFay+4YX9Y8uE2OpMQynuCeKjWW7PhzBApp21uKAx9pUS/JxFrQ3kasK0Qys8Y
	 RPQ+yiEPVU5kUJM5wZ/Awy3mbDpPeW31zbUy3uE5yMP5UdwBfWZetuJC6Qn4bTwN7IttL
	 0hbDDzEakt0bLxZXG8xvdghwUOGVswtrgYyeyV1Y7Wq8PdZ/txVeVkelGQL4xqf0r4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkoTBy7a;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73FC606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 12:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B73FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkoTBy7a
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efa726c156so351826f8f.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 04:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798200946; x=1798805746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gpKhOjRPJ4OmKktBW4n4fbgpw8YszOJ662SNcojccMo=;
        b=hkoTBy7aE2ndoqnyj9fEWgBVZ4rz4xlCZlAISedOV7gKG3GmfGZM75IFbImiETeYMv
         U/RWy/s0xV/cwIF2tvz7xF/nupCZ7zLYSZ1CNKd8xs2UXrMzOtsccBEKygGEdNyV+FTJ
         ZBQpVVxg4OC1KYKefcBp9ZZ4cfCM4/2Sv8oRALif1te41rBsn51mXlxXaqrM12z36lN/
         aBxk1AwCqEEEWGNVSynA34BAmyhkVTwHPfLBwTyyMqIcwB7KoH2ImxJvb3neiieCVp9E
         g2F646H1W1R5TfySt0VagBZ8nkyTazHbK5w7PLa/RqqO3RXa6fMKTsgqX70Zi8LuVJMy
         hZSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798200946; x=1798805746;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gpKhOjRPJ4OmKktBW4n4fbgpw8YszOJ662SNcojccMo=;
        b=A64beY8LySPmo3JCNV/QbNHylO9h6D8DxEis25sT1r4QjRrqaMZVCYejLnq4xiJkvJ
         Ppe9BSwVGBZlCMHrC/HFZALzdfmH6dnc0ubmoaWuZ0KtDu2xTlImvm6d7Mint0rfKOqU
         IhnmhVQXRxsJCM0eJjEUCmcJhupfS53MI7OB1jg+StbkIl65mrFYpcrEYK/iOHXt5TNG
         +ykECny98SpglYxOFFrV+/fVKZwY3fhGsSAdeIsVM7vfrhsBP8MFF92vDyFUIYLag1TM
         VtldHXPkSGUHpX4ErMJ/+nAjU2L/+iPzOPS5K/mqSI9V4ujmtLBvSVpghVZLifrk389L
         hLfg==
X-Gm-Message-State: AB4q+uHqUhZv8lOoFPiyY87kPOw0wemozPzxFCjy0Z70N8teA+4QgGyB
	5UP+NBqd2vmVJ+cgEid1J4oCS0xSMJsWlP1+xzVlrS+Zw6oolX8w1DwxqmGrF68V
X-Gm-Gg: AZFdTZfX5iVAxxnjNlirbcAqHbpoMzqj2jjVtK4ZVYZTFapIURrbyJ3HwWVgcSnaiJm
	qpO9vlcVl8NqnMWqaFan/TqcYvs3RAjDm3GI1WE322pEToQS3VZjfzDuZOIQ5PXrh7sx8+1wcPR
	+8gAZmVBQQddIW0cNkDT0msZdkuETc6y6Yj7ajs4Y8jGnQUjlw/lM8T+wIZBPDhB7GGZz+2eEBV
	ipLe7JdFodrbgh21tr9sRmCqt5C03kjTHHUvkg8rjNPoYq8Ceq51tOWyXJ6d6c1CSTHmQ+0lbzy
	r7tSi0bPcIrOVaW0rgdEQhU14udloaljr/m1TCkwTzFseiwkCzu/5x/C/Xs6rB2fOs9GKq2+d4K
	SO3e2Y1f393ZepmtojfwDScJbd+ViGq7lrCZ4eovjEadAIGumeH5iQ73gvHrHRb3HxIOSAyuv8Q
	m0sEMFGItfr8RTJOPWk1SyqwlY+MT+EQ5Plohs59dEfQPf708KIRoo5Z8FpKNFuUQVI1IV3JlNX
	QtQOUqQHdRU3W9bDjjxbdE1/RXASpzK6czBAzxy9MkRaaaJu/g2407UVgfcT96o93dim7tND3FI
	F5tg8Uty/3dF0eFMqenKknrcZT8FvrTYBmGuHwsand78+a6Dv9xfEKdmrJRMZuW49lcIQ21zZOc
	=
X-Received: by 2002:a05:6000:144e:b0:4eb:6b22:7a05 with SMTP id ffacd0b85a97d-4effb74fc8fmr21693241f8f.0.1798200945746;
        Fri, 25 Dec 2026 04:15:45 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a3:5600:2d9e:cf0d:4543:2d54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm38907580f8f.58.2026.12.25.04.15.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:15:45 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v3 0/7] Bluetooth: PA: Periodic advertising sockets
Date: Fri, 25 Dec 2026 13:15:26 +0100
Message-ID: <20261225121533.2049115-1-rolandschober1968@gmail.com>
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

this is v3 of the socket for periodic advertising [1], with the
findings of Sashiko on v2. BTPROTO_PA, advertiser side only, plain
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

Changes since v2:
 - Patch 1, sent on 27 November [2], also covers a BIG on advertising
   set 0x00.
 - Patch 2 is new: a pause of the advertising which is cancelled or
   times out could leave the sets disabled for good. Found with
   pa-tester, which now fails every HCI command of a train once:
   refused, not answered or cancelled.
 - connect() needs CAP_NET_ADMIN, as a train keeps all other
   advertising off its controller. It fails with -EBUSY while
   advertising is paused.
 - connect() and setsockopt() check their arguments more strictly.
 - Periodic advertising is enabled before the advertising set, so the
   first packet points to the train. An ESP32-C6, which filters
   duplicates, missed 13 of 40 trains of an nRF52840 before, none now.
 - A command of the start which the abort of a CIS cancels fails
   connect() at once. What it may have enabled is disabled again.
 - Suspend, power off and the close of the controller also end a train
   whose socket was closed just before. A late removal leaves an
   instance of MGMT alone.
 - Patch 5 has one check, pa_train_keeps(), where a set is set up, gets
   its data or is enabled, in place of one in each path.
 - A train is not kept off by Set Advertising which a connection has
   ended, and not ended by a failed resume of another set.
 - recvmsg() fails with -ENOTCONN until the train has started.
 - It is documented that close() drops a message which is still queued,
   as Kazem Firouzmandi has seen it with v2 [3].

Known limits:
 - If the controller refuses to end a train, the train stays without
   its socket until the next suspend or power off, or a failed resume.
 - connect() fails with -EBUSY while advertising is paused, also if
   the pause has only disabled the set of a train closed since.
 - A train which starts between the suspend notifier and the freeze of
   the tasks runs through the suspend, as the advertising of MGMT does.
 - If another thread reads the error of a failed start, connect() waits
   for its timeout, as on the other Bluetooth sockets.
 - Power off does not terminate a BIG before it clears the advertising
   sets, as before this series; the controller of Zephyr refuses that.
 - The SoftDevice Controller of Nordic (nRF Connect SDK 3.4.2) refuses
   two commands which Core 6.3 (Vol 4, Part E) permits. LE Set Address
   Resolution Enable during periodic advertising (7.8.44): Start
   Discovery fails with Busy while a train runs, unless address
   resolution is off. LE Set Extended Advertising Enable for a set
   which is enabled (7.8.56): patch 2 repeats the disable instead.

Tested with pa-tester, a BlueZ tester which I will send once the
socket is applied; until then, two Read Exp Feature cases of
mgmt-tester fail, as the list has one more UUID. Also tested with the
other testers, and on an nRF52840 with an ESP32-C6 as the responder.

[1] https://lore.kernel.org/linux-bluetooth/20261223124020.355308-1-rolandschober1968@gmail.com/
[2] https://lore.kernel.org/linux-bluetooth/20261127213437.121157-1-rolandschober1968@gmail.com/
[3] https://lore.kernel.org/linux-bluetooth/CAMuMMbpn1oqRLYhUu19zNbzrhVktp5Yjp6xrNcXR31S7yD+qAg@mail.gmail.com/

Thanks,
Roland

Roland Schober (7):
  Bluetooth: hci_sync: Disable PA before removing an advertising set
  Bluetooth: hci_sync: Repeat a pause with an unknown result
  Bluetooth: hci: Add Periodic Advertising with Responses definitions
  Bluetooth: PA: Add periodic advertising sockets
  Bluetooth: Keep other advertising off the train of a PA socket
  Bluetooth: PA: Set the periodic advertising data with sendmsg()
  Bluetooth: PA: Add Periodic Advertising with Responses

 include/net/bluetooth/bluetooth.h |   57 +-
 include/net/bluetooth/hci.h       |   60 ++
 include/net/bluetooth/hci_core.h  |   14 +
 include/net/bluetooth/hci_sync.h  |    6 +
 include/net/bluetooth/pa.h        |   59 ++
 net/bluetooth/Makefile            |    2 +-
 net/bluetooth/af_bluetooth.c      |    4 +
 net/bluetooth/hci_conn.c          |    7 +
 net/bluetooth/hci_event.c         |   59 ++
 net/bluetooth/hci_sync.c          |  235 ++++++-
 net/bluetooth/mgmt.c              |  106 ++-
 net/bluetooth/pa.c                | 1096 +++++++++++++++++++++++++++++
 12 files changed, 1689 insertions(+), 16 deletions(-)
 create mode 100644 include/net/bluetooth/pa.h
 create mode 100644 net/bluetooth/pa.c

-- 
2.47.3

