Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275271;
	b=LOOc96fdjMK+7PyBaUIw0LKduxw5vmTcQ7Oy2J+KPWntM16gCohCLblYABEM1sJJmYqx
	 O16zjGPy6pBwdapwSZ5fx/e6XtULXXXqtAiRlmJP4OvGsgmC//GovvFBRBg8V3Ro0b+E5
	 zyoCvC4hZEkyagW3z80qEQTR1dXZGPdYOL1LXd1ArGlzMEkqc/tDFRMXiGCKtysLxQbSc
	 CqvxL6t807c81GoAPs1HIr45KM7nlKvsrq/HUEA10cAeAO2ldlK7uudykmm1LuSyOxL5+
	 9oThGIamQg2LX284aNxdp27T6YNSgNqpno5i73FswL59JW+QCLTewPkjjxV7ASV1hzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iqQYvMc/KtxotCcV60pSQ1L99kyk29pxVeAJDYPuBAo=;
	b=u4WLp2SMOHMaz8F9rq88JLQBE7mZIVYmNhAJ9fYtp9Vs/rLaxns3KQZVmteglTTNSQBz
	 ZDHVLueNF77ELA9yPIeDB9K2tOe/dMwzCaWGvHeaqq0V+7rSVnrsf/XYGiwALFOURqywd
	 Q4vLxlwVLKeNCzUPOlbbDCtNRBq1h9zbEm3+PMKRS195zHo0wMl2LzQUKOqXsal5A2wzs
	 m0qlSmvaSlIqaK72I7js5tfS3wviQeckKsF0SG9fmmZocr5mQlqqWcbNVqzfVZTrkIPL8
	 oi6kYGVLbM4I41Q7Gpf/3B62/W62Gr9vc74rDjPkOdxSw9oaUHEZnB09oNQQLejSO+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSVGwweZ;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0FE606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSVGwweZ
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f02e836727so2384559e0c.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275269; x=1797880069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqQYvMc/KtxotCcV60pSQ1L99kyk29pxVeAJDYPuBAo=;
        b=DSVGwweZ30Mo5fsrRjy1lamjyctes5BUuUHRtLOBFLdHpQaKnJdW/qdhRvUXaDC8EH
         5lGeLnu2GSkSuHlrXJfc+W1LBW5TXVRkNPFD+CZnB4MWh8Z0Rddt71zcMhhz3piCLLn+
         AdqtSgcBjrfTSB2VtzkC6umJ+1ZEI0mQHfrco4btPaOsTPS3tGc2A9dHFIRWcCycSy3d
         RLhVrf7EXgVA3OO3UKpr1eu7AVrDDe/oPUrW3Zsr7+x7bMB/srMpanE7gGCru+dedY4o
         zG/Qrjg4GPSXApWE+hYABv2mZnYeEUykQFRFgnRvSuFVbRV5exRnVsBf2WiugLZl8dyG
         u2wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275269; x=1797880069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iqQYvMc/KtxotCcV60pSQ1L99kyk29pxVeAJDYPuBAo=;
        b=BMv3c91D+t/E1eqIHYka4VBE3BZNNo6egAVUAc8LKtOiQ/4S6TDIodizh/iNOvH3d9
         GZSx26dfF9KMzM3MR8sqjoKg9BB2cW0FsDsAObtnEuCN0MdTsxKvgGDCv2x9NpZE6Sy5
         c4LXZagXZTu5WEwwmjNmlReOblsDcVpeCfE5zC+FFcwqi7ghIITbmiOMX3hK6jQA2UzP
         i9WmtXiexmWQa/8jVoqF+TIb1+pF9qtJonmJPqREPMJRCHyhsQm9WcEP0SKSTnWvK+hF
         8YAwDFuSM1D9ewsTNw9mJMMs+AWtgf8kVZPuBRNxmAY5XHD/S3ZZef7F/7ydKMZdZB5/
         PIYQ==
X-Gm-Message-State: AB4q+uECzMhOEMNgIawZUMMpoq/WuN6TE/kXGBZTZfRRZVGOGYNAPcKU
	VYXD2S+nu4rXKiarCTs/z8PV+5C9Ho9AaT3Nsm9Yxl1bbECfDWaDF9K0uQ0rL1Iz
X-Gm-Gg: AZFdTZfg/E+EAD0Bs/ZrShyx1SVzxw793KYFeOJDrbUzs4WxQ11Q/zSDZo1FSTOidlL
	DAVYhSPqWXVenicHS8nHCHTQZu0gqnfbVDVkLtF/WCjEzQYleyWsVdsRa4I4GSTXIptk9XZF1Zl
	bB2bNGWzZAUydbJQ+AtHprzgUjFWB841pImIm3MV+cRGO6h4AaYNK05Y51Al1f3hWdx9B4ACsyt
	3GKcgLcZqBxmywndEGvKurIT1XMYPRpRYr4wQgUGTTe3RMqrDfaZs22Bn/mJmIO69y7rux8J1oi
	d8wIB8OwyqIw/odqI7xMOYwcTzlIIzgNBX/TaaAPFkTkk7RwblDDgieC0zl3G77hSIpVGm1R471
	QOrMlTAcMGdiswEai2AMWIuDxOrK5ZMOyBdqJTLyt3jgkYrqv/4yQXRQ8cqi6GcVctu/FsGLxKD
	esM/gRwHdb58nOjybW02rCkvpTSf/txw75ZdA3KiHDgn4+JMElOMK9CZFFIpGV+zQlLiuW/Tmd3
	+KBfI8JwtZKJeDfxJXCcTmDIVyEQxtAS01dMeJ1XpQ4wYl4mVJZcGBOUT/dzDKs4Iv46FB69Xsq
	FP2wmIq7EiQmPi5EF27N1R3DaAmvNOP18c+epxbxgvLuVZWjAq0wObB/8F7id8PX8WZeykjjhM0
	VmgJbLUQREncgHXZUq8Pe5j0/9AP5Wp8l/XZvLZiatQfVe44AcN/nS+CnuSl7zzeT/IciALQPjf
	/u
X-Received: by 2002:a05:6122:4f9c:b0:5eb:7686:48f5 with SMTP id 71dfb90a1353d-5f17eaa31f7mr4538096e0c.8.1797275269397;
        Mon, 14 Dec 2026 11:07:49 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1477a5fbesm2260597241.1.2026.12.14.11.07.48
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:07:49 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v14 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Mon, 14 Dec 2026 14:07:37 -0500
Message-ID: <20261214190740.1155224-1-luiz.dentz@gmail.com>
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
 net/bluetooth/hci_sync.c         |  25 ++++++-
 net/bluetooth/iso.c              | 122 ++++++++++++++++++++++++++++---
 net/bluetooth/mgmt.c             |  16 +++-
 5 files changed, 173 insertions(+), 25 deletions(-)


base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.56.1

