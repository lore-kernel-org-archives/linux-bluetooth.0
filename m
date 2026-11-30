Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012366;
	b=uzU369HacyHkYCFRR1Mnve60xi/1irPOXT5p2Kz2P8Om8CnUeNLys0yaPuYKtcWO1myz
	 ogLlklK3a3Li0D8LrawRWIlFcc/z69hK1QD2JWBxMAuE5PovkXQOE7G2qTKki09EfdFB6
	 pheESh8vVi9Sxz9asOfSsRybqXGAKO6plNa5L4S6G6CyEB0wd3dh/4HCbD46PkoQGsXWC
	 Oh+17VuKRn8ue9DiC6j9D7/6EtyDNR0emz4T5rnYjjALR3ZWYGyJl223VZ0+sPiVE9VbU
	 Kdfw6ouCp7NmTbqa3va+fRvNBB7/NEtMNzE2vt4oZPDE/bolvO30ERGkBKUAIgaKmOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5gXVJ2IuHgWmVLzKOMhNc4VulMN5SX3sr5INBYNra40=;
	b=xTHGAWvLX3JLcMVYXtNHUHpNY/8RWl9r/bmGEbd/K0mvYVoFU4n/7l4fx0UMcEIqe0nY
	 ryfLR03+I88IfK6cu1bxPo24UvqbbOhGQnCpQpO39/T2LQQrVidJWs95Izodq6VgnFaXa
	 iyFiIppm7IKdKyc9Kot4GWRrLcSiBdte8/WyOrFYvx3ExvsrvQPNrBTMFnGtxOH0mlsuE
	 S+0XyG+wk/Q/vrRSkMTzuGgNKOTzTUT1UU9if2oDZvlSb4osIydk6fCc2UpBUK4zKg30j
	 sE+09RZATsZMnBtvSqKnl7nfA3I3iaFfRDqclmz6xc8mK+gn6QnC+kJzKgui6Ei2kWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ou/hQBD4";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1C6606A325
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 04:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1C6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ou/hQBD4
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0d6a9e664so5943805ad.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 20:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796012366; x=1796617166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5gXVJ2IuHgWmVLzKOMhNc4VulMN5SX3sr5INBYNra40=;
        b=Ou/hQBD4hnunsuYFrlEWZ/kf47F6jR7VB1DpOt+mDhjPVBVQUbzGHKafOsu7BcYks2
         Mt4xuxLfijwiA2mbHN3Q1yvfT6IKxZB7LJoYwn7h8VAFZpYoYKQcLXqRig5m8gVty/o5
         XpLSmarAwCdl34uvvkqWxY9MG73mzizlXAKQnX5OkeVdFgIHsRIvczlHV1fw8bWZNw7H
         VwKxg1AxVlk2q42E+Cxk5DDD/8mgdSbZqM/mTx2dt7eisjGP2HkqJMPkcPdRF2TtGXD3
         WJpwaz9HRiIDOUJQ7hJadxSlVsy6m6sUiYUVM+7SevJll7kHTe/fhkoI9Pe7B0EWtyDg
         BmZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012366; x=1796617166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5gXVJ2IuHgWmVLzKOMhNc4VulMN5SX3sr5INBYNra40=;
        b=fcNnEfYvC7XfHQLjjxK+k6j+lC/mEXEXWbuAbVk0hKfI45vFNxYk5pMrkcSOoO89xV
         0W4qZgoQR8wI6t21CBf7wVI39V5dUyPTZfdC567eyOBC2o4r0yKsHR2vDGGeDSg5SsP5
         XY63tQB8f95Ixerirodoly3diobhAvo8hNmB9VOdC28NL5Yz4Qyc4lT0GUEGoXHUeA1k
         qS1Zp8d/o4SyCH3VK9Zki4be43FizCJBraYRw0Z+baqV8RAl8ljILquS45KOXBtI0QJu
         /1ut+VsUHRzQukqPZ0DgSD6iJDiswV+eBnWz0XUmq941dULs819X/n9XTLf3fVQxXX5z
         Rrrw==
X-Forwarded-Encrypted: i=1; AL+hErEVga/jOKVgcUWICpNCtPYEJekrK4mOed+3833XZLKpmM3N7skGJbcFwgffW2OQxglS8pdhrK1m0u+WuP8aEiA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mzJsPOWYZi7livQaXMRSmfIVVdyCzCK+RxjjJCZwrN/fvouAw
	Xpmvy4GZeBevpJiGPDMCHQoBJo5yupT3bezK5jSlTHJoGlybdMrPlCtb
