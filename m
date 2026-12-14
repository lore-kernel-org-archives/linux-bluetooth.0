Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260785;
	b=aEXcNvIfbrz21qIoWs+4lllx4VdugMs0Y9DIz0HHLbTAMbYeWiVC2Pmg18Vre8v2ipN9
	 oOiqLUSt1le9nm6WiQQPfH625urtEWkInKYdubjsCufbpeJXreBsQjQjBxaNG7btokf+6
	 iYyIydHbCVDS4+Nr8aJpQuWP20mPs8VMHnXb3Oja1u6EsC6QlCZuKp+TPInRoLnH4Q+HU
	 EZyWz7Q4sAztIjg3qvKRvgQa5VJe9/4iBrZvmPvW2ivtngeC3h21NPr6yAv23XVdIlLVU
	 x1lUIPPIfc3Pf2sGPYE8yu5sZhM7xJjkP/1I/WxK6dIfq6m/T+ySVwjNBbAddgG37YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tP2zZ8eI63qNMp2HPrfYXwAzYtsV2MdA+cdAABNKXbo=;
	b=qwdX1vaz0DX5eUvFP/wdzgavidl6D+3q6hL2XkPSuKOLlE5ify4fBosd8ET9S3lMsq2t
	 9XejA5jNmfcSd8DMVEl2nOJrxtKXfrM8VZ1LVnEcIOGtSqJBLeCW0nr4y5PL4uq+Xib3o
	 WMTDyfBIfzI0Frm87mlMW4CBu0oQmGiPNZhqVstgnqD4YAl6yIH6OzfPv0AHmTx4T/pe/
	 U2+qEZeuuX3iOqxJzY4Mm2xPULSAIyGQD0/XeUmXikVkL1LK3YOPvkgzYuq+8fhAU5X1i
	 JHzVamie2uLX3hbM6mh9SE+b6FO/QIled92fb3QH//vCBxHTVyxE5DnS/kCwoFypVCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqmgN0N7;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81309606A327
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 15:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81309606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqmgN0N7
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7d2d95c5d81so73986137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 07:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260784; x=1797865584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tP2zZ8eI63qNMp2HPrfYXwAzYtsV2MdA+cdAABNKXbo=;
        b=RqmgN0N7K/FbHz/nwpbnc3J9aFG7+CBsP/GDTJ++ooCtfuHh/+x1jLAAxEns2+qMcF
         NMC+yrjjO+UMonihYXdYSzTEoPaT1cGyu0cQEtYfMsCXXTmxOPI5wCndXQXrPDWCzSjr
         4AcqWNWSwu69hFX6bTlTEMxNhFoVfVgiZP8mADEOLHfEDBBtL/Y7rgMRLmcmt6atWsH1
         pFiW4EcmfC42j4ksfZoUYNKGP7hy2e1imqQi6mx0DyYXVL2/YPFxTRY/GMbHcTFAvr5A
         Fp1XA1BrFsPQ1SjMUAETfoTgTKQH9K/3/trvYLzUv18vZ+w4JQvx9XroAnRyX1wgc6Xp
         YhUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260784; x=1797865584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tP2zZ8eI63qNMp2HPrfYXwAzYtsV2MdA+cdAABNKXbo=;
        b=1DHfx7SREQHv6nA1Vc2TmLQLE67DR8HEz+pBXxlLldCnGWkgUhH6JSHz9RYKYS6swl
         d5sjbDBlZTH52Z5cqgcmlc87YUw88qEsAu8OS7swkBUqx/WFX4wt3YmU8+b7CQUxgdE6
         kFBLsGNSE5ZjvGic3oTE7Je27yJ26Jh6w2q9CP7UIGD4G0hx+T3ZanfvsMTeunvaPhG4
         M6baCJ5RcLgepfRvk5Qr+UoINYWH9prc0ZVS9/NNEDvxBnymy1+6x4InCvjzC+BYLp+U
         Zu0ISmiw3PQQW5DFxl0Hh1eCC60GQ8iS0L2jS1CleRyzOtMwf5WA0fVhHbchAhqIb6Mq
         OjQg==
X-Gm-Message-State: AB4q+uECoT4RtMS4GZyq0H847zK8ffmg4ASurd5tzW9AZAFKjou72pDw
	ReRXjxME9O6Q5fktXLmS4fMswkUjc9fmDdU1yDtF7cajS354rH+60S67r7QiCJEt
X-Gm-Gg: AZFdTZdTu9n9AWSVrWMmySjX52fEQujujPEVPSEWe0EmuKoV8W0gVu7chrAJKWUoxEq
	Dy5768WGd9K0fZu8ESEQKe3qUEQ8/zJ6v9vugbgUguAVbkFYA3MdcpfAXusEJY9iTuodpHTXEpC
	l4q/S2BEzletghyEYrdpQ+89CA40tI5FLHWGSmGhERSxQAO9cWqxVnpWYhKS3saSyQlYivbXone
	LymXgBsWVecjYHqIGNnTbFHS5HfMyNQjEvyJiSm0B8XuUI23QBnz1Y6uqqMoCdzwBukdshLohTp
	olZxA3O6F7jY8HUk3ZpROu4uMNoL9nnmnwop6p0sa76cWc+/wvonGGL2/U3oF3L2FSwJICNgZGB
	Z2SOOck7ot1d1gtnSUhyo3qvp8WZhZcU6mzwoRUus4NVvdbXxIWkiOcaS5YSnf5KeOA1KftozC2
	bSKAI5ySJQT1fUn8UcEdLk8afye4Mofryru/EY9IlTpaZTas9zPE+UoeWLbXP54X+sai+g5bN9I
	SYuhubVBzwEo3ybNtUUtE/bSqNhKeZPEoe9UvkGmbqSwvMHvKPf6beJbPFX9dtsp27bwJ+KI2ah
	Q0sfhLhOjhYoFeRiTKA7cfSSRDbg7DPoEhu1CMUJl9+/idx3boafBCXcex4PeO9HVLlKv0H/v9x
	Va972+7dF56RS01ZocRvuah4Pw9Fx5gKD6koVafgTbOXE7lYGGyeMB7Q=
X-Received: by 2002:a05:6102:955:b0:7ba:b5ea:c4b8 with SMTP id ada2fe7eead31-7dbb7d9aa66mr120223137.1.1797260784243;
        Mon, 14 Dec 2026 07:06:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db91ad1c20sm1363929137.6.2026.12.14.07.06.23
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:06:23 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v10 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Mon, 14 Dec 2026 10:06:15 -0500
Message-ID: <20261214150618.881285-1-luiz.dentz@gmail.com>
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

 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 25 ++++++----
 net/bluetooth/iso.c              | 80 +++++++++++++++++++++++++++++++-
 net/bluetooth/mgmt.c             |  7 ++-
 4 files changed, 100 insertions(+), 13 deletions(-)


base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.56.1

