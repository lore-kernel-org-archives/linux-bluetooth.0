Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321694;
	b=AyxGU6Za96JtaJJtsL5/EIS+ROyrGaJwbq7Uq8YE13VVK+OTFYdnsY3QlngvJh80ADNk
	 Q5+mTTKEmOwYXdpYkSTCpFul3KJKe0KecA3KG05F7ZQij+8BxOlU/TWGUxGMvGgGlqGa/
	 ItRNJgaaz8rIKHyGWVlmLir2dILXFYi+jEhy77WhgQQ7cZZaISGi9Ce1fRR5jDIj6oTZg
	 LibrlIk8OYQLO6RswuoRYj2PB9gRftwTV+SSyhs8Og/mE+6VTuymupwXvOYXel9ytnc2L
	 jL9Y7gHqHNeyAoIn2R5yTGE+sL5xCkiCQLNgyjliUQU6iGcMIFm6Yw0g6Iqchvme+dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lq2EGq9ii4JsCF8crlkBRrC1thZkQlkB0oovAM4LYv0=;
	b=w+esAiHZ/lC+/ESVTCl+u5J27zMOSq6Q7SbD8Sw+j0wUj73JCmceSroe1X8hZbYSE682
	 vPMQrZ0utOwLyJdnSd1wa89j3dMA7n81cBaBlGL6ho3UP5252lSmHidUbQnSGafPp1IKm
	 a0C3b5vgjz7NwTJQg1kMuW706VEdgcHIZAUf6R70Tooy0GY+UVm/NyQHIwyACGw0LfAo5
	 Oyli3FKnd54or4U0AfM5j618my8yqKOekD+jUVGNNg1gAwSGbKL64DMiUwKMXmZXSoyGY
	 EvZQnOxrUgnX8GCbvC4pbAkZDbcOrjWqgMGFz226K+Jx2B05xUzy7fqnraQbYyttlTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1qnzk7B;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BC9606A33D
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 18:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BC9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1qnzk7B
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5ee1e4e3abcso6753e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 10:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321693; x=1796926493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lq2EGq9ii4JsCF8crlkBRrC1thZkQlkB0oovAM4LYv0=;
        b=M1qnzk7BJr0oMNB6IgkWD3Y0NC8RrRa2ayYailt4IJJ14LJt+DUUZNdKk8XjdmbNCv
         fP1pICaIOL9CrCZwepY2MbVUlH4Mef/NZb3pbr3o6hG7rmI/JzIY+1os/RUcA//ot039
         4xYcaVii/plBMS0vE6Pmg33PIElVZqdLZ7g7VJdPkNUwiUifjUjukO553kI/ReSkugJH
         fqLBrZkbWSc0NP0EtOwzj6jwir6RZjL/0jFdw4K5yEZrUjozyY/eVHh+zg4PBKS4AnOl
         MOK9/c/cEROsI+TmT9/j9LgO+bR1vC/OMP+OFR7LvhPC1/0S1rMj6NfzdDD4vZKE618g
         0AFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321693; x=1796926493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lq2EGq9ii4JsCF8crlkBRrC1thZkQlkB0oovAM4LYv0=;
        b=PBAXMdLR1Hdzad56EKzEJUlEeQcFxdAu4xmmZ1W4p4y2P8paVafD2EPc7b91MJpQ9i
         evT0/WPxy/HITwwJA1vE9jxFENoURsguvhqyeJzpgaoT/7bvsqXFAV4FcHh+Gz5BM2KU
         VX6RDgmA9ro6ABpVYI9v7QjC4Sgj5I02iigv/dfwJkWR6y5fL8TFu06Ub3VQk9+81xZY
         N+Nj/DTWskSmbdIwVb9sMvkrp1KXOrSJCvylDWW73E3K1b02X7C7BazmsWBzCKn2maaX
         Gx2KeVk5Vt5sYQPbZah1CLea0ulSZk145SXajE1WqShzYK7016b5kJvLjaCrQ4kTkwSW
         wenQ==
