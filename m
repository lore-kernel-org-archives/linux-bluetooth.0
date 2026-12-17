Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510632;
	b=C2R9BFeygkbyQXi3SPvqiCoewFTiqYOGUcCZMjJ3/OB+fw5ShR94YYQiFsgNsp8VF1b4
	 bR8eIGXViFIW8zoN0BWRJ/LEhnY7xPNIPWvtYiqVHy6z+LySlK48kHZNucgr3qtz7QZ87
	 lIGa991vcU3D2j9e6M9rHACoTxEiPuJciH92DsvW1lEtKRhP8kjCQwBtWqJG8ogBlftrt
	 M6VjHC1nT6sZRGpnJq++GU7C5kl9smSPxT1kCneVwfmixjeTx4mc3A96ccAnZBh4yoXcG
	 icXm+W8fBeSLKQG82w8AeoicqAn362hIDHXu2N05ztMVmMhKThc+p5SggfjzcgD6bFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Y4/LPKuBb0omGDeS5vMYBr+W/UwshkWFai48/1R20wk=;
	b=bahDGhINgCpXRgQ4CvSf0vVW+t7RCisS6DX/jLi9X2Q3L0JI3KAcnKnB+YzFyltH94J6
	 uuUr8g91ZctQvlArC0GliMk3JOHgK5Wkl/3684De8z20SsbBFlFmYl+V9XE1Z4WX1XaKG
	 9EWkky4/qvxREPIlYu8UThlAlsYUSeG/wxJ6C2iPYx1ZoEKJPpFxBGI67VBT28zsuVO77
	 FdC/jedJKliNnJr/3vIJ1h/cRKRfOm77un6PyjykmDIhe+3tFKvBrBC6m/0KNtG/24RO6
	 W+YC0z8pdO/IGsaKj/Ko8LXnXrTpHt8LNWnbMHJ9X7hdjyXnEjJBXi4qEXgxy5Kf6FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYD4meOI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C5D606A31D;
	Thu, 17 Dec 2026 12:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYD4meOI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7789D1F00936;
	Thu, 17 Dec 2026 12:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510631;
	bh=Y4/LPKuBb0omGDeS5vMYBr+W/UwshkWFai48/1R20wk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kYD4meOIsRxpOrHWd8TK4H7ZHcNAGY9m60cTN2tKyWwGeC9v02xIs7Bx4nRIrzaKe
	 eNNR6doFLd7sUZmm5+W3owINRVVp1pTuTZasKYXLdQCsPimSbCF1qWoD5eUTUb++KY
	 EB7aakDSK28XV5gXQ7gE6x4eG+ThnUkMPnYTI84rTXrRVdQKJSfNmbW5VKnxpE30E9
	 U2aYmPP6o23S5a9kldQ6zfZnT5tYqkqCJOlaWhtS7zDNknSaJziEcUhlwBZe7GK7au
	 6Zc88Qi8EQqsv9cuGZx/7aznRZRNDvJj3HU2K7szigNphtiNllqG3ivyXwGNYDsSdT
	 GCsWSj12s8ubQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Jakub Pawlowski <jpawlowski@google.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 4/9] Bluetooth: hci_conn: Acquire connection reference when reusing scanning conn
Date: Thu, 17 Dec 2026 12:27:38 +0000
Message-ID: <20261217122930.2573814-5-lee@kernel.org>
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

When hci_connect_le() reuses an existing HCI_CONN_SCANNING connection
for an auto-connect entry (!params->explicit_connect), it returns conn
without calling hci_conn_hold(conn).  check_pending_le_conn() then
assigns params->conn = hci_conn_get(conn), and later teardown calls
hci_conn_drop(params->conn) without a matching hold, prematurely
dropping the reference owned by the original initiator.

Conversely, check_pending_le_conn() can also be entered when
params->conn is already set (on duplicate advertising reports before
HCI_CONN_SCANNING clears) or with a stale params->explicit_connect flag
surviving hci_pend_le_actions_clear() across an adapter power cycle,
where dropping a freshly allocated connection's sole reference would
immediately free it.  In addition, moving a pending auto-connect entry
out of pend_le_conns in hci_conn_params_set() without releasing
params->conn can leave params->conn stranded.

Always acquire a connection reference in hci_connect_le() so every
caller receives a held reference, return early from
check_pending_le_conn() if params->conn is already populated, drop the
extra reference only when reusing an existing connection for an explicit
connect, clear p->explicit_connect in hci_pend_le_actions_clear(), and
release params->conn in hci_conn_params_set() when removing a
non-explicit entry from pend_le_conns.

