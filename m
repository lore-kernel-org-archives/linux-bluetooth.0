Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103497;
	b=Y9vplNJ1nuiHyEQTwajl9t0QK61m2nbuPu0VnBxOYRxdMS27mGoE81GH39x6qc2dATGa
	 1TRGXPJPyvruvkf3gmtjIH1axE0jNUIyllFDcqJrAFmzk7LCq3QhiuLi+ZA0kZ4KvuWQQ
	 GZmBoQxVG1F/r7rk0oH1dvDzFkGCmWixmMUAaDpYawImIIFdAlNlekeW9u+4PTiuMAbdL
	 bP/b6bsqEc2+Hife1AN+28J/pmRchGpPIBu4BFqdi+iWc1VzGoPvSwlsYTtffvfgGacXS
	 Ch52aEQQBr1VqZDtwjvL56EUyHbDAIFq5kdlL6293lLg7lxCnow7OU1tQ5KYYm3wu3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G1P/Q6S+ZYbrUlJcegZ7osTPKX4G5TDTsZTqwz3hOQA=;
	b=r03TFKrIA6HJ3ofgyw4uuHVFGAzMgxqje2vFcfmxjUeoFs8GuAkkTOiayABVoDYZqAnU
	 DfbL6+W2PO8TrSSIgSKXJuG4amNzZZWL2P6Ctly/9zgNuu5ijCGg2nlSQpneNuBpt6Bhe
	 +l9X22JYaHlHRwFwBcfqJ4+CSIpQ/90I0sSziYfdMPq0HPlQXjGZYt9f78VrPB2kDAur4
	 cu9z278mpHKseDPtLVZLDESTtoTl9wasP3d9Yj6HSC0oRsF6H+pufTv1bMaN1gX+Ynh5j
	 vb8cTGyCQh80uW8nfOqsGcPh/kRa5m+GDZwqU7TtZJIV99i1tpYfqcUvKOEVPiqpTYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bolDo7Ei;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205D9606A320
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 09:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205D9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bolDo7Ei
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1147376a91.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798103496; x=1798708296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1P/Q6S+ZYbrUlJcegZ7osTPKX4G5TDTsZTqwz3hOQA=;
        b=bolDo7Ei345InRomxmeZTHwMuQCzrPTDIEHWTuhnWqBEStLF5LekKqs9KmNr4BEU/W
         M4iXmCXbiLbo43TPoAVS60xaJDVuR0VpHd2BC3h/cFehlamPC6MH90+9l3Q6mULEyDjf
         sqUZte9+TTcUkkz0/oUeLGLRtuCcyOSLUvLXW7Bl2xeSXXcYnjXxTOL7t0asYG4Lud6k
         QcvPaiMIZbxo3GpQXXoy5R0LbAiwc1wM4fpYD3aWf6PkDOxSf66Lstg0V1F2w8ISWvQC
         8hmPT172PxtIiogjxQo8cZaBnUtjKHL2m8Su8rK7JImIkBrxZEmd0k2FQrgLlV8VbVU5
         tVAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103496; x=1798708296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1P/Q6S+ZYbrUlJcegZ7osTPKX4G5TDTsZTqwz3hOQA=;
        b=d32y1SCDDuMQeROryKIo9mXKd38fhzTvkqcxnNykotGnpm3jx91Ha/G1Nf4YJBrREP
         BEwmmwBaulcJnftSkpaUBN+Q/6GwwvFE8UiiXlUMPNbMbpdSNwb9GYgcOxT6tV/bYN1X
         2P+eunrIE1M23jiBLZ6VLAtpHVtqmwRMcxL9KGpUf3CNIrA/jxmJ7VuaIA0iT4zAc/rV
         7qfDJKmmW0ha2Qe4v94J5MNnljzV662qiMX9A6LdWgiEitIP4O/DpoVmHUjEsVWEOo0U
         1EeXJFsp2+0RwgcyRCT1jCZVXOdKCLVDislvlOQoAQnpkHGDlpmemoF8fUuaBLKfQO2f
         Hh+A==
X-Forwarded-Encrypted: i=1; AL+hErGsDbrh2m97BAUgDZH2HjhRPQ2dY3S1cOqQl9GhITLDCWk06Alx+tnCKSu+jjwvDxaMPnEcJR4ThJJzkP/72yE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmd3/2IX30/lssXp7WamRuH7HD31caOPe2bAz/M2d1HGiv9oAt
	i3RenyvxcSUUzCty6JElbws26xPSastZXHm83MbNMckx0Lx2KNqb3J6/
