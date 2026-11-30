Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012363;
	b=SleSAdqcjk2eQ5IC/pL7Xd4IX9djgl9zbTVQ6QM5cI1tedhM8YHmk53T9n/qIUy6oinx
	 BmRwNCCmMMoLspqLcNxrOjbxD54g9uZDVn8RQFC0X9Fza3WoZm1r6dY9GUsf5zbWP7IMV
	 wGHYz7Ila+RPyUuYilbe1yr9VJCTzx0NevhP0Lg38RV/QBQAJRKMVQWz9YQ7PC0DMaQ10
	 +WOefP4ATxZdSDkho4KTOBuNCJOrgEBypGqtSS4d4IlNJQrRwSgbFm7QgnmhgGLMhy0hw
	 rhkgUtJNaXz+JLX+bRICOeASlOPvc5IcJM8XmscOYHLl1Rruu1BOV4BEIcWGIa9hjZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sYXttp5IHiAYnW11ypM02EEaWDWeTG7LOMGX4FtIjME=;
	b=YNAQ7usuibDlpEGS7zXxF/4BTydzbOn6G3NSYrSFjVi+NbII7RwFKcT0pc1m2gWuyM7/
	 u6aWQRaPIkfHSGY19JxXL4RfB5DpfKf9X5Jowr+p+J+WTHZ1pFJt4yONGj5kH2s5j2X0A
	 PxYFaFkKSg3bdjTBg5EL5/zgJ4HNGyKZ1sUodhdTC1RpMxS0IpREljYb2FOa0bxRfGAyu
	 /GgdmuZLRRC05gTfUQNlfdnFrstiQ7/hw3OlbUVCnCrtGl6JidjOGzx/H0U9ogCOuEPof
	 29WqkUMppxBRn/Pc3OK14wh+CnoU8RDhkVm7MUTaWMds/HWRc4R++tjKYfXCRPqZNFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2cTSS56;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D7C606A325
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 04:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D7C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2cTSS56
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdb8c4233b8so441140a12.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 20:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796012362; x=1796617162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sYXttp5IHiAYnW11ypM02EEaWDWeTG7LOMGX4FtIjME=;
        b=Q2cTSS56q6Iy1EP0CMHGNVtGyWxAZTV1xxt3t44sFQp5iye33m9bEFx9lOZx0I5mHE
         fNNGzDzQHVHG5rye/Ebgmu1e7/PfZg8GgUI+3cB0dXgeoFQpyEKus+MYT49ZTOnJeSB4
         RMHkM6xaiRCG+ZytAeC11/j8fJgsySZaAmmtp1OVDKULhisEYtDZf/3xlgi/5pCMFrF1
         hYyZDiy0Upd4Vju6kteo38Udry0eBhPjArFMuomBSSj4za7ZumUJbuEr7WHrpcJD/YiZ
         h1Wu+j54GHlMVI2UJ7UsHUAwfWxuK18tBYiRhhqYcfinEyJSI0s9VYfdk1fWp7CIGLcl
         QXqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012362; x=1796617162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sYXttp5IHiAYnW11ypM02EEaWDWeTG7LOMGX4FtIjME=;
        b=MJucAh1CmZmjtdhCqdUi4z2gLmSyYpcmkX+PyGeUIFa9SZ5seAzG/kk7SiW6jqr1HI
         u5Duf04y5hhquadMiAYDMkSjkc+ygLs16jeOAfEdV2TfY9NSUsWdU2gKiyEj5ynqy9pL
         GCR2G31Wbqa81sXDS5sE6DJudoLzkZUL47SP5qxocLmG+DPjGudWMMKL+75SOCmxKXpJ
         djUMdU9NDE+lRx1HNeY3FZY0YY8yzubhUsp+MH/+/ZBtl65Zhj7Yemzp7E9VE6XlhbFN
         7TbutkSiPTrqadC3ZTaEgblrCheSWMiVTvmB72hnZjuh+10ZSDbIB/FQ89S/H9bPRKJs
         bIhw==
X-Forwarded-Encrypted: i=1; AL+hErFrjp92NjenzPDYrApfqXWmCJRVlnWkos1daZllSUWsuTu3xmXoTChi45M/R6VaZKOGnD8rXKsFa/o7JxwKqA0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vhTTNkJmYIpoBy+WfyK6gCgwRLr3wEfSOeLQMW3b9VcCxVHLi
	6Srpih5VmSmkO+WfPU/0/NPVuaG0IEp6+f78K01T2ignpWBknXPlZmTE
