Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540284;
	b=soCsOvq/UssfA8QpZRMJmriugfJi6V3gztrVqdm1CuSb43I8FVB7cWe0hZTcKkjr+cm7
	 QkOSnuKJeUYSwjmm3tc2dsWCmFTRF985QRfpOzrjA3GIgHoNC+Kt8GKypiX4VnpIqpJ99
	 BnBNDomq+jfHy6viAbshTmm62OvkH50dJg5DC3LormDDCglH+LAlF93VxpJQT5ad2BQEj
	 qLLp1c5OIp/o0vq/CbUI2eLXgktwxYjMnjhzinmIPKgTGn7w4As0dzPij4A417TojvTpv
	 hDW0dqbI3MrAvqtxve2JCtxsaXH233235J6PTxIq05S897T/nBHqVtqr7zigFojYDYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YjOq5br3xskJEkzqM/49waK0871E96foiDbTpLq4UVc=;
	b=bqdHRXYHnw/XlzJFdMCSFHFVwZJ1IUYAEN6ahk5DrjbqtG44WjQ4feOW2CvL88r6ZOhi
	 zsdh9ydApsnDxu+k0Jj6t5iPSxF5tOfY37XDlbaeF0ajeM02u+NjvhnsYrVgyT4dw96Fm
	 76Bg1MgMGx9xBDglsXNQ89x4v+CP9ZmiE1HCVOLnmmLG34S+AudUl+m0mvpElprSu+Kmi
	 UVNmea0kfE81u2XqWV9h/oJxRxF9jxNyphnhUAZXa/DfzibNNvL9jj8vHCNaRfP8k7XEl
	 6+nL9WbRxg6bjeuDibIXHX9pt+DoStd5axrO78f1wAaaM181P1mj4d5eciyFUUs8nNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRXImlyL;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F8F606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRXImlyL
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1378581f6so486182f8f.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 02:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798540282; x=1799145082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YjOq5br3xskJEkzqM/49waK0871E96foiDbTpLq4UVc=;
        b=bRXImlyLkUfoWABiH4xqrPpjjmpWPOhe1LtMIk4hFU/tD3vdjMdpoV8ALhmlu4zbb5
         tuJ2Xr1UyLH9/R9YScoA3SxuR3YhI+0q1f7yBLrNuH9q8vhRbXuI7AXY/wQPNIsnjtC3
         Z1djiZJrZUIUxgi5hdFjVZhP32yFZWpqowT8lOkkqU7465WE5K3P1TD9kEAlLADja1cl
         IESVat14zc+yIqn96OiqXa8chDUV01GQmK1k72uVljU1wIzhieNGw6pkD6ula7qCmtSL
         MAUUaIKWWfT2SG/n4vEoDmiD5qeeyLCAN8obDiRWJmx7GIG5q/8tmoWRZmQQJ/EhkYCS
         pu9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540282; x=1799145082;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjOq5br3xskJEkzqM/49waK0871E96foiDbTpLq4UVc=;
        b=Pq3M7+3HuCZL4dXms45vSaavvuos2Gg157G8EWZf37NPv5gsPXEnZugUGstU8Ef08z
         zUXEIEd0LxUmhmHaMBkUHQojEj+9v8sstu6HxQ+YkGlv5/voxI7cBWh62A0Dm29gstzL
         gMhirWK2ZOxWUCEIOuSZtaxZKdZ7w1kDEKZbVbmdE6q8C1mSD6ZgOOIAjca5A9Cj9mkQ
         WphvxUkb5+oHEee9wKfT2bDm0sQAVLafHJ9XlxB4qtBWV196xKu+Ee7YTyqS5QQOOAKo
         kGbb0prF7TBrdTZzK/cLf+5AxJh1d0ZgjYLGkv4YcDeWy59CPIB/g1zl3OqUSpmMRFsA
         E0mg==
X-Gm-Message-State: AB4q+uFDkAb/7Ks+KAVcLd/BFIVOHJp82B6yPeMQ0vmVwf+r7IMCZd6n
	lzo730qYJcZMWRlSmbNZLpmdoPMl/oIaU0u/3V0dgpRY9uVVTqDzm+UaI0nN+1bc
X-Gm-Gg: AZFdTZdt8SZKULDkqxFdDHNdhjQ+4QfsihKKcuGPwbiIVsmm4wAvBu/GgHCoiL/AvWJ
	bLb+NC9dGM2gTdPnTo63JWS7mDHqckyEjFXx7pVx/OW6Z9YkT1pciNJCVKSpkQV+A+zBpA84efW
	smKw6ms+kGTWbqcIm0uYXtxizjSakhLAnagMcz7fjCVPn1/PqUEMQR55npNsy81fe+ueBvUW47O
	u2wQDM+MXnTnuqoAILTcZEQTqscLCDyJH6cXXRCsAphfSOtx+FyN8sol7SJS3L7rnyJMJtohFpg
	lBWfgp8Ig8U9WjxFgZ+hVz/APsLGc70aIQ/b9KPIL3rpK9iAKmTvFEKl1jCbrQ6MeUbk2fz87JO
	oJTcitTBxLnoiwyAuC6PRkhe55nDE5or01/vKkszvYLTe2tSTyShlXx162qchDX0QPaGtlnceZY
	Hu7Ys0dtfZS06wkektCL2hS6LKFnwTbqmNGb5UcJ1EGbO942cWRP3gA9i+L+x8zaHPwYtqWXvAu
	S72EJ2qUVSsttUVhU2DugN8GWj652M1PmOIWJtiXlHQznyryZHGWSJc7KMsLDJZRkMKra0Z6aV9
	qIndNsDRhwBT9N6P0qR2q7UoIK5JhJbfrEF8iF/qs1osHPXezGvaX1H1kc+uvgw/cSfNe555K7E
	oJPj6nnVctSdmLexVpg/H
X-Received: by 2002:a05:6000:18a5:b0:4f1:5e7e:a9e4 with SMTP id ffacd0b85a97d-4f15e7eb26cmr20914313f8f.4.1798540281827;
        Tue, 29 Dec 2026 02:31:21 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm53568892f8f.31.2026.12.29.02.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:31:21 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v7 0/6] Bluetooth: PA: Periodic advertising sockets
Date: Tue, 29 Dec 2026 11:31:05 +0100
Message-ID: <20261229103112.1236630-1-rolandschober1968@gmail.com>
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

this is v7 of the socket for periodic advertising [1], with the
findings of Sashiko on v6. BTPROTO_PA, advertiser side only, plain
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

Changes since v6:
 - close() during the start: the start went on without the socket,
   with commands for a set which was not set up. It stops now.
 - The controller terminates the set of a train by itself: the train
   ends with an error on the socket, and its periodic advertising is
   disabled. This was a known limit.
 - sendmsg() gives the error of an ended train once, as ISO sockets
   do, and -ENOTCONN from then on.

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

[1] https://lore.kernel.org/linux-bluetooth/20261229055100.922426-1-rolandschober1968@gmail.com/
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
 net/bluetooth/pa.c                | 1276 +++++++++++++++++++++++++++++
 12 files changed, 1973 insertions(+), 17 deletions(-)
 create mode 100644 include/net/bluetooth/pa.h
 create mode 100644 net/bluetooth/pa.c


base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.47.3

