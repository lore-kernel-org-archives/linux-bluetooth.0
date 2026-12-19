Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704104;
	b=ZAT8aSuqpc3jRbJImzf1IqG3cYFdHdkhSGnjAEeaX2YqlaEYz2kcRX8jsVgBfx3rG6Ap
	 jD8snnoUx+0QGkHqPhjuje+DtkxqSsMSeRXIJ30QM8eRgE4BJTrlLC+M0GrTdvnAXdSU/
	 4J+4KJu0M2heP0yetQ1CkViKD5SCDBfe+i2QHezjV+aDZvXOKq/LLhhyihcy7EKyScHGp
	 l/IAI3DIPMpY3zcmoUu55HkQYCZOE2xhqDZ1jx2hD6ngetqLWJaqba6HYtUVBk0Ret3Lb
	 EwOsU9TjPtO0xkkAa+UnJIga1SjlZLk5MgQ21nK5vi0jgqfNk0LJd9PscWJdujoPe3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cwxg/vqmeH5jKpToIK2BiB9iNobhRXdKFkdNb1OaKvE=;
	b=Z3oSabR61G3LNoKBsPnxxNRwQgjUBf7Zybrp9Z3l5gO7gaukc+N3dpQsxkvusX8m1n2D
	 sAV6+F/IFI+b3304e3NNitoCBhHm87TmRe0v4NHJ1Zgr+Mrr9QSpxfZeesAWIyan3uM4B
	 IOReBBD2z7GL9bWFvR1lvNwegiuiCfbg5IhQSb+rt/c3vyaNkenWuoj8O/6uKdfc7WZO1
	 MpstP7iFNFXUmKsoOh/xHBHQ3HuxWUwU21eVLqBEiO6pzLArY1aa3N0y+yvG4iIsdoYZa
	 Gg60ymaADz8QLyqcY6ulUIYEL5ofU2vvuy3nyu32vO/k712e1fBfdN8Q0jLKP/rJbbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xkHU5MSx;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE844606A336
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 18:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE844606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xkHU5MSx
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso5215198eec.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 10:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704103; x=1798308903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cwxg/vqmeH5jKpToIK2BiB9iNobhRXdKFkdNb1OaKvE=;
        b=xkHU5MSxp9yx/jduTSLOBD3CHtUvesgwPuQRLbMUsDMkUDPQ3alXNMLm3YWQVbsjdx
         S2uc6Qna1gV/q5a2+jUlhZKWRRZqnL9oC6cc659D/d+2lMAY/i6lF+lLgsbLtw8Jg9UQ
         AwOId/sbb9A84lD6ecHazVv3myNuL1Bkl23FTkpivaXZilFj1Dw2eBPQRC8mOo6D5EcV
         SBJbeP41/Z7cOb1Ns7LuclQo8aohK9qVcwOZPBf/5oRnUy7+7JG8YtE7xN3xI8pipOZc
         YgT30QLD1mb6w8MoWGQu7UmkvgPzoYUrB1vB4a36duDzPlhy/LtO1tJMQrwRSlwLtwmw
         Fpkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704103; x=1798308903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cwxg/vqmeH5jKpToIK2BiB9iNobhRXdKFkdNb1OaKvE=;
        b=iIfSFUj7M9587uj4M4PbFDR0b3ImPcr046Uum4qfIOYHMYibG3U7WHRvZK49VQsBpp
         YksnzBi+4hWs5TW2z2XhwD2uC19OYnR4k7yYd834NFpBrtg4dlp8HI4XHNciKqJS7teO
         URkhns7MVgTIO3WBKCddCAQxSdRqc4aYiFmjwV31vB+rgjIGufwIWRFR0et9GijAgit1
         ps63FDVOPMHjXmsfAvz0/2bI5AwTOe/FPVXpwxwyzK7CC9Q8HV4py18mE1o4mtY1+ezL
         GpmZxKqj4IJdGMjzTKrAj283Zem4pLpbnqqwofCw7ZJaKPJXyTjYYbtBr0JF+OjUnMKA
         IH9g==
