Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921414;
	b=D29ElXNz8Y39zmZeUjrUYVFk7obD4I+QCeosowwGzxnDwSrbrHnBA/bdKH+Wc2HjwlJD
	 0SHoPMxoZT+GHs9Lpe8ifDedvhoWt0At9M6/zMpCK8CAmdRRSfhVV9IMguOQJt8IAiJYt
	 as8KG93TJIngKZWI3gUKqYDr34GX+2QjLT+amJhDiSyl4JlBhKLSq2r3igcm7EPghBvEj
	 M9hNQ1I9UVJ/4dUOcEC6G6juK5gdHha9UxaJI7rBmsDWT2k8iROwg6oN0mVdbcIFP5C1z
	 J7urv2/lA3Y3tF+ZPvcwV9hLFjzttBCYTnZ3Z3BTZJdQ1X6cXMg1a5V4ekHHYBl2m+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0CgyKyv+T3pD90UVza98gFchVWkFazKPnKOqMNXhzeY=;
	b=qX3AcXzYP97W7+9mjSzICAHo5D4NXjftf9Fq9dAnCzLWe3qRAzY9jo3AE2kqJVFC5COS
	 vX/FEGNIMiWUP2TziKSp8ifLfeTdKqnQgp9XzYjJnXkRihbLcVimvMCyB9isbD/rsRAC1
	 MxKbHFQSiwrTU9kZQb9lOs0hMduqFbO63VbR0P2Dp1dFjNMnI88U5/pKr4iq0/urdwqOT
	 JX2yMe5UnrvHZLKMD1T9Ztvypra28ujV0wvJLwCbxuzN19lkTlWyx2C/HuDg1bsB2HoSI
	 BXAk59KEBfK6PMTYH0+Ps2C+Za7Xu9uXu9L6syOqp9pc4GvPrpVZRQajGvwPuoGnzIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iZ5YNE/G";
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A77606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZ5YNE/G
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso1143988241.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921413; x=1797526213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CgyKyv+T3pD90UVza98gFchVWkFazKPnKOqMNXhzeY=;
        b=iZ5YNE/GTQi+Q4N7rbuB0XQ0s67ppdTQkrA9HP6DXhx8hZCgsqxKqideYQVozDDn5G
         oX4lr7Ye587ApfQqdCzcCohcJhd3fj4Ku6npc3bjBv3FQa78X/G/SZDOUvOmphgbyxe/
         pmI1Vk5modmuPhrhJeo2pxM8LWVxKt3KxJYQCeNu4VbSzNue5zr79LteY1FJEzPhXnWs
         xwFmhV6divDKHWk/J4t6++D5l5gDOs7ie1fcYDNwTktultxHDylA1oteqMs3zJD8PPkt
         SKlLxBa4EuR33qhWkkU1Z+9mVh6egwCs1xCFgSfsol1x4T1U/p7mYqLd97fvV91OSvZj
         qd3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921413; x=1797526213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0CgyKyv+T3pD90UVza98gFchVWkFazKPnKOqMNXhzeY=;
        b=ryxrZvuP0OID/BHSMY/mdSZb4C69Zf/Tl8DmM4j8ZxLsPQRZZ7EGQVwu71Gx9gB72c
         HP82dQ0B/l90LJSn2gC/Qwh2F2AhR8kXrjwmzOljyXr+Sxlfr/D/bokxZBfyFeFE/Z5h
         1oi2juB2cwMQ4J5TuhGgON5udxAbLu0v6uI4vPMbBQG+MWl3B1A3iO4ZUsD9iRAodx7Q
         AxPYPJTuTvxJ4aDJadfBRlpc8wmQB9mUanvqx7QaxmImCEVm4/JZy1KgGRwXrONjd+5G
         XhrSKRvxWWYLnjNClUaT2BjOrdc9x6jT1fMpZQ5kVg8zEgejIGoZec7YzKW5En8UdaIP
         MINw==
