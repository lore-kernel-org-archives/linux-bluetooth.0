Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523476;
	b=qCF85aTGtmBrNMGT1Ib8NkyEZWoctdOlsFgrf9NhRDiFpgX3CvLR2K0iKBsflQNDcg7+
	 TkhH0OvJptMNjoSYYRsHugIIoKB4AUiUCdm4zbeahFlpcX5+OiZryNDNlRV4+f8eYEMz0
	 QdWzjK9Sudu9T9zwP4zzNxEaaRBuZ7Kaau8tZgiK0r2A9YBZBlI7uHbS2pDPaImpMHPOm
	 yPl+jfkp74CXO73OhB+NG8f+WFPOEh3vFSxziG7QVRoHf4o7EHud6ymLjrUPge3nRDIdv
	 JqfsCvDD/2S5HYw75cTSmO9B0CGcO4wgWUOk0Elfo/7EDL73faYazxx020wfUD0mheg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zgW9h1Jr8/3xkqOvlXwsLcamxLij99/T5Um+M6drHuw=;
	b=3bjKXboQg4xNV8a8Qjn9LMiEHMlViOqNiGEOC+SDVAXyu7Iq0W6PUUVjKJCLr4OeLc7M
	 VXFhV0oulhaDLiYh+bTNEowMFOYQz9HRauk8uemGurV0HZIgB65BV76TM9NtzjgfUccDN
	 2qwXiiICR3g9LsYhlvgsFTycpeFcwYhhkPZ9CR4PGlEP3KLOvmP4rTI/HvNE11kjwQnmw
	 1C83SqbTO7RS/QD64Or3opFtOMeNzwZYoMp7DZwZ/7VNe1PDVbTH6ipY3syP6WiaiaFnI
	 YZchJegwKLH+LpO3N0otsfnQlExykP0jthKqtZJ05mA5M6ts2tBvMpnxmvibLNIuw+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvDjORmN;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC80606A682
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 05:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC80606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvDjORmN
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc0b9734bso2426415e9.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 21:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523474; x=1799128274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zgW9h1Jr8/3xkqOvlXwsLcamxLij99/T5Um+M6drHuw=;
        b=yvDjORmNwUp/LEbgpPk8oS5DNZMyMHgMBy5YsePEsXgYcm9t04yjnLNkYHR86B66yR
         p5a/Su8LMouW71093yzT6juOt6qL4aPKg2GO1OKdQYXIqXoOi1y5ndWhN8j3s7AZT+Pw
         20e1YfhBEuUOnDTR3GpKtV5bhndwYU01/vheHvvRO7D9+nPiz/k5bkit16w6Jjjsgw1E
         ppXMSLh6JPN8GHOQx4rFo68c/TytmPoL/MZdMrquG4euNjHYfvjlV/T/Z8JP0Cqm4VaE
         wu2Us3Bi1VpuEXBPMvFDfEBQT6TVWvKX+B1sdJMS9g5l6WTiczjQMvKR89JlSEuJKXd+
         M/0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523474; x=1799128274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zgW9h1Jr8/3xkqOvlXwsLcamxLij99/T5Um+M6drHuw=;
        b=U8/Wtb5IwicCGdKsqwJU27b2kqYPEGhCWq+OgQTxhaYlMPSgvl5Fgxx4i64ioe1c+U
         6+XvjFkcOt/MfaK3B2s7NYF3wjW1KqOl+J4U3SQq8ycq50E1B8m6GzdSNE5uS14uhH3I
         KI70OleRUSbpZBdOZmIZEaPujNttHc7d0myjceqwB4DsFvb5JkCv6/7xQpsILNxGVKNp
         /KPdVkqMmfHhmVTJKiRgvUxs/sHUja8+dhDONQg95q0p3faEBp0wFPDPyluk0x4DlGcr
         wlopXFpsuzmcbJCvEM4lDqAOtbDso+N/oLKvpgWr5A/mLMVlsLvHH2MwDX0QkMQ5Ttw4
         /Ddg==
X-Gm-Message-State: AB4q+uEDFN1RbhTuGkpy+PJ1I4uSwiZvq88ljy0LRbKhM1rcGyJUspiG
	+pHSvoOXAf3zD7HOtK335GsGo7pKY9zzFDvk4OOdS3LFzBg34nbgiaip4QpMJw==
X-Gm-Gg: AZFdTZcoVQuq6VKnSI6AF4uc+EzoXsMiUeA+S9hp/hzttWXEwUS6xqEEeUmP2aWRR5M
	LeWYnycU7YzkzMrLKulGdM/1ByuRgPhKv3WZk6hvhp4p1KzgAdMEOAjb+aw/d0NXbgmXuPNvOG8
	NyogSFQePWcOvaZFmn2y1avx6J1dZE+JerIqas9Uje9D5gMUVhYdRFWi4JEGykkBYWU8nobw/nQ
	4BH5jV2bJefhqD86T6buSEB6TWE+0lepWJmGDK99uegCpKY83Z2DZd6/qAVCayFoJiT9PWq9IXh
	4BdJjpJb8dMAHrLBPZZjXimMBPpzOe9ya3xZdD0/VDv54YDgEWMRV8mJKPJTUzRfsHUsVGnvd+N
	RWqqFsc5c3IRbi2w3DNC+qIaOx6EUyIzaFwsXvDffwe76WpDkwA2i1XOGra1HeylKvsFUSIxGxP
	yRFKBky/KMdVB6zhauf3l1h3yHRw9QHMa6uY1286ukfltChKsaUuRQG0sCjMHs2dgvQuvDZ9Xku
	H34B0oOq5RDOScFHZFYkXiyKnsfIO9wSUhHX7K1EzHha7XCfsAsrRZDCcvnKQ/4LSsQhv6TNHDn
	Y3jLyiHBXZPW4lFTL8wrii4JmEHqKgmi2ZK3E+MoF3isOOqwd+Cs/mEuc77KkTkYwALwEbgi9XQ
	=
X-Received: by 2002:a05:600d:17:b0:4bd:d20f:7998 with SMTP id 5b1f17b1804b1-4bdd20f7ea5mr277495695e9.1.1798523473922;
        Mon, 28 Dec 2026 21:51:13 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm530955335e9.4.2026.12.28.21.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:51:13 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v6 6/6] Bluetooth: MGMT: Add the PA socket experimental feature
Date: Tue, 29 Dec 2026 06:51:00 +0100
Message-ID: <20261229055100.922426-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229055100.922426-1-rolandschober1968@gmail.com>
References: <20261229055100.922426-1-rolandschober1968@gmail.com>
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

