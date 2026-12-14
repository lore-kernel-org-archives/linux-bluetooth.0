Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272093;
	b=vaxnhFjkgXv+tCeey4yQZ9qJWIZtxcqRCeb71YoFlmAUbJuwmVLXk8lxFjcirtAA0XRk
	 8+erIUVi4Owy1KNSA4NAP2Vfv/BhlC8kGUHCYU/RWeFkEO1QRzTI8dNVMTP2fTtldRwlS
	 7NLXL+8Ph65jh5wBC466opK7RYs8j/WYik0Pl6SUHWb2a/DgtKHfZVVnQpFvH07x6uGQo
	 vvYf+ZOhVWRey7fsUnyhpmb3S3TauSceAAuTYfE/fy3/auO4Zma2ug8KvaP66X48It+qZ
	 km6LHGp1r1rkwWVP3jdmXjZ6H7iYI6Z+s6VkZABtSfp2ezwIWIPV3q5sm9xJA7ZFS0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6ENYpWduUHPwKh6GS9bPSnYgjv4YFAqD+DvvEHTNfaI=;
	b=Azvnm9zoZm3c3ZHv5Tqs5Xd7Clfaz3uKgdJ9egU/Aspo/2V7rf8MziuoyqaypBZNQMWX
	 tj+N/GvTqfG/mrTVdAelwNPBDgRmhUOH10j2da8JAp1kT38y7mxhQdptVW1lit9SJAmAY
	 5NwM6ThFS1K0oDi7t/BJoGW1QxUO03Z4iQxnUHCEnKh6YdHw6D7blt9rrYRZAzFuCnzXd
	 +NMskj2QxFCXflGDeO6JX9Z5akTni91vMD8gQVN3Vey+xJtCTIN7YmuoJYqbPNzE3ADQd
	 4OhoC2sUU9HbnHZYJcCVq+5ImjkVmdQxJeQmunlyGN2yw9vgmukF9Dj6HKsZ0A3rRrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tlr0gAVp;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185BD606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 18:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 185BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tlr0gAVp
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f03f549e15so2275849e0c.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 10:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272092; x=1797876892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ENYpWduUHPwKh6GS9bPSnYgjv4YFAqD+DvvEHTNfaI=;
        b=Tlr0gAVp7CcI8SkEiTcFmIr9lZcOoYcmnxGYrHp2OdZRpwMIqPuDrzLA2Q8f4HlnpH
         mOjasAw903FsaceAHEylqcOse0YmPU9Q88hXSOtThSv27nEPoCIqnngzUVSzdpAgpJvL
         KNN/0X1+Tf0Q8BN/ZUiBbeLPUqwJOwTjgUVy6wtiwVgXnr7FM98F9jhnkb8GZA49/Ds/
         LKgoTFMluQVYhe1zfOkNyHVEQagxEgVB648sQhm0D+YAN8hITNLB/Yl1JkKUUG63QHXJ
         z5LdZ8QXGcqwxzToMi5GcteFiTe8ozuIvgR6zuS9/Nx6bJXgKMi/dolNh72MSRDpDVNJ
         TquA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272092; x=1797876892;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6ENYpWduUHPwKh6GS9bPSnYgjv4YFAqD+DvvEHTNfaI=;
        b=wSV5viGbobHZJN21pMT7AB9K6PKxDc4S/99uLlmySAfNhWwTJdzWixspN0/A6QBeK9
         RrD3XCC7RxazVhZL0nTa25xBpq2IMmrL1yJJTR+c7VDK/gJqc4NStQ9BS6T7GWGjbZCE
         i5l2Ud77NE67E4vJHXqM/Nv9J9lqIZfpsMUb36nw39R4K76TY3DDY837LXRn1wv3ID25
         dxQDDeQziNrBx51EAi98oL7cRPvGaydgAh9rWGpXChOnsfu9aBHC5TtrmjD/lUmLKlWx
         e4gYoIg3/39zwZJp8iYQ/Z11NA1WgBjtEaSnlt0P0vkWfnmnCMBUu2qs6QjZ2mk56JRn
         D6qw==
X-Gm-Message-State: AB4q+uFLEQznp3ag1jVS3PIjoPjro3uCorX2AjJKcdqPgBjVfZSGpqUp
	hjGsbYXuSE/wIppdo0y3yQ8KWmPb8RloGKVtmb5uk+EpRFplffObW/aI8kWzAtrl