X-Gm-Message-State: AB4q+uGLcHEP1aK0vCXw6OGzXdNWc0ROeyLNdot2fc5jzyaxqiK++3su
	DfsCFxTWtqSWtokpsXcF3ho9AVYB8RlYz6tjVjPcPu1CIVw60oSGsKVDsrcsMQ1X
X-Gm-Gg: AZFdTZc/cBBT8GNLLSSSbn3PazTti5RyEkquu3H912sdJZT/RUweho3WEoUoeLDmeir
	0rbIMWCvoZXrhgR3GBuhmNOjbYP0LYvhVHT/5m8B2eQri+kelWd3QoAyT2/O7xpqXUDjIrwCdOp
	v7s+So86bSJB6StT3S66rr+wVE7JbeHPp6jEpSkcm1m4qGW2x9776veC+q2i2pCf7K2TySy/vy8
	ZGF5WbSHyifR5o9sYbFbl5GLXcNym1OtQWvpG91yiP3/8YJ8XlrcXOlejE/RvK4Vm8GUL7mIFMo
	A/Tf8bCx2a/xHNaITRx0MAeXB0kE9Eedn4dxImrnpWBuS/7aXXP2bklifxNl2VzmGEJlrsTbFn/
	HFQP4l6sEmze67cJzkzfo+vTX5ZVW8ZT2RYxOfgUBJHgAfTJNs2e5T4ZiqX1H66lTmRnFsZFMR6
	rOagVnvAcOeCakSBTiZwP3CcQH8pW5aNrEjfvAYNvL4c5eccsSJfkegd68+bHmt0nzLP2NSz37v
	/RrAGOgHuAAjKIXugi2ZltG9k/kFuuqZEeaAMrY2sMA1wj0LI1OVtfrjwmyO4g8wN8dxwzM6qY8
	RbAHrNtOA9KHGoXQAYZ86+AALcvgZQZ4hXaswKSiYbyo/4FWwo/Tm5mU3XO/3t2saxWggqX5IbT
	Ix94zpz/MtJCO9OIFCo/OQs7yxIyNOOnRffHIPwRvCdS3wiPBq2QSAIw=
X-Received: by 2002:a05:6122:3d0d:b0:5f0:18c7:6dff with SMTP id 71dfb90a1353d-5f0532d4696mr4296419e0c.13.1796921412869;
        Thu, 10 Dec 2026 08:50:12 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05306e933sm2179761e0c.11.2026.12.10.08.50.11
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:12 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v3 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Thu, 10 Dec 2026 11:50:03 -0500
Message-ID: <20261210165006.3579332-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

This fixes the discoverable timeout leaving Inquiry Scan enabled, and a
broadcast sink reporting the QoS its socket was set up with rather than
the one of the broadcast, e.g. a 40 octets SDU and a receive MTU of 0
for a 48_4_2 broadcast sending 120 octets SDUs.

They were found, and are covered, by the BlueZ functional tests
test_gap_discoverable_timeout and
test_bap_broadcast_ac13_transport_acquire.

The series is based on bluetooth-next, which has struct
bt_iso_qos_ext.

Changes since v2:
 - Patch 2: point Fixes to 0a766a0affb5, which made the QoS of the
   listener be copied over BIS connections.
 - Patch 3: fall back to the Max_PDU as maximum SDU if there was no
   BIGInfo, and stop updating the QoS of the PA sync once the BIG sync
   is requested, as it is then in use by it.

Changes since v1:
 - Drop unrelated devicetree changes included by mistake in patch 1.
 - Add patches 2 and 3, fixing the QoS reported by a broadcast sink.

Luiz Augusto von Dentz (3):
  Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
  Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
  Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo

 net/bluetooth/hci_event.c | 23 ++++++++++++++++-------
 net/bluetooth/iso.c       | 34 +++++++++++++++++++++++++++++++++-
 net/bluetooth/mgmt.c      |  7 +++++--
 3 files changed, 54 insertions(+), 10 deletions(-)

-- 
2.56.1

