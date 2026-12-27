Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367198;
	b=y6WOpVigdxoR+ExIc1bUL9EZZYNyuCtAi+KsgW8r4KJmdH/dKazIJbafacHRHSXT0Xip
	 O4guM5pDXHuRXCGJC4+OpWFAjNAMAct56svzsetHGpLFwD/XG2jahL3fXL6YqVdVoNJDk
	 Ia1956UDeNHULzxrT9jm3+7qKF+Q+WRlybQkoBvslGsLR+DYRs/kFTa3vYCTkwbqaQNvh
	 8Fe7Ugi+Kt5aGJQ4Z/LGdvTMVIRnsvHvOV2n2A5w44Rs+45jQUs52cVGpUxldTLu3zg4F
	 XFzi+w8k3FNPWZnx5h1YIBZrJCtodxxT+6ITfw9eNz/+Anqr/JYr2dxHHCAs9mQwXtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uJdL2CmjSLTzZTSMby2UbpYvf5bCP0JyCgVgD2Q0k8I=;
	b=LwG30j3snJU6x6/Fyhn8x60LuwvBYomvpUoSbBxud2Fj7dOUsh8z+n6o2R4iw49teqH3
	 wy0pKMLpVEe70EbTsNGIL1zNFAEBozorQM8+9BmYUeNyKCRnutbc3cu8TqM5f9X6iZ1tB
	 ka5eLahOdJqWm3k6wBjTPe59uEoDfADhkTS1/y1tG/yRjqBNKfHVM7nSVBlxHsflRmb8A
	 4v3k7AfUmSGuu04WY0TN7BqPClzsd9OGGO+4yneIAOfZ0MlXV1RMlRtxm7csunMc7LhnS
	 rGQq3AmYleOg7RL2ujX051qxQwaIYPVokenB3pZ3U5shIUEjWl1fPjMC7ODKHVifumQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wl6p+N+C;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491EA606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 10:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 491EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wl6p+N+C
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efc6fa7d7eso250337f8f.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 02:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367196; x=1798971996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uJdL2CmjSLTzZTSMby2UbpYvf5bCP0JyCgVgD2Q0k8I=;
        b=wl6p+N+CE3n10s6X99IJNEwqjcSgNr85BrThY4XP+HM18fXwAZSgdXOpzkMtxuw5jG
         2sLcycLtaK0wSIsxz3kociN9OBZdLWS78qSyJ+eleMIUvUcjBBCCC1a2LJjb/GOuAh06
         B4i5DWL24Mv0An752sG/r3UbIViToggfbh0aH//TQJzg4SfvTP7VocWMoPvjsM6GGpSs
         yhjPaxtv71Hh2L+tMGXEGNHz2/H6hwFyaKnDOkD/StukwpqK7jRqL6iNVlgIZrN3or4B
         6wXoKTzOW75cNlVL2c7vHOkz0GGXgBn8mnSJsD1563bXfUffkPUlUA/aayhWF8xaKUth
         CzQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367196; x=1798971996;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uJdL2CmjSLTzZTSMby2UbpYvf5bCP0JyCgVgD2Q0k8I=;
        b=BLpOGXJR+JmFoTOBCFSS3u49Iscd0FKqvSsEw8aSdBEnGJ06M5P7vtSgmByQpkW3br
         zZon0J4wk2CvvcrjXxiwUgT9q+oWYmynZQPl0G1PqV25vS4cbeKae7l0D0YRooksD9qc
         aAVqHyrtywoj85PlwIoYD+KJ7eQT3mIntRi8umMZrGvKgd8+xXDBrK4WK5StCX/jdU37
         Ae93XCzPo/tQJsi6HogjW8N1e54eJL8qT93lweTa6Og+FLO/lAO6B5cBqdP5qKj6CWYf
         GjbXceKYdQVXv3FgpvcHAFdaWZdQ170SmVc6yZOcwxn6vDy8zlFVR3PwtDcmM0KM/RL5
         e6mQ==
X-Gm-Message-State: AB4q+uHq2jKjnojDdlxRJe2NoFVEVwhAMHo+mtq+zH4YUsm3E9mDxN2c
	6E+iWDivuZY2oWVKRP45/g85W+eUrjI/vBSqTwmAT64ierMHkT+TJuVVrNZY8EWo
X-Gm-Gg: AZFdTZd9hP80b4QMI0ASZx178IpbglD779nWbSuzIVBwisMrynSh162GiUvmvskrVxH
	f43SldUzyCwtapBd3h+wSX61MjGzxdtbgk6dnMBlGYRPkkdRfyQYtGAjJ1utbg0m1R0VySmcwDe
	fmhJ19jjeQcvliN4OHDCcV/s8coGZKVV4jbLpQCrs3HQAsd/NBou07DBldxP7ZNCpmFxEj7V5Nh
	/4eMGLmwgGDZzA+4r3MdNmZeIVD9QUjS8BGmaDdMRK7cWUgy9ebSoPft1oUcZHAshX+EzhGxfMf
	yyy8IJnaK3zhRiauemqi61pWcXqvBFSUWSVyUjJa1n9dY6GxuilYz5thorbppFWrVSmvM6h5ANM
	63ToQAN9H1eh2Pg/BZGmsM8mhS4tTu6SIlyUQrxV8xQfZM/90r+Le2at0ouv4pAHKnGXJH7Mj35
	yCDkSWtDDK8D5hB2FixIz9xCCgCVgYWdTtvuqLJfnZHxT0VIPOKeupcIf02oF8zT2HNcbIRbmXM
	1obwpuDFtr3HdnuApVY/nGsFUeaXGcFm33nODsU/GbhtO2lW4UZ5k2f4IxMUTQ0+EGksw0fVliK
	nzBzxsiD3/IsHRNE62zIw/2DK1IT/s75BxfVIGdjWaWmZ4A9j2m8WMsaJF3hovIrhMLO3Joitvk
	=