Fixes: 28a667c9c279 ("Bluetooth: advertisement handling in new connect procedure")
Closes: https://sashiko.dev/#/bug/linux-73a4d1d6-64ec-452e-ae95-08f24c0d2ebe
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Release any existing params->conn reference before overwriting it in
   hci_conn_params_set() so a replaced scanning connection is not leaked
 - Rebase onto latest linux-next

 net/bluetooth/hci_conn.c  |  3 ++-
 net/bluetooth/hci_event.c | 21 +++++++++++----------
 net/bluetooth/hci_sync.c  |  1 +
 net/bluetooth/mgmt.c      |  8 ++++++++
 4 files changed, 22 insertions(+), 11 deletions(-)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 1556cc3a2cf9..22900a5199f2 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -1610,10 +1610,11 @@ struct hci_conn *hci_connect_le(struct hci_dev *hdev, bdaddr_t *dst,
 		conn = hci_conn_add_unset(hdev, LE_LINK, dst, dst_type, role);
 		if (IS_ERR(conn))
 			return conn;
-		hci_conn_hold(conn);
 		conn->pending_sec_level = sec_level;
 	}
 
+	hci_conn_hold(conn);
+
 	/* Do not report the security level here: conn->dst may still hold
 	 * the peer's RPA instead of its identity address, and the connection
 	 * is not established yet. le_conn_complete_evt() reports it once the
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 420015820e46..005b5d19e2b6 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6879,6 +6879,7 @@ static struct hci_conn *check_pending_le_conn(struct hci_dev *hdev,
 {
 	struct hci_conn *conn;
 	struct hci_conn_params *params;
+	bool existing;
 
 	/* If the event is not connectable don't proceed further */
 	if (adv_type != LE_ADV_IND && adv_type != LE_ADV_DIRECT_IND)
@@ -6902,7 +6903,7 @@ static struct hci_conn *check_pending_le_conn(struct hci_dev *hdev,
 	 */
 	params = hci_pend_le_action_lookup(&hdev->pend_le_conns, addr,
 					   addr_type);
-	if (!params)
+	if (!params || params->conn)
 		return NULL;
 
 	if (!params->explicit_connect) {
@@ -6928,21 +6929,21 @@ static struct hci_conn *check_pending_le_conn(struct hci_dev *hdev,
 		}
 	}
 
+	existing = !!hci_conn_hash_lookup_le(hdev, addr, addr_type);
+
 	conn = hci_connect_le(hdev, addr, addr_type, addr_resolved,
 			      BT_SECURITY_LOW, hdev->def_le_autoconnect_timeout,
 			      HCI_ROLE_MASTER, phy, sec_phy);
 	if (!IS_ERR(conn)) {
-		/* If HCI_AUTO_CONN_EXPLICIT is set, conn is already owned
-		 * by higher layer that tried to connect, if no then
-		 * store the pointer since we don't really have any
-		 * other owner of the object besides the params that
-		 * triggered it. This way we can abort the connection if
-		 * the parameters get removed and keep the reference
-		 * count consistent once the connection is established.
+		/* If an existing connection was reused for an explicit
+		 * connect, the higher layer already owns a reference;
+		 * otherwise params->conn takes ownership of the reference
+		 * returned by hci_connect_le().
 		 */
-
-		if (!params->explicit_connect)
+		if (!existing || !params->explicit_connect)
 			params->conn = hci_conn_get(conn);
+		else
+			hci_conn_drop(conn);
 
 		return conn;
 	}
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 56eb51032f3f..cd015fec6774 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -6199,6 +6199,7 @@ static void hci_pend_le_actions_clear(struct hci_dev *hdev)
 
 	list_for_each_entry(p, &hdev->le_conn_params, list) {
 		hci_pend_le_list_del_init(p);
+		p->explicit_connect = false;
 		if (p->conn) {
 			hci_conn_drop(p->conn);
 			hci_conn_put(p->conn);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index f63899b49318..45b4a60da204 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -5456,6 +5456,14 @@ static struct hci_conn_params *hci_conn_params_set(struct hci_dev *hdev,
 
 	hci_pend_le_list_del_init(params);
 
+	if (!params->explicit_connect && params->conn &&
+	    auto_connect != HCI_AUTO_CONN_DIRECT &&
+	    auto_connect != HCI_AUTO_CONN_ALWAYS) {
+		hci_conn_drop(params->conn);
+		hci_conn_put(params->conn);
+		params->conn = NULL;
+	}
+
 	switch (auto_connect) {
 	case HCI_AUTO_CONN_DISABLED:
 	case HCI_AUTO_CONN_LINK_LOSS:
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

