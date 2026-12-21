Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870111;
	b=wBWmK99KoUCKJOsGplXYxereWjX52HBr3pg0GLFGcvqRK4lpIOUC6CRRGl6nCuOcF0hy
	 zv4Hu5OjfJd6gENwFmEgV1pKZWkkO65pJrmaX5s5vXCF35y0TI9SA+iw0Fg9XCHIOfMW5
	 yytiex2jykUsVxqPFF2flE08rS/szP2VitQCfa5dcDo8eK888DosNSyu75qekQ2Ak2VtL
	 cXDrtA1I4lneb4KyD3n5EULsLzZKICe6I5KZhP2khBbOv4n16s0Gz9cbJU7LiMwMdRjFu
	 m84jBUnIhrQbxoa7BXOpBgD0WpNWv4EwANL1GXeqZxOJMvI0bFX/ezV41AuMahSxXwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870111;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aMLnHq5dbUSeyMdf6ss6i2jFKeRhDq68MWySFXEsMY0=;
	b=lAktaM9pcR2LZfjGZDtl7c73FSqlIrlr+aqjLnJje38n7088h+U2OyQ413BmCvqaRIh6
	 2M1RTHERpKviiOUL6huN/E1CJu56LHbzlK4Nah8FW+QoponZA892ndNZyVPlyXgwwNs98
	 siBtZGF4+ZguYHE8kA4GYMI+cE1Grt4/OIIdsEFAQ5Cw0H36J9lUHZC1gfbLBw81kZggt
	 VMvSZ5hMwV85bx8fAR7BOUedno3BbNZkEdSPLADITW8WctN/Qhh+zLNZY3a/oEdsld18x
	 AigwD41ZDg2ReHKnxbAFcdHskR/rNuoViirVnjbK/rPxX0xzDzz7/n5Oiw2RCR98CjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BSYRtZt2;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54165606A683
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 16:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54165606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BSYRtZt2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797870108;
	bh=6WBl7uHTqzt/P+uCeu16opKqTb/VeSiMZ3gbJqGM5lc=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=BSYRtZt2uyIIDFiltMzKTxaIXoW3zGyFLAmqTQWNbjXxq+P447JZyhxnRxmX+5IdP
	 TyNQG2NE/5pYnZvozmlQipDxk+t8IE2vM6x4cg/noSI+PqHARbxjYnn0i1TCmQNxEq
	 aMW4CrvBgjFXFRMwZbCUn2hSp/xGHXB4MMJpVzZOpDMN8qV1z4It4biKaNtfGPYV3L
	 ApYsim3ubB2ffxNjmn4t3IhS0bdBrkr67YfkZObgbJiG6S/XBZZ/UYrUC9aGvjEWBz
	 CWs2/p+pk68WxOovzbSBXc5Gctdk1OEnp/mnAxJc8QixJC4e8MS5TeTCjmowQaEdwX
	 RYExxQhoRmZSw==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B3A2E17E0C18
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 17:21:48 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v9 4/5] device: Reset Security Level and Encryption Type on disconnect
Date: Mon, 21 Dec 2026 17:21:40 +0100
Message-ID: <20261221162142.1373440-5-frederic.danis@collabora.com>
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

SecurityLevel and EncryptionType are retained across disconnects, so
replaying them for a later unsecured reconnect could report the
previous connection's security state. Reset both to zero, with a
PropertiesChanged notification, once the last bearer disconnects.

Assisted-by: Claude:claude-sonnet-5
---
v5->v6: New in v6.

 src/device.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/src/device.c b/src/device.c
index 9b4ea62b6..b67830902 100644
--- a/src/device.c
+++ b/src/device.c
@@ -4166,6 +4166,24 @@ void device_remove_connection(struct btd_device *device, uint8_t bdaddr_type,
 	if (device->bredr_state.connected || device->le_state.connected)
 		return;
 
+	/* Security level and encryption type are only meaningful for the
+	 * current connection: reset them once both bearers are disconnected
+	 * so a later reconnect doesn't report a stale value.
+	 */
+	if (device->sec_level) {
+		device->sec_level = 0;
+		g_dbus_emit_property_changed(dbus_conn, device->path,
+						DEVICE_INTERFACE,
+						"SecurityLevel");
+	}
+
+	if (device->enc_type) {
+		device->enc_type = 0;
+		g_dbus_emit_property_changed(dbus_conn, device->path,
+						DEVICE_INTERFACE,
+						"EncryptionType");
+	}
+
 	device_update_last_seen(device, bdaddr_type, true);
 
 	g_slist_free_full(device->eir_uuids, g_free);
-- 
2.43.0

