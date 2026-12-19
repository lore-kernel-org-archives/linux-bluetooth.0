Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704129;
	b=pAJyJfnexVybnnjFAXc56SCT8HPEXoNPHcBHfoMIGGZzRgsyATPus4jz1mu6M9W+irGw
	 Q5zBO1u4WzjGZW70MH8OFqYMeVaJJvXPYmK0K//I47KdMmGoellBiCVH/a5iWNvWp4GJJ
	 lOmUIReSLug36wbpC6SeG3lgtK6Djz+pzk2lzs13d50II96NZX38sBjtMWPGFzvSsoRfV
	 76GBkq3ioBlsCJHzMwi8MbXOMha8EpCnD4krIiXejecrfo7VBhWHZFJZx5XchY1IUO/9p
	 zS1zmZU/K090yPWOnJ8zyNAS6N2jVk7bfZwAi3Np1sJpR4u0Y31D26VMOfqHTVy7Jyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WN+dyCD7WpvXl8g42/lHIT2PNU66JIxjG5D5F9KRtiU=;
	b=ayMtPvCOADbwoFkwdAgkD0J/52OrHj79hyhk5H0ERdIsSpjOklegdmKFbvZVMNfzvvO2
	 HwgMKQembZuMNk4rIx8ageYAjX89gDdOUJORJd4GDqg8OatbjB6ocVA5tdMEocXVio8MB
	 Nnt8GOPnihKeNKC4liCwz5UU2gtxtvJvE8BnjRPUZ3e0BX7HfGacUJWfdpBcuNW89nC/O
	 9ru4DcfeBgfU8n5btM/IqgLh14fEIpXRUTCCDmqT6NihZlcj68+7xntztBreJTI3YyJ6t
	 j/D0FOWLp+iDwn/B+diAiqMrY0zjHHbWVAPB+V/2eOcFE+QfuBerym0WsDuEdxVRwdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYtctn6J;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870A3606A332
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 18:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870A3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYtctn6J
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3869f03af6aso1914900eec.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 10:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704128; x=1798308928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WN+dyCD7WpvXl8g42/lHIT2PNU66JIxjG5D5F9KRtiU=;
        b=jYtctn6JLcL1hRgDyaI5PNo+43qGVfA7XnKanrEvD/zj2CusBh0/DEkJ8fWXbpxXQq
         5nOXR2cOyyUsc0zcxwViAsFtwH7nXFPr0AAdEIc8AIIIZ8QMzxNXjVs7QYxUeZlxVKlW
         OThS7BIA5289CI7oQ3u5K1yUpnHI49YJyCCCRb5N2tJyawCYEPyhs0g90CX/JlXOutNm
         Idi4bWclFztkz6qo5n4cTRjbnBJTZUKuX5jgNQrx4Des/AfG1UqoIG3K99AeFM27FgXH
         16B7PemzpASHoysr+dIQbsCM4UG50PAIdfuqNvfsYQeeorgJpjNACzs7R8LiIUeFq1/7
         n3uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704128; x=1798308928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WN+dyCD7WpvXl8g42/lHIT2PNU66JIxjG5D5F9KRtiU=;
        b=PmcfqN4t632mIAI6Kq3f1BL1RGn4298JdK15bA8Ay6RF6OPFKrywXjODD7pVAN62NI
         tbyKvOshu+jPdKairqFfLBHqGUVpYI1Jtbe2CChnYZe47oss60nlIbMycGqrsaX81kWm
         0QY6eZk2r8fxXwcfZvGZAj0X1QDOTRCVs2SoRwRgC1PvHn0kZItY/KsAJLCqEgN7pxo1
         3hQ1z95JKqCQajl/MXUtV66G6W2vjT3vrbXqtAO4qmmOki/fHcoGEMaKg1C+C5aV04IS
         wCPayEiCF/8EhRdlKXMtIMwI2yA5fkPXEJ6klF+eqVvQ+vA5tTPTRw618DKahFPMtgVJ
         WLtA==