X-Gm-Gg: AZFdTZc5Xn9rWmEgiuS/Qk4h6AsV863rrjSAjPljejCGWOyeIiyL1plNfus0A/pU5NU
	OjVMmNYVGlkKdiq4MKNqgBC0/SiLfcNUsTp8u5Nbmhic0lGIJSHBdVLhHS59bhFnrEPULQ3cFdK
	7fLsfruYI3ZFADNOiONvPYEA9GwA1wSjNVi5S7fv6MwUQ8NpvzECyT9RU36qKQ1XNZVbF8XIjYX
	wSklPl9Mc4yTw/WPkM3LauzbO6A1xwcmJ9wLBfIdgdefda+ZYitmBH5Oc9j3KuHM9r6ZdKHlHIa
	t3EM9pNDbGKUm6gJ6T/w1Uez+GqV1cmiZKNlouqt16kf1Qg5k+zpdYN9//QQi3WAwo0DoBlYAh8
	EVNCad/hahdM7fj4zEssD53dZ+xoJzN1MMuNohLQ+GggGkcHHSEcLBrJYMtxa8pgo99Ufy5VYva
	J/y4/sdL37hDx7ATM4V4TilWYmOZAi7I7zqtCZqtdC8XfrbvVLFGC2PLYFXh0YH0eCQCI9azKgW
	WI+cLu7BQ3nZEADDp5YmA+Rp5rUWk/UZxJiOb/a9S6C4Sc8V7lN1RCcFFbtShiVG6P2VoT+TlGd
	XoM7aMmPNc9g4CTtQkw5UTEHSRLI677avfufmffKCQB3ghm3UA==
X-Received: by 2002:a17:903:298c:b0:2d8:f4d4:7044 with SMTP id d9443c01a7336-2f03f21d05amr526191885ad.3.1796012365806;
        Sun, 29 Nov 2026 20:19:25 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f105b76sm159432355ad.50.2026.11.29.20.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:24 -0800 (PST)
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
Subject: [PATCH 6.6.y v3] Bluetooth: hci_core: lookup hci_conn on RX path on protocol side
Date: Mon, 30 Nov 2026 04:19:15 +0000
Message-ID: <20261130041916.132-2-junzheyu1@gmail.com>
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
Cc: stable@vger.kernel.org # 6.6.y
Signed-off-by: Yu Junzhe <junzheyu1@gmail.com>
---
v3: standalone linux-6.6.y backport. Subject and changelog match
79a2d4678ba9. This tree has l2cap_conn_hold_unless_zero() only.
sco_conn and iso_conn have no kref, so those paths are unchanged.

 include/net/bluetooth/hci_core.h |  3 ++-
 net/bluetooth/hci_core.c         | 25 ++++++++-----------------
 net/bluetooth/l2cap_core.c       | 23 ++++++++++++++++++-----
 3 files changed, 28 insertions(+), 23 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 62804d98d..e0deaa54b 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -837,7 +837,8 @@ extern struct mutex hci_cb_list_lock;
 /* ----- HCI interface to upper protocols ----- */
 int l2cap_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr);
 int l2cap_disconn_ind(struct hci_conn *hcon);
-void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags);
+int l2cap_recv_acldata(struct hci_dev *hdev, u16 handle, struct sk_buff *skb,
+		       u16 flags);
 
 #if IS_ENABLED(CONFIG_BT_BREDR)
 int sco_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 84d9a445e..a54d29bad 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3798,13 +3798,14 @@ static void hci_tx_work(struct work_struct *work)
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
@@ -3816,23 +3817,13 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 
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
index 94fddc456..5b5a9e763 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -7752,13 +7752,24 @@ struct l2cap_conn *l2cap_conn_hold_unless_zero(struct l2cap_conn *c)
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
 
@@ -7766,12 +7777,13 @@ void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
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
@@ -7885,6 +7897,7 @@ void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 unlock:
 	mutex_unlock(&conn->lock);
 	l2cap_conn_put(conn);
+	return 0;
 }
 
 static struct hci_cb l2cap_cb = {

-- 
2.53.0