X-Gm-Message-State: APuU4Z9+96Hbpn1NF0IJT91tXjzntmpatDS2aHa7g7U9mpaTHotEHZFz
	xFySVG4n9agqkoA5Nyu2K/Kr9KDrtt4DllF1qlqTFTEF3FrLcEGe4/ojRPG+z355
X-Gm-Gg: AZFdTZd5NJQ7x27JMTA2FouKDL7WIl04uWNPvIrLMCH5RM7tJtjLhekZqS+Lf91u9Iw
	5TzD6LMyLaOPgbbCwrExl21RFShMl9tnjwKUZlr5/VSaz3I0V5mWRJAGOKX1tvcJ0ac8vgeacDU
	fCHCvwzPRGYkD4+mcT2jHka3bfYNdu68BhRVVlxhEoTp5K9dNDxI6uiq35ayQ8e/d5dThonQ/yr
	yF++QOHU7/ABXrJQg3/D7ik9duW78C2GW7ZBuS1hvv+gNI9kDihO3kmZnP69F4RFmmMRxoGeYqy
	Ngm2Jk5qiIhQTCGpW9lezMIjmR68LrGU0Dms9aqSX9w1q3XVulc/83DAWthUKjP1Yfj2cqXGREz
	FJMIyXGhC9rxCX/PjO9LRgjVwjhPT1eKA/PhUox73nK873OW8nnUt2EswFa51/jm/M9kj0Jy1/z
	Tro0VTWdu/AXylWcDoWvebkLecJit1kna8/NM7Ki1svKGWNvEx43uvmTXw/0I5Sro8T4LYe1uKW
	Fcv5BO2Rj2tlcvGhtS2/QaiO92S6WvDz+2gkwyMYiuT+0JbwJ9uSWGsR4SmuaBHsueERU8PM5qr
	9kQomc7e8Q/+YoRSEMEtmJwb07AMUMHMatWWP2bgspdm3NDPncE4DSa8Kjyez5C2DZmWaMqhrzF
	ye3M2Q2hePfinGrIZ7n1ybcDtAqW6gSsmcoxSPiDxNHqmqhmaNDNs4CI=
X-Received: by 2002:a05:6122:218e:b0:5ec:d5e1:ee27 with SMTP id 71dfb90a1353d-5ee8af60a30mr30387221e0c.20.1796321693494;
        Thu, 03 Dec 2026 10:14:53 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b653081sm42438243e0c.16.2026.12.03.10.14.52
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:14:53 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 1/2] emulator: Add helpers to hold SMP and send LE credits
Date: Thu,  3 Dec 2026 13:14:41 -0500
Message-ID: <20261203181442.774979-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203181442.774979-1-luiz.dentz@gmail.com>
References: <20261203181442.774979-1-luiz.dentz@gmail.com>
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

Add bthost_hold_smp() and bthost_release_smp() to hold the first SMP
PDU received and only process it when released, so tests can act while
a security procedure is pending, and bthost_send_le_credits() to send
an LE Flow Control Credit packet for a given channel.

Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 emulator/bthost.c | 57 +++++++++++++++++++++++++++++++++++++++++++++++
 emulator/bthost.h |  4 ++++
 2 files changed, 61 insertions(+)

