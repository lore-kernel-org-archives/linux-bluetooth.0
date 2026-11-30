Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012369;
	b=oBh3nVx1zGZpHWD2mzJwMrgU8IxrA77+6kMN1QmWFpucj8UeFB0mS9BNtyQFQw3ZBJzw
	 ahNDtgKamvdmNjcW0ZaqSJMz6rykWYe3eSx4OLhoOU5YSiCyvXtwIz4DHKwOwrf7xU9dt
	 2z5WapWF02nfJl68DLQxhosrV0OLSMaYAPepJmkgaHGJWZb4ZDXCkABhqBqki3ewoaxwu
	 I1IPXvLqI4ZEKUkYq7l6k4KnQMgbtk+n1GqWEOlJp4/0xcQZmaKhNFHcN+gHLjoQDtYeX
	 g+dRN1aqfLg8bFKJqveLrIs3UiKwzvI3DRucH+ntGvdJy2cF356bl5M2oBwbBbZlWHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4qT9F17kJM9YofIQ1Yp4PILOhkDaKYmLTN3NcVAnEWM=;
	b=PAckjpatSZhYjrq+ZQ9jbdmZONkvY3orDgnHo7HJXINClYmCOnHoUxUSp0Sf06NveyQM
	 +FxozmWmrCBBQRakzIjm6mYPMo9yKYt8cynVd1+b/E0p3/V5+drDIzEfPjmsmwKnNnA5u
	 UOtFk4wxbGN/q2d9fa6m2nHsBt83cNdyXvQKNkuPSmi9Zu+oJ261Tdaj70jEkMhaVPtLq
	 Kdu4sI6qm+OMRNdnHwB3MMCgcldbXRVNGjdjbGd9YYjGTGZYv5mfLJB+HkXVEISidTjPh
	 r0tF3ZDVExJfZL3j9vPG4SS7SCA7Mf2zwWqZuIRZpjUkpFEHZ8JGqtNGe2iy8cxmBqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hi3RAGD6;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1CF606A332
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 04:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1CF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hi3RAGD6
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b5e147f101so1116691b3a.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 20:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796012369; x=1796617169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qT9F17kJM9YofIQ1Yp4PILOhkDaKYmLTN3NcVAnEWM=;
        b=hi3RAGD6fXJzFm0eaZS/J/GOUgXZiYhO+GCqIdroYNKUl5NKc1myzQotU4m+EYpUc1
         2ULeiLjlfF48lY3heZvaj2R2kYVFcbkwu7Sb7pYweyxBbujfaMAq9PsuB/RrV3lLKvji
         IK4PMRNc0JZpbTvbKUjl5BKMTVoJeJyMC3/m2O5W6an7AK2DhD4qOWYBlKs2FGtIMhke
         grQxePOT2J1/OAPfG1+1+wSyEsZg7qjKhRGP45AxiKDtvmQtPgb25kwR/H3Cis8WIQjG
         ru+6N0MuvbhqPcsltq5ajRjdf8p0SrKuyhECByhcCZfuKfNX6TzNZ7isJaS2bXyi+Jhw
         xciQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012369; x=1796617169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qT9F17kJM9YofIQ1Yp4PILOhkDaKYmLTN3NcVAnEWM=;
        b=bhK8N8eASMfjcM7HVgoikt/lPWYBJphh6NTHtHXyFezz4QGzY6HMmt+40dmQspxI6L
         F7Z3r+fwvbjuG+zxSqW9cdPsT/xEYNuCb4ov4YpaTDRYUEF4knRrZfOSmDqY3lw7bBnP
         Qj4JGW+b0VpK/AC/OItPvuOd/BtO0UBljwjx1d9dCE46gJX50LqgCs4i85f5lTAxrS1L
         90bSnnfzyONHjSJlb36wMeMnCWWX/5CA5j7LkMUxXO+LcMU4YB6GRrme6H31EZEMspN1
         BpYRM7to2mSYv/4yheB7Rc0inNPLHm9HLINTr6t2HCIryCQsQauEmFLsJS2OgmSARw3z
         ALqA==
X-Forwarded-Encrypted: i=1; AL+hErHmqzXumXdLz3jOy3PH9IRH4ESyaKmN+BdF/2nMdtmRjsF0UTWqinLuJcwjT4U2Uvvt1sdVDQCbrIz9uNwNA90=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lJmozhBaBhKuXv8qsE1aCEmmG1K08bCr4OvytNU8p3kFQTIBA
	ZRLGWfzF2JLG1O7BQKfucxghQCs8ZubEVqnb3Wtu2xyuuzElgUHLN7LM
