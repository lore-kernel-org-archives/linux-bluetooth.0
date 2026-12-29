Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540289;
	b=qZXRZx6b+e/ANQN3w7pRda4HkXQWU/sYCL8ldbxD5AMviRZjnc9W2ULEpmvPBVA/5jCl
	 +mcVjrAM40WrHp9nBDeywMaqTRO1r0b6pZSTQV0v7wid/mdmKwqqI02Ix4SNHuMMRJJTI
	 IAkyKvwPMqe8C6YAWX1lDExvKVU/ynRk7GzefUN1rdfTnt1ifFH3Gq6WZbWu/HHTWcqJZ
	 q7nuSErMesIwlFQ7IkdSqLCQvyuEl2Mc8jSFZjpkKupusFAxC4VOSJhIbxc/GRqxiaKgz
	 tqc6Y8LWACGi6sP4dVUjK/7ujD4kpl67aP0OZ+1cvYl2GQVlHQF8e4rdNH7KYPac5eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zgW9h1Jr8/3xkqOvlXwsLcamxLij99/T5Um+M6drHuw=;
	b=IzaXsQAGuHY39VoLzoNRaf+XXYqaVU3f8j3320wi0snxDWIQOxTqbDMIeZzeE1QnHf2c
	 ol5iWN0vxR5padhBsMzzSQDH/oK8gs6dmgjTFtQnu1IvsH/wfUkOGtaYx/sUgZJRUdx0c
	 5shlLYoznBXXCk3f1stUqsc4rRb1m6Lcy2wR2wUQfNhXQqdT9wmjylZsTZ5ZdAJwAgvGK
	 N4rsr3Xwyk9l2+wak8HceLKguvfnSZooUUOvoZ5aqu/JjmD6Ijt5ceGvoKwacdN7TEbZq
	 +tniEZeSbP4oU4h4BvicGFx7soZ1CY2J+GeF4ZYAgyeQdOtuvu0ETHP2TWeIuLMZMFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tsUk49+M;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A01606A683
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A01606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tsUk49+M
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eade3d8aeaso636033f8f.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 02:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798540287; x=1799145087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zgW9h1Jr8/3xkqOvlXwsLcamxLij99/T5Um+M6drHuw=;
        b=tsUk49+M6I4c/lm5p5Ev0+9FCihqcNQrQXvVcE8QaLpBZQ5/WGDbBQX0fhrewT944r
         ZYph/IreBAG0p9oBFr9EjKtQa3PSGAUs6IBh9CWGREPyoIJjQ9kESr9ACnw9VeI1jVYT
         UlBvurp5KLj4O51Wyi+y/0wE367h+a6nZdjkec7g7vmUve1c5nA+2X5iwzGZh1dR641+
         O+6m5NFAS+cVFwuks5diCbeVag9QpqwCDBreiIomEGx9f00DSXPa7JSKwClKS9wG+uO1
         0klyVraSwnCfs+wEWI8bgVHvoaDJPKMF6lpDIn+KiZQMLAAjq7toqHF6dvkxeganM/LQ
         wu6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540287; x=1799145087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zgW9h1Jr8/3xkqOvlXwsLcamxLij99/T5Um+M6drHuw=;
        b=ioT13B8/GzRimEH5fxa3DbuByikyMYLkTCEB9aV2qddYEToKmE2hXWOCZh8jFJubnp
         r3wytcdMeVOBok2x9bxSoaAeYfg+SQnawhnu0iOSf6T3lugUBfnvzsCVWaSLGBpzOBqA
         IzICpe2EopsYDVRJTScIA0FAHmBxlMly2Zaz3IRqIpYlgcCYzpTIeC4R7MzdwGtBSN4z
         5RIffyQvzKMJGC9gkRNnQyZacD63XGr6/qwzj3zkX5WlERxw+6GwMZOdxwDN4KKip0ho
         SnbZTEPJqcr4lLaGMJhqcNHMJ2Ih5AuKoP83jYb1R5NqnnIGj0fAOuIo1HkrJ0ikbIHm
         AG6g==
