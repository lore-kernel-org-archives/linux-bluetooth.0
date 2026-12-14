Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277250;
	b=c/PwgBOzBRVutuYyrlSLp3xwDp1EuzSXSmZTtkcsbyRSSi+NGWSlKNO5WIwKruBCpeDu
	 v2fmnONQZxl+soqe+RUwx5Iw3iAEUeJZbdeqMNWjo4GnZspqZS6edd9kQ3rgUnUQVb58s
	 Oo3ziTh1ACWpTXHOs0f/f+YOkO6ePHNweefrXzI6MSo8PaGf6RDc/wj2C+to5o3+hVona
	 f3DVl+ZDMgemkyHIzRm6xd8FrxpHavS1L63L8ejf/sXdnHNm6Zu+tZ7krhxpDtgHmtCU6
	 EhMBIEZMjBPKKSmBRUxUTASsV/+MFWc/QT5J61S5VXvNM1t1ksIR40ITFjvQEIVO/Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=obrSdx1F2+h1FoNZwlN9hCQWqFunAAfQNZbvEpLMiWU=;
	b=deiL7N9c9zQgBxW9byAEyoDBqnyLnyLQYFUEyJrJEtqTk871vZ/KHlibZEkCCAgd0DfT
	 bWcIkg4xzefprDgJ29tX4ooea0T+CHkgMTGhQuo9Of7t2PlBlxHMN4qQDvoLw2vEIw8Ml
	 WZd9pxeSQrEB3qZKbm3s9LzM2oBrskrh7mithu46rUYl5tj39V3pTKQxFzgH2dJn5lcYX
	 3cZ63RWlTt7wFj9S9Ht4/W/VWPLVxtRIXOoowvje8DxvWvjdoqI6mL1AA2KglWmAymWKj
	 ja3uPJ3td3XMVejC+P623q5F/9FgRnSyJWL9d5RSkLUEnIesgRirUvJpjpdVl/qc8qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3QVUCj0;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830D8606A326
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830D8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3QVUCj0
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7db1ef651e3so2216356137.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797277249; x=1797882049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=obrSdx1F2+h1FoNZwlN9hCQWqFunAAfQNZbvEpLMiWU=;
        b=N3QVUCj0z/AICKtL14jrp4Q29A+FeXcjWHX135YVpKWlQH4GM7wyM9ZqKYKXIdVfA8
         sJXlOLjtyGZD1UNQSqrl0umLs8niQ8qaS5NtWTUxpw6NXyAcij6yaNR6+r0t2CgZ4IGv
         Ne2YVny98Pl3BuDTXeGmJem9fnCcpye9P+3qWQ4o8Z/u7mt0RfFe5hDjaH1pyn/YAr/q
         OBiYvGP2M4DB9EMuFrgUc5NUpRm1PgqE2uuMr5dqyA+SG6yGXKZwI8r+5bC71KxZiScm
         sOxJbdKfx2ugrA6IIhq1MEWGXrBEnQOzXI7kyMMZH/SEM+QK452Z33FKzfFG9UUsYW3n
         /AkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277249; x=1797882049;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=obrSdx1F2+h1FoNZwlN9hCQWqFunAAfQNZbvEpLMiWU=;
        b=bJwx5QQ3rpKf0DlOC4gr5EYeRObVNkEVYSiYy7GersnlE0rNE4Yzk1xJkdCAw98iyO
         /UOmwX6Amb5KFSd33v/tUnQP4+KoS80W6nraWfWyF+0pdCIhjPFzSg/6a0zJVOO4MQt4
         upBHQby+Mxgf8kDRlnCnjaBkid6pj8cvOWqyAUSJBcwOur6D9HqG2KqjRXoTGpi+rAqX
         F2GW3Khj6HhN4+5Mu9YhqcVUKTBhAkWi0z4lN5ZMZwcGvhHXIhKiHHZKFXO+uImUTLbU
         6tM1BKiPFk2lEfwmHyUPveKfWR0OTeVDlGFkwPulP4YJ8SSw4H1a4wCqaY0Iqicdd169
         PNgQ==
X-Gm-Message-State: AB4q+uGOqwChtW7be+d/YDrkktTk6Y0S1u/lcvAr49Nlq/1wQlUkbsRJ
	eny0IOdN3We1yvoKWrmwpAGiYiH5zD+dFE1ZElanTIMLhtxeuIY1cstPWyd3cXei
X-Gm-Gg: AZFdTZftiCFaxhNb8o3r7HsU98UGFNlVv8XEoF6iZE/LikJahRxcLuPbzlE9y4pPWJT
	Lwve8ySY/00ws/ZYJBlDMDw4ALkgl6WceJdpzPzIoCaIgfPNmgfFkl8GhbIqejzSMl82MO/3hJB
	z1ocmjLaN0G2f1TpUn2fcuSFFt1CQpq6LkxvxozeW5wV4MuMHr6JfJUpwa3pxmSp7EoR4hWhHNJ
	xY6fwrAc37yAYBIgW97PXpFQF4XMXwquploxKyvpxQfEuNGECfVe5Cx2B9v/rA1eejQGXhmSBBa
	V0mjYlmaEFTRF2yRq+jthwW1qgmu/aWxutHgnBkm79DamsWWQhITyUOd/3+EBTIwGUHAR5SV/vD
	U/oR1A5v5iO5eDd4b/a3Sd+HV2icMSCUVIf6GHqy+5tNXvv4CmrjoeHMNfBJacS4nFeNbG7BoDa
	8GXCLcN7QOUq3D12jpXMCeqvdYcpfLYHnQ5jq0TmRXgeLV03Zuj82SXuBJRaTulSGBSQ+A4xF3C
	6fZSlowdqIJVIeNRGTd04/e1ndHYalnHH/3FfglxubIKmY8Btb5WNTBsjuvfN951K9PBwdyOH6P
	e6yG8OIlkKAFUA1Z4yvh7s0JAD5joC+sYuB2uAVA1zUOs5gyg5VUNx+i56A5OW4YYNAyWpf63xn
	mHqWDjsby8jg4AoeK1w2/mYp4JEnkh1gTVhK15zxjtIpoH3nKRkHafEg=
X-Received: by 2002:a05:6102:580d:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db8e1c07d1mr4019703137.37.1797277249310;
        Mon, 14 Dec 2026 11:40:49 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d8112sm2408098241.10.2026.12.14.11.40.48
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:40:48 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v15 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Mon, 14 Dec 2026 14:40:36 -0500
Message-ID: <20261214194039.1187754-1-luiz.dentz@gmail.com>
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

Changes since v14:
 - Patch 1: retry timeout updates interrupted by suspend before resuming
   scanning. Clear pending updates on close and cache legacy advertising
   data only after the controller accepts it. Resume advertising set
   zero first so other sets cannot defer its random address change.

Changes since v13:
 - Patch 1: defer the controller update if the discoverable timeout
   expires during suspend. Apply it on resume before advertising starts
   and reconfigure the address of extended advertising instance 0 in
   limited privacy mode.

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

 include/net/bluetooth/hci_core.h |   2 +
 net/bluetooth/hci_event.c        |  33 ++++++---
 net/bluetooth/hci_sync.c         |  52 +++++++++----
 net/bluetooth/iso.c              | 122 ++++++++++++++++++++++++++++---
 net/bluetooth/mgmt.c             |  22 +++++-
 5 files changed, 195 insertions(+), 36 deletions(-)


base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.56.1

