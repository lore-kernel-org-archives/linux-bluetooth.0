Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617312;
	b=3eVHxHgDS/kp1KtsgDCC7qIeX0Y9aRzgUkqwJ3iYEJscyNhDy1v/5n3I2yke6cMp4ol1
	 cwQohkDeQYAJxkwLZBnJF/NBEnpBEFYgJUMoXIDK0bAD3uMDayhRIqhcBIb6SAFGhfWIM
	 igd4grkLd0rbGao1jFYzlesJnOwcvHtVkCIdXvNrJPgsMfw2eTA7uBdc+aCHUIiNZ4xYe
	 Z2wtw2aw/XKcBKQVQUFOODILL9wc3Jw5+4G7LeRgaRGT2MxN/n4seQSOlvWi1vWb65Rs7
	 WhEIyMbxsgSAXLXSVKGY7bgsSc4/sx9oJCcf07M+Vc0Vyu0bqC/nFeCxHXg7NmS4ymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=svRZkCk5pWtsqH+xs999UXfa09OuOsmdE8oNxtVrtZA=;
	b=cqUT0a76JYBJsV7e/6+BCE06JBKIDXHDRuXig6VtjpXB97o7MocOy+kfmFOc0cRsGKAE
	 hqEk+DaRIXA4jg3DTcrzv7POhYqyJKLqLAWIYpqkn4AJoJ/PyiABlWPX3PQFsGJAaFm61
	 z3iPd5FNk5emUE19TPFfN97bt6UgCzT0NvQvs1jqrdWiTSkvDgWAwe1KckS32wFrtK+nz
	 +EWywIlIL3+hM/8gPyahvZXqWmpv/BC6a7isQK6+N5pRZevKHV1TO0rPjPJjWZwtZwAT3
	 5QD2quUoJXVNoajIW7fvf5+4dHgZZFO0ahROvBsy9KiiYMTFej34kVaUKL2sgE+qiJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgorWylk;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1E7606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 18:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE1E7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgorWylk
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2030842c88.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 10:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617311; x=1798222111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=svRZkCk5pWtsqH+xs999UXfa09OuOsmdE8oNxtVrtZA=;
        b=QgorWylkPV/dEEJZdt42VKX81DmTgnhJl90Nadx/1Gkd2k9yiEAZGvf3zUSZGX65pq
         /dNz+S3Wd1Z83hvCEjYKLt2g9RHNitP06HSoEBWIS6jsy7CXM1hqT60Igu6hoYmcX/0h
         TDQ+5HUfD656hNdFsNdMJyeLL4JN8TaTqIdhiJKeC/qxyedMmvXzSJcVavozCyyGkZw/
         d1ZigNeyrbGpWXO7DaGl0AOG5JT7obb+zXaFmuWJvr0E9RECVw1tlonlHtXyjIcxuAUa
         PhkDKgPtV1dzWUgWPXOOZ9bPQhhvHwogUbMTEZ9//jo0XH9LYf1L8eEyE0bXb+Luy6Mt
         yEwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617311; x=1798222111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=svRZkCk5pWtsqH+xs999UXfa09OuOsmdE8oNxtVrtZA=;
        b=2k6gEYzgLLBOw7hYGu1LelimMMJjaxcww8RDOl+c/xMxTH3+Fo4W9jSmX/61Y91E7j
         lkC4THnGc+Hx9JkRj7XjbPHJO91Qu3S+ws6404Ce3uedIbpsgpgAd0s4oDA+6qhgZ6Pf
         FyvA7qVd7fk+LdgdoUmFT5zprXWPHjVKpg87h/Zzlqob2QgKeqlN6uh0p+zOXSaLNVxm
         n/6+EB104JY+SweBDOgZmt0OkgrEQUeaxAnir23Vxtm4ohp3C/ZS+7f6CUO1m8xBfN3o
         odMNNMwRHLcQ3wRKn7jFmMAw6OX7KM67mcnUq/m6xZwBSbYqXmm5EmViJ0yoCNrlTPCp
         2w6w==
