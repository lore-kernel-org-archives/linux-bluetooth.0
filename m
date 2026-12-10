Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927390;
	b=zHbXyMHZYXI3pt48ZfdkpcUr4mmv0Y3xitftYILpjWjXifl75MyVft4awXj6FsEi2z9Z
	 EdQKutYOCgJA5JBPYH0ZSTclzqgJJhDHxy7fb0bLS4lejtc2T9DSRcpJoqGReuFYjzdim
	 VM5aHsh89uejfgXDj6JJ1ZWzEyJSVP9VZjElW7DU7CtYdSMViOxt9WyJRear8rqnCFV6U
	 mqqLRKWibD+NAFTfIoBCUydt4bRqwdOBClmhg3u5e7PMHFTmwcnRA1xii0YR6HzscgKx1
	 j1okKFiOmp0VcE3UvoYOV4VFY+ODDD46LtkQSuRmGJlLxHRLvwpNz8ACZqjk6o8/dZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+waQk9BxeRucI4LGM//To43hDQ7E3aUJydh42yFkg8k=;
	b=Bah/JAOsou/CT0ZyJPWlHFv7GVCqkcD04y5oGHdYiDe6v7lUt8OGLCZKqSwOB+w81h27
	 GaoTI6aDNZaNe2+cf3c3eCgmpI00uQXVhPLa+Vqz/BP9An9C1RuqJqNWz0snrTDTvDngj
	 ldnZ5cVFomqhu5LeeVz0xlcf4PIE0nNSdh+alISPPbfEZnDVtnHTNpwGLtWaNDRGkeq5z
	 6qIX6axZPuNJaqcrFq6smGjspl8vPTPBWq+RZiTZzFPtkNuwd6i59VSg7dyAce/TZ60el
	 w89bg4m7Hj7kZU+g57jG2a56p6Ab13vbSh7ZSYZMdRVS/SkEZn43xPvaio9wtLJGqFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+mWFoJ9;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF9B606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+mWFoJ9
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7dad1e3e649so78691137.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927389; x=1797532189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+waQk9BxeRucI4LGM//To43hDQ7E3aUJydh42yFkg8k=;
        b=h+mWFoJ9YUlM1Qj9Wl7PvM8w1mBqpgMkbZxGdnzNGaWI4A27EwC2aJhqwfrHXnzJud
         sBhduhMI/qCE9sCybYnyqSNSvo+9ZgwryPEKwZFtFEQdo1SgyIVvuFCi9d/O1mAJsk5Y
         QcTghQqLDTqEtkkJ8vTlzAkgHBKE2ybjwKLi/1owaGMJz5GHJs2hapRq675B+bV9s081
         U8LF2z31OhHR0Yzl8RPekvXRHLn94ygRmXgZtST8Fvj1hOgM5lqqhyYhOwNWhHdug/XV
         BB7vGnYULbU9EQrpUqXL8yerwn0H6kOfstayIfYsKwlRglQ2aq/EHOi3MrAd1I+2QgJg
         dM5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927389; x=1797532189;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+waQk9BxeRucI4LGM//To43hDQ7E3aUJydh42yFkg8k=;
        b=d1My+rxCWZupn/sv8wxywOAYqTa1gVfIbIpoZAzPIaoBwae2B+v6Q5nmbv9BOfZgsU
         0gGLkBmHKT7Hoyd3gVTn3t3pWbFLbMzO6oAggcbXDftrz5MaRUM9A23lD43N0KfW2ylN
         O6OLJT3ZacFH49wlmbEvTHg8YDW5IA65ZC1SC7wnOogekpGZYjYA+sPMF/ztrQRBCBaB
         8ZUC4s1rEg4lU/5ih7fToWKZY35WRn81U58zLxYcRNEpUImJ9C28GiXX4g4EuUev3cu0
         H28FfHk7H/Chf2vwAbGdKdZT4hBS7RZbxaD3Hb5Pxv6Jj1JLOFLYM4LnuVqIeHYIvjnC
         xKmQ==
X-Gm-Message-State: AB4q+uFe+Ff/4wdL0+ekQQgbVtv+MdnWAP3h4v5s1IHdvEBurapNNvJU
	2SeniGySVPoPRK/Itm2K3SHfjtC7j41cc814UMOqXeOm+Qihfg740Qa4S2Qk2pag
X-Gm-Gg: AZFdTZc5XJMt3K/30EFLm3vpj80zTFUm0bPdfLburw/SNFmk7Tgy2Wpz5VOCXGDoKNc
	GwfYOh/2IcxelYzTCssK21/7HM77UTI+0dXLas1a2x05HpbNe3uFjw6Jd7hE9PssjLgVdTsSD89
	kR82rQ1MipSVVc4aDOJ0A9vXRXQUqySMD96s/UTgRs462LmOJXqLdgc5oC8U7hzB7N5JzpFR5jy
	NITJ+DwBaM0f/Zjo5Pue8bxHVCrOyC1rK1ph4zTm6OPuxntxMxYzR/jJpkju25ndKJkypFFDxUY
	oVsv/3Oe6ahiG2qVXCjC2LJuCeuUD4AgNqYl/WDN6ob8y6VlAvWmiUmZuHIAopTLAimAYqFUNQ3
	H8BdQ0qxRvfHAo6ildauaQVSBiFKJJ5dCSD7wh7Foz/9CdPeM7Md0Vyqk32XYGpvPMa/D2rpem8
	+bjPMPBA1IsYqNchBU9K0KQX2qDceflM4Jz4srOy7tfdunW6Sb9wS928tVqwj3ihMW4Q3fKtzoP
	gwNz+9MH91l6H0gJZ+cMgi3+gCOHU6udVTr06o9/6bdJyuQi9/dfNghZPSFB9O+PW2BxWl9SWjp
	cGGhl4YClV2junfC2Z0zQYBGgwT6fNxd8aA9dIwm5o+qei12CnYX99m3Pl6Ks0jC6c1adT1euDc
	XOzppyQjn9QgdFsICBMK1WXg8mAKW8O8Uz/DPKvoJn4D5Gc+LWaHKHqw=
X-Received: by 2002:a05:6102:5490:b0:79c:99ea:2c9a with SMTP id ada2fe7eead31-7db48f4027emr4282695137.11.1796927389331;
        Thu, 10 Dec 2026 10:29:49 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm2488425137.7.2026.12.10.10.29.48
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:29:48 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v5 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Thu, 10 Dec 2026 13:29:37 -0500
Message-ID: <20261210182940.3737252-1-luiz.dentz@gmail.com>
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
 net/bluetooth/hci_event.c        | 23 +++++++++----
 net/bluetooth/iso.c              | 58 ++++++++++++++++++++++++++++++--
 net/bluetooth/mgmt.c             |  7 ++--
 4 files changed, 78 insertions(+), 11 deletions(-)

-- 
2.56.1

