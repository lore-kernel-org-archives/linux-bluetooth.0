Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460622;
	b=xfL31Sye3ZZhQdEo76XaK5aZpIN9ndICkEm4La2TDx9nNhILt2Ex5qaJ5YgrFh6uN29T
	 nx3IDaBGV/S2kPfuZY7lLcHY1goK99xXpMAlKc5ZCmBhdE82mBwt22CpAtuJukZ6zN2wz
	 7BqBiaUkXwojaqi7TMcRtQYHFPQk2Maklc9nA0lv/Ch2/qs+P+3XSRKD4VZ9LgXR9oCm8
	 36pEeho5RVz5aMELNP6o8eYI4yf5Rx3c5PPyyMeVHkydD9HGwhkiywLIrrEKoCJtUar5n
	 pRJeimUlTNbR5lW3lu1iWleNaK6v4IiNX/7u/YzY5X0AalSbpLG3K45sWUjitOTLFng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WUeXnATM58AXTegg/ENSDpoUWGeNlaEGbMeJzFweA+A=;
	b=zoRq0DtJSb16fzJ7kNE1C6DacUiTuN2t2oT7CDDk2MUwwHWWInrjlB6JtI5FXjEY4H/5
	 VLTffcOBxPehxX78fvhEjmY0lr3VfqpDagYZSlu9GEPNUnUYr8/zurPEl1itfnKWx2uIP
	 GpR3d03S6C3kUamNIJCDbyg2PxHeCbGBqjvo8pquZTrcVbjxMwI9N4wKzimwHNxwIQDCl
	 jS8RRNKqDQAoDKVrert9sQ3MH7ogdjDEIW82r6eMqMe3ylsTyRHNFBxj5YmLccc+PGJdW
	 qLtEftLjD56SchEweBu4e6OPMkiqqr/oNjzzBlwf0XyBahaXmaSyBs/4nPDixlwPG8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1kx1cTg;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428C6606A683
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 12:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428C6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1kx1cTg
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff4ed9feaso614679f8f.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 04:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460621; x=1799065421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WUeXnATM58AXTegg/ENSDpoUWGeNlaEGbMeJzFweA+A=;
        b=b1kx1cTgpDKAQtGrapadBjvVyBvkDDjIq6OM6GeXmeclJXsxEiMDoLlzYHazMLamP3
         vPRbgHViWh3I5z4bpSk+jdXh4KdlIrvpxZrRYMewWHACbBObQppcA5eqm8feMmdkIKzD
         XS1pZdV0rDK6A21pzVaT1nS1whQ2URA6MDpxm6G+uM0mn0bFmsCqpovlKkppLCawVNVD
         fq8MBi7vqRRn2SDFgLrEciesL/nKymH2ucvKQZN9bKpJ2lkf6mpFdcKCpWHlOx0fF9vU
         eJz1KzC/tA9whs3fa2zGD3RW3nPrqdiX408QdMyhRR/bAmZ89SrUOdM947m9+9DcUEf/
         DSHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460621; x=1799065421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WUeXnATM58AXTegg/ENSDpoUWGeNlaEGbMeJzFweA+A=;
        b=YC951f5NN/h5aM+2HF8HTaiSmFt8lzxhZJeLTXmbxht+aMH9Ku31HCS9ZpNaCcQcTd
         QQ78hKGKLPfWQOaP3Uvk5rVV4yw7URiA0W66++CqZSQYc2aQ/bYovs+3Z3XwO2d9hFXJ
         uHboyp9oJGvg/8CnxP7uwSp4rZyw1q6DZ9F3TkPj6r8qmMeAgI/m6pZiQY0cWk4aHjkz
         iA5LdNwYrqure0xC8462tz2fEVWdIMXzz9g+NU0j7hP3A5UxbmvMxfkdoleysKdy7fNX
         9l2hTcnRfVT6UU9n3Teu7ZDyim01+t2pIqeE6541DvcJerGwx+fuzh0HQ0h3+lDJcVAb
         Db8Q==