X-Forwarded-Encrypted: i=1; AL+hErFEhq4/+ETpGrVlGitVABQoEJRKSauAHPG7mI+EDfnZDFJs6jVj1nwyB78AnLqGW+KAYMtbjslORE68IDMx3Gg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpuRErOeky78rjLXbtHWQTh4wdxcX7XKxAITPE8YinHcQ9n0Ua
	zNT4uPWTTUy76ulcdhgDI1gCbk3G5+vtIP0YrR3bZQoC0CIqc1CjO28/
X-Gm-Gg: AZFdTZfV94C9RlLM708Tc77ddcixRSnEHhJU9pXeZ61+XLqistnc7KVtDAJ4IKVPg7c
	qJ/CtXSsgC2aT3h3IMqBbnmKV0Qy7cEPGZ513mF/r8+92BlTZn1/qPYB51hove6CeFux5UGJ9i2
	48NfRakRDSkOThogmNqy2VAtnJQZDdUj+eL4qAph+ILY0tu+AOZZGhgQ9d9wZbVE9XueokuMsks
	7seepwxqjW1dL/fwSRWHoXNT/1GZllgp7nfhEqEz34owRTx4HqKph1Y9t37Q2kThO4hdT6gk4m1
	pBs0qovR8o0VxhcxjoIlEMSKkwfF9lV1xi7OAoLak+WX9YpARGV8DMCfEjmw25+0p9VxCs+zv2w
	34lP2Pynpngmy91p0U/qEbqhnR07weBeeqCk426zEMVxN/QHeW4j4iWekDFwWCFgDHd44EqYS+d
	CIp+SjU/EqZ/8MuHuElJinvsWcbkbJbUnQ8+ZuzhV2fMrl2WTOuRDmppaGV2NO2yEp4uQEQZ5FK
	spZ6QZcDQO4UBSF+YE6xPCf0ir6+XFE+jPvZPPPA3fCnLD7dYrSoTpddD/rh6fpugmEVQccRCIt
	uHo3CEekLQ/1bHMz1z0X0giT7p5j3ujWBgdpJNksLaE2DcjbQH/wadVa2joUDkNqiO50XhR4AGP
	ij+P/fE+xFFdDdN79ttK2nr3fXnY6
X-Received: by 2002:a05:701a:cb96:10b0:1b7:86d3:3c0d with SMTP id a92af1059eb24-1bc09e42467mr5412373c88.9.1797617310946;
        Fri, 18 Dec 2026 10:08:30 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:30 -0800 (PST)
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
Subject: [RFC net-next 5/7] Bluetooth: use typed skb accessors for HCI and ISO headers
Date: Fri, 18 Dec 2026 10:06:07 -0800
Message-ID: <20261218180609.52-6-deepspace185@gmail.com>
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

Read the event header before cloning the event. Keep the pull after
the clones so completion handlers retain the original header.

Use the declared header types for ACL, SCO, ISO and driver command
pulls. Do the same for the two ISO data header formats, retaining the
timestamp choice and existing error paths.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 net/bluetooth/hci_core.c  | 12 ++++++------
 net/bluetooth/hci_drv.c   |  4 ++--
 net/bluetooth/hci_event.c |  7 ++++---
 net/bluetooth/iso.c       |  8 ++++----
 4 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9a..a59bf98f8 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -4082,11 +4082,11 @@ static void hci_tx_work(struct work_struct *work)
 /* ACL data packet */
 static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	struct hci_acl_hdr *hdr;
