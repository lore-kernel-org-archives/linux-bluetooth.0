Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870112;
	b=pb70pc3e+HGvTtBH95IcBEoZenndVavwocXoXjutA424pRWpdsptw836+4G3AZo79t5b
	 WCuNPtdaU+xR64c8ChpVQanEULusYvndZ1mfnsGSeB2f/xxZQloF3kKApkB7qszD3xEvS
	 WdqCm9co27dizAQ+yNtPiRNEQugZXCG62dvof+RCCss7MaQ/AooIYlNcULIOcYufAqjs6
	 lXHewbDRfUbpQeDaRsoasNOPyWxWZNfPL4c2IZBD/EEZI6D5bSp5ITd++LlOKta8W7lZs
	 MLhx8wlaC9779EZfejI+IDA93AU5x3mPHJw4q+3wD9K3nCLDgS4SzL65PLDRYrvN4eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870112;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1tfi3KTd68owzILFCPbvPYG4AiqSPyupWt8ugOs1m9Y=;
	b=Hy1PNXqJ157/kpyEP2l+ToTa1aHngURx20r6D/ItJz5xc3+89BRgVtvBuv+TivlPRRUX
	 XnA7GZm6Mr4+Y7/owt3rH4cj0H26/UvllBujxXNUmLEhkscek/rKpDBuverdPymNw2rOB
	 LIS51Wfg1QBoSvKzfCOYsSvcmtXAEXdmtM3c3EF4Jna7CBhKbYmiCn/WGcL0Q/b5zTpx/
	 52NcHlwg2Cd5WXM+I2oo4d/yRAhkVVvlZVCI+Q8O9Awkkw5cplZzskKxccdGhZWAs7E7y
	 ZRP0NjkkoxIxN/2cn0Y/KwK7qmOJaNJ53G9fDpByEZ9oT1/ZuMRQG6sNamvHqJb9H0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=NKxxHHr5;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DAB606A333
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 16:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95DAB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=NKxxHHr5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797870109;
	bh=efI5g2VsXh2kqu5trFVgqSZChfK7h5x1OehwDs3KshM=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=NKxxHHr5Q/dAwPy57zHsChT39lfNq31jbkiM1EdFn57j8wGVaju31eU/XG4x5UBB8
	 d5Ecxt8uIywhuO7p4t6Qq6Otr9kmjqaXjIfuIh2vFZRLwdy9DeYLLOqrpI6Qeu2JFK
	 nj6MXstf7Lbx8rEHP49gusSuPOrZCzMQmMvEJKWXuDmYffNp9NbXSgb+pb/UAjKP8F
	 mfizrHNbfD18XyOcchNtz8MeqQS6FYEAG1RinK5S8l/yc8claKhI2iwBB4UqEJF02Z
	 3w3Dn+V0IsQyY+l2irZ/zzZowYueG2Z9dfkOkyqXEmd/vQzbACYoZS/FigjsN2DtLJ
	 JQbFw+hDYsENA==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id F37B017E0EE1
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 17:21:48 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v9 5/5] client/btpclient: Suppress duplicate BTP security-level events
Date: Mon, 21 Dec 2026 17:21:41 +0100
Message-ID: <20261221162142.1373440-6-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221162142.1373440-1-frederic.danis@collabora.com>
References: <20261221162142.1373440-1-frederic.danis@collabora.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

SecurityLevel and EncryptionType can change together for a single
security transition, and btp_gap_device_found_ev() can also replay an
already-reported level on an RSSI update, so the same BTP level could
be sent more than once for a single transition.

Track the last BTP security level reported per device and skip
resending an unchanged value. Reset the cached level on disconnect and
whenever GAP (re-)registers, so a reconnect or a new registration
still gets a fresh replay.

Assisted-by: Claude:claude-sonnet-5
---
v5->v6: New in v6.

v8->v9: Also reset the new conn_ev_sent flag (introduced in patch 3)
  together with the cached sec_level, on disconnect and on each GAP
  (re-)registration, so it stays in sync with the gate it now drives.

 client/btpclient/btpclient.h |  1 +
 client/btpclient/gap.c       | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/client/btpclient/btpclient.h b/client/btpclient/btpclient.h
index 3586ce5a5..989ee8fc9 100644
--- a/client/btpclient/btpclient.h
+++ b/client/btpclient/btpclient.h
@@ -30,6 +30,7 @@ struct btp_device {
 	struct l_dbus_proxy *proxy;
 	uint8_t address_type;
 	bdaddr_t address;
+	uint8_t sec_level;
 	bool conn_ev_sent;
 	struct l_queue *services;
 	struct l_queue *characteristics;
diff --git a/client/btpclient/gap.c b/client/btpclient/gap.c
index ad8bd0a6a..bbf4f507e 100644
--- a/client/btpclient/gap.c
+++ b/client/btpclient/gap.c
@@ -1824,6 +1824,14 @@ static void reg_def_req_default_agent_reply(struct l_dbus_proxy *proxy,
 							entry = entry->next) {
 			struct btp_device *device = entry->data;
 
+			/* Force the cached security level and connected
+			 * event to be resent on (re-)registration, even if
+			 * they were already reported to a previous GAP
+			 * registration.
+			 */
+			device->sec_level = 0;
+			device->conn_ev_sent = false;
+
 			btp_gap_device_found_ev(device->proxy);
 		}
 	}
@@ -2449,6 +2457,11 @@ static void btp_security_level_changed_ev(struct l_dbus_proxy *proxy)
 		return;
 	}
 
+	if (device->sec_level == ev.sec_level)
+		return;
+
+	device->sec_level = ev.sec_level;
+
 	btp_send(btp, BTP_GAP_SERVICE, BTP_EV_GAP_SEC_LEVEL_CHANGED,
 					adapter->index, sizeof(ev), &ev);
 }
@@ -2620,6 +2633,7 @@ static void btp_gap_device_connection_ev(struct l_dbus_proxy *proxy,
 	} else {
 		struct btp_gap_device_disconnected_ev ev;
 
+		device->sec_level = 0;
 		device->conn_ev_sent = false;
 
 		str2ba(str_addr, &ev.address);
-- 
2.43.0

