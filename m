Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005786;
	b=wFpiuIZPrmJm8uAhfFhnqrFQC8tNWjfgKHHmleoG7Ab8AhY7uTJisH9IsfGjI18Dgk/N
	 J9C6XnV9K/PzHeme/Ei3XmSnx+ZIe+AsLveiGLPeCUzXUEGs4E9BwvidrmYZCKNGmgqmv
	 j0rWR8QagscTITe1ipLpsRLuL7Ar+pZjkZXwxoulGYsxgpo8Yoyr9FsF64/tRhRo1oG2P
	 OxRMj1Ka8os0bcCw9IuB2uWbbZCnetdu0F4Oa1dR7ZhWfsV8mpgkOhi8D442H0+CaeoHb
	 lJY681m15L0xixot93TWWsscN0AiVHmhCk6wRWyHi1165nez665eqxgz2ZQL5YiVwFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KaP+avFRSDaDRSAwPEKJTHJVcWk+RMNpqhM6Gd4TK04=;
	b=L9wkUkVSmgP3y0p9oXK2JPpjdz99FVCl8pFUXbBTcypoeF1OxdbWK2AECBp/KvKWR8+Z
	 AaxqWojcIIS/LLN7fede+d9l7C2iSIe6HG641ou9g/nbxH3Jm6JVdYoV09hlY34Mpw4fI
	 toeKg9KPgcinjHJ3g72vNsww5dSVdfWv+4DBtM5HdBWe4ncJM0VxnTVnrwd1umeq9WYzl
	 5fUqdXbxRMTo1qRVEjhVSPmnExWm+zH8/WDkfV2LB3rLPMp8ziPRvJLsY0M0+4glBOY6x
	 sIo71Y1R/F3hrvR/60ELBj9kwK3pSuV7uz50k/FWxYLVT8AhZpJch8aJ2b1gHEcyWdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oG8OyO9a;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6FE606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A6FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oG8OyO9a
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7cc603a168fso160239137.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005785; x=1797610585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KaP+avFRSDaDRSAwPEKJTHJVcWk+RMNpqhM6Gd4TK04=;
        b=oG8OyO9aIa/rmA4uwIZhnxoSac5XoQWXyVt7+Z5wJ7ivTjBpWX7ntIJgraFoXaAW/W
         vKzA9aUdmB/M3KU4oqZNzCvTSTyLZa1pQHCE9tRJcN0I+pn5W4ujPd3KExjxbO1JjxVw
         el/DjMFyU4cNFfQ7LU6uj68iCfD2e/Pcs5FZNZ4gNj7wDU+y6LT2hFfKmsk+clb7frKZ
         1pHmxTBv8gUnCF4qBCLDpArolqidkoQ/wXO71QC9TrqRw+mDU1jF0YwA8x3uyr6V3kWF
         bJm59PU71BT1VnIYdM9Db9MspZzWUfHu2UhbQa+hw+oXh69YAyEblYtXXpJ/swg/MDas
         /aHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005785; x=1797610585;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KaP+avFRSDaDRSAwPEKJTHJVcWk+RMNpqhM6Gd4TK04=;
        b=gN/OHQUW9cAl7fmpDAriYoDuwu0QV04vQci5yrh+oMWEP7vET/nsw+T/81og5R4Oao
         pmnXbqljHChgAr25CuhNpvZYtV1SE6Ctmf9X8fMMiRVZwj7HzZ7nNkqtkv5YY4cP69om
         8Seu1waZcKWBTwt00cVKN76xi6iB3Mm/iJkfWqL7XpmryDk8HTna6OYH3xAk2BxMmonB
         y9XJNYEKgkxRrJP6tHJ0CzvStISGf1iRxfQ/q1p2ua6kYO9/eR+ncJeAtNWQc3m2pSpr
         Oy5onD5/IKDZV4nSv2ifbUf9ctZJVZ1OZ1j68dfk4RJdT5OpvJXRHuMIr+6foHGfI6Up
         5Dcw==
X-Gm-Message-State: AB4q+uEBVVMP3TrKr136ZqB799JzEOib5ZbvbFs79e9CZrJos3xlQcff
	c0UDTgoLObkYF8efrLwWBlomQdEKNh7iJeduBZEo3JrO6H9t+Eu33nm9PJTVN9o2