X-Forwarded-Encrypted: i=1; AL+hErFW9Fd1G4LmEcG75G5CcwdH/dw/4ZuUCofJU3u/XQuyGNW97Guu9yBAlyVurH7jH0Mxh5TjCAbuyfVe9LNzUH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0J3vcUjnnnCsaMjoYANXXmFoRZxvCa39iODdoSW5omp+9j9Re
	pDMqnZXTVtx9WVR3sanTAzq7djRzMgwpvW5HWtNFNwCP6NFYniaF2ajc
X-Gm-Gg: AZFdTZdrirFXDd61gqCYG3DzVnO5rjiuRmkq6dzkwn2P+tYTunhWMR7zO3K7gfzaIyA
	vIGNd4utudBULps+Z6NfIyB4M5dxOiU3NZkS++Pp2gzWPZTyVNj13UgBnobEbGlb/Dq4g12rx0l
	qpgCMtv/uKLdEyZcS4mar2mYBJDkCs7VO+DVr0Old1wosV/2Xpe7lycQ7poBKeAATFIuAwVixtj
	34tH6eV61IHjVmYcPauM0gqDea4REDJpOkWrGl8/6rxN+hsmR+zVe0MLIp8PWZKbkMu3kxBOMmF
	4zMeuyI7eN1CgAOJxdGdia7X3OBr+l8yKg44jZqzmiKSYyFipqSOgcNNEqcB+/4Sl1a3VtC0bmD
	kWwxkO9k8orfi4BT6NxIhQroT4adPVAQ1C1XehQkFc6242FPfP5+eEm2Nyo46E7AL3BOhyotDqa
	zqy8m38GoJuIcm2ePC3T3r2qAATYAjKOMc4UxO40Hncbe7OgA1n1vx4lcJwVkhNcCHQdoVhW5ZR
	3YcGse8Wx1bUocvAdu4P9H4dvOE4Y3WTl2K8SK6Yk9s5BOtL5pAay0kh5YaCgUtRzKi3ajoJvvm
	6oPYJ/IU3j4FbhFfFP3xpzaBxMzrbhUOmkocea65SHKJLWb+f5SCBEKFig37PBo5Og0EtTOngfD
	84vko9fu5RwCzGBXxwh3OeQyQUTjBiL2K
X-Received: by 2002:a05:7301:ea3:b0:381:761b:f335 with SMTP id 5a478bee46e88-38a9a0a6d05mr3746148eec.6.1797704127156;
        Sat, 19 Dec 2026 10:15:27 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:15:26 -0800 (PST)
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
Subject: [RFC net-next v2 5/7] Bluetooth: use typed skb accessors for HCI and ISO headers
Date: Sat, 19 Dec 2026 10:14:21 -0800
Message-ID: <20261219181423.3038-6-deepspace185@gmail.com>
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
index 024960e9a..cc213bce4 100644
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
+	hdr = skb_pull_obj(skb, struct hci_acl_hdr);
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
+	hdr = skb_pull_obj(skb, struct hci_sco_hdr);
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
+	hdr = skb_pull_obj(skb, struct hci_iso_hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ISO packet too small");
 		kfree_skb(skb);
diff --git a/net/bluetooth/hci_drv.c b/net/bluetooth/hci_drv.c
index 3dd2d8a00..d1fee357e 100644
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
+	hdr = skb_pull_obj(skb, struct hci_drv_cmd_hdr);
 	if (!hdr)
 		return -EILSEQ;
 
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8..1fc409cd8 100644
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
+	hdr = skb_peek_obj(skb, struct hci_event_hdr);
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
index e945bd2b3..15063e523 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -2975,9 +2975,9 @@ int iso_recv(struct hci_dev *hdev, u16 handle, struct sk_buff *skb, u16 flags)
 		}
 
 		if (ts) {
-			struct hci_iso_ts_data_hdr *hdr;
+			const struct hci_iso_ts_data_hdr *hdr;
 
-			hdr = skb_pull_data(skb, HCI_ISO_TS_DATA_HDR_SIZE);
+			hdr = skb_pull_obj(skb, struct hci_iso_ts_data_hdr);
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
+			hdr = skb_pull_obj(skb, struct hci_iso_data_hdr);
 			if (!hdr) {
 				BT_ERR("Frame is too short (len %d)", skb->len);
 				goto drop;
