Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331052;
	b=SFYlnL4+u08lGIBHdHVKDC6G7KWDT4XZtVKlleGodeaM4mqwOJ/+UFV0Wp6HBPOYbb7y
	 x0P3e/WRpl2joyh/tmANsvfRmx3Ja6FUz15XHGVKlcjF3vkvhXufgM4/nmc0RSULOim2p
	 TgR3CzSxVU8jEeJt+QChdMWKOVXikCaZi3mG8GdGk+QNGq2nawi/Lx+UVrFke0hS69JT0
	 TMJDNWy82QPPbhZDdKh2101GKak1fwdqAGlW7/2ui6MughkmeL+Grkvm8xwlwVSh2f8hY
	 CfYl1NEtHRscqusTSRC2uxF4eb5GaQS9DtNItCIKv2Vthk0bk17LgZ9a0OubqiXiNkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T9d/LEC2slIdxmwxfMDpoCRNrxUVr1jTSO1uUcmN7eA=;
	b=BDTh5k4RUR3I6O6KBwkyhZBSAb8cGG0ku+izahaRxGrpb0SCvMTspwRj7clMzb2UyIOA
	 30JwbEuhF4+E2ZhKiMPncKud/RgaGTX/iRYTHuui/mYAXLgj9qDqRnWkeU4v4RhyEIfws
	 9wElSG9MD7BmijBK23tp3Y7G3qG49zgO0AjlR+ysYVkWJqeLcpQzCPiKKqJza5pyIe/U7
	 unwoFbqdxNYhKgVtTwZ7YSAw0/u09lsyAxMjJHPi7AI4Ygp8GfKNw54A4MQ7byOvXrP/T
	 rq0xYz0jgq9aNmsXniJUQPO6h9OvvEXBd4bayOq8O/cuVEjS858nlztOlv7Y1W2xzGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUXyF9MP;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB69606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 20:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB69606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUXyF9MP
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-99e740a7131so57905241.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 12:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796331051; x=1796935851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9d/LEC2slIdxmwxfMDpoCRNrxUVr1jTSO1uUcmN7eA=;
        b=SUXyF9MPLm0VLMjOF3hy1LX78rZ4wua+DPm0YmjISJBC2TNlfxTHQRgh9eQXpN5R0z
         8JZGMDwYtabMKn2SLs/xT3IWNJ74tQHMQG+KBrm5iCBUUlByGvxFZWsgho8fPCSiECOC
         +BkzU7JYuVWYQNyPuAMecHct58Lv9dPnp+12VWqjCF9/W65CdyqU6tCjBjT0vh7iFcNJ
         peoKKBxC1NpyM1c01dDCz9SE30JS7M4/tnxVIJAo8+Ypj2VC+Uy1e0FJSd9VSkE0Rj5a
         lfjTDObDyyH/qB1xVaFwFNRgkDj0MeucUAgvMoq34bmXYrwHNL9q19WCVpOUIQ79hEA2
         xvOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796331051; x=1796935851;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T9d/LEC2slIdxmwxfMDpoCRNrxUVr1jTSO1uUcmN7eA=;
        b=NWscTGzVKY646mRZd9J3WAoSIzWYbC5OY1lBE7fEbBnXsrN+Nlx57IRvVR0wkn61Zt
         0ytkRaKOkTxO7pdLq3MBFIWpvnHKE2ihGGgxXW1DQG4R11YeKIFJCVexQ8tG3u0SPxcZ
         pWlU4wGwOvZnO7k/XHSLyiUjtWUtVRlvhpm6nvkzYEfEMFUueqSGkjub2znmXyERX1zv
         nK/+leva7FCn/XDicEJWDR2QyULsOZzaA0LVB94WtCloVf4s9ILRpnnqojMKmHc4zgR7
         G6OfuAGlnQZc7wMaPjd/paOr4c8KwdRWnim3/+CW3obpWq8nU5Hax8GugZx0tLZoibFa
         iRVg==
X-Gm-Message-State: APuU4Z+2/knjPLJvmurOkgCf2+hk76LdhhlyNz0rLvRXlOyvRmB5SBHj
	sqFUShdX1OxcCa5oZvdzSJUtLSIgaqea6l73EZPrGVEPvWp0eCV5OrxNMSNeUA0h
X-Gm-Gg: AZFdTZfB+NR91adX6H7/s6zAt4GHckPrJx1uHqxJd96t6kd7+Q7mUDO5/8rc6ecOxm3
	DTb9AA30IR+ou2CzeGWy/s6BHckGyzMzvTbkWtIxRj8AUK7olsT3M7ZHcybj1g8FfcqdD2u9NCb
	tqhMMX38Vu76dx8VcsOHG1gC357uE8EpjoQGtthEI3UKaPrYjOlw5N+TIpGz/f5/8K4773N3GEc
	lQ8j4S0/WwtchxKIT++qc6KwvsCf8mXQUyiBfSSz01VnuLrGK0eJJcFQFDwziwfoWda26ut7lqu
	TpojbXoDygQfhC0F7UogAZqsarX9xrnlBF8AEB9Ql1ZM3fXE+2KnaENSig6NfV3ySa0qv15FOYq
	k7C/VJJY1tIofL9H9BPRPgWP96pyWtNcNJl9hBJ3u/y6KbrazBqK5ed6uKf6QArUzP3wJnXnSn0
	yDKUOPuwUeUeHxJ5L+0ieHgrLcU3IZVQ69uDBbUJb9AlnaKUfBHttq9ydOkLCpunID7eQFgzafM
	7blhvR98N6NZ/knszhzrKDT93zE/1ijV9uUaSd5YH99aTrWxOHwpqjqY7TTZWKFo0HuBRx82Ui9
	bJpsN3yuWBSNf3OlL6PH6ooO3TIBY3GTbQIGntaVMLLP//Rl6D3aCfY0FBR0EeuRLNdtGoSCgmF
	y4pN6Ilp49IpGwHnWtBcOl3v3liXW8Tk48tadpRnpQ8q8pXKuuKutHWU=