X-Forwarded-Encrypted: i=1; AL+hErG1Cb09xpd1PsgcoJqFrPbuT6rVd0EyJwx8H2nI20OTkvd4cGYNPaKYi/MQdJItKARsCF5t7tnfd9BCWSUpxnM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYMn700PPUlY11u9jAJf2MLh3bHYrdrlswKLphUyNcqYkjr9nQ
	5A5LqGRnxlNk3IczKIk3t+sANac9VU/jr/jV/KtkMxkBawUMiOsCe2xY
X-Gm-Gg: AZFdTZek+zvFq59dtGUZGsDfvrF/v4SYA09Y0XwKBp7kVEi7MtqG5Vs3ueQB69NKbX+
	ZFmTap5g/JFaIqUXPPadarTv3BoHCYDZ3FU5yPtMxgLajjcj4kVIopg/igNYrLNIaWjyVKJpVnN
	9tdMwxIbzscJJiHZLwvI+4QT7wj5g5kqwGFyDqA6dxTicGS5OfE8MnKsYyRFC5J4eQVCxracyF1
	HdNCtbT4D0ir5b7abOQhuwbyKQQUR94pGfX+xq6grcdcIXkxWMrLtN37mJwSOKLr49/g31oZ87e
	Un9tIxDZ0tdJSM4ZJ9rA9i4o2i2xstgeZHC5d7AFnnnnxjy5TY2i0rCBpuprDhbYlrdNEeCXC5C
	kdY7MDswMayLreijKFk/AwJG0m9Q1LkdueQRacpayii48B1qNjp7ReFkGXJdmw5C9CqWJu4yLoP
	y6IUOG/BVida1LGtFdpilBQd8522EShebRA1jCx7TBgIQFopKf0kVDkdDHUV4x/PwnGtNGVx9Wt
	LIyFZDObR2eclPEgo2Q+wJG45QoaVL/jlzsTk434BGs0DNoxCLoF9PVQSdcryu5MHhgyrsVXoys
	RXI1G3/7/pmoZ31cy2UQ3Z1uewH8D1Wp4ZG443ZuylZz46S5ueSOAe8mOqWIcbCVygTI2UvKrQP
	34uNFLjfe+238YU9megMBqPbA2UP+pf4nZA==
X-Received: by 2002:a05:7300:7488:b0:386:b351:d5eb with SMTP id 5a478bee46e88-38a9a38e586mr3640621eec.7.1797704102921;
        Sat, 19 Dec 2026 10:15:02 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:15:02 -0800 (PST)
From: Jishnav Somisetty <deepspace185@gmail.com>
To: netdev@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Harald Welte <laforge@gnumonks.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	osmocom-net-gprs@lists.osmocom.org
Subject: [RFC net-next v2 2/7] Bluetooth: btintel: parse FSEQ information as typed records
Date: Sat, 19 Dec 2026 10:14:18 -0800
Message-ID: <20261219181423.3038-3-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219181423.3038-1-deepspace185@gmail.com>
References: <20261219181423.3038-1-deepspace185@gmail.com>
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

Describe the FSEQ status and versions as a packed reply instead of
advancing a cursor for each field. Keep the two byte-array versions
in wire order and decode the little-endian words from packed members.