X-Gm-Message-State: AB4q+uHlkQYAK6DJVBJgjJT4tRJrFGumDWGkGpnqxQrjvWmPfEKmL9L9
	JVsOaXifzha65b2uqR4UEJ2brXbqefftEbIQ1l6rywFJuuwdl3FeYivn0tIPZNVf
X-Gm-Gg: AZFdTZeGBwQg+dqaWDGGPi6yySfVnH/n/Qwz0EU8kPgmFmfAPxWBTwj8STSA7NCRoVw
	LXEWJ8YDifuA57rh+gWpQXCqE+C7VY2jxG6ggUAFfZDO0Gn37kiqiw6SlFsspwqA8Heb6MZeGeu
	7GLi1TKsz0ehlof3r+AzRw+CvHxqeMyN6l4B8/ObXSxxeAg1qQh9aWmrv97xVaRznQoaE82ZWtP
	3a3cVdW6vPd3o9/iJispIff8Nq6nJayAhLRd80SvlnWWbNpNEyGmvgCB36tDg6AV7hld1EyWKk1
	QttsFTDbiQpQ8+WsTOTJ4awDhct3xEiSXrU9zEnyI8WOWayQPUHjHnU/GJ6LqwkjtTl+S592rbv
	Byq2+MNABTlUMBChXmWKcMFnsvHmPGpvEoxsM2VFFtBu8u9lwvxnoDC6IKDzR3DGHBgNQQTeHcJ
	Zg0RmiuzHxHiV4N2Iwr1lUouwaL1EnSZZ6sdsoC7/1iopGRwVxL0KPCkSrlLQYDSA2zlBaiVEPn
	Ql5YoJk650c45SgKNI9Xy8Su9VzN50oCaNtM+j74NDY6aawOrR8f8bMoHhuWY0pLLxfDJmS093K
	7tD4Rn2Bs9w8TUXuUaTtMvQLjb/t0u2Q/m+YCEenFe4feJqC/1BH7/pxO8c6U4eQ8TAVgileq0M
	=
X-Received: by 2002:a05:6000:4914:b0:4f1:51d6:9389 with SMTP id ffacd0b85a97d-4f151d69701mr25024032f8f.2.1798540286558;
        Tue, 29 Dec 2026 02:31:26 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm53568892f8f.31.2026.12.29.02.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:31:26 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v7 6/6] Bluetooth: MGMT: Add the PA socket experimental feature
Date: Tue, 29 Dec 2026 11:31:11 +0100
Message-ID: <20261229103112.1236630-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229103112.1236630-1-rolandschober1968@gmail.com>
References: <20261229103112.1236630-1-rolandschober1968@gmail.com>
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

The periodic advertising sockets are an experimental feature, enabled
over MGMT as the ISO sockets are:

  8268b0a5-0073-4844-8342-88faa9d82204

It comes last in the series: no socket can be created before the
advertising commands of MGMT and the BIG keep off a train.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/mgmt.c | 73 ++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 71 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 31142940d542..d3351e5a1821 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -4880,6 +4880,12 @@ static const u8 iso_socket_uuid[16] = {
 	0x6a, 0x49, 0xe0, 0x05, 0x88, 0xf1, 0xba, 0x6f,
 };
 