X-Gm-Gg: AZFdTZdmmuzgH9Qvnb7+GBlXYCNnU396EksBKPAblYUVlnwXNHQGRg30OfY4icmie6v
	QT2ewCkTPj3hjm2sR5p3S8C6YGKj1YfxuUvaaRUV2t/fIHC2N4ONErr898mtqfjI8seVwj1BwBi
	gQ71GQ47MpTdZcZ5SEDZqL7QaJMBm+cksC05Dv6gFGsc8UTz4HsU6W7Cs657ajcMOqGgZJtiv/T
	hCF/OrXZ814JcJL5+R08/AjXILIFvhH/lW2wZRtTY6d290pCiyI6TUuzl7EcL/EBiWVPFLmeKuZ
	NTjzkrkOO6S/bLFETqxubjknhHzVvEcN1dWIQbJH9BBrFz4g2z4v3XQjJ3xJwVA30FJy2uQdYeT
	CbJhaeYyKPRuk2X8hHiZVjMBTnKCrgHVubEC3t3+ZNyKphLU1bxYdrOmA6kY2g++z6QhdHNUVok
	LvwDNqi1b6OfD4C4bsFRElGuEd9/YKrl7WRlGTzrqSON8QsUnVbvZX+KV3xsJ6QHJynS4Qp7EO5
	EwPxdg3oMmbSE/qxgYCc2jJ8ZuNIENVBupXZbyarcYKHUgizZhlMSpKgaIKGyM7pLclFRZHU+wm
	slQnz7ebK9AXsA7Pz4wG7j/jJmpvhgIIPYcwMTjTXVINdUPu1GE=
X-Received: by 2002:a17:903:298c:b0:2ed:4b23:c41b with SMTP id d9443c01a7336-2f03f151d00mr511560125ad.3.1796012361709;
        Sun, 29 Nov 2026 20:19:21 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f105b76sm159432355ad.50.2026.11.29.20.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:21 -0800 (PST)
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
Subject: [PATCH 6.12.y v2] Bluetooth: hci_core: lookup hci_conn on RX path on protocol side
Date: Mon, 30 Nov 2026 04:19:14 +0000
Message-ID: <20261130041916.132-1-junzheyu1@gmail.com>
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
Cc: stable@vger.kernel.org # 6.12.y
Signed-off-by: Yu Junzhe <junzheyu1@gmail.com>
---
v2: standalone linux-6.12.y backport. Subject and changelog match
79a2d4678ba9. This tree has l2cap_conn_hold_unless_zero() and
iso_conn_hold_unless_zero(). sco_conn has no kref, so the SCO path
is unchanged.

 include/net/bluetooth/hci_core.h | 11 +++++----
 net/bluetooth/hci_core.c         | 49 +++++++++++++---------------------------
 net/bluetooth/iso.c              | 30 ++++++++++++++++++++----
 net/bluetooth/l2cap_core.c       | 23 +++++++++++++++----
 4 files changed, 66 insertions(+), 47 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index f846865db..22ac4870a 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -843,7 +843,8 @@ extern struct mutex hci_cb_list_lock;
 /* ----- HCI interface to upper protocols ----- */
 int l2cap_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr);
 int l2cap_disconn_ind(struct hci_conn *hcon);
-void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags);
+int l2cap_recv_acldata(struct hci_dev *hdev, u16 handle, struct sk_buff *skb,
+		       u16 flags);
 
 #if IS_ENABLED(CONFIG_BT_BREDR)
 int sco_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags);
@@ -862,16 +863,18 @@ static inline void sco_recv_scodata(struct hci_conn *hcon, struct sk_buff *skb)
 
 #if IS_ENABLED(CONFIG_BT_LE)
 int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags);
-void iso_recv(struct hci_conn *hcon, struct sk_buff *skb, u16 flags);
+int iso_recv(struct hci_dev *hdev, u16 handle, struct sk_buff *skb, u16 flags);
 #else
 static inline int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr,
 				  __u8 *flags)
 {
 	return 0;
 }