X-Gm-Gg: AZFdTZcT6CytmENkEhQtPAaRew1d+I4Ht9Px1vjIT67Bs0EQD8s/xNhyXPNSn1u7Wa2
	cNLHT1zoTrjTZ5WWUe37IcYIF4HbGSWAsqcMjG0lunAyddQ8mWjNndUWKnTrj9paRMnCWQCIpv1
	PmjkYrTa9492SXqQufWfe7xsK11C8IocojeJ2nRk6ZP1Vujj7ZRwvhtN+bNV5Q/3MdFiyUKqfRe
	XL/AMRU5KZaCj58Ez8byh/ToVrUaC4sevFO6SaFzvWWHTfKTCWLBhg+1NjMMxAdelxDSBG+FDhq
	R+Jy3L9BleJQC/hrRtIs2/3FoCdHBbsqub7jilF10znh7Aebq1m0LxpsimcPfHVf/vxWau137ty
	YAogQql2qzk0HJnMu3KK61qY0vMRoYiZP9xDcG5XcGVcFPYIfScPi4mDLLrCRQAS/DLU0QWG5y/
	qgiCHo3MRt93gPuh8Viy8svonQEDxJaT1aY8NcfceVwFM4a1BNsfWc1VcQ26P/RMeNKGmTg7lsZ
	lu9D1N3QtUWeVfueKTkDQuCOTGkoLnE2W+Ks4VV2HVRGIUbwDRKoM2JUUJTy9Db2mpIjaalg5Gk
	WUJFlypt4f6F+Sk4gQES9IneDtks7yyLcDBXKGO49s5Zd3AZ8A==
X-Received: by 2002:a17:903:1c9:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f03ee6aec7mr553050835ad.0.1796012368761;
        Sun, 29 Nov 2026 20:19:28 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f105b76sm159432355ad.50.2026.11.29.20.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:28 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: stable@vger.kernel.org
Cc: Yu Junzhe <junzheyu1@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Johan Hedberg <johan.hedberg@gmail.com>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	syzbot+d32d77220b92eddd89ad@syzkaller.appspotmail.com,
	Pauli Virtanen <pav@iki.fi>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.1.y v2] Bluetooth: hci_core: lookup hci_conn on RX path on protocol side
Date: Mon, 30 Nov 2026 04:19:16 +0000
Message-ID: <20261130041916.132-3-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026112622-galley-skipping-e8a2@gregkh>
References: <20261118123533.25-1-junzheyu1@gmail.com> <20261119035758.45-1-junzheyu1@gmail.com> <2026-11-19-1-daily-reply-0012@kernel.org> <20261126075554.106-1-junzheyu1@gmail.com> <2026112622-galley-skipping-e8a2@gregkh>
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

From: Pauli Virtanen <pav@iki.fi>

commit 79a2d4678ba90bdba577dc3af88cc900d6dcd5ee upstream.

The hdev lock/lookup/unlock/use pattern in the packet RX path doesn't
ensure hci_conn* is not concurrently modified/deleted. This locking
appears to be leftover from before conn_hash started using RCU
commit bf4c63252490b ("Bluetooth: convert conn hash to RCU")
and not clear if it had purpose since then.

Currently, there are code paths that delete hci_conn* from elsewhere
than the ordered hdev->workqueue where the RX work runs in. E.g.
commit 5af1f84ed13a ("Bluetooth: hci_sync: Fix UAF on hci_abort_conn_sync")
introduced some of these, and there probably were a few others before
it.  It's better to do the locking so that even if these run
concurrently no UAF is possible.

Move the lookup of hci_conn and associated socket-specific conn to
protocol recv handlers, and do them within a single critical section
to cover hci_conn* usage and lookup.

syzkaller has reported a crash that appears to be this issue:

    [Task hdev->workqueue]          [Task 2]
                                    hci_disconnect_all_sync
    l2cap_recv_acldata(hcon)
                                      hci_conn_get(hcon)
                                      hci_abort_conn_sync(hcon)
                                        hci_dev_lock
      hci_dev_lock
                                        hci_conn_del(hcon)
      v-------------------------------- hci_dev_unlock
                                      hci_conn_put(hcon)
      conn = hcon->l2cap_data (UAF)