Consume the common record once. Inspect the two trailing OTP versions
as a second record, so reporting the status and other versions does
not depend on having the OTP data. Keep the existing command and log
formats and release the response in one place.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 drivers/bluetooth/btintel.c | 129 +++++++++++++++---------------------
 drivers/bluetooth/btintel.h |  27 ++++++++
 2 files changed, 80 insertions(+), 76 deletions(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index ca98bd106..090e34583 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -4122,34 +4122,33 @@ EXPORT_SYMBOL_GPL(btintel_set_msft_opcode);
 
 void btintel_print_fseq_info(struct hci_dev *hdev)
 {
+	const struct btintel_rp_read_fseq_info *rp;
+	const struct btintel_fseq_otp *otp;
 	struct sk_buff *skb;
-	u8 *p;
-	u32 val;
 	const char *str;
 
-	skb = __hci_cmd_sync(hdev, 0xfcb3, 0, NULL, HCI_CMD_TIMEOUT);
+	skb = __hci_cmd_sync(hdev, BTINTEL_READ_FSEQ_INFO, 0, NULL,
+			     HCI_CMD_TIMEOUT);
 	if (IS_ERR(skb)) {
 		bt_dev_dbg(hdev, "Reading fseq status command failed (%ld)",
 			   PTR_ERR(skb));
 		return;
 	}
 
-	if (skb->len < (sizeof(u32) * 16 + 2)) {
+	rp = skb_pull_obj(skb, struct btintel_rp_read_fseq_info);
+	if (!rp) {
 		bt_dev_dbg(hdev, "Malformed packet of length %u received",
 			   skb->len);
-		kfree_skb(skb);
-		return;
+		goto out;
 	}
 
-	p = skb_pull_data(skb, 1);
-	if (*p) {
-		bt_dev_dbg(hdev, "Failed to get fseq status (0x%2.2x)", *p);
-		kfree_skb(skb);
-		return;
+	if (rp->status) {
+		bt_dev_dbg(hdev, "Failed to get fseq status (0x%2.2x)",
+			   rp->status);
+		goto out;
 	}
 
-	p = skb_pull_data(skb, 1);
-	switch (*p) {
+	switch (rp->fseq_status) {
 	case 0:
 		str = "Success";
 		break;
@@ -4164,72 +4163,50 @@ void btintel_print_fseq_info(struct hci_dev *hdev)
 		break;
 	}
 
-	if (*p) {
-		bt_dev_err(hdev, "Fseq status: %s (0x%2.2x)", str, *p);
-		kfree_skb(skb);
-		return;
+	if (rp->fseq_status) {
+		bt_dev_err(hdev, "Fseq status: %s (0x%2.2x)", str, rp->fseq_status);
+		goto out;
 	}
 
-	bt_dev_info(hdev, "Fseq status: %s (0x%2.2x)", str, *p);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Reason: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Global version: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Installed version: 0x%8.8x", val);
-
-	p = skb->data;
-	skb_pull_data(skb, 4);
-	bt_dev_info(hdev, "Fseq executed: %2.2u.%2.2u.%2.2u.%2.2u", p[0], p[1],
-		    p[2], p[3]);
-
-	p = skb->data;
-	skb_pull_data(skb, 4);
-	bt_dev_info(hdev, "Fseq BT Top: %2.2u.%2.2u.%2.2u.%2.2u", p[0], p[1],
-		    p[2], p[3]);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq Top init version: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq Cnvio init version: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq MBX Wifi file version: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq BT version: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq Top reset address: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq MBX timeout: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq MBX ack: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq CNVi id: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq CNVr id: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq Error handle: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq Magic noalive indication: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq OTP version: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq MBX otp version: 0x%8.8x", val);
+	bt_dev_info(hdev, "Fseq status: %s (0x%2.2x)", str, rp->fseq_status);
+	bt_dev_dbg(hdev, "Reason: 0x%8.8x", le32_to_cpu(rp->reason));
+	bt_dev_dbg(hdev, "Global version: 0x%8.8x",
+		   le32_to_cpu(rp->global_version));
+	bt_dev_dbg(hdev, "Installed version: 0x%8.8x",
+		   le32_to_cpu(rp->installed_version));
+	bt_dev_info(hdev, "Fseq executed: %2.2u.%2.2u.%2.2u.%2.2u",
+		    rp->executed[0], rp->executed[1], rp->executed[2],
+		    rp->executed[3]);
+	bt_dev_info(hdev, "Fseq BT Top: %2.2u.%2.2u.%2.2u.%2.2u",
+		    rp->bt_top[0], rp->bt_top[1], rp->bt_top[2], rp->bt_top[3]);
+	bt_dev_dbg(hdev, "Fseq Top init version: 0x%8.8x",
+		   le32_to_cpu(rp->top_init_version));
+	bt_dev_dbg(hdev, "Fseq Cnvio init version: 0x%8.8x",
+		   le32_to_cpu(rp->cnvio_init_version));
+	bt_dev_dbg(hdev, "Fseq MBX Wifi file version: 0x%8.8x",
+		   le32_to_cpu(rp->mbx_wifi_file_version));
+	bt_dev_dbg(hdev, "Fseq BT version: 0x%8.8x", le32_to_cpu(rp->bt_version));
+	bt_dev_dbg(hdev, "Fseq Top reset address: 0x%8.8x",
+		   le32_to_cpu(rp->top_reset_address));
+	bt_dev_dbg(hdev, "Fseq MBX timeout: 0x%8.8x", le32_to_cpu(rp->mbx_timeout));
+	bt_dev_dbg(hdev, "Fseq MBX ack: 0x%8.8x", le32_to_cpu(rp->mbx_ack));
+	bt_dev_dbg(hdev, "Fseq CNVi id: 0x%8.8x", le32_to_cpu(rp->cnvi_id));
+	bt_dev_dbg(hdev, "Fseq CNVr id: 0x%8.8x", le32_to_cpu(rp->cnvr_id));
+	bt_dev_dbg(hdev, "Fseq Error handle: 0x%8.8x",
+		   le32_to_cpu(rp->error_handle));
+	bt_dev_dbg(hdev, "Fseq Magic noalive indication: 0x%8.8x",
+		   le32_to_cpu(rp->magic_noalive));
+
+	/* Keep the status and version information even without the OTP data. */
+	otp = skb_peek_obj(skb, struct btintel_fseq_otp);
+	if (otp) {
+		bt_dev_dbg(hdev, "Fseq OTP version: 0x%8.8x",
+			   le32_to_cpu(otp->version));
+		bt_dev_dbg(hdev, "Fseq MBX otp version: 0x%8.8x",
+			   le32_to_cpu(otp->mbx_version));
+	}
 
+out:
 	kfree_skb(skb);
 }
 EXPORT_SYMBOL_GPL(btintel_print_fseq_info);
diff --git a/drivers/bluetooth/btintel.h b/drivers/bluetooth/btintel.h
index 71d91e2e3..c48205c49 100644
--- a/drivers/bluetooth/btintel.h
+++ b/drivers/bluetooth/btintel.h
@@ -193,6 +193,33 @@ struct hci_ppag_enable_cmd {
 	__le32	ppag_enable_flags;
 } __packed;
 
+#define BTINTEL_READ_FSEQ_INFO		0xfcb3
+struct btintel_rp_read_fseq_info {
+	u8	status;
+	u8	fseq_status;
+	__le32	reason;
+	__le32	global_version;
+	__le32	installed_version;
+	u8	executed[4];
+	u8	bt_top[4];
+	__le32	top_init_version;
+	__le32	cnvio_init_version;
+	__le32	mbx_wifi_file_version;
+	__le32	bt_version;
+	__le32	top_reset_address;
+	__le32	mbx_timeout;
+	__le32	mbx_ack;
+	__le32	cnvi_id;
+	__le32	cnvr_id;
+	__le32	error_handle;
+	__le32	magic_noalive;
+} __packed;
+
+struct btintel_fseq_otp {
+	__le32	version;
+	__le32	mbx_version;
+} __packed;
+
 #define BTINTEL_GET_ROM_DEBUG_INFO	0xfcde
 struct btintel_rp_get_rom_debug_info {
 	__u8	status;
