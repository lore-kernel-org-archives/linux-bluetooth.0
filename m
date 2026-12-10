Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931084;
	b=FeB/2SbNA+OpsuhEDLDc94F0DISd+M8Kfd1QIQlxa41z0Rjwes0P5BMP/Ax/nBOoqcYt
	 4lddplQmeO781wn1FYyxxLT+BBOsbQtAhDwtlGSHwXmmzqO4BVN69qJDvGzWH1zodSALF
	 q1SaupX2Mb+Rt16RDJtZbtxgd6wgYJxYAn+g9jSzUHZXcNrNRyG16cvK98RBBhRSPDrpf
	 mrsATemZYjsfCOgCAiLIbK/oDduxi/wr61sOkWhfKNFFKc5wBmIB6+poe935x+fz/LP2H
	 CPow8EkSlAeplPusK7gEq41i7AUmCgi8Y0/tPU0JfPKDE1eLQ2O9td5TREpKnLA6UQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gaDezDoULnW7NxTkqYTXrePaxsBEyaKetAiTAX6k63k=;
	b=dHgsOkzILxDNm7UULJhOXxBROHdpUhqzd/9BNoumDdUGa4MGCDjcPsRci1Ih4XFeKOQO
	 5YUeU/HcW1Rf171juCUwzPUTAa+C8bxnB/yuB3lZz98nFfcJLyNtgT4Ww2B2zUsfulsEN
	 GebXO7t4WR93PObI73ZrMupc/0KHXeAKcFjcgJE2O5jPzGrrIerWUiPpVTHa2ZfE7A9iq
	 stTOMTLPOcNN5jnLQJLWyccmwynYCBGn1d5buJSM0Pu7qKz0B+0i3AT+dSjDUikfymFNW
	 dfBST0fz78G4q4015q3YiN3dKCcS1IKMys89vksydGkg0rUnvXjQSWDFrfzPASE9GAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ew1Mc+1M;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB70606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 19:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ew1Mc+1M
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f02042fd22so61374e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931083; x=1797535883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gaDezDoULnW7NxTkqYTXrePaxsBEyaKetAiTAX6k63k=;
        b=Ew1Mc+1M7TGwysBl1QbCEs7tKLXNYsemRHbsubOYNCG9+7OEYQwdRVEEF24Nk5CrgF
         yZb5xdZyVYjbeov+XjN0t89HJ4bMK+fw7DmBqlwfuhN5WRcy0tewj10DUmwOn2bcMyWa
         jJRF2HQL43m1dv2wy6GcGEtNsBI8frMx6w0bL2SpVL/4IsR8E3zi8ZBBv/pLwXDD9A6f
         1oLwTF9f6x1+AR4X0s3Vg5XIopXbNvGIKZuByD5N8JaTPpI+Bpx1+7kfScL/GmcJjym6
         Pda86Vgm6CtlMG84EnuhR+4NNfUdJdL5M0jNbjvKNYSUPPMGF716oXUGLtEMNzx+VEyO
         lYqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931083; x=1797535883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gaDezDoULnW7NxTkqYTXrePaxsBEyaKetAiTAX6k63k=;
        b=aRXM9edmhdoqVNzmi6oRdVKRlYLy9/RYlV+ZSXHFWF9DsFSSDeW23nXrpu0GrG2div
         eUhTSBYG6clz/93/thGrnb0WIj5swtuNyemoe3ds8YEv3u58tK1jVgOO6NVo5yUSJNoC
         E9IU1ox95j8mdKekdHwA6PNddMHkj/r2i436uV5kfNLs/nfuOSK96V9nsVXGCIBjWXu0
         IuOwOdJfFBqp33Pu98YYsdp83S8K/d6zjwWTL9PAOMFiZnW4hG0wSgGiX+l+vA6qVTt+
         zYv16yg8MaCXxcq9uQjN9BjaxH+J/KXt4XFFqFXR2x1yzMLo1XMnbSAt+lPU8B+tBpCH
         gAvQ==
X-Gm-Message-State: AB4q+uHnaQT69rlomK27ts3r3FZyvjSD9RA/QaRUM6744wZAiBypMEpd
	cVxf1ZSpGUC2qcpIyPo++5r+N8qhJ4ckx6BqBzRGNrKSFHzjkYaeF8jcNFG+GQM7
X-Gm-Gg: AZFdTZd3MRdPTsroa1F2w4a+wpd3R9Sy6FHDBGunQ8I03WYXN2fDbi3BVW2AnTm7P5E
	JR5ATO7oIkxpJ9svgR8I+uYgqDbhleGTy5lhKNCqVR828iNQ+BbveACcgL3LUgHgJcwLgl/G0t7
	tPSjzkvny+zu38CA4W9ig63mcFyVNY8ObhURzd8bKGJrQan1BqukWYu4iPzhsHVNxb0peMgB52a
	i5te6VqV3SF8CAJ29Vv+9UoEs6sS0Bb6ljqwGaIf6zQrwav75f+WrBLLhX1UF1hGAy6xnTlJinP
	E0xOUrt8NIgnNbx+ngCfxendX6qsZhJqNuhzQUFBr825IrxRvNRvkh+3C6ifulgz7uTPW/tUgEF
	Lqy0vxBL3prlx/QLk3hEwJhoXY/RPmejwmZq6u+0m8kTKYatrcZMAOTeKiyZx/CEcJ7uGeEJE85
	T/tllVxxT/o2/FK0JZgcBrnAc9ei0zCX7Os8TraNa0CZpbOEGfA3hPiIGJml45/qLUOODmXHnGa
	EINVRu5SeyM3SJWkotSDBLBRf/xYQDxECvjNBuR9WYzHXz2BX/ZcH0BZTDGwgdxvdJzP54pnvCK
	gtoBA9b/+6Db8o4tHVBGXbjtmhOOJ1WvwpT5TW6vOwu1K2nRMs8LAHF/KZ6z385JbaBqUH/HEiG
	jhzJnsPbsYa/61wmZLl5qJfEtzcA4DQZyZHDdxdoIMPYUsNj89C6P4Ic=
X-Received: by 2002:a05:6122:328c:b0:5ea:9ec6:72b1 with SMTP id 71dfb90a1353d-5f06769b03amr454193e0c.23.1796931082723;
        Thu, 10 Dec 2026 11:31:22 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067a95a38sm125786e0c.11.2026.12.10.11.31.21
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:31:22 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v6 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Thu, 10 Dec 2026 14:31:13 -0500
Message-ID: <20261210193116.3763378-1-luiz.dentz@gmail.com>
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
 net/bluetooth/hci_event.c        | 23 ++++++++----
 net/bluetooth/iso.c              | 64 +++++++++++++++++++++++++++++++-
 net/bluetooth/mgmt.c             |  7 +++-
 4 files changed, 84 insertions(+), 11 deletions(-)


base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.56.1

