Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357505;
	b=K8QHYoLRcjl1BE+V6KC3fxNpFyqHzd0zvXRRhoAki+vK2kKskroVA9UiTWRx/bdR9JT1
	 RikeS+b5M2SzJAxmxfDGrsYdbVL4bSvgJIyx6Wkqt4K4UFPB3s5VD9Lhp4pVKG1WHauVU
	 g4NJL/XYr6UTMnJkB2tE0YRmEqTXJ9ekZpiGy42T6yhuHmzR3towohNQMIyeJKekA9CFF
	 p4zvkc3k8tr4i7uYA1MbLV32p8j5IbOgg9eeQWCBwuv90vjThqNsyn9+kIOKhyPkNwI/Z
	 9UOGdNGdNDKQs/BoMQiRyKx0nTvjX6GITzCRc1pQy3ucjbiFj59QDvZS2bDfbfLD/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cEMF/mhucQ/DcjDtwx4BjU+q1csWr0QDsDLhSBFdmlc=;
	b=RRCCp/RfhHpa0EGoGc/qW3ikUTh3D6qkTJDYnZbGMlmHJfb4oHgaixI7DIs6wSk/U6H2
	 /uUIPhvTSYYjkJztqxHWP/3svmgAZU4WzwDyPBNJEwRkzelK3rFYkpjpUE+DEmpnUYJBt
	 DI3o/nba4EukBBZPIK9xMNNLHQurYON00fSA4xfvZwztDkAoRu7MgBnoNCFohWH8ZMWg+
	 QpAZYRhY8bMsHvcj4fPc4AIPNsCHn17sOkA+AUDkmHRgsL/FUKah6MEIQRSLaBr+C3qg9
	 RUu/MNnYxVVM1aACiQJw+nhVUk0EehhuJygVeh3t74Yc1njpQJHSyKfCv6O9jdvwSdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfMHew8L;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D5F606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 17:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfMHew8L
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso626506e0c.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 09:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797357504; x=1797962304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cEMF/mhucQ/DcjDtwx4BjU+q1csWr0QDsDLhSBFdmlc=;
        b=LfMHew8LXFbg+c1tY8AqY3oknkSrRT/EV1uce+DwLVZaE+qsHGgl0SVWotkH+1zalY
         Pq8ca/ZzltY1MvyjlbW137zLOKGPAK287pNbDpAbjx1qojRRtXGy5Nh/bLZuD9taUjsE
         /YENRaZjoALdXsAYi9bgItNZnrOtlPOCLURvXlXd/6goaOCRphmllPOjrIN2nGeaH8OI
         TQ5PSN2QYBRIP0IJc7/dG66aT6FaCtyXyiUuJhVLmRjR6yz+UtL+5qSlhaIV+ZAC5ml7
         y+3anUL4uaxDXlRRuIx7TMdcVcMwSazo9hs7mc79tfpbIUyiCHHVHLrPBEi0wjL6OozA
         igLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357504; x=1797962304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cEMF/mhucQ/DcjDtwx4BjU+q1csWr0QDsDLhSBFdmlc=;
        b=2jkUsKwFxHppRfyTPqKJwdCWKDvgED44XVkNNLqB9quRwF9xR/TXa3EqCTosPNHcL3
         WTgBnP2Djgf+lHGkk+LkDzdKfRJ/mU1WdQ8pbzObTeTccX2g1pMKoYwCgJLdaxJZH9l6
         BnPcfBDu4X+o8BOjo80nFrQB3wm3OP41WnYddggmvMqDe2BIu5EmKyYDUGgn/tdvsERL
         ziY4rxx95+wWk41ubRBON7HWsh+zRpbKp1si9OpFKLeGA2MgTCKG0bnmCdU0TvLItwmD
         EWGE2GH1W8+MukFAOuWF2mejw9NsUL8uYZm1hrDSZgRg6S6axaUysC14lgLeKQ2po1/A
         ChRg==
X-Gm-Message-State: AB4q+uHn9Niw0sTsQ4pfwg+yMoYGOMk1Zf8KlPbYXJ4jTEcEzyHrdyyz
	tq6NZvEYJm2qTeFIP5aEX6nMzzOsrDqLAcrMQ80rSh3Xefp/J95UkWVjQElBZDQEQVc=
X-Gm-Gg: AZFdTZe7R+vP0cif15THz6Mpwu5XdpLY7MkGnDj2trmMCx2DUof4979H5bqqmCk8WMi
	sRkLU1dfLLMT/N4clp+rlOmqX/8NuPFk4+HXmR5V8ECdAsDF9e8/q/t1anm3TxV+8EG3/mKyr6j
	Z2u+aqktyt03wu+YdKBSMR94Ai/THWZVs/Zv+pR+XiMpD2yx9nc0pN6IpoiT5pHrnvk8g6PZN30
	hBVPsZtl/ELkwd8Plks8C4Gv92torSViP/Pt6TRgk6uEHn7+euVLCQmrdfhA8hfJaugfLv/+2bD
	Z2fBbuvaKGhPEsUoyLsTSC5c1iFnTNmBGldEY9V3dc6r/k08trJTOZV7M/y6GG8ucrP7sDKC+du
	5yJdl1BiXumCzATH9i9aCVtsrp7RW0gmQKq8nQcUhTvt5rrebxXRz1XOJ2wO1jATmu/4JeKcTMs
	YS8A6QR7inVOGpXaYPy++GIP3rKFKPYxsIoU3pTWXhkwH7do62ATxLuO5En1tzAczZHNB0rUh0x
	AGkXs59uXx6c5GgSE9Y+P08y+oFbc5WAv7bynA+t9vTmnB/Ru7jlOX1apCcxkKo+VNYW5u/Pa6z
	ifcXLysdpt08urSBe1X4dGRPLYkrshAxU/MklCsU4uUZBiRC6Ee2EGzaA/sn96nYM09w6zR9aIM
	FkD71y2J8CHx3UFPLViC49GEiS2C3LkOCI9W0GLtAKA6sLkMBc6i6Gjc=