X-Gm-Gg: AZFdTZfWz8Kb0NynHxAISqIjaxOSm03txCWBE6+W9kk3WzzcrgudCvs9hZSdsRYlvYm
	Ny2fCYb6k2dWVxwnxYAsLk8JR2QXuSDQbIjQHt/tqfOs6zV3PEPcLX4ObGGUdr/5lZgR/3dVSBH
	7+8yz0k8WPs2wk6oxPnALFVRge1Ld+Xrbw+HG5JJkKDXw8s7BMR2Tgd0remWdANn4Ie1s+7w+3P
	Cz1N72JWoHEoamVJVvFwrlHrtm8EwQsM5FKwTxy2aGJxFVN7EVf9s2bo5U59yvS+ksaaY7tcRG0
	NrMyuI3R8Cy8Gezmsxki9OfNWq7W6iH8LZ3GWdaYQpE57qRmTw8QtwRwgdmIOojw07JPaINBDKo
	ndr+N/Q4Xp5tCD2BuVEG1pFvgPw22YardmbhiVfl48vxWfGspOdrHoeXhPFRQnPboEfW4Uf5fLb
	20DcMmko4TwK4gWpBEDKdScretC4Lb9VlJ5pShubMLqGsP7cmIweLQpeAx7W7pHZWKqs89k1K/4
	AwJQJbxlhDW16YMZVxKdflVuOmwdbVipBZ+E/ISYUaf1z3U3JwTuPNSPDNpzXoqGCZyIJLWIb/T
	9hrIHu4cTidY0eFHJFN5nd4UINUZUkV3bVMLZC1vybI115D77YGzVKPiZs4BPOxBaeDt3eTB1JC
	hjsrC4MDkdbPUp4RukngKnBaGjQGxj/SRwmtZ4htSvK8HU0B8Ii4yJjs=
X-Received: by 2002:a05:6122:506:b0:5f0:4bd9:7f33 with SMTP id 71dfb90a1353d-5f17ea1af27mr4563200e0c.1.1797272091949;
        Mon, 14 Dec 2026 10:14:51 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df5502esm2062276e0c.11.2026.12.14.10.14.51
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:14:51 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v13 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Mon, 14 Dec 2026 13:14:39 -0500
Message-ID: <20261214181442.1117052-1-luiz.dentz@gmail.com>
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

Changes since v12:
 - Patch 1: don't restart advertising for the limited privacy address
   while advertising is paused, e.g. while suspended.
 - Patch 3: a PA sync socket always reports its own QoS, including
   before any BIGInfo; a BIS connection synchronized without BIGInfo
   has its framing and BIGInfo flag cleared; a BIS taking the BIGInfo
   of its PA sync socket keeps the Max_PDU as maximum SDU if the
   BIGInfo reported 0.

Changes since v11:
 - Patch 1: don't update the discoverable state once the controller
   was powered off meanwhile.
 - Patch 3: look up the sockets in iso_connect_ind() by the identity
   address of the controller, which PA sync sockets have as source,
   rather than its public address.

Changes since v10:
 - Patch 3: a BIS synchronized without a BIGInfo takes the one its PA
   sync socket received since the BIG sync was requested, if any,
   otherwise its receive QoS is cleared but for the maximum SDU and
   latency, instead of keeping the defaults. An unknown PHY in the
   BIGInfo is cleared, as le_phy_qos() does.

Changes since v9:
 - Patch 3: a BIS no longer inherits the BIGInfo flag of its PA sync
   socket, so it reports the QoS of its connection. The RTN, which only
   applies to a Broadcast Source, and the latency, which is only known
   once synchronized to the BIG, are cleared on the PA sync socket.

Changes since v8:
 - Patch 3: stop setting the encryption of the PA sync connection from
   the BIGInfo report without the socket lock, as the PA sync socket
   now reports it from its own QoS.

Changes since v7:
 - Patch 3: report the QoS of the PA sync socket from the socket, which
   the BIGInfo updates under its lock, and stop writing the BIGInfo
   into the QoS of the PA sync connection, removing the race between
   the BIGInfo report and accept(). Map the LE HDT PHY of the BIGInfo.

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

 include/net/bluetooth/hci_core.h |   1 +
 net/bluetooth/hci_event.c        |  33 ++++++---
 net/bluetooth/hci_sync.c         |   7 +-
 net/bluetooth/iso.c              | 122 ++++++++++++++++++++++++++++---
 net/bluetooth/mgmt.c             |  11 ++-
 5 files changed, 151 insertions(+), 23 deletions(-)


base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.56.1

