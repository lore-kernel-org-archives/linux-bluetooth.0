Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721430;
	b=LFNdUnI+sY7NkgCjzQAmefjJ0qJ2XWccybczWGf4HGjXU1f7ltvAmhF8IvUDnyfTDP+n
	 lfJLm+BJ/OeSEjj48nXJ5x/MNV7gNkyOsTzIqNcEEdjIjJkhVcGvBPzLlb4SFtFhoEazE
	 eKv5Vlr88pb9wQsIblVBC06taGaajL9K0FhBDlQjO9e3uPiI8FoZwE/eDMzUUsZzrxFnz
	 3+waa+xcagKg9IdaBLC8lG/7GXh5Oxaq2HXrSvUkeSunSchumdkLSb9q0kW1earmfUGHc
	 ZpKZj7lbIbipsVVPqkv9o969wzNOG19ETuxkzAoMSt0pmpOBg78dipQSo9QxOPuCYVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NYCO/ZSYri246Qdz8MhRcFqEBsIx3az5Vy/gJUtmLrY=;
	b=0D41FiJy61O+Mz/KE7yTNVPr9v/tYrpDxPplOTsZZ76Ojzw1YWJqf4fEIP5XDN9bddma
	 MvOMhfb6sR8EBERsXP+DG8l0Tr6MwE+EmB6VXD0/rIO1fsBCGrwKIcuN3Fu3f+X1cr2sh
	 gKs38qqxX20rj0O1l4YMX5W4T4VdO5uYHQn0iYKszutfEctjZNsMsGHmEvMwihviSoKog
	 7JU7kjf9FnnqXXR++O4a8uF8F4ZFhuaPo6h13nyyJtOFm/7c0BgzEoK7jzAS0UwwbJxTD
	 lmsuOFKTyd1fvxYc3xCbnz0yUX7lHEch7GiEaFAWKh8M59iGrpT1FpaXB2mJnfi36DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaGGqki9;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30B1606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 09:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C30B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaGGqki9
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0426a65e0so25265225ad.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 01:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721429; x=1797326229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NYCO/ZSYri246Qdz8MhRcFqEBsIx3az5Vy/gJUtmLrY=;
        b=NaGGqki9O7ABM3dD1zGUAMDYnlFG3eN4HtGXSnhPvz9YrWCcBeDfZp8XC7HUgEgV8b
         9yEmUuDn8Ed1y3IYL1XdM9/CoCMaaQHO4SaL6ZVFoIuzG9rIqlSWewFoeLjCMjlubcqn
         ZhlTNscVgetiFvSG/pI3bgkaChu6e8SESrvAiJ6ndyF+sInSL3hvNGFz6j7TI0jEjnnT
         uZF4BSn5WCyQ5gvwcq8HnnE34sFN5rFbsELJXVM7YaM1BchVtxg0Fooui5kvsbghvvas
         AsgLghm+Ly/1fzps9+9UjnQom7RFDsRm68kc/uiLX/yLlcfMhmN7AoJD5MNCs/gXswky
         gFeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721429; x=1797326229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYCO/ZSYri246Qdz8MhRcFqEBsIx3az5Vy/gJUtmLrY=;
        b=Pzm3P5E+MmSqN2cgQgZt2naNVieHDlQP6CNA55dkr3eidEo3So6NknEp14lmyWQg3Y
         0JjcZyzh+lGcCpqofL7m3bVLRflOmAOFvriIqREZ5GuVSTVbaPhlwMii9ju6e2atBmtQ
         9q4BrfRo8d5B8uwBblDEjxnbO+/3L1jOtLme5qEIiX33HrbxFPiK7X3vEAgSKb8gAsvF
         RabtAyxG7h+28MmCngmwshbdrzgOaLsm9VY2mlhIH0qVy9kIMCr+GsuG18ioaDWvlc8T
         VKy1JnuXcTS665NvLfhpu4J+vUTJ6ren1C7guJCwRzhmB0uBPQK4xNSQ56z8VpAO+9zT
         jAJQ==
X-Forwarded-Encrypted: i=1; AL+hErGLQaPbyqn6yIWJ2rvQi+3McqK/lAuHB4zvdD7yJAp2u/WbB+A0k0L2+IjVPJCCXX6CX/GY03kXhKRuv+5aZL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVAJMKAFcgoDOqMkiHa686eNZzpqsUUnKVjpjqVRBAD2kOSaqQ
	H7VwB1wZ+J0g64henarJA6THWD0jv9Xub0b0Hi7Iasb9s2LpmbrVsV0Su0MSSwOE