X-Gm-Message-State: AB4q+uGeuDhET76IIrliGzEj1BDi/f2jBla2u7DQ6zsmXl/tvsakJo7V
	4t2wtn5UlAhxeTOND7Uv5E7Ga2MNmBH51JeBCCZ2fufQpRdGg3c+1ID54p26LA==
X-Gm-Gg: AZFdTZcN4Eiv3ZYuRpzfHaJi65g6SCnNn682VRiNUarWGXxdWSF2uXUOkkbvl45iKfS
	B0ePptWvijCt+IRWftTkBKW9IOB64l6Idtir3Gzlf0gY1rNlesUiBOys1U+RVGssp6kqCCnmwgv
	W/hemstRDUzC3gXtS5tBsdhDy6eJce7aPdOR5Vh9hslRniTdUA6ivKSQXjhwwtPL0lw3k1Kmp89
	V9fmjjYTj0v6Wbo4RRMmWuRQ4TDKBjRiIHKap0OMUk7SlpZRGOUpF1Cr4AoqgUQdqyS7WFoMTiw
	bgYJCv6X8m2Ks18TG4KO4mF/P/R3iiD1/YQohU95oA5ro+bxUekycFEuIvgeYcUedXfeJBQRMmF
	es3gcecSwp6Oc3Rz6fVAOplEhfo4XwB6qIidY4HIhpR+ex/xi2fDUYqKn0z2tb4KLcpatnwYkjX
	UbErJQpDRPpru4LIwwMJBp8W+0AU+Wko823Pp0ZxVbWDyXidvi+hTBaSFLIMjDr+AJ/gZA5bM7Z
	g04coxLlvAjesH7zCB7fhuGMPndjA4a4ZqZOsv6lJ6AVZ+iOxOLN0P+S1EbC9BhnAPr2/qa/iPZ
	iN59DTU3QO28XiHfF7WuHXBF+dwcuLQSnnHaO7jsV36xALgRJ1XrmdeVwAMrFKgd7rQWfzRhww=
	=
X-Received: by 2002:a05:6000:2408:b0:4f1:5400:81d2 with SMTP id ffacd0b85a97d-4f15fa39a22mr13117203f8f.0.1798460620573;
        Mon, 28 Dec 2026 04:23:40 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b399:800:cc48:2076:d2df:7277])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm32612754f8f.43.2026.12.28.04.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:23:40 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v5 6/6] Bluetooth: MGMT: Add the PA socket experimental feature
Date: Mon, 28 Dec 2026 13:23:22 +0100
Message-ID: <20261228122322.541639-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228122322.541639-1-rolandschober1968@gmail.com>
References: <20261228122322.541639-1-rolandschober1968@gmail.com>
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
index d75e2c9fdcff..065b4a82e47a 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -4870,6 +4870,12 @@ static const u8 iso_socket_uuid[16] = {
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
@@ -4887,8 +4893,8 @@ static int read_exp_features_info(struct sock *sk, struct hci_dev *hdev,
 
 	bt_dev_dbg(hdev, "sock %p", sk);
 
-	/* Enough space for 7 features */
-	len = sizeof(*rp) + (sizeof(rp->features[0]) * 7);
+	/* Enough space for 8 features */
+	len = sizeof(*rp) + (sizeof(rp->features[0]) * 8);
 	rp = kzalloc(len, GFP_KERNEL);
 	if (!rp)
 		return -ENOMEM;
@@ -4942,6 +4948,13 @@ static int read_exp_features_info(struct sock *sk, struct hci_dev *hdev,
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
@@ -5359,6 +5372,61 @@ static int set_iso_socket_func(struct sock *sk, struct hci_dev *hdev,
 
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
@@ -5376,6 +5444,7 @@ static const struct mgmt_exp_feature {
 	EXP_FEAT(le_simultaneous_roles_uuid, set_le_simultaneous_roles_func),
 #ifdef CONFIG_BT_LE
 	EXP_FEAT(iso_socket_uuid, set_iso_socket_func),
+	EXP_FEAT(pa_socket_uuid, set_pa_socket_func),
 #endif
 
 	/* end with a null feature */
-- 
2.47.3