X-Received: by 2002:a05:6102:5043:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7d73967a571mr33526463137.31.1796331050915;
        Thu, 03 Dec 2026 12:50:50 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22db0424sm200838241.3.2026.12.03.12.50.50
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:50:50 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v1] Bluetooth: hci_event: Fix not emitting Device Connected event
Date: Thu,  3 Dec 2026 15:50:42 -0500
Message-ID: <20261203205042.947891-1-luiz.dentz@gmail.com>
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

If the remote initiates the connection and requests authentication
early, the Encryption Change event may arrive before Read Remote
Supported Features Complete. hci_encrypt_cfm() then moves the
connection from BT_CONFIG to BT_CONNECTED, and hci_remote_features_evt()
bails out since the state is no longer BT_CONFIG, so the path leading
to mgmt_device_connected() is never taken and MGMT_EV_DEVICE_CONNECTED
is never emitted. Userspace then services the connection without
knowing it exists ("Authorization request for non-connected device!?")
and Device1.Connected stays false.

Fix this by emitting MGMT_EV_DEVICE_CONNECTED from hci_connect_cfm()
once an ACL/LE connection reaches BT_CONNECTED, which covers every
place setting that state. To not lose the remote name in the regular
flow, where BT_CONNECTED is set while the Remote Name Request is still
outstanding, track the pending request with HCI_CONN_NAME_PEND and
leave the event to hci_check_pending_name() in that case.

Link: https://github.com/bluez/bluez/issues/2485
Fixes: 7967dc8f797f ("Bluetooth: hci_core: Fix calling mgmt_device_connected")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci_core.h | 15 +++++++++++++++
 net/bluetooth/hci_event.c        | 11 +++++++++--
 2 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 4aa0b49ae104..1d0d4fe2e1ac 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -733,6 +733,7 @@ enum {
 	HCI_CONN_PA_SYNC,
 	HCI_CONN_PA_SYNC_FAILED,
 	HCI_CONN_ENC_KEY_SIZE_PEND,
+	HCI_CONN_NAME_PEND,
 
 	__HCI_CONN_NUM_FLAGS,
 };
@@ -2272,10 +2273,24 @@ struct hci_cb {
 	void (*role_switch_cfm)	(struct hci_conn *conn, __u8 status, __u8 role);
 };
 
+void mgmt_device_connected(struct hci_dev *hdev, struct hci_conn *conn,
+			   u8 *name, u8 name_len);
+
 static inline void hci_connect_cfm(struct hci_conn *conn, __u8 status)
 {
 	struct hci_cb *cb;
 
+	/* Make sure MGMT_EV_DEVICE_CONNECTED is emitted once the connection
+	 * reaches BT_CONNECTED regardless of the order events were received
+	 * (e.g. Encryption Change before Read Remote Features Complete on
+	 * remote initiated connections). If a remote name request is pending
+	 * the event is deferred to hci_check_pending_name().
+	 */
+	if (!status && conn->state == BT_CONNECTED &&
+	    (conn->type == ACL_LINK || conn->type == LE_LINK) &&
+	    !test_bit(HCI_CONN_NAME_PEND, conn->flags))
+		mgmt_device_connected(conn->hdev, conn, NULL, 0);
+
 	mutex_lock(&hci_cb_list_lock);
 	list_for_each_entry(cb, &hci_cb_list, list) {
 		if (cb->connect_cfm)
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 749963d0ce77..3e340c7cf6d8 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -2567,6 +2567,9 @@ static void hci_check_pending_name(struct hci_dev *hdev, struct hci_conn *conn,
 	 * Only those in BT_CONFIG or BT_CONNECTED states can be
 	 * considered connected.
 	 */
+	if (conn)
+		clear_bit(HCI_CONN_NAME_PEND, conn->flags);
+
 	if (conn && (conn->state == BT_CONFIG || conn->state == BT_CONNECTED))
 		mgmt_device_connected(hdev, conn, name, name_len);
 
@@ -4111,7 +4114,9 @@ static void hci_remote_features_evt(struct hci_dev *hdev, void *data,
 		memset(&cp, 0, sizeof(cp));
 		bacpy(&cp.bdaddr, &conn->dst);
 		cp.pscan_rep_mode = 0x02;
-		hci_send_cmd(hdev, HCI_OP_REMOTE_NAME_REQ, sizeof(cp), &cp);
+		if (!hci_send_cmd(hdev, HCI_OP_REMOTE_NAME_REQ, sizeof(cp),
+				  &cp))
+			set_bit(HCI_CONN_NAME_PEND, conn->flags);
 	} else {
 		mgmt_device_connected(hdev, conn, NULL, 0);
 	}
@@ -5555,7 +5560,9 @@ static void hci_remote_ext_features_evt(struct hci_dev *hdev, void *data,
 		memset(&cp, 0, sizeof(cp));
 		bacpy(&cp.bdaddr, &conn->dst);
 		cp.pscan_rep_mode = 0x02;
-		hci_send_cmd(hdev, HCI_OP_REMOTE_NAME_REQ, sizeof(cp), &cp);
+		if (!hci_send_cmd(hdev, HCI_OP_REMOTE_NAME_REQ, sizeof(cp),
+				  &cp))
+			set_bit(HCI_CONN_NAME_PEND, conn->flags);
 	} else {
 		mgmt_device_connected(hdev, conn, NULL, 0);
 	}
-- 
2.56.1