X-Received: by 2002:ac5:c0c5:0:b0:5ea:ca0a:374d with SMTP id 71dfb90a1353d-5f1a1454f4fmr702289e0c.17.1797357504030;
        Tue, 15 Dec 2026 09:58:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b3578esm760242e0c.16.2026.12.15.09.58.22
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:58:23 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v23 1/4] Bluetooth: hci_sync: Wait for RX submissions on failed open
Date: Tue, 15 Dec 2026 12:58:09 -0500
Message-ID: <20261215175812.1677267-1-luiz.dentz@gmail.com>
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

A driver can pass the HCI_INIT check in hci_recv_frame() just before
initialization fails. If it queues a Hardware Error event after the
failed open has flushed rx_work, the subsequent purge of rx_q can
silently discard the event and prevent recovery.

Wait for the readers that observed HCI_INIT before flushing work, as
close already does for HCI_UP. Successful opens need no grace period.

Fixes: 19b4e5701712 ("Bluetooth: hci_core: Fix queuing rx_work while workqueue is drained")
Link: https://sashiko.dev/#/patchset/20261214203457.1348942-1-luiz.dentz%40gmail.com
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v23:
- No changes.

v22: https://lore.kernel.org/linux-bluetooth/20261215145826.1632858-1-luiz.dentz@gmail.com/
v21: https://lore.kernel.org/linux-bluetooth/20261214212231.1399584-1-luiz.dentz@gmail.com/
v20: https://lore.kernel.org/linux-bluetooth/20261214203457.1348942-1-luiz.dentz@gmail.com/
v19: https://lore.kernel.org/linux-bluetooth/20261214194728.1197352-1-luiz.dentz@gmail.com/
v18: https://lore.kernel.org/linux-bluetooth/20261214190710.1154296-1-luiz.dentz@gmail.com/
v17: https://lore.kernel.org/linux-bluetooth/20261214181413.1116836-1-luiz.dentz@gmail.com/
v16: https://lore.kernel.org/linux-bluetooth/20261214170657.1024896-1-luiz.dentz@gmail.com/
v15: https://lore.kernel.org/linux-bluetooth/20261214160401.927726-1-luiz.dentz@gmail.com/
v14: https://lore.kernel.org/linux-bluetooth/20261214151932.893281-1-luiz.dentz@gmail.com/
v13: https://lore.kernel.org/linux-bluetooth/20261211202238.46312-1-luiz.dentz@gmail.com/
v12: https://lore.kernel.org/linux-bluetooth/20261211191533.14764-1-luiz.dentz@gmail.com/
v11: https://lore.kernel.org/linux-bluetooth/20261211153355.4081218-1-luiz.dentz@gmail.com/
v10: https://lore.kernel.org/linux-bluetooth/20261210194453.3777417-1-luiz.dentz@gmail.com/
v9: https://lore.kernel.org/linux-bluetooth/20261210163235.4149575-1-chandrashekar.devegowda@intel.com/
v8: https://lore.kernel.org/linux-bluetooth/20261207143213.3804076-1-chandrashekar.devegowda@intel.com/
v7: https://lore.kernel.org/linux-bluetooth/20261119174014.3355314-1-chandrashekar.devegowda@intel.com/
v6: https://lore.kernel.org/linux-bluetooth/20261113052538.3030771-1-chandrashekar.devegowda@intel.com/
v5: https://lore.kernel.org/linux-bluetooth/20261111193103.2992252-1-chandrashekar.devegowda@intel.com/
v4: https://lore.kernel.org/linux-bluetooth/20261027151930.386971-1-chandrashekar.devegowda@intel.com/
v3: https://lore.kernel.org/linux-bluetooth/20261027054408.318002-1-chandrashekar.devegowda@intel.com/
v2: https://lore.kernel.org/linux-bluetooth/20261023094033.212251-1-chandrashekar.devegowda@intel.com/
v1: https://lore.kernel.org/linux-bluetooth/20261014114752.174669-1-chandrashekar.devegowda@intel.com/

 net/bluetooth/hci_core.c | 4 ++--
 net/bluetooth/hci_sync.c | 5 ++++-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..e48231e29dee 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3081,8 +3081,8 @@ int hci_recv_frame(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	u8 dev_pkt_type;
 
-	/* Pairs with synchronize_rcu() in hci_dev_close_sync(), so rx_work is
-	 * not queued once the workqueue is being drained.
+	/* Pairs with synchronize_rcu() on failed open and close so rx_work
+	 * is queued before those paths flush it.
 	 */
 	rcu_read_lock();
 
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..4670e1489bd4 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -6169,7 +6169,10 @@ int hci_dev_open_sync(struct hci_dev *hdev)
 			mgmt_power_on(hdev, ret);
 		}
 	} else {
-		/* Init failed, cleanup */
+		/* Wait for hci_recv_frame() callers that saw HCI_INIT to
+		 * finish queueing rx_work before flushing it and purging rx_q.
+		 */
+		synchronize_rcu();
 		flush_work(&hdev->tx_work);
 
 		/* Since hci_rx_work() is possible to awake new cmd_work
-- 
2.56.1

