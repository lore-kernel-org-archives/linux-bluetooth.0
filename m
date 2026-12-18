Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617292;
	b=qUDjahG4HLIQd7QN90EP3ScD649LXymw7Ppk9suK7UHIa6xl+QKkpP6dFLDa6N1d7y7p
	 6oeGN9Pf/vBIsNRcmnjBtVXQUt42D8SW5FB5AQ5t2XipO4SR58b+cOws+kNxyxw0CyLBq
	 /HagCV8Xye1C2VGFEwPROTp83mOtnCirkHd/NY20izuna7IEMWr0tn76J8EDT9o1M7Phd
	 sqTHVncN33KkcLKV/8ktGzI1TO2z/UYkmLcqEBBKDkrw1lYpVIMTwglNXrtQa05/OEGph
	 IGsUhb+T4nPMXUrgp4ZB2huLqXnD/RoS1k1zmkQsCJKkDSykO96c4C8hHdtjEcWbu2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PML+pzsmH++fIaggeSbSp7Ai2fsacai5RRySBPVtaVY=;
	b=Uz/TYPLF0h+BZI3iUM9v5hB9mBBgKx7HI8KKkHMsPmRlFXQzxKRrDMCnXL/kn19WJxs5
	 syAVQ0XxKjJ+FW/jEL9T8yMM1m5jVpAN6wggo0hLWvQTG133Al+K0Tpe8onyt2mDidC5C
	 NtQZ04t5qOJjEkLTmTVNOQKpBx4Is3rzLKev8vFbKXMZzuZydVF0Jb6jWDxE7GmCyxP4T
	 1kfaPNCAmrobseg2mPP0g8fe/Zb0xqny/5+T2kIOkTqdCERMI9gp25/vA81AQbF9s+ZNF
	 e3wtBI4xlO/rMTcMrVO25oWCeuchyEih98DZQ+kPU8YLLUkcdX0UkSHDFD8u0WsfZIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN0X0h6F;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A596606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 18:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A596606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN0X0h6F
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3016269c88.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 10:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617291; x=1798222091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PML+pzsmH++fIaggeSbSp7Ai2fsacai5RRySBPVtaVY=;
        b=NN0X0h6F2js9Nt4iSFP69tE0Nvb8R91cbCggnIeOUOjzBy4XyHRcmIVNZ3ajJuZ72w
         27C66iu1frclyQv5WT/j0MkuCrewD/emzDrk3nd/W8d42ARPElXUpusAdBcjWO+PFOBz
         VSlkmQ488dQ0oLTLg7XytKMg25+v4YHF8DrGll3+WLDd+xdxI7KK0wjipFOYCWcPOwpr
         ZNnh4JIFZtYghBmybhevmxifnWELS56VfYLn9BsrTn1S4P+j7y8JyGGbGjTIUiSuUboe
         Uyzy7MuKXToRjp6a0hK6q3h2eYIvychsOXQUQsLAr/inrrtjJCWdk3rjQZX23ysF8Z38
         tiRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617291; x=1798222091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PML+pzsmH++fIaggeSbSp7Ai2fsacai5RRySBPVtaVY=;
        b=QJ8PFqtLho3WDiuNdth+g7O8mgF+r8M4I3x+JYmVyuvxbnCi8uI09Sguf1LF6d+xOM
         tr9ZCXcVf2FB8wKi/ZyKxvT8hLoauk1cUlNLO3TBjDGfoHbJ1M2uERPuYBH3E3ptFIVs
         ahNUthfg7e9YOQ8upltCKPUlcCLk43Bnw+BI/iaiQ48jpesQSGIPWnzLF/CcUYct7swB
         cWA/LnjdVYlCvizwWul3MuwPDVZFTLPUw8sk0jQOQdpnwneraAgUOWZWmaqEpgaCY9oS
         7Buv8ewE/3FhUIMQHCILYB6PXEht9SB7BqWIkczgHSh7v3GoOdlgfbXNmt1a4YMIhxIe
         vEtA==
X-Forwarded-Encrypted: i=1; AL+hErHfMrYPx8c1J8uGYQwxyeD5bV2hTe5wzxLIUWfNpiu0v4cOL6VKlVtctdfma9QAShYTtKR1wWZYAk1agu7wUbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWu/wSRn0GiR6ukrNqTC9eogN5NE7SEGbUD7B2Ui4A4IyshPrr
	PtgDLC4JJVbQstn8CZZNK4hhEmPmLspaIjLlBqtLKw9ruH5/EHp52MH7
X-Gm-Gg: AZFdTZfbPYIvxdlYcmnX2qFtA+K/wE0kslF+upCXfclJp68VkMHkRvq1bAHQsbusFtD
	gnCWo6W1h9veShbyNh1r28GtZmrBTWft6l3jMFOOkYZ4QB5McZK79tSmNQUl2PLk7PnlLEsw8n+
	/Fw67OH92kTBQuklyDRAz+AsITEvhJmoGmW6ZwSYBr7a8CrOJSooKDZiONHuwWyhtq41cpqPwhK
	gmradWjnsWgsPlMXiSZiPz2RZpvM7rNuVbUOrSM+/aE/GNViHca4ETgf8cBpFQJUU9VjaHIw+ca
	jLyIqAkXs8Yx0S8u39IkhiEDJ1+hdx9G9U4SuqdfG0U0ACPbLHLX1o1B8fCVquqQSceWWYB1HP1
	I9w+EB+PnSBk58OocFRlQZvxqxhLDKOaa54+Neidsq3cSWkYNuliBCHgZsJ26/o8ZB0U2HJ2BMm
	VbCdt/NSn9kYwwwhxyG3onjRx7JbhIw1O5dpeUMgDdNGLauoueCNBfEOwA02GwOt4qfhNGouHfV
	Kq/Cv9l3Vp19gSBgSqdrRcYH2F3u+QWpf2equFLYAnWtTJXhbdrrj5LGj7JtN9oius0vyoO+19G
	tPmLNvqIgQQWWZeRGoJfFlH58xPcQcSjXwD77yqNncDVSp5sXtpQHYLaHr89htXc3CEAfoDfLRL
	VMTAkLz3edkwGECuJUOXiX7xvI+qE
X-Received: by 2002:a05:701b:45:10b0:1ba:bafc:89a2 with SMTP id a92af1059eb24-1bc0501f7c0mr7353651c88.3.1797617290520;
        Fri, 18 Dec 2026 10:08:10 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:10 -0800 (PST)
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
Subject: [RFC net-next 2/7] Bluetooth: btintel: parse FSEQ information as typed records
Date: Fri, 18 Dec 2026 10:06:04 -0800
Message-ID: <20261218180609.52-3-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180609.52-1-deepspace185@gmail.com>
References: <20261218180609.52-1-deepspace185@gmail.com>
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
index ca98bd106..a9005fd49 100644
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
+	rp = skb_pull_data_as(skb, struct btintel_rp_read_fseq_info);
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
+	otp = skb_peek_data_as(skb, struct btintel_fseq_otp);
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
-- 
2.43.0

