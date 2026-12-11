Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000982;
	b=nptBqjeruL9n9oKfqwmm9+gNI0G4V8RSECZzfy7HwGFJmLYn9hDO5S4NidEQMZ6GHddm
	 FmL+6CtdjSFgTycm53vBx9RCl1Ga83FRpktq6gxlFnF/BTc3rOf5QvSgp1gB3qYKppp4/
	 jVZAyNpImDcEYJ+gvUxzL0OzczpW5eiHL5DtJ1bVu0OHjBb3BB1L572BNbYhN3ZykF3zw
	 y5crnXV8/Et/HgGsGNm9ZXtOLbTUyqRqSGRVUBXvH2jT6wvt/9SqzE0Zb4s5P0xCzfTjs
	 5Y5MLFTkczOv0jKBdHL6JyhCobUATD2pRqgXARFlaAcoKTqBqdHBFzv7Aggj2vPfufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ADg02aWpO1bCVsV7cdoeuIbZ/fJgIImYVCDYhFTYPQ8=;
	b=e5CM065snUs7axDLlGkbk10wvmrv/ZpihqfhXtEJWhx2FrDflwRG7phs0A2gne9X/8kw
	 fjuNZ/fzwxV8SzgUkNU5WU9qu4xZMK4PrgnXH1KpZL2dWuYnNBkj/5Wu9rRblmjnHklNW
	 w3SWvRQdKTMGqjN87HR8RvZVY6nhUgnmHmqo5lm46iSgVt4cZd8YnCsn85dwF+dr2pHWS
	 0VlD7C+uB8pcdeX8lcYWrbYk3s2L2Q4hIDTVTQ8AygRea8o6b0Q/Pd+Y/Qb2ApuuCTEKc
	 mQAFJrPXdaIwkqh+keVSJyqEclL4pOt/zvfUHZEJ2Dhkw9m5w/F9pbx1jIb8U1oxDeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xgk05ICy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52401606A688;
	Fri, 11 Dec 2026 14:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xgk05ICy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9690F1F01563;
	Fri, 11 Dec 2026 14:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000982;
	bh=ADg02aWpO1bCVsV7cdoeuIbZ/fJgIImYVCDYhFTYPQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xgk05ICyrIvYBMWvFvNroq2mHaVp6HZFw2M/vqxDQAEPZ1VP9NPCD1+gsHhrsDawf
	 mAEFUUO+D1t/4FiRe893jcT45Sc1i3Z+t+QueqmKrh8XwsJaa01qXaN+pbqEfC95Pl
	 Q4+AssyeVO0k3n/gQ3/0d81OJJkeb8w6yimSElITDpw7xCRboCyXBWBGn3R48v+Bfn
	 DmUMNdCZ6JnAJR1ZAGb9lx167bQSeLeg949VoUXXY1s1Tx+F3cEM3/KcHxst15jhuq
	 kFWBBafvBi4MtVavAldVkwmIfVxOuuW1rfBdIMMlZuV247qJEsTPqSoWxsmWEKcmlY
	 t+63dN5eTvyIA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Jakub Pawlowski <jpawlowski@google.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/9] Bluetooth: hci_conn: Acquire connection reference when reusing scanning conn
Date: Fri, 11 Dec 2026 14:54:04 +0000
Message-ID: <20261211145535.4008466-5-lee@kernel.org>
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

hci_connect_le() calls hci_conn_hold(conn) only when allocating a new
connection, skipping it when reusing an existing HCI_CONN_SCANNING
connection.  Direct callers such as l2cap_chan_connect() and
hci_connect_cis() expect hci_connect_le() to return a held connection
reference and drop it on teardown, leading to a reference count
underflow and use-after-free.

Call hci_conn_hold(conn) unconditionally in hci_connect_le(), and drop
the extra reference in check_pending_le_conn() when
params->explicit_connect is set since the initiating higher layer
already holds the reference acquired in hci_connect_le_scan().

Fixes: 28a667c9c279 ("Bluetooth: advertisement handling in new connect procedure")
Closes: https://sashiko.dev/#/bug/linux-73a4d1d6-64ec-452e-ae95-08f24c0d2ebe
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/bluetooth/hci_conn.c  | 3 ++-
 net/bluetooth/hci_event.c | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index efeeb78585c4..f1c6fca2d157 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -1606,10 +1606,11 @@ struct hci_conn *hci_connect_le(struct hci_dev *hdev, bdaddr_t *dst,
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
index 98070f5e8285..22567718b3e1 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6943,6 +6943,8 @@ static struct hci_conn *check_pending_le_conn(struct hci_dev *hdev,
 
 		if (!params->explicit_connect)
 			params->conn = hci_conn_get(conn);
+		else
+			hci_conn_drop(conn);
 
 		return conn;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

