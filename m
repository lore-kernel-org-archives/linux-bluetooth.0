Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001006;
	b=gRlZraDWKo0c41ZhkBYvFco1U25g0W6/LdCCurxCLTwd6m/NwwuYz1MC1HTgGF3X/bGT
	 jLGNlzp+9VQ+RwVUP2VW2/IIcDETy7vJOjuPZtfWW/L0vanhX6tBtsVjUM6tERYWbulNl
	 agaXFEjnNlBfbGNGoRIF89pVKKTc5aQI6itqwSOsE00JS4sOhjXA68vhoWh7fkOPjsZQm
	 V/mBLyItYD0JBwi9K+YhAhUnbAgfHuYh7afj27r/yfbvuJGDB1jDoJKjLF22Kyq8mSD2A
	 i9fD13RSbq3v2pXBM1fzbmpN4CdZjCOGkzIBGWjiQ36/VZHjxpcD+5/cayqvTJw5hPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Nws1kIAnmjsFXP1vBDePk5lep28ktN1sXYw2u4W7O4s=;
	b=AWwGWA10W98EK7Hhk9ZvcDJe8hcvYycNNjsOq8l88olZA/XhXWWzHxNSmVuLYLTkkHlI
	 tYiYgtZzfkkZDx10qBgKZ43tNkypxNwbc3vr8UQCXkO4taRkhaT0O1lom/bZtrpgMTbxo
	 r4186uqXRadYVNk6pVEhH3pBAsx9v9dWLJl0zu5qrmTS+GtH5Qfxao55wbnlCS1yTe4I4
	 4I//HUQ7WozwI9orbk0e9cGNiKGRWkqFunOLbhve2dS+iXWR8MH/HCRGXuF1I9XmUcoQL
	 myWgTe6tWwuvEhMVryuKHIhmgGtAU0AqkwEYgrK9MZMOwVqfgd9WhyP8wR2vHRGT3og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P1/oPkhy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43E8606A338;
	Fri, 11 Dec 2026 14:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1/oPkhy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41B1B1F01563;
	Fri, 11 Dec 2026 14:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001006;
	bh=Nws1kIAnmjsFXP1vBDePk5lep28ktN1sXYw2u4W7O4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P1/oPkhy2XHAXmmvz1BlOWMg2TOtZVNAw8nD2Pn3Afnq1CAmum2es2cI7bxdMe5yk
	 qoNLIWfKyWWB3rchBlvsbNOc2A6rtp3WKTqkwCDPOrTZz03xG94UWZtPNhhhrFOrvV
	 o6fjXTwuwsoitdh4kM81bsFtYkMv38+5elRWOnlU+So8kyCg/CZwn1L0hOMCWNBurH
	 DhP+OvbK5AtgKPUPhKHdVEyL4A4z1WD0TXOaFMXa0SlkqXN15j2I0bYPmhQaD9APjF
	 agl9NCCqsvKkFry4twiqY5JJ9obDsnjz4WCjYUpSvwaoQeDQoSZ0u0pG3icc8OSV4B
	 tdO4QsPEDAVpw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 7/9] Bluetooth: hci_sync: Validate conn by pointer in hci_abort_conn_sync()
Date: Fri, 11 Dec 2026 14:54:07 +0000
Message-ID: <20261211145535.4008466-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211145535.4008466-1-lee@kernel.org>
References: <20261211145535.4008466-1-lee@kernel.org>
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
transitioned to BT_CONNECTED or BT_CONFIG in the meantime.

Fixes: 5af1f84ed13a ("Bluetooth: hci_sync: Fix UAF on hci_abort_conn_sync")
Closes: https://sashiko.dev/#/bug/linux-4d4ff0c4-797b-44d3-a395-bde239b380ac
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/bluetooth/hci_sync.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..603b6bbfb280 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -6698,14 +6698,14 @@ static int hci_reject_conn_sync(struct hci_dev *hdev, struct hci_conn *conn,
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
 		err = hci_disconnect_sync(hdev, conn, reason);
+		disconnected = true;
 		break;
 	case BT_CONNECT:
 		err = hci_connect_cancel_sync(hdev, conn, reason);
@@ -6724,12 +6724,25 @@ int hci_abort_conn_sync(struct hci_dev *hdev, struct hci_conn *conn, u8 reason)
 	hci_dev_lock(hdev);
 
 	/* Check if the connection has been cleaned up concurrently */
-	c = hci_conn_hash_lookup_handle(hdev, handle);
-	if (!c || c != conn) {
+	if (!hci_conn_valid(hdev, conn)) {
 		err = 0;
 		goto unlock;
 	}
 
+	/* If the connection completed while cancelling, disconnect it now */
+	if (!disconnected &&
+	    (conn->state == BT_CONNECTED || conn->state == BT_CONFIG)) {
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
2.56.1.987.g2ec0ab4260-goog

