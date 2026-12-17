Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510656;
	b=gwOGRlL1JEQ2j2IhPGhSxD4LdbnMjExNnTq/3MT+kqbrl7BnKm0Bl+RU72gEuk8O4bWv
	 kYZwCVvQBh3vBtOJ/X4be5bUSgJzmLSyzGpMtybobJGo9zaWH4mxymn5ujP/EYXOgIusi
	 mpOWgbaJNkSX1Mx1WBtB4hVe9xgXB4aST3uA6JyEQIdDofyoBZsF8sMVCZ99FWyUBN4aA
	 vXe1Govde3EffAOVc2vk/T6kqnNDqvyihTi7EQN0yH9PRzpUDxc9j0b/SM84TrwiXMDco
	 z1dr6u5KbvS4e5UVKlP1NsboVzz8dDMZdyjAwh3UtqmWP/HRRr3jOus8hE1qqm/YJqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510656;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cjT84qbPVCPXuWp0I+LahuDSGeblIdlH4yCOnGgpte0=;
	b=3cVqB2O3oP1LINuoS7FNDYqPoSeSawhwezIpbShhcHJjjvZ347GjAOFlZp/fC4XTynbK
	 bx+PGmIgp4R7btsuNEP8gtxHl9iN2SBTTnwO/4YnAjY2gGyT2Ihr0+7pZQDOAJXFz7rVD
	 TyJF05Tr40ZbL0EKTFFs4yQLq36VNs+BxfG4BlALIS93SlESkBdY2jFq9kYbAWuArI7cM
	 JHud808h16FjqYQMukesRYqGHAgpSc5uAX8COFTEtPuaxSNHAWo5NUq5qX0CnkFllRnlz
	 Yw2StG5Ft0NvOlJkR1lYzU8Z75D3xAS5xffLaNLzQs76u+EE7CFOLA0wHFNIQ/HhW4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBhWKHoS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46DB606A323;
	Thu, 17 Dec 2026 12:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBhWKHoS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6BA1F01565;
	Thu, 17 Dec 2026 12:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510656;
	bh=cjT84qbPVCPXuWp0I+LahuDSGeblIdlH4yCOnGgpte0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oBhWKHoSkjISaoqtprUL+Y8DJz/icuQyV0yCH8robCk/iRpwUsfp5E1YrKHMc3v8t
	 drskFJ9sPh14Xyjan4aL9s51D+fEQElxfH9ndyCTUBOLltf1mnszNC5H7dlm656D9b
	 PxpT3Ji7EDUSrIv/aorwLw9G6FKr7JZEfIJjcHb41BWNbwUj866AcJo0L55NtPuzcr
	 812mkDdLgK7c5Q3BdKyym2HBijHbcjn/dHbcE3Y//SQVpgCE5SvEPU6bo+wqhp4C05
	 ErK4cpmul74ejlqe4kQ0/3h0cC0V4F0BGvsWrdMbzxs++ihm03F1rm5XZcmeGg2S5z
	 BKH1o+wdGVAJQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 7/9] Bluetooth: hci_sync: Validate conn by pointer in hci_abort_conn_sync()
Date: Thu, 17 Dec 2026 12:27:41 +0000
Message-ID: <20261217122930.2573814-8-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217122930.2573814-1-lee@kernel.org>
References: <20261217122930.2573814-1-lee@kernel.org>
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

hci_abort_conn_sync() caches conn->handle before issuing a synchronous
HCI cancel command and then looks up that old handle afterwards.  If
HCI_EV_CONN_COMPLETE replaces the temporary unset handle with a real
controller handle while hci_connect_cancel_sync() is blocked,
hci_conn_hash_lookup_handle() fails to find conn and
hci_abort_conn_sync() returns without disconnecting or cleaning it up.

Validate conn using hci_conn_valid(hdev, conn) instead of looking up
the stale handle, and issue hci_disconnect_sync() if the connection
acquired a real controller handle while cancelling or rejecting
(including outgoing LE connections where le_conn_complete_evt() saw
HCI_CONN_CANCEL and left conn->state at BT_CONNECT).  Also check
hci_conn_valid() inside hci_disconnect_sync() for BIS/PA links to avoid
a double hci_conn_del() race, propagate whether
hci_connect_cancel_sync() already disconnected a CIS link, keep
routing BIS/PA links through hci_disconnect_sync() regardless of
handle state, and fall back to local cleanup rather than sending
HCI_OP_DISCONNECT when a non-BIS/PA connection still has an unset
handle.

Fixes: 5af1f84ed13a ("Bluetooth: hci_sync: Fix UAF on hci_abort_conn_sync")
Closes: https://sashiko.dev/#/bug/linux-4d4ff0c4-797b-44d3-a395-bde239b380ac
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Keep routing BIS/PA links through hci_disconnect_sync() regardless of
   handle state, fall back to local cleanup for non-BIS/PA connections
   with an unset handle, and disconnect connections that completed while
   cancelling or rejecting
 - Rebase onto latest linux-next

 net/bluetooth/hci_sync.c | 47 ++++++++++++++++++++++++++++++++--------
 1 file changed, 38 insertions(+), 9 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index cd015fec6774..b59aa899a765 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -6553,7 +6553,8 @@ static int hci_disconnect_sync(struct hci_dev *hdev, struct hci_conn *conn,
 		 * do the necessary cleanup.
 		 */
 		hci_dev_lock(hdev);
-		hci_conn_failed(conn, reason);
+		if (hci_conn_valid(hdev, conn))
+			hci_conn_failed(conn, reason);
 		hci_dev_unlock(hdev);
 
 		return 0;
@@ -6596,7 +6597,7 @@ static int hci_le_connect_cancel_sync(struct hci_dev *hdev,
 }
 
 static int hci_connect_cancel_sync(struct hci_dev *hdev, struct hci_conn *conn,
-				   u8 reason)
+				   u8 reason, bool *disconnected)
 {
 	if (conn->type == LE_LINK)
 		return hci_le_connect_cancel_sync(hdev, conn, reason);
@@ -6610,8 +6611,10 @@ static int hci_connect_cancel_sync(struct hci_dev *hdev, struct hci_conn *conn,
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
@@ -6699,17 +6702,23 @@ static int hci_reject_conn_sync(struct hci_dev *hdev, struct hci_conn *conn,
 int hci_abort_conn_sync(struct hci_dev *hdev, struct hci_conn *conn, u8 reason)
 {
 	int err = 0;
-	u16 handle = conn->handle;
 	bool disconnect = false;
-	struct hci_conn *c;
+	bool disconnected = false;
 
 	switch (conn->state) {
 	case BT_CONNECTED:
 	case BT_CONFIG:
-		err = hci_disconnect_sync(hdev, conn, reason);
+		if (conn->type == BIS_LINK || conn->type == PA_LINK ||
+		    !HCI_CONN_HANDLE_UNSET(conn->handle)) {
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
@@ -6725,12 +6734,32 @@ int hci_abort_conn_sync(struct hci_dev *hdev, struct hci_conn *conn, u8 reason)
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
2.98.0.rc1.278.g4ba0cf19fe-goog