X-Gm-Gg: AZFdTZeillc2wP02xcriJKAsZNfEc9Jf5znMFroa4HcjsH7UTHBo5mQgt0aYiBlIRF7
	w7fZ0QtalpW3fXlgWC4aH1Dt2GJoi6GSx058noo52poqHY2mqfxGs7nlPBWkEMCO1Yay3fbGHyv
	uPbiQzMBeNJ6kvSqoEkz6hare3rqkbMzGTs8Y4tyjcdBnApGuYwdAhPLgdZ40GE4zrMbkGZKm9a
	2EeUSWEF+h5tx2aQf7ejNyl/lDh2m2zy8Fkd+B/Lv2Ws4yUYOBIOoxAi980dP5JNNw3i3L6C3sY
	hOMJpXYx+pYs9MBQexXuEwzmDfvcS5NgMDo1yxnYHQiVL4AxLmqA4UPbjM853fDIWJZZ702Zo9b
	Zj6xjH8XEI9sDI4z7P9Im8xSFYI+aOlHaPKOW0U8Ooq1Ct61qVMgecW9B2g09YuaF+FEa214x40
	DW4YGlwj6ilR/QDWDN4BPeXOniEm+amrT3uJ7J0+bDixx9f+DwSpJPeP9BOkSkMH/uxlxhgbmZA
	5dWMABlCii+S+3f3JNhZKxpxqeXb8qUfE+wAdRIvQkiqPZcneEYQvldZiAJhSTlL2SmfUm3FZ5t
	wqUxAFVpJH9wjNl7WGzVszXLu1oYQpg4rLGCwBqPgTOhPHCmP6oDXPH4WTqQvY/eklLkKsF0eIv
	yx9b5YvH7v5I4
X-Received: by 2002:a17:90b:4b03:b0:3b9:ba40:2815 with SMTP id 98e67ed59e1d1-3bbbb7c6cfemr7264917a91.53.1798103496277;
        Thu, 24 Dec 2026 01:11:36 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm27520912a91.16.2026.12.24.01.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:11:35 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Pauli Virtanen <pav@iki.fi>,
	jabla3000@duck.com,
	linux-bluetooth@vger.kernel.org,
	regressions@lists.linux.dev,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: hci_sync: Fix LE link drop when remote features are slow
Date: Thu, 24 Dec 2026 14:41:29 +0530
Message-ID: <20261224091129.416082-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Since v6.19 the host waits for the answer to LE Read Remote Features and
drops auto-connected and incoming links if it takes more than 2 seconds.
Older kernels had no such limit.

Devices with a high peripheral latency can take longer, for example a
mouse while a second LE link is up. They end up in a loop of connecting
and being disconnected.

On timeout, treat the link as connected instead, as is already done when
encryption finishes first. The features are still stored when they
arrive.

Fixes: a106e50be74b ("Bluetooth: HCI: Add support for LL Extended Feature Set")
Reported-by: jabla3000@duck.com
Closes: https://lore.kernel.org/linux-bluetooth/C3390118-87EF-411C-9D13-C56A46A07815.1@smtp-inbound1.duck.com/
Link: https://github.com/bluez/bluez/issues/3068
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in a VM with KASAN and lockdep, using BlueZ's emulated controller
    changed to answer late:
    - Auto-connect with ATT on top, answer after 2.5 s or never: the link was
      dropped after 2 s every time, now it stays up and ATT works. Same with
      LE Read All Remote Features.
    - a106e50be74b drops the link too, its parent doesn't.
    - "L2CAP LE Server - Success" in l2cap-tester with a 2.5 s answer failed
      8 out of 8 times, now it always passes.
    - mgmt-, l2cap-, smp- and 6lowpan-tester give the same results as before.
      Some iso-tester broadcast receiver tests time out now and then, with and
      without this patch.
    
    Not tested on real hardware. jabla, could you try it with your mouse?
    
    Not fixed here: after such a timeout the old request stays in
    hdev->req_skb until another command completes. A Disconnect sent before
    that still ends the link at once, but the host waits up to 2 s for it.
    
    An LLM was used to help with this patch.

 net/bluetooth/hci_sync.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..f73631f705c3 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -8675,6 +8675,16 @@ static void le_read_features_complete(struct hci_dev *hdev, void *data, int err)
 
 	bt_dev_dbg(hdev, "err %d", err);
 
+	/* The link is up, only the answer is late */
+	if (err == -ETIMEDOUT) {
+		hci_dev_lock(hdev);
+		if (hci_conn_valid(hdev, conn) && conn->state == BT_CONFIG) {
+			conn->state = BT_CONNECTED;
+			hci_connect_cfm(conn, 0x00);
+		}
+		hci_dev_unlock(hdev);
+	}
+
 	hci_conn_drop(conn);
 	hci_conn_put(conn);
 }

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

