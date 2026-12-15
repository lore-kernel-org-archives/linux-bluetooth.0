Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346716;
	b=1wyGo90koHdyOdKJLfl8EKwi6H0EXLpxj3/sNaa7zHRa3yqUCrQhOyfVXLZmVDAg7u4y
	 V1pQTOVgWrbzpz434ZUPibvgPsI2MnKyFMphI9wSzlSK6SJN1czN/gttzGQwf+U3yd10v
	 Ib0BVUb6lfJ2i3jXVh7lYYE3A0rumZdmZUjk0RjrU37+hY+O/pbcG6LgyboutXohnvKCO
	 6YIT8Nkpn1lrEZpu+dlG5nmg0wdf/occmD7OeRWLOOuivomXPKmC8NeplT3Qap6/MSDU9
	 FvLmEBBjpprhRKnNQw+lTgJZf7ecm0FrVz/+/YgPbb73hgkBxK+GsnyaWGHBZ6+/p/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RqZIJHUlarf1NTGIXAGmOH+44Bz+NKVtZcxmjCgT5fw=;
	b=P9qf3c8s+3pK3eJK4QTnacdEQrKF3Myys3J3UpFRUOMaVmfzhAWRL0tMFGSJYky30owX
	 2DGCnRcieDGla2zyTqsFO5oGhcBySUMS0PXlJh1K8HEuF/UxkbSRYoQvbvNMQAGekxwxw
	 kAwmGEVob0eiTWi1GLfrhBwxF+a21SFEjJu9lFZybGAqBKhzm3WRczyhQWkya2gs0t3Kn
	 j0aw2izdOoT42z1kdasrqxZMwuZd93WS42kmX9qVzveMHpTp6ZQzwrp0QT6OPBJj1ApCX
	 0x5TBwh5CLXrjyynMWqeWYrBH+pAykrU3AqVM4+NsWkWJm2mgZ97kgyN7WvkjcGV1Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=st3xqNnW;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC2E606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 14:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC2E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=st3xqNnW
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9908c849564so180027241.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 06:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346715; x=1797951515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RqZIJHUlarf1NTGIXAGmOH+44Bz+NKVtZcxmjCgT5fw=;
        b=st3xqNnWjhJzX1MaTScYHT78zO53mGEAJjdD21B+zaIfdO/iJen6egtYG/gpjHcU4U
         r+5X4y36gGF8976oxE9E1cpx7wnNXWMRHwgLQKq2M5X4/4NLhrDEbBW062nMtYhbnEuv
         xyxAR6YCiH0bG15FsCB2M2pOl5HqQtXwaZSW6Wjm12RaenOZ1DBSnVqWL3Offfs6aUjC
         tFkl5jUAqUMM8SgJtXJunhDJpBHvNtOBHDAIlxzA4MbRORQCZLlT1UV8xSk2RrTmTFEc
         37Go+2GMrK8I505WFrg8lmN39zv7f+NXSmhl7hST8KNwTOT7xe+75qncgMVtjKOD4ngY
         Ki9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346715; x=1797951515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RqZIJHUlarf1NTGIXAGmOH+44Bz+NKVtZcxmjCgT5fw=;
        b=C9aOSPwyGMaxlOpXOWwj0VyxOjnXruRRkfJ4Hx6I/zfU33WUO/IROQYHw94M/YYkTw
         8hTEJzJG5dJ2UFM35buEzyyNk6iJc/Ey4E5xk9gqobY8jF1mpvGf42zQkwCteXSXIkms
         AhUt8+ZVskryCYGIqHE0FReN7ptZRVYbVJtDIlep6Lp3lFiGOttYtBqow6OQVgXqcr0y
         CBwIFakbv6YDEhAXKf0b56GEKW+fPEaTKozMMrrjHyn1yU5g/Hkf4HV+uZSUk+ip5cOy
         4/WBzY1bTOEWMspfstQkMg6rD+aFs1S8aJhGm5CrZk2lgcoDy7T3jdMMtsgtQyDrC99v
         Zt8w==
X-Gm-Message-State: AB4q+uFcQyVqdwmrwdOPhS/gDWRV35B6Xvq65lzW/7vOvQYacf6JM+Ji
	qtdEMzTZR6SZHIB19+oU3zowYJVgNbib1e/0XEA1NthL7Uklghl/IB8Kbt3YDGuHy8U=
X-Gm-Gg: AZFdTZcmgCj2jNhY0C3JCrRd9LW4Qe2D0YvguYrgZLm3WTy2V1C2ztJsX1A8XaoXeBC
	lfnEEl1LgNT/9ifQ5HKYReCBBNW/GHr/NuwLrk2gA9uCWKjT7Dx0xZPOeHfPYdyW/jGzESV/j+s
	/D4D6ecWtTBzvacbalwg7Su0VujBSwf1vW+AaV71UXxnDqEizEgDk7QOZ81v78JOLakdMQ3+SlQ
	9mJFccpJpcXompcu7k3lT0BLA7Q235tC8STPGpQtyLwgwBdd6GYR6mr8OxlJzcUsKr1ituvXVye
	B0avJ6FJbS4rEdt2H4b3ICh4mKr0eiuMelAG8zpSM7tFlsgEKAw7KY/D3iK5FLsUDS4+dhprGaW
	deKT5aFWGGcR872GMnwt8CbuOvCPrE9xmr1eKbgt5/Jmqi3eJUF5dxjGPuIVCO9RrwRomy+wAJo
	RhM1l+Tt0N8zmiaWCnHvGOAjhcSSH626WnHaqDjC7GZqE2aGlK1gtPhJMgL8FBQSyS/hQpSgOPf
	Cqst06mO0IymsgKBhP0WtxOLu+3GCtID6TqJeOEc/EvqLln3GvvwcFbudhYShpKkdkelA7wd4I0
	Av8ylZ2X9xe1o8g7vJP6MbbDhWk70jOOGmbLuB30pVYaUJDe5E1tSsEucKVYuHYYheWLRZvjDwc
	PooA+7kPr7CK6GkbBR3NYGjqVpldNCeJWItjyr3CC/cXTkM1lOVv2gyg=
X-Received: by 2002:a05:6122:d92:b0:5f0:4e72:3d61 with SMTP id 71dfb90a1353d-5f1a1756377mr922717e0c.6.1797346714834;
        Tue, 15 Dec 2026 06:58:34 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm537245e0c.17.2026.12.15.06.58.33
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:58:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v22 1/4] Bluetooth: hci_sync: Wait for RX submissions on failed open
Date: Tue, 15 Dec 2026 09:58:23 -0500
Message-ID: <20261215145826.1632858-1-luiz.dentz@gmail.com>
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
Changes in v22:
- Cite 19b4e5701712, which added the matching RCU read-side section
  in hci_recv_frame(), so the fix is backported with its prerequisite.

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

