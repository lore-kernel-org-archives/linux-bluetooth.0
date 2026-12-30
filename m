Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620881;
	b=pOEI0jgukRjlLHaNlKGy2SZ//ijthZPJ/YOBMqbwsMFtC0gPtoTtiQxhsKAZB/bI5ED+
	 5gopobQcltSXJlLi5hvO3Qe4m0xPML6r2Hq7zzesyvHWCmYFsaxLWntGVNU27m0R3ScD9
	 Sy3hUxoL5qxdRvfViiaAi4DLqzj42kES2eswCmVqkSFPhWTUJ6IWGWibpoP2j4aZLGVT1
	 ZDKN082zO/SrlUew8g7m7xNTgIuMuc072OmKiNCJ22cfUqThn1yrbYGr+Nzd0VZerC3Bo
	 Vx33p0iFs86e4XT6SsCyeSujGHBkKZAP4qPQHINCSoE3Kav4B/BHL3hFkrcCGTzJN4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zgW9h1Jr8/3xkqOvlXwsLcamxLij99/T5Um+M6drHuw=;
	b=C7u9Ed/4nSZpcHiSlNJN95jkEup63wXKPFRYHL2+E/7Z7kF/qAWOu1e6DbcTRvktRTtF
	 SZaSdxceDronDJ1gP8A939s0sguarfLPZ7rw+yrMKouqvdFDBKKXndph9QpyJRS9z5iGs
	 wZrN3mhn4qAnpbuv3D1yx4WzWI3Cyn3uVsHqnSA6T/h8QvbCb6h5zhP8czm5vFWTmfVBT
	 9pQ4yjVVH225obdIDgoPidY54/2rMPPt/V8kJ/I0HELhT6sHYBFR7uC9EviowWgnA4Qzd
	 3hii65/69Lm5+PeuzkwHUvBmDq3ESuIDnR/QSegf3dWL3fYauk7gpF0H53fQfIBncGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aipHq7XU;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB30F606A698
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 08:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB30F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aipHq7XU
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf39370c4cso1987775e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 00:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620879; x=1799225679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zgW9h1Jr8/3xkqOvlXwsLcamxLij99/T5Um+M6drHuw=;
        b=aipHq7XUC9Q0eRdekuwgsXKYiCLE8MA+vAeIbtZAa50wDQIkZtH6STHLb2pgiuSbfn
         G5YF9xLnVSw7iiVCO1leCSC2SPyk+KA36dU+21nGkKfKziZWl4JBVxBk+8A0KxrvEUE4
         R8N/2IQy7CQQg3H6u8eKXaHIicGQzEjoIuMcQaejqxU/qwjO3TooavBZMM0yzNFcNB0s
         akr4Ebdmlvgt+iLT7c2iTWFAflzx0TZBCOKbiwckZ6lhcL+hYPIuEQAppElDW6C23Bn9
         i/RT+dgr0QvJu01OjlL7DYcfGuOd0OqImIlysk6/m6/doh6yB0VDc90W0E2OVhKbA0xs
         t2bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620879; x=1799225679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zgW9h1Jr8/3xkqOvlXwsLcamxLij99/T5Um+M6drHuw=;
        b=Cm0eIrrxjTW3x4vCIKmC7xY6TP+QOcWACpfq9opVF1y1V1eO4rHIGCV/yslnY6vVZY
         0KPc8GFRSNglKOMKmvcv8BBu/0rBUh4DuUhXc/9q5bazyFKtDjvuOa7rjCdZAXa1BlZY
         vQmhg2ahwgubf1NYvZZLsDVSbGmPexg5kr4TGvj9mJT9opa8oWyrcVRq3EOOSq+9Ur4H
         wAC+S/49N8oajgpLHrF0XoIC9NPHjZMgNPHlSGPEXfaWhDJee8vfpOfKP0CLQEY1dtBj
         EQE9nu8EP7j2PKxcZ75Nty7DquJ8hiGoNy8lMNKemOk5RS4h1GxfO9YHPl0LQa02+1fs
         /mdg==
X-Gm-Message-State: AB4q+uG4QwMCpC4bSLyWYpfjgiOSy6iEY2jtX5q02FOxBo64Hr0qhF7u
	kxGVSbCu5I14o6CP6Q8yPu4GT9f8hsjGb7YA4qGAkmNWFHvh161tYpQUjKBBfw==
X-Gm-Gg: AZFdTZdcTgcfW6CgbEB6pc4uLzpK9CJsAGXy2FqbTaPnmdtBJ9wtnLqot6IWUwCQSAz
	i9UHxn2u1y3vG1F6hLkY8/r2NrV4m8yAM8JrAeYykFka6JjkdSsndDAue1lWuqwtzBVUlXTajyY
	oawRxgTpAMWch5y81hCGgxlSi5sS7zKdj7xi/xjSuuvypEkRdzTjZIpbUTPX5IfMBGFfwIFtpRW
	k+A1HWFnKOgJfDf49Nm3Ua9PWr+8QNho417i1MJMLWMWKrG0+6lP2BguJ23StPdfUNk6YLF4kLg
	enyWzQyPEFTybVu7cIG5jRjqPNbF+p/v1xl98i6QYkXPbBWwGisdI8ViKkB23fKRi8QiP8eqGFq
	odCnSO+sxjyLQQQsAm+WTNpEaycB8OprLQ4HJM1qglW1KVpYRB1yhIlGvMOt48R4idTiC2KLZms
	mdh5aN2snSN2CDwwYqT0cZP2wYgEyAO2KtXnkfHGDCTOH15IUy0K6d2uS+4S6UclHQVyeMxexWr
	TYTcv3uyIBZg/AOhtxQnaFhb2s72Po0HkgBceG8vz2JyihGuQFqr7eK1PP25lACBHL5uQdSwdE3
	JU/1V6f7HuluWyEm1d3ysWUb6Irc79fiFww77pEsrqfMwHxEtzztILjdtWN/0+7jucTYIoyFgyM
	=
X-Received: by 2002:a05:6000:144e:b0:4eb:6b22:7a05 with SMTP id ffacd0b85a97d-4effb74fc8fmr44675530f8f.0.1798620879134;
        Wed, 30 Dec 2026 00:54:39 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm52831309f8f.13.2026.12.30.00.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:54:38 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v9 6/6] Bluetooth: MGMT: Add the PA socket experimental feature
Date: Wed, 30 Dec 2026 09:54:22 +0100
Message-ID: <20261230085422.1462650-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230085422.1462650-1-rolandschober1968@gmail.com>
References: <20261230085422.1462650-1-rolandschober1968@gmail.com>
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