X-Gm-Gg: AZFdTZd3G8feDAY07ERVyeDVOfIomlnxgF3YnR/QvA1qrTymbjzjpaG1dX89Tln+GZX
	FTQmt94sJYEpSqjnPOASuL6nxlU5x5NZpq9rWCnQoQzxhdaEcQZSJc0SB0SD5JXrwEsUcS+WhKp
	CvYq/tLpYraKO0azG+YE9lsKxuLXMMAWAZgmfYnE8eUekJ3SStbjZvmGBJVVBLKKQL66OblgQkO
	SS5eQ7rri1QAl4+NTfiKvYW8cPyLfg+EJh6TJfDp3v/owGg1eHSBF8bAi/vA6Q/4G3+x0q0QaEF
	14fRW9aqLYf0vS4I6y7LcrXMFgWBCGnYwCaTLDIl5RNBxQ6XHHgSPauR6WiSdgXcf8qiM5Ljgo6
	670d6y0zPn1nGbgMG3DFpY8AEiCACoD65AIhmYEaB2POz1hRthMj7vJDj/q1wmUjFTIpWbGio02
	WMSH3C+vEtuxcq0o4r3GzodRx+iITcnrRDO2gl7Dnwph3ZI1HsZeWyjSAE4hgJcrixZKbKQE54O
	b7ne2zUi1Bqtp4XGSynIfqkRJ7vv40RspZFeqMadRFHnfw+QGfXwNjxq6BYthJrYMYIrhtcGQjj
	xgAvE9u5kJems63qn8IqROMjB8FPhG0rlFVy3ri2unEEawHUw0caJhb9d5f3rMfCjfO33A==
X-Received: by 2002:a17:90a:d885:b0:3b4:d6a6:e5b with SMTP id 98e67ed59e1d1-3b5e0622a5cmr10550143a91.33.1796721428966;
        Tue, 08 Dec 2026 01:17:08 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54d15sm3303726a91.16.2026.12.08.01.17.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:17:08 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Johan Hedberg <johan.hedberg@gmail.com>,
	Howard Chung <howardchung@google.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Bluetooth: L2CAP: Fix remote removal of fixed channels
Date: Tue,  8 Dec 2026 17:16:48 +0800
Message-ID: <20261208091648.26753-1-enderaoelyther@gmail.com>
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

l2cap_disconnect_req(), l2cap_config_req(), l2cap_config_rsp() and
l2cap_le_credits() look up the channel named by a CID among all
channels of the connection, fixed channels included, and disconnect it
on a Disconnection Request, a failed configuration or a credit
overflow.

Fixed channels are set up with the link, not by a connection request,
and are not automatically set up again after removal. Without the LE
SMP channel, smp_conn_security() can return 1 as if the requested security
level were met: locally initiated channels can proceed without
encryption or authentication, and Pair Device can report success
without pairing. Removing the ATT channel closes its socket, and
removing the BR/EDR SMP channel stops cross-transport key derivation.

Only channels set up by a connection request can be disconnected,
configured or given credits, so treat a CID below
L2CAP_CID_DYN_START as unknown.

Fixes: 3defe01a4839 ("Bluetooth: Add L2CAP Disconnect suppport for LE")
Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
Fixes: 70db83c4bcdc ("Bluetooth: Add SMP L2CAP channel skeleton")
Fixes: ef8efe4bf8b5 ("Bluetooth: Add skeleton for BR/EDR SMP channel")
Fixes: 96298f640104 ("Bluetooth: L2CAP: handle l2cap config request during open state")
Cc: stable@kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Tested in QEMU with hci_vhci and an emulated device. The patch blocks
fixed-channel teardown through disconnect, configuration and credits.
The LE tests wait for SMP instead of sending unencrypted data. Dynamic
LE and BR/EDR channel tests are unchanged. W=1 and smatch report
no new diagnostics.

AI assistance was used.

 net/bluetooth/l2cap_core.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index edbfb775a375..4ff9a08230ee 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -4740,6 +4740,11 @@ static inline int l2cap_config_req(struct l2cap_conn *conn,
 
 	BT_DBG("dcid 0x%4.4x flags 0x%2.2x", dcid, flags);
 
+	if (dcid < L2CAP_CID_DYN_START) {
+		cmd_reject_invalid_cid(conn, cmd->ident, dcid, 0);
+		return 0;
+	}
+
 	chan = l2cap_get_chan_by_scid(conn, dcid);
 	if (!chan) {
 		cmd_reject_invalid_cid(conn, cmd->ident, dcid, 0);
@@ -4864,6 +4869,9 @@ static inline int l2cap_config_rsp(struct l2cap_conn *conn,
 	BT_DBG("scid 0x%4.4x flags 0x%2.2x result 0x%2.2x len %d", scid, flags,
 	       result, len);
 
+	if (scid < L2CAP_CID_DYN_START)
+		return 0;
+
 	chan = l2cap_get_chan_by_scid(conn, scid);
 	if (!chan)
 		return 0;
@@ -4980,6 +4988,11 @@ static inline int l2cap_disconnect_req(struct l2cap_conn *conn,
 
 	BT_DBG("scid 0x%4.4x dcid 0x%4.4x", scid, dcid);
 
+	if (dcid < L2CAP_CID_DYN_START || scid < L2CAP_CID_DYN_START) {
+		cmd_reject_invalid_cid(conn, cmd->ident, dcid, scid);
+		return 0;
+	}
+
 	chan = l2cap_get_chan_by_scid(conn, dcid);
 	if (!chan) {
 		cmd_reject_invalid_cid(conn, cmd->ident, dcid, scid);
@@ -5566,6 +5579,9 @@ static inline int l2cap_le_credits(struct l2cap_conn *conn,
 
 	BT_DBG("cid 0x%4.4x credits 0x%4.4x", cid, credits);
 
+	if (cid < L2CAP_CID_DYN_START)
+		return -EBADSLT;
+
 	chan = l2cap_get_chan_by_dcid(conn, cid);
 	if (!chan)
 		return -EBADSLT;

base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
-- 
2.56.1

