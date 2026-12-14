Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269333;
	b=VJuc2pkxfhnpAKc1W6P/GNlaKVxgzms/OZzBvYRqRDttyg5Riccm2YkbrwuuAipTCrIx
	 9IlNy+RqlnJBSAKTH82gIh0ycYuLi+CzzJwHMzSarOYOZiZJwhHbsAC7oBTMHp5KkZWIR
	 IhfbAXngxxNAOoPZFri4Hy9vAGyCQQouQHeYRyc1SKGbQTYK+cFZ/mDIEKwLwmza5+DN2
	 AOmuL4RT9TZ3AfUSDThZVrBZDTPfSQnpNp7ZMXsZGX+5kMpjH5Ctvs3y+BXZgUI5td237
	 JQJOpqfwe7x0/NhypDFW2gnNPPmiMYi93lD/ShCYbrl3DcOC3AxkPSF0UIoSf+64YoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0BluUGbkGMiWjk8tC3P1hFSx0Isrl8ydaDX22ahs+B4=;
	b=QayX1fs+TAj+M4/Cgsy2sOMIrOepwJ6cGsFtnggVtYDttuZ0lYR27D1DcvkedVW3jbX/
	 BaibDTIRPEc8m+zpI111fPq0ijRTM5D4SrIVYdUrsnYxWzo1Fdt8EVDUxdwOZ7Z509HV9
	 BjISAKJZ4Fjpq1a8T+s9dI36+tzr+kpMFROhVLPeXk9NRQreS+/7tQBiy5e9LYBRvfP2H
	 1DU/3NS3huCozgr2+DFea94hSFa41kibXTuFBON0AKDnHfSWFHnNSSsLOesYgemXnRbGR
	 x5PjBZZPhkRxoTkW6t3lHLbtVPluAlkta998M83bgquUum1PYHEL1W84AqB0Z316gTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rK+myX7L;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678E6606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rK+myX7L
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7db2122e74dso2253218137.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269332; x=1797874132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0BluUGbkGMiWjk8tC3P1hFSx0Isrl8ydaDX22ahs+B4=;
        b=rK+myX7LfRUa0K9phTgQSzzhIIRTqqj1w9cz2KMOrq951f9bLpLOBpo4jwnM3EdAT+
         m32TOXlueZs1uX/LMYuC4UqwUzlmB4D0WUWNX/noQibq/WSdzm31GN/+7f/WFVe1fMmV
         ULfwrlGt2QBPfC/sjAdMmOEukIqvkU2o30Ra4/HxZql+w4srALqE67Q6u1J6j4yrN4hm
         wEZ1lcuBPk/kWDO6/DubTy2A4tzql1ApBz8z4dT4uMkUhiQAXGqscXXvykAQUnADVmQm
         18Kegb51rVdGeAsaMNT2SMWpD941DBTs4kWjgXOxHRhjr+tYuiJOscZkv/soyGsEcjN4
         +gXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269332; x=1797874132;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0BluUGbkGMiWjk8tC3P1hFSx0Isrl8ydaDX22ahs+B4=;
        b=B9G70XIImTYVNerIZ6CkWc2akKdkOqSU367Louf+4ZOhR7FrlvfCno+37K4hPRrrF8
         2dXaGWw/xOFRhg+QpcX3aAEQayysX9eKouPWc1T2frVkZ6fp8W09QYfoOrVgekmUQ5xI
         LevN8IQCT4LzHSD/1C4F7DJo5VajSewubs7c7jps8tu2LduGfZGa0gN96+6MvH+7FaGM
         Bm8DCxcnxA27MfFzfbOQPjrCSoo8nyoTo6PBfO2tQsbSVZ8IAqTwqOyJWeCC3OGt6pmQ
         kJ6S+8MRsuBOXyeZGV/uOz4fY1/hzyU5RaCrEdUZcDZasBOo/jzWx6aIYZeYwdggdewl
         ZQTw==
X-Gm-Message-State: AB4q+uEJVyhGmF3EEzQYjp6XjQcJZDbVDLCOY2zQORoGnX9zLucOQkFu
	YNACwpOvvf9n/lDgredIGVlSkrkFjHLA5rxPu+g21aLfFssj+GGeULdAQmQx1+sT
X-Gm-Gg: AZFdTZcUn5lGhR/cKmBdrYQTq0WcaqSy1WA2cD7jV9q2QhRseXZteIKMP6EHt6OHIrH
	+4pAXHnOPICa29XuLVktWeQcUL+iQ7mr8TtU/qc0M37/tIWt+2EixtaqeQ/q+tsxy/e0jTY6q9M
	NT52IZDVEf+rBFPy9JbRX+xgQYPyxBmgxTgmvQ2SNGuioeMEt4N+IAwuWIvMfbCrWBzHZQOppvR
	yRI+RgD/tJRF4epbHJDLUtUy3UU+x1wCQiXLMjzTBNJeF9LRA+pvbCKBGB8Ok6rHUDdC7YYE79a
	zxv1uHPx3RUIXirTOu8BJXQE0QkGgwrhcvYZyqQ+MxYcIZymnc1PljnsUqPJV5vtU/8FrRdYAVT
	s4Nj7rDggVwzfBhFphicxCirbzsRVNvSANTWkI/LilB9yVw8Sm6lIBISVO5MKYPuod19TAeVenm
	G6gpEx97om2VsJ9Il8Dr/C7E3Vf7wpWdDuOdCYGd+uXw6HzYiH3HoDVp3aX3MG77EMO3hhuvWbz
	JV6Y9hnZwBm51T3Xk/cPhm9TAnT2Wgs3u4vk9H9+jx6xxkFa8XMS4hBYFGr+aYUA/WdhTE90uBX
	jojkuvTRmoEaL/dPJd3ArCkJCGv0pBnliekkZAe48/gTX9VNDLkvB1Yjmg/h0vLj7EnKMP88K+l
	obe69WMvPiJyhZA62X4oIorvFpF6LiSWBmTcRynh+Fr9sTtMdYS8EMLk=
X-Received: by 2002:a05:6102:2913:b0:7d6:6732:6ced with SMTP id ada2fe7eead31-7db88ccaa49mr5112820137.17.1797269332213;
        Mon, 14 Dec 2026 09:28:52 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a147993d8esm2273169241.5.2026.12.14.09.28.51
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:28:51 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v12 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Mon, 14 Dec 2026 12:28:39 -0500
Message-ID: <20261214172842.1053796-1-luiz.dentz@gmail.com>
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
 net/bluetooth/hci_event.c        |  31 ++++++---
 net/bluetooth/iso.c              | 113 ++++++++++++++++++++++++++++---
 net/bluetooth/mgmt.c             |  11 ++-
 4 files changed, 136 insertions(+), 20 deletions(-)


base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.56.1