X-Gm-Gg: AZFdTZd3zOVfgP2RuEt5y+16NZImLiCGkqoWC057S7rnvtRy99g1qDjwfrVGqh4ANI/
	Or+9JozAaaEKZBGMul9IpMDqYgc+SKWrrw6oJ5aMlOkdW/Fop8Bv+VRBHphiRjL/VgxSkZto7Zo
	eQTfvqKwCVwj9v1g7FRmWjtvrqvMHma+qmkS8tupoNT1LbQbyab/YRfeboW/8rK1NycU/cOow5N
	TPkEca1g777YMGWv64B44mO1Viagq+b0ujjVBm0kxXUCoVa/iTeongmdzgfJwfXtZbI1Z4UDH8l
	E65cwlbkIfN7DOcRBFWGHNMRIFrvtOlWCAmwfMMrZ3Ylb7LO5kpsKntYPyS5zjXqstGVZUoi4/y
	oab3BCyi8dSB6iMuI+b0VOe4AdEFZsXeaql4d7WhTpmYACT/6fD6mMfoJYkO8H4fVJzzBAnjW7F
	v9bgGJhPt2YcePXFARMDRe6tuR7cg2l6SD/20tXHiXMVHD5FYORWRitXPjbZh0omc/mG+GfAFa4
	jg/pyVfHuqCx0Jh67XgZ+sw6eSnLGXBkalDBzON8+/hJFah+g477Uf3AecqDLGllLndVjUC/Qv6
	1tOzrV1f2L2PnNWvO7K/fuKU5vkjU+Qz4j3n84f3o1Uq9pkmAkfAdVe+DBkDFHGBa0KCLEF2ADa
	U0gPYPzrmJ+QwAUIJETWaOp9YDXxKQ4pwafRoC8f5ufK/cXpWAp5EKOA=
X-Received: by 2002:a05:6102:f07:b0:7cc:25bc:3b20 with SMTP id ada2fe7eead31-7db7317075cmr2559433137.7.1797005785034;
        Fri, 11 Dec 2026 08:16:25 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72a4f2f7sm1162267137.2.2026.12.11.08.16.24
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:16:24 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v7 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Fri, 11 Dec 2026 11:16:12 -0500
Message-ID: <20261211161615.4124096-1-luiz.dentz@gmail.com>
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

The series is based on bluetooth-next commit 683a8aa7362c ("Bluetooth:
L2CAP: Keep credits from completing security upgrades"); it uses
struct bt_iso_qos_ext, added by 55d94a757e06 ("Bluetooth: ISO: Add
extended QoS with the HDT rates"), so it does not build on mainline.

Changes since v6:
 - Patch 3: clear the HDT receive rates, which the BIGInfo doesn't
   report, and update the QoS of the PA sync from a BIGInfo received
   during the BIG sync once all of its BIS are accepted.

Changes since v5:
 - Patch 3: always take the maximum SDU from the BIGInfo, so one of 0
   falls back to the Max_PDU, and keep the receive QoS and framing of
   the BIGInfo when userspace sets the QoS of the socket.

Changes since v4:
 - Patch 3: track whether a BIGInfo was received on the socket, with a
   new BT_SK_BIG_INFO flag inherited by the PA sync socket, and set
   HCI_CONN_BIG_INFO from it whenever the BIG sync is requested, so it
   is right for deferred setup and repeated BIG syncs. A BIGInfo with a
   maximum SDU of 0 no longer overwrites the SDU, and the Max_PDU is
   used if the SDU is still 0.

Changes since v3:
 - Patch 3: use the Max_PDU as maximum SDU whenever no BIGInfo was
   applied before the BIG sync was requested, tracked with a new
   HCI_CONN_BIG_INFO flag, rather than only when the SDU is 0, which
   it never is as sockets default to 40.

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

 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 23 ++++++---
 net/bluetooth/iso.c              | 80 +++++++++++++++++++++++++++++++-
 net/bluetooth/mgmt.c             |  7 ++-
 4 files changed, 100 insertions(+), 11 deletions(-)


base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.56.1

