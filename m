Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042500;
	b=Eh2gc8tTm5yK87vzbnp+iMhJXCf27DlTkIncKPE7kGw3riAFU3mt7aZBl4mNKQ+p8Ek9
	 zU0liELjo96nzVlw1tX5trg8iCjvmUb2zeH2fRntR2P0Ijb15Fqz4ss3/tG5S5MTaVS7W
	 N4xhTipiQF95oOMYTDqcYMB/gYEJQiGi55x2lcQxNlBxjX9ZxkEAORC2moxhue2BrhMl5
	 DwmMroRergJ/tfYW79Eg1BC3YxDcW1J6OQBAz5DoROAA/kk1sdoPKvLPgZ4iMW0ODxs65
	 shol7jDGymZqRKmn3j6tHJDeI9Y2PuSYas/yVacj+oI8AgxMe8ZkttQEWPzu4iH9ayQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xZi/3EzL4U3vcHNF7tvg/lYLSOnI7tW+a+I4LdD35kQ=;
	b=hcpUjJNeRNpiYgLzlOQKXtYWBd4iWSllDK/zeIYJt8uxxbleJZDCZxIDL4RhEjDLnjK+
	 UsSiNNnp0zXWsVTJnuEdFXP7ZBnOk+fINCOx+p8JmjlxeKxGQGyZkk8X9AxNcmQxif9Z0
	 BYIP75pHZw6a8B87HyoUJIueez+ZNAXk8RcETNBkFB1/2myVBDWXI7tlxsVKjobE5niSr
	 d9sbho12NWT6dfBBIlT9A0YJdkm2fyQvRn7qMYynm4sMhX057inMtv8FgkhNgq9hxdeM8
	 yMae9MyZRw0CSSWOUzztg0s+6NPwsVccWPPT/36RZdlwkAVqozXU0PRefkT0evB1uEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbSzgPDJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063CB606A31A;
	Wed, 23 Dec 2026 16:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbSzgPDJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734701F000D9;
	Wed, 23 Dec 2026 16:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042499;
	bh=xZi/3EzL4U3vcHNF7tvg/lYLSOnI7tW+a+I4LdD35kQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lbSzgPDJZCPfYhP2aEKYghHyVsU2jzmiHof76wGPcRtbv+KIKLyYpHnJuHSmP5SFI
	 FapRhbWJOJRR1pzHXgTWgCRBLr/W4wawiGwHku/aAGmpw4aw8/JK+gl87dCzofb7Hp
	 WMSUiCPwlJjqZsPuw8Xe03aUpJVgDBMAqWbm3FUbbqqwm4mOHyyCrRBC0SBXpzcItt
	 FJ2Bhk9NoIy4qPz6XSnDRNJFsT8UgsZ4I/1y73tizSBo2dnm/AL+f8iyVIiovU25QQ
	 BhAvc9pIDF0hqx1H1m5GkW8/V4UwsMsc1QBj07GzeThT9mblNXGepp2hU73rMqPrPe
	 +qwIRNH6SwZOA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 7/9] Bluetooth: hci_sync: Validate conn by pointer in hci_abort_conn_sync()
Date: Wed, 23 Dec 2026 16:10:30 +0000
Message-ID: <20261223161304.2290575-8-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223161304.2290575-1-lee@kernel.org>
References: <20261223161304.2290575-1-lee@kernel.org>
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

hci_abort_conn_sync() reads conn->state and conn->handle unlocked at
entry and later checks whether conn is still alive via
hci_conn_hash_lookup_handle(hdev, handle).  When a connecting link
starts with an IDA-allocated unset handle (greater than
HCI_CONN_HANDLE_MAX) and acquires a real controller handle from rx_work
while hci_abort_conn_sync() is running, the cached unset handle fails
to match conn, skipping cleanup and leaving an established link or
dangling state behind.