Fixes: 5af1f84ed13a ("Bluetooth: hci_sync: Fix UAF on hci_abort_conn_sync")
Reported-by: syzbot+d32d77220b92eddd89ad@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d32d77220b92eddd89ad
Signed-off-by: Pauli Virtanen <pav@iki.fi>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: stable@vger.kernel.org # 6.1.y
Signed-off-by: Yu Junzhe <junzheyu1@gmail.com>
---
v2: standalone linux-6.1.y backport. Subject and changelog match
79a2d4678ba9. This tree has l2cap_conn_hold_unless_zero() only.
sco_conn and iso_conn have no kref, so those paths are unchanged.

 include/net/bluetooth/hci_core.h |  3 ++-
 net/bluetooth/hci_core.c         | 25 ++++++++-----------------
 net/bluetooth/l2cap_core.c       | 29 ++++++++++++++++++++++-------
 3 files changed, 32 insertions(+), 25 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index f47a88d39..1a483be00 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -824,7 +824,8 @@ extern struct mutex hci_cb_list_lock;
 /* ----- HCI interface to upper protocols ----- */
 int l2cap_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr);
 int l2cap_disconn_ind(struct hci_conn *hcon);
-void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags);
+int l2cap_recv_acldata(struct hci_dev *hdev, u16 handle, struct sk_buff *skb,
+		       u16 flags);
 
 #if IS_ENABLED(CONFIG_BT_BREDR)
 int sco_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 7ec3af3a4..580921ff4 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3802,13 +3802,14 @@ static void hci_tx_work(struct work_struct *work)
 static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	struct hci_acl_hdr *hdr;
-	struct hci_conn *conn;
 	__u16 handle, flags;
+	int err;
 
 	hdr = skb_pull_data(skb, sizeof(*hdr));
 	if (!hdr) {
 		bt_dev_err(hdev, "ACL packet too small");
-		goto drop;
+		kfree_skb(skb);
+		return;
 	}
 
 	handle = __le16_to_cpu(hdr->handle);
@@ -3820,23 +3821,13 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 
 	hdev->stat.acl_rx++;
 
-	hci_dev_lock(hdev);
-	conn = hci_conn_hash_lookup_handle(hdev, handle);
-	hci_dev_unlock(hdev);
-
-	if (conn) {
-		hci_conn_enter_active_mode(conn, BT_POWER_FORCE_ACTIVE_OFF);
-
-		/* Send to upper protocol */
-		l2cap_recv_acldata(conn, skb, flags);
-		return;
-	} else {
+	err = l2cap_recv_acldata(hdev, handle, skb, flags);
+	if (err == -ENOENT)
 		bt_dev_err(hdev, "ACL packet for unknown connection handle %d",
 			   handle);
-	}
-
-drop:
-	kfree_skb(skb);
+	else if (err)
+		bt_dev_dbg(hdev, "ACL packet recv for handle %d failed: %d",
+			   handle, err);
 }
 
 /* SCO data packet */
diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index d7bb11931..a8a3afabe 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -7908,13 +7908,24 @@ struct l2cap_conn *l2cap_conn_hold_unless_zero(struct l2cap_conn *c)
 }
 EXPORT_SYMBOL(l2cap_conn_hold_unless_zero);
 
-void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
+int l2cap_recv_acldata(struct hci_dev *hdev, u16 handle,
+		       struct sk_buff *skb, u16 flags)
 {
+	struct hci_conn *hcon;
 	struct l2cap_conn *conn;
 	int len;
 
-	/* Lock hdev to access l2cap_data to avoid race with l2cap_conn_del */
-	hci_dev_lock(hcon->hdev);
+	/* Lock hdev for hci_conn, and race on l2cap_data vs. l2cap_conn_del */
+	hci_dev_lock(hdev);
+
+	hcon = hci_conn_hash_lookup_handle(hdev, handle);
+	if (!hcon) {
+		hci_dev_unlock(hdev);
+		kfree_skb(skb);
+		return -ENOENT;
+	}
+
+	hci_conn_enter_active_mode(hcon, BT_POWER_FORCE_ACTIVE_OFF);
 
 	conn = hcon->l2cap_data;
 
@@ -7922,11 +7933,14 @@ void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 		conn = l2cap_conn_add(hcon);
 
 	conn = l2cap_conn_hold_unless_zero(conn);
+	hcon = NULL;
 
-	hci_dev_unlock(hcon->hdev);
+	hci_dev_unlock(hdev);
 
-	if (!conn)
-		goto drop;
+	if (!conn) {
+		kfree_skb(skb);
+		return -EINVAL;
+	}
 
 	BT_DBG("conn %p len %u flags 0x%x", conn, skb->len, flags);
 
@@ -7954,7 +7968,7 @@ void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 		if (len == skb->len) {
 			/* Complete frame received */
 			l2cap_recv_frame(conn, skb);
-			return;
+			return 0;
 		}
 
 		BT_DBG("Start: total len %d, frag len %u", len, skb->len);
@@ -8020,6 +8034,7 @@ void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 
 drop:
 	kfree_skb(skb);
+	return 0;
 }
 
 static struct hci_cb l2cap_cb = {

-- 
2.53.0