+/* 8268b0a5-0073-4844-8342-88faa9d82204 */
+static const u8 pa_socket_uuid[16] = {
+	0x04, 0x22, 0xd8, 0xa9, 0xfa, 0x88, 0x42, 0x83,
+	0x44, 0x48, 0x73, 0x00, 0xa5, 0xb0, 0x68, 0x82,
+};
+
 /* 2ce463d7-7a03-4d8d-bf05-5f24e8f36e76 */
 static const u8 mgmt_mesh_uuid[16] = {
 	0x76, 0x6e, 0xf3, 0xe8, 0x24, 0x5f, 0x05, 0xbf,
@@ -4897,8 +4903,8 @@ static int read_exp_features_info(struct sock *sk, struct hci_dev *hdev,
 
 	bt_dev_dbg(hdev, "sock %p", sk);
 
-	/* Enough space for 7 features */
-	len = sizeof(*rp) + (sizeof(rp->features[0]) * 7);
+	/* Enough space for 8 features */
+	len = sizeof(*rp) + (sizeof(rp->features[0]) * 8);
 	rp = kzalloc(len, GFP_KERNEL);
 	if (!rp)
 		return -ENOMEM;
@@ -4952,6 +4958,13 @@ static int read_exp_features_info(struct sock *sk, struct hci_dev *hdev,
 		idx++;
 	}
 
+	if (IS_ENABLED(CONFIG_BT_LE)) {
+		flags = pa_inited() ? BIT(0) : 0;
+		memcpy(rp->features[idx].uuid, pa_socket_uuid, 16);
+		rp->features[idx].flags = cpu_to_le32(flags);
+		idx++;
+	}
+
 	if (hdev && lmp_le_capable(hdev)) {
 		if (hci_dev_test_flag(hdev, HCI_MESH_EXPERIMENTAL))
 			flags = BIT(0);
@@ -5369,6 +5382,61 @@ static int set_iso_socket_func(struct sock *sk, struct hci_dev *hdev,
 
 	return err;
 }
+
+static int set_pa_socket_func(struct sock *sk, struct hci_dev *hdev,
+			      struct mgmt_cp_set_exp_feature *cp, u16 data_len)
+{
+	struct mgmt_rp_set_exp_feature rp;
+	bool val, changed = false;
+	int err;
+
+	/* Command requires to use the non-controller index */
+	if (hdev)
+		return mgmt_cmd_status(sk, hdev->id,
+				       MGMT_OP_SET_EXP_FEATURE,
+				       MGMT_STATUS_INVALID_INDEX);
+
+	/* Parameters are limited to a single octet */
+	if (data_len != MGMT_SET_EXP_FEATURE_SIZE + 1)
+		return mgmt_cmd_status(sk, MGMT_INDEX_NONE,
+				       MGMT_OP_SET_EXP_FEATURE,
+				       MGMT_STATUS_INVALID_PARAMS);
+
+	/* Only boolean on/off is supported */
+	if (cp->param[0] != 0x00 && cp->param[0] != 0x01)
+		return mgmt_cmd_status(sk, MGMT_INDEX_NONE,
+				       MGMT_OP_SET_EXP_FEATURE,
+				       MGMT_STATUS_INVALID_PARAMS);
+
+	val = cp->param[0] ? true : false;
+	if (val)
+		err = pa_init();
+	else
+		err = pa_exit();
+
+	/* -EALREADY: the sockets were enabled or disabled already */
+	if (err && err != -EALREADY)
+		return mgmt_cmd_status(sk, MGMT_INDEX_NONE,
+				       MGMT_OP_SET_EXP_FEATURE,
+				       mgmt_status(err));
+
+	if (!err)
+		changed = true;
+
+	memcpy(rp.uuid, pa_socket_uuid, 16);
+	rp.flags = cpu_to_le32(val ? BIT(0) : 0);
+
+	hci_sock_set_flag(sk, HCI_MGMT_EXP_FEATURE_EVENTS);
+
+	err = mgmt_cmd_complete(sk, MGMT_INDEX_NONE,
+				MGMT_OP_SET_EXP_FEATURE, 0,
+				&rp, sizeof(rp));
+
+	if (changed)
+		exp_feature_changed(hdev, pa_socket_uuid, val, sk);
+
+	return err;
+}
 #endif
 
 static const struct mgmt_exp_feature {
@@ -5386,6 +5454,7 @@ static const struct mgmt_exp_feature {
 	EXP_FEAT(le_simultaneous_roles_uuid, set_le_simultaneous_roles_func),
 #ifdef CONFIG_BT_LE
 	EXP_FEAT(iso_socket_uuid, set_iso_socket_func),
+	EXP_FEAT(pa_socket_uuid, set_pa_socket_func),
 #endif
 
 	/* end with a null feature */
-- 
2.47.3