Snapshot conn->state, conn->type, and conn->handle under hdev->lock
after validating conn with hci_conn_valid(), guard the BIS/PA branch in
hci_disconnect_sync() with hci_conn_valid(), route non-BIS/PA
BT_CONNECTED/BT_CONFIG links with unset handles straight to local
cleanup, and validate conn directly with hci_conn_valid(hdev, conn)
after the cancel or reject step.  If a non-BIS/PA connection acquired a
controller handle while cancelling or rejecting (for example during
hci_disconnect_all_sync() where abort_reason is unset), clear any
pending params->conn pointer without double-dropping conn->refcnt,
run hci_connect_le_scan_cleanup() so explicit/report pend_le_conns
entries and MGMT_EV_CONNECT_FAILED are not leaked if disconnect
deletes conn, clear the local disconnect flag, and issue a fallback
hci_disconnect_sync().  In hci_le_conn_failed(), call
mgmt_connect_failed() when HCI_CONN_MGMT_CONNECTED is set so
MGMT_EV_DEVICE_DISCONNECTED is preserved if teardown falls through to
hci_conn_failed().

Fixes: 5af1f84ed13a ("Bluetooth: hci_sync: Fix UAF on hci_abort_conn_sync")
Closes: https://sashiko.dev/#/bug/linux-c484996f-7f7a-4982-8790-d7f040b91323
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Snapshot conn state, type, and handle under hdev->lock after
   hci_conn_valid() at entry to hci_abort_conn_sync()
 - Release params->conn without double-dropping conn->refcnt and run
   hci_connect_le_scan_cleanup() before falling back to
   hci_disconnect_sync() (clearing local disconnect flag), and preserve
   MGMT disconnect notifications in hci_le_conn_failed()
 - Rebase onto latest linux-next