X-Received: by 2002:a5d:5e91:0:b0:4f1:44bf:fa90 with SMTP id ffacd0b85a97d-4f144bffc83mr21340042f8f.3.1798367196270;
        Sun, 27 Dec 2026 02:26:36 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b387:6e00:9abb:9b4e:2a14:9e95])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm35638844f8f.33.2026.12.27.02.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:26:35 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 0/6] Bluetooth: PA: Periodic advertising sockets
Date: Sun, 27 Dec 2026 11:26:17 +0100
Message-ID: <20261227102623.3485585-1-rolandschober1968@gmail.com>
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

this is v4 of the socket for periodic advertising [1], with the
findings of Sashiko on v3. BTPROTO_PA, advertiser side only, plain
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

Changes since v3:
 - Patch 2 of v3, the repeat of a pause with an unknown result, is
   dropped: the answer to the first command could be taken for the
   answer to the repeated one.
 - connect() fails with -EBUSY while the controller is suspended and
   while Set Advertising or Set Low Energy is pending.
 - The start of a train disables advertising set 0x00 where a
   connection has left it enabled.
 - With one advertising set, where the train shares set 0x00: Set
   Advertising off and a disconnection leave the set to the train,
   and a set whose enable after a pause is cancelled or times out
   counts as enabled only if it is the set of the train.
 - Set Low Energy off ends the train also with the host feature bit
   clear, and keeps the advertising sets while the controller refuses
   to end the train.
 - A socket gets its controller together with its train: after a
   failed connect() it could be taken for the owner of another train.
 - Patch 1: an instance which shares set 0x00 with a BIG is removed,
   directed advertising leaves the set to the BIG, and power off no
   longer fails after a close and open with an instance left.

Known limits:
 - If the disable of a pause is cancelled or times out, but the
   controller has run it, the sets stay disabled, as before this
   series.
 - Set Advertising off which runs during a pause is undone at the
   resume, as before this series: connect() fails with -EBUSY until
   it is sent again.
 - connect() fails with -EBUSY while advertising is paused.
 - A train which the controller refuses to end stays, without its
   socket, until the next suspend or power off.
 - If another thread reads the error of a failed start, connect()
   waits for its timeout, as on the other Bluetooth sockets.
 - With privacy, the set of a train keeps its address past the
   timeout, as an advertising instance does.
 - Power off clears the advertising sets before it terminates a BIG,
   as before this series; the controller of Zephyr refuses that.
 - The SoftDevice Controller of Nordic refuses LE Set Address
   Resolution Enable during periodic advertising, which Core 6.3
   permits (Vol 4, Part E, 7.8.44): Start Discovery fails with Busy
   while a train runs, unless address resolution is off.

Set Advertising with a static address fails on set 0x00 without this
series as well; the fix is a patch of its own [2].

Tested with pa-tester, which I will send for BlueZ once the socket is
applied (until then two Read Exp Feature cases of mgmt-tester fail, as
the list has one more UUID), with the other testers, and on an nRF52840
with one and two advertising sets against an ESP32-C6.

[1] https://lore.kernel.org/linux-bluetooth/20261225121533.2049115-1-rolandschober1968@gmail.com/
[2] https://lore.kernel.org/linux-bluetooth/20261226115635.2872663-1-rolandschober1968@gmail.com/

Thanks,
Roland

Roland Schober (6):
  Bluetooth: hci_sync: Disable PA before removing an advertising set
  Bluetooth: hci: Add Periodic Advertising with Responses definitions
  Bluetooth: PA: Add periodic advertising sockets
  Bluetooth: Keep other advertising off the train of a PA socket
  Bluetooth: PA: Set the periodic advertising data with sendmsg()
  Bluetooth: PA: Add Periodic Advertising with Responses

 include/net/bluetooth/bluetooth.h |   58 +-
 include/net/bluetooth/hci.h       |   60 ++
 include/net/bluetooth/hci_core.h  |   15 +
 include/net/bluetooth/hci_sync.h  |    7 +
 include/net/bluetooth/pa.h        |   59 ++
 net/bluetooth/Makefile            |    2 +-
 net/bluetooth/af_bluetooth.c      |    4 +
 net/bluetooth/hci_conn.c          |    7 +
 net/bluetooth/hci_event.c         |   73 +-
 net/bluetooth/hci_sync.c          |  246 ++++++-
 net/bluetooth/mgmt.c              |  163 ++++-
 net/bluetooth/pa.c                | 1127 +++++++++++++++++++++++++++++
 12 files changed, 1801 insertions(+), 20 deletions(-)
 create mode 100644 include/net/bluetooth/pa.h
 create mode 100644 net/bluetooth/pa.c


base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.47.3