-static inline void iso_recv(struct hci_conn *hcon, struct sk_buff *skb,
-			    u16 flags)
+static inline int iso_recv(struct hci_dev *hdev, u16 handle,
+			   struct sk_buff *skb, u16 flags)
 {
+	kfree_skb(skb);
+	return -ENOENT;
 }
 #endif
 
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 3a713084f..fe2900960 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3865,13 +3865,14 @@ static void hci_tx_work(struct work_struct *work)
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
@@ -3883,23 +3884,13 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 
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
@@ -3940,13 +3931,14 @@ static void hci_scodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 static void hci_isodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	struct hci_iso_hdr *hdr;
-	struct hci_conn *conn;
 	__u16 handle, flags;
+	int err;
 
 	hdr = skb_pull_data(skb, sizeof(*hdr));
 	if (!hdr) {
 		bt_dev_err(hdev, "ISO packet too small");
-		goto drop;
+		kfree_skb(skb);
+		return;
 	}
 
 	handle = __le16_to_cpu(hdr->handle);
@@ -3956,22 +3948,13 @@ static void hci_isodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	bt_dev_dbg(hdev, "len %d handle 0x%4.4x flags 0x%4.4x", skb->len,
 		   handle, flags);
 
-	hci_dev_lock(hdev);
-	conn = hci_conn_hash_lookup_handle(hdev, handle);
-	hci_dev_unlock(hdev);
-
-	if (!conn) {
+	err = iso_recv(hdev, handle, skb, flags);
+	if (err == -ENOENT)
 		bt_dev_err(hdev, "ISO packet for unknown connection handle %d",
 			   handle);
-		goto drop;
-	}
-
-	/* Send to upper protocol */
-	iso_recv(conn, skb, flags);
-	return;
-
-drop:
-	kfree_skb(skb);
+	else if (err)
+		bt_dev_dbg(hdev, "ISO packet recv for handle %d failed: %d",
+			   handle, err);
 }
 
 static bool hci_req_is_complete(struct hci_dev *hdev)
diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index 2733cc8b8..4e3584266 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -2424,13 +2424,30 @@ static void iso_disconn_cfm(struct hci_conn *hcon, __u8 reason)
 	iso_conn_del(hcon, bt_to_errno(reason));
 }
 
-void iso_recv(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
+int iso_recv(struct hci_dev *hdev, u16 handle, struct sk_buff *skb, u16 flags)
 {
-	struct iso_conn *conn = hcon->iso_data;
+	struct hci_conn *hcon;
+	struct iso_conn *conn;
 	__u16 pb, ts, len;
 
-	if (!conn)
-		goto drop;
+	hci_dev_lock(hdev);
+
+	hcon = hci_conn_hash_lookup_handle(hdev, handle);
+	if (!hcon) {
+		hci_dev_unlock(hdev);
+		kfree_skb(skb);
+		return -ENOENT;
+	}
+
+	conn = iso_conn_hold_unless_zero(hcon->iso_data);
+	hcon = NULL;
+
+	hci_dev_unlock(hdev);
+
+	if (!conn) {
+		kfree_skb(skb);
+		return -EINVAL;
+	}
 
 	pb     = hci_iso_flags_pb(flags);
 	ts     = hci_iso_flags_ts(flags);
@@ -2480,7 +2497,7 @@ void iso_recv(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 			/* Complete frame received */
 			hci_skb_pkt_status(skb) = flags & 0x03;
 			iso_recv_frame(conn, skb);
-			return;
+			goto done;
 		}
 
 		if (pb == ISO_SINGLE) {
@@ -2556,6 +2573,9 @@ void iso_recv(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 
 drop:
 	kfree_skb(skb);
+done:
+	iso_conn_put(conn);
+	return 0;
 }
 
 static struct hci_cb iso_cb = {
diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index bab8caf18..e7915e847 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -7895,13 +7895,24 @@ struct l2cap_conn *l2cap_conn_hold_unless_zero(struct l2cap_conn *c)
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
 
@@ -7909,12 +7920,13 @@ void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 		conn = l2cap_conn_add(hcon);
 
 	conn = l2cap_conn_hold_unless_zero(conn);
+	hcon = NULL;
 
-	hci_dev_unlock(hcon->hdev);
+	hci_dev_unlock(hdev);
 
 	if (!conn) {
 		kfree_skb(skb);
-		return;
+		return -EINVAL;
 	}
 
 	BT_DBG("conn %p len %u flags 0x%x", conn, skb->len, flags);
@@ -8028,6 +8040,7 @@ void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 unlock:
 	mutex_unlock(&conn->lock);
 	l2cap_conn_put(conn);
+	return 0;
 }
 
 static struct hci_cb l2cap_cb = {

-- 
2.53.0