v1 => v2:
 - Keep routing BIS/PA links through hci_disconnect_sync() regardless of
   handle state, fall back to local cleanup for non-BIS/PA connections
   with an unset handle, and disconnect connections that completed while
   cancelling or rejecting
 - Rebase onto latest linux-next

 net/bluetooth/hci_conn.c |  5 ++-
 net/bluetooth/hci_sync.c | 82 +++++++++++++++++++++++++++++++++++-----
 2 files changed, 76 insertions(+), 11 deletions(-)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 22900a5199f2..e2f9be1f91c3 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -1479,7 +1479,10 @@ static void hci_le_conn_failed(struct hci_conn *conn, u8 status)
 {
 	struct hci_dev *hdev = conn->hdev;
 
-	hci_connect_le_scan_cleanup(conn, status);
+	if (test_bit(HCI_CONN_MGMT_CONNECTED, conn->flags))
+		mgmt_connect_failed(hdev, conn, status);
+	else
+		hci_connect_le_scan_cleanup(conn, status);
 
 	/* Enable advertising in case this was a failed connection
 	 * attempt as a peripheral.
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index a482b75b139f..15e855e4cf2f 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -6557,7 +6557,8 @@ static int hci_disconnect_sync(struct hci_dev *hdev, struct hci_conn *conn,
 		 * do the necessary cleanup.
 		 */
 		hci_dev_lock(hdev);
-		hci_conn_failed(conn, reason);
+		if (hci_conn_valid(hdev, conn))
+			hci_conn_failed(conn, reason);
 		hci_dev_unlock(hdev);
 
 		return 0;
@@ -6600,7 +6601,7 @@ static int hci_le_connect_cancel_sync(struct hci_dev *hdev,
 }
 
 static int hci_connect_cancel_sync(struct hci_dev *hdev, struct hci_conn *conn,
-				   u8 reason)
+				   u8 reason, bool *disconnected)
 {
 	if (conn->type == LE_LINK)
 		return hci_le_connect_cancel_sync(hdev, conn, reason);
@@ -6614,8 +6615,10 @@ static int hci_connect_cancel_sync(struct hci_dev *hdev, struct hci_conn *conn,
 		 * then an HCI_LE_CIS_Established event shall also be sent for
 		 * this CIS with the Status Operation Cancelled by Host (0x44).
 		 */
-		if (test_bit(HCI_CONN_CREATE_CIS, conn->flags))
+		if (test_bit(HCI_CONN_CREATE_CIS, conn->flags)) {
+			*disconnected = true;
 			return hci_disconnect_sync(hdev, conn, reason);
+		}
 
 		/* CIS with no Create CIS sent have nothing to cancel */
 		return HCI_ERROR_LOCAL_HOST_TERM;
@@ -6703,17 +6706,35 @@ static int hci_reject_conn_sync(struct hci_dev *hdev, struct hci_conn *conn,
 int hci_abort_conn_sync(struct hci_dev *hdev, struct hci_conn *conn, u8 reason)
 {
 	int err = 0;
-	u16 handle = conn->handle;
 	bool disconnect = false;
-	struct hci_conn *c;
+	bool disconnected = false;
+	u16 handle;
+	u8 state, type;
 
-	switch (conn->state) {
+	hci_dev_lock(hdev);
+	if (!hci_conn_valid(hdev, conn)) {
+		hci_dev_unlock(hdev);
+		return 0;
+	}
+	state = conn->state;
+	type = conn->type;
+	handle = conn->handle;
+	hci_dev_unlock(hdev);
+
+	switch (state) {
 	case BT_CONNECTED:
 	case BT_CONFIG:
-		err = hci_disconnect_sync(hdev, conn, reason);
+		if (type == BIS_LINK || type == PA_LINK ||
+		    !HCI_CONN_HANDLE_UNSET(handle)) {
+			err = hci_disconnect_sync(hdev, conn, reason);
+			disconnected = true;
+		} else {
+			disconnect = true;
+		}
 		break;
 	case BT_CONNECT:
-		err = hci_connect_cancel_sync(hdev, conn, reason);
+		err = hci_connect_cancel_sync(hdev, conn, reason,
+					      &disconnected);
 		break;
 	case BT_CONNECT2:
 		err = hci_reject_conn_sync(hdev, conn, reason);
@@ -6729,12 +6750,53 @@ int hci_abort_conn_sync(struct hci_dev *hdev, struct hci_conn *conn, u8 reason)
 	hci_dev_lock(hdev);
 
 	/* Check if the connection has been cleaned up concurrently */
-	c = hci_conn_hash_lookup_handle(hdev, handle);
-	if (!c || c != conn) {
+	if (!hci_conn_valid(hdev, conn)) {
 		err = 0;
 		goto unlock;
 	}
 
+	/* If the connection completed while cancelling or rejecting,
+	 * disconnect it now (skipping BIS/PA links which are cleaned up
+	 * directly below, and connections whose handle is still unset).
+	 */
+	if (!disconnected &&
+	    conn->type != BIS_LINK && conn->type != PA_LINK &&
+	    !HCI_CONN_HANDLE_UNSET(conn->handle) &&
+	    (conn->state == BT_CONNECTED || conn->state == BT_CONFIG ||
+	     (conn->state == BT_CONNECT && conn->type == LE_LINK &&
+	      test_bit(HCI_CONN_CANCEL, conn->flags)))) {
+		if (conn->state == BT_CONNECT && conn->type == LE_LINK) {
+			struct hci_conn_params *params;
+			struct smp_irk *irk;
+			bdaddr_t *bdaddr = &conn->dst;
+			u8 bdaddr_type = conn->dst_type;
+
+			irk = hci_get_irk(hdev, bdaddr, bdaddr_type);
+			if (irk) {
+				bdaddr = &irk->bdaddr;
+				bdaddr_type = irk->addr_type;
+			}
+			params = hci_pend_le_action_lookup(&hdev->pend_le_conns,
+							   bdaddr, bdaddr_type);
+			if (params && params->conn == conn) {
+				hci_conn_put(params->conn);
+				params->conn = NULL;
+			}
+			if (!params || !params->conn)
+				hci_connect_le_scan_cleanup(conn, reason);
+		}
+		disconnect = false;
+		hci_conn_get(conn);
+		hci_dev_unlock(hdev);
+		err = hci_disconnect_sync(hdev, conn, reason);
+		hci_conn_put(conn);
+		hci_dev_lock(hdev);
+		if (!hci_conn_valid(hdev, conn)) {
+			err = 0;
+			goto unlock;
+		}
+	}
+
 	/* Cleanup hci_conn object if it cannot be cancelled as it
 	 * likely means the controller and host stack are out of sync
 	 * or in case of LE it was still scanning so it can be cleanup
-- 
2.98.0.rc2.307.g244b56dba8-goog