+	const struct hci_acl_hdr *hdr;
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_data_as(skb, struct hci_acl_hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ACL packet too small");
 		kfree_skb(skb);
@@ -4114,11 +4114,11 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 /* SCO data packet */
 static void hci_scodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	struct hci_sco_hdr *hdr;
+	const struct hci_sco_hdr *hdr;
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_data_as(skb, struct hci_sco_hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "SCO packet too small");
 		kfree_skb(skb);
@@ -4147,11 +4147,11 @@ static void hci_scodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 
 static void hci_isodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	struct hci_iso_hdr *hdr;
+	const struct hci_iso_hdr *hdr;
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_data_as(skb, struct hci_iso_hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ISO packet too small");
 		kfree_skb(skb);
diff --git a/net/bluetooth/hci_drv.c b/net/bluetooth/hci_drv.c
index 3dd2d8a00..30905dbda 100644
--- a/net/bluetooth/hci_drv.c
+++ b/net/bluetooth/hci_drv.c
@@ -64,11 +64,11 @@ EXPORT_SYMBOL(hci_drv_cmd_complete);
 
 int hci_drv_process_cmd(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	struct hci_drv_cmd_hdr *hdr;
+	const struct hci_drv_cmd_hdr *hdr;
 	const struct hci_drv_handler *handler = NULL;
 	u16 opcode, len, ogf, ocf;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_data_as(skb, struct hci_drv_cmd_hdr);
 	if (!hdr)
 		return -EILSEQ;
 
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8..0a5034d0e 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -8837,14 +8837,15 @@ static void hci_event_func(struct hci_dev *hdev, u8 event, struct sk_buff *skb,
 
 void hci_event_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	struct hci_event_hdr *hdr = (void *) skb->data;
 	hci_req_complete_t req_complete = NULL;
 	hci_req_complete_skb_t req_complete_skb = NULL;
+	const struct hci_event_hdr *hdr;
 	struct sk_buff *orig_skb = NULL;
 	u8 status = 0, event, req_evt = 0;
 	u16 opcode = HCI_OP_NOP;
 
-	if (skb->len < sizeof(*hdr)) {
+	hdr = skb_peek_data_as(skb, struct hci_event_hdr);
+	if (!hdr) {
 		bt_dev_err(hdev, "Malformed HCI Event");
 		goto done;
 	}
@@ -8879,7 +8880,7 @@ void hci_event_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	    event == HCI_EV_CMD_COMPLETE)
 		orig_skb = skb_clone(skb, GFP_KERNEL);
 
-	skb_pull(skb, HCI_EVENT_HDR_SIZE);
+	skb_pull(skb, sizeof(*hdr));
 
 	bt_dev_dbg(hdev, "event 0x%2.2x", event);
 
diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index e945bd2b3..ff2cd7b18 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -2975,9 +2975,9 @@ int iso_recv(struct hci_dev *hdev, u16 handle, struct sk_buff *skb, u16 flags)
 		}
 
 		if (ts) {
-			struct hci_iso_ts_data_hdr *hdr;
+			const struct hci_iso_ts_data_hdr *hdr;
 
-			hdr = skb_pull_data(skb, HCI_ISO_TS_DATA_HDR_SIZE);
+			hdr = skb_pull_data_as(skb, struct hci_iso_ts_data_hdr);
 			if (!hdr) {
 				BT_ERR("Frame is too short (len %d)", skb->len);
 				goto drop;
@@ -2990,9 +2990,9 @@ int iso_recv(struct hci_dev *hdev, u16 handle, struct sk_buff *skb, u16 flags)
 			sn = __le16_to_cpu(hdr->sn);
 			len = __le16_to_cpu(hdr->slen);
 		} else {
-			struct hci_iso_data_hdr *hdr;
+			const struct hci_iso_data_hdr *hdr;
 
-			hdr = skb_pull_data(skb, HCI_ISO_DATA_HDR_SIZE);
+			hdr = skb_pull_data_as(skb, struct hci_iso_data_hdr);
 			if (!hdr) {
 				BT_ERR("Frame is too short (len %d)", skb->len);
 				goto drop;
-- 
2.43.0

