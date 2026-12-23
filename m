Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042434;
	b=Hjsn7AMYh2/rVFqPrcWiLnN3QWUMDf4NyH4fd/Fan3Nn2pg6E1hJMJjqyqaBwxZ0dI0B
	 VvSZ58V5xrzJG8shp8+SJ+1Vtgi02ldmkyW57CJeY+KE/0WEyCNokfqO9JKuCG5JZmvQ5
	 /kIelmMKlYBCrxXcwptUXPDNCOxTdjJujoPg3d/jmgFCM/CvN1I3KKIb2DKT1MfESBcne
	 jv1okC7F2qnaNcHDxpDc2SGaUYeu4xR4lwEgJg1MfzITgezYn19Siv2tHMKxvj0/NbnKp
	 mr+2VzGZe0KQ2Gi5hMsP62NiM31nO9BmcC6ydI8cDoBKYI2+3eXJ/7jsDwu73hVW6qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CT+V/O/CosPikx3iST6KdyOyGLhvr6WO8KCNT/I+3Ds=;
	b=kXor8Nb3lbjhGNdrkzxBaQykBrDVQXTcyUMonYtLI0WeZ1MFEn7ZdNTQfb2PGl7coqBP
	 M12I3TUuGqbyi72cUrTrOfmsV1jqu+lP6bl9sVsUq3322j3SZL2HCs/TKE5GD+oNe+sZC
	 6XxIx5zV+CD5hBaQzcyyH9InKD+UursHbzZTYexCWv7HTDYtx71TXZcT5GMpjWaSyrTUJ
	 OLTbfMYrokSGCr60wJJz1Ams5I2KAbO/RducEkYoh3txvI1TPkQIjlnZ2K/d6wLHIixtA
	 UZ+JjP9HwI0CDlkstE5oPeAfY92rBhJqRJNO/Tn2eTLUz/mqoDdC415c/c3wqsTTFOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BEzYt/d7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0644606A31A;
	Wed, 23 Dec 2026 16:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEzYt/d7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B0891F000D9;
	Wed, 23 Dec 2026 16:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042434;
	bh=CT+V/O/CosPikx3iST6KdyOyGLhvr6WO8KCNT/I+3Ds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BEzYt/d75Ngzt+Yp4wr3DwjGEMA1RCBoz6INLIrFGGe48VQx8mZIizu2uLB92EnE4
	 t+onbB4kGKLguS3SnU9+zhiRdzFFo2B81E4hEvvw5NoI4XLDxB0URqHacnP/w0P93o
	 76L6L0muZRRGWJi5KBAR270f0m1j3bwd6emjBM9vxgPFAGNdWLEfhjKHZ++rUoO+sP
	 HFP6R5j2abHS/ITLXkkIpNdMJVMefWqwvextQvNBe38Ps1PJ+zW+ZIubQVdd5KpAFC
	 eBUUjGo3IFP3AhcOjY6S+O4+rRIpUfeI+5o91LksMW8Yx9OqWCO4wOc//dq7TKkR81
	 0zCeqpBVSG3Vg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Jakub Pawlowski <jpawlowski@google.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/9] Bluetooth: hci_conn: Take reference when reusing scanning conn
Date: Wed, 23 Dec 2026 16:10:26 +0000
Message-ID: <20261223161304.2290575-4-lee@kernel.org>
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

v2 => v3:
 - Reorder ahead of the reworked patches per Luiz Augusto von Dentz and
   shorten subject to satisfy GitLint line length
 - Rebase onto latest linux-next (no functional change)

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
index 31cbb4031b91..c40198082f4a 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6895,6 +6895,7 @@ static struct hci_conn *check_pending_le_conn(struct hci_dev *hdev,
 {
 	struct hci_conn *conn;
 	struct hci_conn_params *params;
+	bool existing;
 
 	/* If the event is not connectable don't proceed further */
 	if (adv_type != LE_ADV_IND && adv_type != LE_ADV_DIRECT_IND)
@@ -6918,7 +6919,7 @@ static struct hci_conn *check_pending_le_conn(struct hci_dev *hdev,
 	 */
 	params = hci_pend_le_action_lookup(&hdev->pend_le_conns, addr,
 					   addr_type);
-	if (!params)
+	if (!params || params->conn)
 		return NULL;
 
 	if (!params->explicit_connect) {
@@ -6944,21 +6945,21 @@ static struct hci_conn *check_pending_le_conn(struct hci_dev *hdev,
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
index 1213df28abd8..a482b75b139f 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -6203,6 +6203,7 @@ static void hci_pend_le_actions_clear(struct hci_dev *hdev)
 
 	list_for_each_entry(p, &hdev->le_conn_params, list) {
 		hci_pend_le_list_del_init(p);
+		p->explicit_connect = false;
 		if (p->conn) {
 			hci_conn_drop(p->conn);
 			hci_conn_put(p->conn);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index adee0a7ec81b..c380a1a82c08 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -5459,6 +5459,14 @@ static struct hci_conn_params *hci_conn_params_set(struct hci_dev *hdev,
 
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
2.98.0.rc2.307.g244b56dba8-goog