diff --git a/emulator/bthost.c b/emulator/bthost.c
index afc83891778e..e0c70a3babc8 100644
--- a/emulator/bthost.c
+++ b/emulator/bthost.c
@@ -170,6 +170,8 @@ struct btconn {
 	struct iso_hook *iso_hook;
 	struct btconn *next;
 	void *smp_data;
+	void *smp_held;
+	uint16_t smp_held_len;
 	uint16_t recv_len;
 	uint16_t data_len;
 	void *recv_data;
@@ -276,6 +278,7 @@ struct bthost {
 	bool reject_user_confirm;
 	bool hold_auth_request;
 	bool auth_request_held;
+	bool hold_smp;
 	bool auth_request_pin;
 	bool l2cap_rsp_pending;
 	uint8_t auth_request_bdaddr[6];
@@ -330,6 +333,8 @@ static void btconn_free(struct btconn *conn)
 	if (conn->smp_data)
 		smp_conn_del(conn->smp_data);
 
+	free(conn->smp_held);
+
 	while (conn->l2conns) {
 		struct l2conn *l2conn = conn->l2conns;
 
@@ -3339,6 +3344,14 @@ static void process_l2cap(struct bthost *bthost, struct btconn *conn,
 		l2cap_le_sig(bthost, conn, data.iov_base, data.iov_len);
 		break;
 	case 0x0006:
+		/* Hold the first SMP PDU until bthost_release_smp() */
+		if (bthost->hold_smp && !conn->smp_held) {
+			conn->smp_held = util_memdup(data.iov_base,
+							data.iov_len);
+			conn->smp_held_len = data.iov_len;
+			break;
+		}
+
 		smp_data(conn->smp_data, data.iov_base, data.iov_len);
 		break;
 	case 0x0007:
@@ -4346,6 +4359,50 @@ void bthost_release_auth_request(struct bthost *bthost)
 	}
 }
 
+void bthost_send_le_credits(struct bthost *bthost, uint16_t handle,
+						uint16_t cid, uint16_t credits)
+{
+	struct bt_l2cap_pdu_le_flowctl_creds creds;
+	struct btconn *conn;
+	struct l2conn *l2conn;
+
+	conn = bthost_find_conn(bthost, handle);
+	if (!conn)
+		return;
+
+	l2conn = btconn_find_l2cap_conn_by_dcid(conn, cid);
+	if (!l2conn)
+		return;
+
+	creds.cid = cpu_to_le16(l2conn->scid);
+	creds.credits = cpu_to_le16(credits);
+	l2cap_sig_send(bthost, conn, BT_L2CAP_PDU_LE_FLOWCTL_CREDS, 0,
+							&creds, sizeof(creds));
+}
+
+void bthost_hold_smp(struct bthost *bthost, bool hold)
+{
+	bthost->hold_smp = hold;
+}
+
+void bthost_release_smp(struct bthost *bthost, uint16_t handle)
+{
+	struct btconn *conn;
+	void *pdu;
+
+	bthost->hold_smp = false;
+
+	conn = bthost_find_conn(bthost, handle);
+	if (!conn || !conn->smp_held)
+		return;
+
+	pdu = conn->smp_held;
+	conn->smp_held = NULL;
+
+	smp_data(conn->smp_data, pdu, conn->smp_held_len);
+	free(pdu);
+}
+
 void bthost_set_l2cap_rsp_pending(struct bthost *bthost, bool enable)
 {
 	bthost->l2cap_rsp_pending = enable;
diff --git a/emulator/bthost.h b/emulator/bthost.h
index 92aaf42305da..1253a24a367e 100644
--- a/emulator/bthost.h
+++ b/emulator/bthost.h
@@ -208,6 +208,10 @@ void bthost_set_auth_req(struct bthost *bthost, uint8_t auth_req);
 uint8_t bthost_get_auth_req(struct bthost *bthost);
 void bthost_hold_auth_request(struct bthost *bthost, bool hold);
 void bthost_release_auth_request(struct bthost *bthost);
+void bthost_hold_smp(struct bthost *bthost, bool hold);
+void bthost_release_smp(struct bthost *bthost, uint16_t handle);
+void bthost_send_le_credits(struct bthost *bthost, uint16_t handle,
+						uint16_t cid, uint16_t credits);
 void bthost_set_l2cap_rsp_pending(struct bthost *bthost, bool enable);
 void bthost_set_conn_encrypt(struct bthost *bthost, uint16_t handle,
 							uint8_t encr_mode);
-- 
2.56.1

