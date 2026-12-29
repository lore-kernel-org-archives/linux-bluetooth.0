Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577889;
	b=Gi+ijQ8NmVnfqG11NA1sfCE3aintl6nJSKh2AleiCVJgSdn2ejQTYObTfoWAUcULJR/p
	 QxuEz+moJoy7CRGGl9KkHaTt96TxTZLdwAqV9k0aGDUsfpSJweG86MJPl3zrsvtBAT4FB
	 RNn2WM5LEokb/QBpYTUUQtuj7ccnGHboaRSxnmnEXe2EZLvZJQe4BBD9wjWKmDUSTlWg1
	 LYOSukI3BCXN3STq5ABjHQQdsAhZERZNBigINm+ZQQ5QYyuc8zj+8tldRtqp+yKpztQNy
	 Uc61Okqt8zTjcFgEmWVyg6GhZA2bAoXmSbTtFkHlZ/3v3JpAObDz5gZdhrTzB2zEBPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zgW9h1Jr8/3xkqOvlXwsLcamxLij99/T5Um+M6drHuw=;
	b=TopSjTBNkvDhMEuvEgfZcD5thUoMRyaD1A0qX5ZPNEmTIAg+hWVwN6PPC3/c5rrak2UT
	 0MvxFF3vjXlYfSAWQAFT5o1YIGdfRcOW9RdA5WOLhfrZFF/K69OERfRFD8mX5WlUKIUkG
	 Yd4Pt3UV1AKi38dAfScFM5jgKK+4s4X7NYWVPf7qKabJmpgeFPP2lHAYmWtSZNZS32Xiv
	 Vo90mAeTverPrXzgskMVNnG7pttD4O9RpyaFIQM2HCogZYMGnrc2cGz6lIVK3fDh4HIg/
	 Jb7kkDRH5A7rWSaa0uWHTp7yy/suz/MUoEcdcNXQZ7Ns9512rXpH0zJs4U2IXpZKigA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZe4hCHE;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDED606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 20:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZe4hCHE
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1382ac248so717355f8f.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 12:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577888; x=1799182688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zgW9h1Jr8/3xkqOvlXwsLcamxLij99/T5Um+M6drHuw=;
        b=PZe4hCHEqk8Yhp5ERMPT1Qnjz0iJWAGyFS8vfIZv7ewZycaYvYKvTjsY+kBUN0sg34
         ByBeleEjRJGeoyclpT+XiK1bv0NeFSSSgh/En6cfqyYvIS9avP4AeeOWLkM/IHsW4JvV
         AsAD1u2IOFE9hTHKS94UOF6UYMED07KXBWeo2qIQ7UnyDv362GDtzzWtrS68WsNOW37V
         uBuXGWeyE+owp9WOIK5YEo28JX3Skg61GKJCv7EH1VHU41gxB40/a9GzxceqA32nV1is
         M9ji/jMjfo4/NhuaK+ReUugqTZOWbd0dGMXl0TJEtfvsMI/n+t2ME1cX8i/BKcHLwPMM
         O5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577888; x=1799182688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zgW9h1Jr8/3xkqOvlXwsLcamxLij99/T5Um+M6drHuw=;
        b=Z5ONhnxTSaTmP1HNXOrZsXM9Q3EGGEJeSK18dqVDLdZEut7L1oUb6SBiT/0t/zh5sK
         Luqd3EZDlny0RfFZd1jB6LDNBDIzr6jvPhezpUBi1eYXue6JV4qJdID+PicptXyfnQsY
         X8lu3nl7ZspanALvgs+2sWsG/FhzlpvKZ4gQctWTsgnAWQ7j52ljz5pWTln0gDBYQSMi
         xvJ7w7NbSiM+M5BWtO3MxxHdjg2HpUd641wQCdtrCN+f77D3wjeU7FNJeJhnuGXQkAK5
         /xoOu41LgoKY+J/xVhfWXyX1dFwfY4oJ8/ULmVc0VgpEZC0K5doP/iG/GltVMTGgd4YE
         6izQ==
X-Gm-Message-State: AB4q+uF7Ghkes6QQe5SSvVkags0bTz1QIi4/uVRiiV1ljdvebwiZugtE
	W44D+inie20ehnMDq4MNEpGM9cUcqW2PmIMbwn4YiE18GOpE0bGSgXYqvzVKMDMP
X-Gm-Gg: AZFdTZe8AHzwQAXl9fersRQkkngNJ6ZXz3wA4+iBd/AeEv2Oo+Xkl8OyM2wqGO3mlbn
	K815e9iXW2JO7aOrVlUxaQf0tjR78ibjH1MIymlJVoFUwLXdO9LVJuqXbxWdspwO3KcJHeWRpf7
	T3EydZGMAxLZ9S5TkwcFtJQGxtuBvN5j2bY2D4u2ARvvUBP0bvPwCmAlfnVzMAYxJ5k98JqNG9C
	sUqE6UXyG84Z2TuPzVo69anJE419FXHLFc+W/5N7WOFh4at5WpvlWwcpec/bODhq5ycQa07IsUE
	TPtDwDf8kzDpHK8oRL6HXWbIcjElfqWQ8UgwnXRvU1mtFw/X4Gqy7jAqN4Kt2UxsWc4JQWKkhUJ
	Ypza/47LF8mTRAPyQSSs28qmTjOqL7Ui/HQmbQ0vJ00ASRoe6cfB12Ved4Kn+h1sxAsap0jtIf+
	JlAjYlR3CsoiAocYiTePqi9zfm61NGw02mw7hqZbuJYWLgPhmuiIk6Ty77qRyJ5iXih4Vgk7Rpt
	8LXXxe3ab1piAeZKojttyJYkSu+YIYV+aN9E2Sucws6nhRLszYymAf1RlW9Dzc9MxauuojNOy4Y
	ZiAG1TbK7gci9mRMg8gaplcf3aW+/hZc3E5vSFTRxp5TELzsH5Mg7sjCgvnU7oNHZ7tIsTudjCo
	=
X-Received: by 2002:a05:600c:4930:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdcf89498fmr253656335e9.2.1798577887914;
        Tue, 29 Dec 2026 12:58:07 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm764391165e9.15.2026.12.29.12.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:58:07 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v8 6/6] Bluetooth: MGMT: Add the PA socket experimental feature
Date: Tue, 29 Dec 2026 21:57:53 +0100
Message-ID: <20261229205753.1380167-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229205753.1380167-1-rolandschober1968@gmail.com>
References: <20261229205753.1380167-1-rolandschober1968@gmail.com>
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

